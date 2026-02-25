# frozen_string_literal: true

BrainzLab.configure do |config|
  config.secret_key = ENV["BRAINZLAB_SECRET_KEY"]
  config.app_name = ENV.fetch("BRAINZLAB_APP_NAME", "bazaar")
  config.service = ENV.fetch("BRAINZLAB_SERVICE", "bazaar")

  # Service URLs auto-read from ENV (RECALL_URL, REFLEX_URL, etc.)
  # No need to set them explicitly — the SDK picks them up automatically.

  # DevTools: debug panel + error page in development
  config.devtools_enabled = Rails.env.development?
  config.devtools_error_page_enabled = Rails.env.development?
  config.devtools_debug_panel_enabled = Rails.env.development?
end
