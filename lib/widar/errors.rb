# frozen_string_literal: true

require "json"

module Widar
  # The base of every error. +status+ is nil when no answer came.
  class WidarError < StandardError
    attr_reader :status, :code, :request_id, :doc_url, :issues, :details, :retry_after, :body

    def initialize(message, status: nil, code: nil, request_id: nil, doc_url: nil, issues: nil, details: nil, retry_after: nil, body: nil)
      super(message)
      @status = status
      @code = code
      @request_id = request_id
      @doc_url = doc_url
      @issues = issues
      @details = details
      @retry_after = retry_after
      @body = body
    end
  end

  # 400: the call is not well formed.
  class BadRequestError < WidarError; end
  # 401: no key, or a key the API does not accept.
  class AuthenticationError < WidarError; end
  # 402: the workspace has nothing left to pay with.
  class InsufficientCreditError < WidarError; end
  # 403: the key or its workspace may not make this call.
  class PermissionDeniedError < WidarError; end
  # 404: no such object in this workspace and mode.
  class NotFoundError < WidarError; end
  # 409: the object is not in a state that allows the call.
  class ConflictError < WidarError; end
  # 413: the body or the file is too large.
  class RequestTooLargeError < WidarError; end
  # 422: a value does not fit; +issues+ says which.
  class ValidationError < WidarError; end
  # 429: too many calls; wait +retry_after+ seconds.
  class RateLimitError < WidarError; end
  # 503: not now; wait +retry_after+ seconds.
  class ServiceUnavailableError < WidarError; end
  # Any other 5xx.
  class ServerError < WidarError; end
  # The API could not be reached; no answer came.
  class APIConnectionError < WidarError; end
  # No answer came within the timeout.
  class APITimeoutError < APIConnectionError; end

  BY_STATUS = {
    400 => BadRequestError, 401 => AuthenticationError, 402 => InsufficientCreditError,
    403 => PermissionDeniedError, 404 => NotFoundError, 409 => ConflictError,
    413 => RequestTooLargeError, 422 => ValidationError, 429 => RateLimitError,
    503 => ServiceUnavailableError
  }.freeze

  def self.retry_after_of(headers)
    ms = headers["retry-after-ms"]
    return Float(ms) / 1000.0 if ms && (Float(ms, exception: false))
    ra = headers["retry-after"]
    return Float(ra) if ra && Float(ra, exception: false)
    nil
  end

  def self.error_from_response(status, headers, raw)
    klass = BY_STATUS[status] || (status >= 500 ? ServerError : WidarError)
    body = begin
      raw.nil? || raw.empty? ? nil : JSON.parse(raw)
    rescue JSON::ParserError
      nil
    end
    request_id = headers["x-request-id"] || headers["x-widar-request-id"]
    err = body.is_a?(Hash) && body["error"].is_a?(Hash) ? body["error"] : nil
    unless err
      return klass.new("The API answered #{status} with no error body.", status: status, request_id: request_id,
                                                                         retry_after: retry_after_of(headers), body: body)
    end
    klass.new(err["message"] || "", status: status, code: err["code"], request_id: request_id, doc_url: err["doc_url"],
                                    issues: err["issues"], details: err["details"], retry_after: retry_after_of(headers), body: body)
  end
end
