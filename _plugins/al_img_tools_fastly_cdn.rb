# frozen_string_literal: true

# al_img_tools hard-codes several third-party library URLs to cdn.jsdelivr.net.
# On our network that host is stopped by a Cloudflare challenge, so mirror those
# library URLs to Fastly (the same jsDelivr mirror used in _config.yml). The gem
# keeps ownership of versions and SRI integrity values.
Jekyll::Hooks.register :site, :post_read do |_site|
  next unless defined?(AlImgTools::LIBRARIES)

  AlImgTools::LIBRARIES.each_value do |library|
    urls = library["url"]
    next unless urls.is_a?(Hash)

    urls.transform_values! do |url|
      url.is_a?(String) ? url.sub("https://cdn.jsdelivr.net/", "https://fastly.jsdelivr.net/") : url
    end
  end
end
