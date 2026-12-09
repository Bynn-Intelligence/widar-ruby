# frozen_string_literal: true

require "base64"
require "digest"
require "json"
require "net/http"
require "securerandom"
require "time"
require "uri"

module Widar
  DEFAULT_BASE_URL = "https://api.widar.com"
  DEFAULT_TIMEOUT = 60.0
  DEFAULT_MAX_RETRIES = 2
  MAX_WAIT = 60.0
  LOOPBACK = %w[localhost 127.0.0.1 ::1 [::1]].freeze
  # What stands in for an address that cannot be read, so cannot be cut.
  WITHHELD = "[address withheld]"
  # An address's scheme, authority and path, at its start.
  ADDRESS = %r{\A([A-Za-z][A-Za-z0-9+.-]*)://([^/?#]*)([^?#]*)}
  # A character no address holds: a space or a control character, a quote, a
  # backslash (an escape in quoted text), and the others RFC 3986 leaves out.
  UNREADABLE = /[\x00-\x20\x7f"<>\\^`{|}]/
  USERINFO = /\A[A-Za-z0-9._~%!$&'()*+,;=:-]*\z/
  HOST = /\A(?:\[[A-Za-z0-9:._~%-]*\]|[A-Za-z0-9._~%!$&'()*+,;=-]*)(?::[0-9]*)?\z/
  PATH_CHARS = %r{\A[A-Za-z0-9._~%!$&'()*+,;=:@/-]*\z}
  # An address in an error's text: one already withheld; one in double
  # quotes, read whole, escapes and all; one with a user, read to its last @
  # before its path, spaces and all; or one written as it is, up to a space,
  # a quote or an angle bracket.
  URL_IN_TEXT = Regexp.new([
    '[A-Za-z][A-Za-z0-9+.-]*://\[address withheld\]',
    '"[A-Za-z][A-Za-z0-9+.-]*://(?:[^"\\\\]|\\\\.)*"',
    %q{[A-Za-z][A-Za-z0-9+.-]*://[^/?#"'<>\r\n]*@[^\s"'<>]*},
    %q{[A-Za-z][A-Za-z0-9+.-]*://[^\s"'<>]*}
  ].join("|"))
  CONTENT_TYPES = {
    ".pdf" => "application/pdf", ".jpg" => "image/jpeg", ".jpeg" => "image/jpeg", ".png" => "image/png",
    ".gif" => "image/gif", ".webp" => "image/webp", ".avif" => "image/avif", ".heic" => "image/heic",
    ".heif" => "image/heif", ".tif" => "image/tiff", ".tiff" => "image/tiff", ".mp3" => "audio/mpeg",
    ".m4a" => "audio/mp4", ".wav" => "audio/wav", ".flac" => "audio/flac", ".ogg" => "audio/ogg",
    ".mp4" => "video/mp4", ".mov" => "video/quicktime", ".webm" => "video/webm", ".txt" => "text/plain",
    ".md" => "text/markdown", ".c2pa" => "application/c2pa",
    ".dng" => "image/x-adobe-dng",
    ".jxl" => "image/jxl",
    ".svg" => "image/svg+xml",
    ".aac" => "audio/aac",
    ".opus" => "audio/opus",
    ".avi" => "video/x-msvideo",
    ".markdown" => "text/markdown",
    ".epub" => "application/epub+zip",
    ".docx" => "application/vnd.openxmlformats-officedocument.wordprocessingml.document",
    ".xlsx" => "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet",
    ".pptx" => "application/vnd.openxmlformats-officedocument.presentationml.presentation",
    ".odt" => "application/vnd.oasis.opendocument.text",
    ".ods" => "application/vnd.oasis.opendocument.spreadsheet",
    ".odp" => "application/vnd.oasis.opendocument.presentation",
    ".odg" => "application/vnd.oasis.opendocument.graphics",
    ".oxps" => "application/oxps"
  }.freeze

  # A file the API answered with: its bytes, type, name and the answer's
  # headers (lower-case names), which carry the ids of a marking.
  Download = Struct.new(:data, :content_type, :file_name, :headers) do
    def save(path)
      File.binwrite(path, data)
      path
    end
  end

  # A client of the widar API. Safe to share between threads. Every option is
  # optional: the key falls back to WIDAR_API_KEY, the address to
  # WIDAR_BASE_URL, then https://api.widar.com.
  class Client
    include Resources

    attr_reader :base_url, :timeout, :max_retries

    def initialize(api_key: nil, base_url: nil, timeout: nil, max_retries: nil, headers: nil)
      @api_key = blank(api_key) || blank(ENV["WIDAR_API_KEY"])
      @base_url = self.class.check_base_url(blank(base_url) || blank(ENV["WIDAR_BASE_URL"]) || DEFAULT_BASE_URL)
      @timeout = timeout.nil? ? DEFAULT_TIMEOUT : Float(timeout)
      raise ArgumentError, "timeout must be above 0" unless @timeout.positive?

      @max_retries = max_retries.nil? ? DEFAULT_MAX_RETRIES : Integer(max_retries)
      raise ArgumentError, "max_retries must be 0 or more" if @max_retries.negative?

      @headers = (headers || {}).dup
      attach_resources
    end

    def self.check_base_url(raw)
      uri = URI.parse(raw)
      return raw.sub(%r{/+\z}, "") if uri.scheme == "https" && uri.host
      return raw.sub(%r{/+\z}, "") if uri.scheme == "http" && LOOPBACK.include?(uri.host)

      raise ArgumentError, "base_url must be https (http only on this machine), got #{redact_url(raw)}"
    rescue URI::InvalidURIError
      raise ArgumentError, "base_url is not an address: #{redact_url(raw)}"
    end

    # One address cut to its scheme, host and path: never its user, query or
    # fragment. An address that does not read as one (a space, a control
    # character or a second @ in it, a host or path no address has) is
    # withheld but for its scheme, since what in it is a user or a query
    # cannot be told.
    def self.redact_url(raw)
      raw = raw.to_s.scrub
      m = ADDRESS.match(raw)
      return WITHHELD unless m

      scheme, authority, path = m[1], m[2], m[3]
      cut = "#{scheme}://#{WITHHELD}"
      return cut if UNREADABLE.match?(raw)

      if (at = authority.rindex("@"))
        return cut unless USERINFO.match?(authority[0...at])

        authority = authority[(at + 1)..]
      end
      return cut unless HOST.match?(authority) && PATH_CHARS.match?(path)

      "#{scheme}://#{authority}#{path}"
    end

    # The text with every address in it cut as redact_url cuts it: a signed
    # address's query (its signature), fragment and user never reach an
    # error.
    def self.redact_urls(text)
      text.to_s.scrub.gsub(URL_IN_TEXT) { |m| m.start_with?('"') ? "\"#{redact_url(m[1...-1])}\"" : redact_url(m) }
    end
    private_class_method :redact_url, :redact_urls

    # Calls one operation of the API by its id, "systems.get". With
    # `content:` (a file's bytes) the bytes are the call's body, sent as they
    # are with `content_type:`, and `params` go in the query: a marking or a
    # verification.
    def request(operation, path = [], params = nil, idempotency_key: nil, headers: nil, timeout: nil, content: nil, content_type: nil)
      method, template, names, = OPERATIONS[operation] || raise(ArgumentError, "no operation #{operation}")
      read = %w[GET DELETE].include?(method)
      raise ArgumentError, "a #{method} call takes no content" if content && read
      if path.length != names.length
        raise ArgumentError, "#{operation} takes #{names.length} path parameters, got #{path.length}"
      end

      url_path = template.dup
      names.zip(path).each do |name, value|
        raise ArgumentError, "#{name} is required" if value.nil? || value.to_s.empty?
        # a dot segment is folded away by URL parsers and a slash reaches
        # another route under the same key; no id holds either
        raise ArgumentError, "#{name} is not an id: #{value.to_s.inspect}" if %w[. ..].include?(value.to_s) || value.to_s.match?(%r{[/\\]})

        url_path = url_path.sub("{#{name}}", escape(value.to_s))
      end
      sent = { "User-Agent" => "widar-ruby/#{VERSION}" }
      sent["Authorization"] = "Bearer #{@api_key}" if @api_key
      body = nil
      if read || content
        pairs = (params || {}).reject { |_, v| v.nil? }.map { |k, v| [k.to_s, query_value(v)] }
        url_path += "?#{URI.encode_www_form(pairs)}" unless pairs.empty?
        if content
          body = content.b
          sent["Content-Type"] = content_type || "application/octet-stream"
        end
      else
        body = JSON.generate(params || {})
        sent["Content-Type"] = "application/json"
      end
      sent["Idempotency-Key"] = idempotency_key || SecureRandom.uuid unless method == "GET"
      sent.merge!(@headers).merge!(headers || {})
      status, got, raw = transmit(method, @base_url + url_path, sent, body, timeout || @timeout)
      parse(status, got, raw)
    end

    # Marks, signs and timestamps one file (markings.create): its bytes sent
    # as they are, `params` ("system" among them) in the query. Answers the
    # marked file as a Download, its ids in `headers` (widar-mark-id,
    # widar-manifest-id, widar-timestamp-id).
    def mark_file(path, params = nil, content_type: nil, idempotency_key: nil)
      request("markings.create", [], params, idempotency_key: idempotency_key, content: read_file(path), content_type: content_type || type_of(path))
    end

    # Verifies one file (verifications.create): its bytes sent as they are,
    # `params` in the query. Answers the verification's findings.
    def verify_file(path, params = nil, content_type: nil, idempotency_key: nil)
      request("verifications.create", [], params, idempotency_key: idempotency_key, content: read_file(path), content_type: content_type || type_of(path))
    end

    # Uploads one file and answers its upload: "upload_id" to name in a
    # marking batch (purpose document, the default), a check of a large file (verification) or a long audio or video marking (marking).
    def upload_file(path, purpose: "document", content_type: nil, file_name: nil)
      data = read_file(path)
      file = {
        "file_name" => file_name || File.basename(path),
        "content_type" => content_type || type_of(path),
        "byte_size" => data.bytesize,
        "checksum" => Base64.strict_encode64(Digest::MD5.digest(data)),
        "sha256" => Base64.strict_encode64(Digest::SHA256.digest(data))
      }
      answer = request("uploads.create", [], { "purpose" => purpose, "files" => [file] })
      upload = answer["uploads"][0]
      put(upload, data)
      upload
    end

    private

    def read_file(path)
      File.binread(path)
    rescue SystemCallError => e
      raise ArgumentError, "cannot read #{path}: #{e.message}"
    end

    def type_of(path)
      CONTENT_TYPES.fetch(File.extname(path).downcase, "application/octet-stream")
    end

    def blank(value)
      value.nil? || value.to_s.empty? ? nil : value
    end

    # The text with every address in it cut to its scheme, host and path: a
    # signed address's query (its signature), fragment and user never reach
    # an error.
    def redact_urls(text)
      self.class.send(:redact_urls, text)
    end

    def escape(value)
      value.b.gsub(/[^A-Za-z0-9\-._~]/) { |c| format("%%%02X", c.ord) }
    end

    def query_value(value)
      case value
      when true then "true"
      when false then "false"
      when Array then value.map { |v| query_value(v) }.join(",")
      when Hash then JSON.generate(value)
      else value.to_s
      end
    end

    def attempt(method, url, headers, body, timeout)
      uri = URI.parse(url)
      http = Net::HTTP.new(uri.host, uri.port)
      http.use_ssl = uri.scheme == "https"
      http.open_timeout = timeout
      http.read_timeout = timeout
      http.write_timeout = timeout
      http.max_retries = 0
      klass = Net::HTTP.const_get(method.capitalize)
      req = klass.new(uri.request_uri, {})
      req.delete("Accept")
      req.delete("Accept-Encoding")
      headers.each { |k, v| req[k] = v }
      req.body = body if body
      response = http.start { |h| h.request(req) }
      got = {}
      response.each_header { |k, v| got[k.downcase] = v }
      [response.code.to_i, got, response.body || ""]
    rescue Net::OpenTimeout, Net::ReadTimeout, Net::WriteTimeout => e
      raise APITimeoutError, "No answer within #{timeout} seconds (#{e.class})."
    rescue SystemCallError, IOError, EOFError, SocketError, OpenSSL::SSL::SSLError => e
      raise APIConnectionError, "Could not reach the API: #{redact_urls(e.message)}"
    end

    def transmit(method, url, headers, body, timeout)
      tries = 0
      loop do
        got = nil
        begin
          status, got, raw = attempt(method, url, headers, body, timeout)
          return [status, got, raw] if status.between?(200, 299)

          error = Widar.error_from_response(status, got, raw)
          retry_it = should_retry?(status, got)
        rescue APIConnectionError => e
          error = e
          retry_it = true
        end
        raise error unless retry_it && tries < @max_retries

        sleep(wait_of(got, tries))
        tries += 1
      end
    end

    def should_retry?(status, headers)
      case (headers["x-widar-should-retry"] || "").downcase
      when "true" then true
      when "false" then false
      else status == 408 || status == 429 || status >= 500
      end
    end

    def wait_of(headers, tries)
      if headers
        ms = headers["retry-after-ms"]
        return (Float(ms) / 1000.0).clamp(0.0, MAX_WAIT) if ms && Float(ms, exception: false)

        ra = headers["retry-after"]
        if ra
          return Float(ra).clamp(0.0, MAX_WAIT) if Float(ra, exception: false)

          at = (Time.httpdate(ra) rescue nil)
          return (at - Time.now).clamp(0.0, MAX_WAIT) if at
        end
      end
      base = [0.5 * (2**tries), 8.0].min
      base * (0.5 + (rand * 0.5))
    end

    def parse(status, headers, raw)
      return nil if status == 204 || raw.nil? || raw.empty?

      kind = (headers["content-type"] || "").split(";").first.to_s.strip.downcase
      if kind == "application/json" || kind.end_with?("+json")
        begin
          return JSON.parse(raw)
        rescue JSON::ParserError
          raise WidarError.new("The API answered #{status} with a body that is not JSON.", status: status)
        end
      end
      Download.new(raw.b, kind.empty? ? "application/octet-stream" : kind, file_name_of(headers["content-disposition"]), headers)
    end

    def file_name_of(disposition)
      return nil unless disposition

      disposition.split(";").map(&:strip).each do |part|
        return part[9..].strip.delete_prefix('"').delete_suffix('"') if part.downcase.start_with?("filename=")
      end
      nil
    end

    def put(upload, data)
      # An address URI cannot read is refused without its text: the error
      # URI raises would carry the signature.
      uri = begin
        URI.parse(upload["url"].to_s)
      rescue URI::InvalidURIError
        nil
      end
      unless uri && ((uri.scheme == "https" && !uri.host.to_s.empty?) || (uri.scheme == "http" && LOOPBACK.include?(uri.host)))
        raise WidarError.new("The upload address is not https; nothing was sent.", code: "upload_failed")
      end

      tries = 0
      loop do
        got = nil
        begin
          status, got, = attempt("PUT", upload["url"], upload["headers"] || {}, data, @timeout)
          return if status.between?(200, 299)

          error = WidarError.new("The storage refused the file (#{status}).", status: status, code: "upload_failed")
          retry_it = status >= 500 || status == 429
        rescue APIConnectionError => e
          error = WidarError.new("Could not reach the storage: #{redact_urls(e.message)}", code: "upload_failed")
          retry_it = true
        end
        raise error unless retry_it && tries < @max_retries

        sleep(wait_of(got, tries))
        tries += 1
      end
    end
  end
end
