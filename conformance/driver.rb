# frozen_string_literal: true

# The conformance driver: one case a line in, one result a line out. Run by
# the conformance suite's runner/run.py; it calls the generated methods
# themselves, client.documents.get(...).
$LOAD_PATH.unshift(File.expand_path("../lib", __dir__))
require "widar"
require "json"
require "base64"

$stdout.sync = true

def make_client(c)
  opts = {}
  %w[api_key base_url timeout max_retries headers].each { |k| opts[k.to_sym] = c[k] unless c[k].nil? }
  Widar::Client.new(**opts)
end

def invoke(client, call)
  op = call["operation"]
  path = call["path"] || []
  o = call["options"] || {}
  options = { idempotency_key: o["idempotency_key"], headers: o["headers"] }
  options.merge!(content: File.binread(o["content_file"]), content_type: o["content_type"]) if o["content_file"]
  known = Widar::OPERATIONS[op]
  return client.request(op, path, call["params"], **options) if known.nil? || known[2].length != path.length

  resource, verb = op.split(".", 2)
  client.public_send(resource).public_send(verb, *path, call["params"], **options)
end

def encode(value)
  if value.is_a?(Widar::Download)
    { "kind" => "binary", "base64" => Base64.strict_encode64(value.data), "content_type" => value.content_type, "file_name" => value.file_name, "headers" => value.headers }
  else
    { "kind" => "json", "value" => value }
  end
end

def run(c)
  client = make_client(c["client"] || {})
  if c["helper"]
    h = c["helper"]
    return encode(client.upload_file(h["path"], purpose: h["purpose"] || "document")) if h["name"] == "upload_file"
    return encode(client.mark_file(h["path"], h["params"])) if h["name"] == "mark_file"
    return encode(client.verify_file(h["path"], h["params"])) if h["name"] == "verify_file"

    raise ArgumentError, "unknown helper #{h["name"]}"
  end
  result = nil
  (c["call"]["repeat"] || 1).times { result = invoke(client, c["call"]) }
  encode(result)
end

$stdin.each_line do |line|
  c = JSON.parse(line)
  out = begin
    { "ok" => true }.merge(run(c))
  rescue Widar::WidarError => e
    { "ok" => false, "error" => { "class" => e.class.name.split("::").last, "is_base" => true, "status" => e.status, "code" => e.code,
                                  "message" => e.message, "request_id" => e.request_id, "doc_url" => e.doc_url,
                                  "retry_after" => e.retry_after, "issues" => e.issues, "details" => e.details } }
  rescue ArgumentError, TypeError => e
    { "ok" => false, "error" => { "class" => "ArgumentError", "message" => e.message } }
  end
  out["id"] = c["id"]
  puts JSON.generate(out)
end
