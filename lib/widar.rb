# frozen_string_literal: true

# The widar API from Ruby: one method per operation, typed errors, retries
# with idempotency keys, and file helpers.
#
#   widar = Widar::Client.new # reads WIDAR_API_KEY
#   marked = widar.mark_file("image.png", { "system" => "sys_1" })
#   marked.headers["widar-mark-id"]
require_relative "widar/version"
require_relative "widar/errors"
require_relative "widar/resource"
require_relative "widar/resources"
require_relative "widar/client"
