# frozen_string_literal: true

# Helper methods for internationalization and locale handling.
module I18nHelpers
  # Return the current path for a given locale.
  # This is used on the language selector, so we can link to the same page where we are,
  # instead of linking to the root page of all the languages.
  #
  # @see https://gist.github.com/johnnyshields/98a695df51b1e99f3593579d3c9a3fd1
  # @param loc [Symbol] The current locale
  # @param current_path [String] The current page. We give it as a parameter to it's easier to test.
  def current_path_for_locale(loc = I18n.locale, current_path = current_page.url)
    url_regex = %r{\A/(?:(#{I18n.available_locales.join("|")})/)?}
    if current_path.gsub(url_regex, "").blank?
      home_for_locale(loc)
    else
      current_path.gsub(url_regex, root_for_locale(loc))
    end
  end

  # Return the homepage for a given locale.
  #
  # @see https://gist.github.com/johnnyshields/98a695df51b1e99f3593579d3c9a3fd1
  # @param [Symbol]
  # @return [String]
  def home_for_locale(loc = I18n.locale)
    root_for_locale(loc)
  end

  # Return the root for a given locale.
  # As we have configured the :mount_at_root setting with English, then we return the "/" for :en
  #
  # @see https://gist.github.com/johnnyshields/98a695df51b1e99f3593579d3c9a3fd1
  # @param [Symbol]
  # @return [String]
  def root_for_locale(loc = I18n.locale)
    loc.to_s == "en" ? "/" : "/#{loc}/"
  end

  def url(path)
    # Don't append pathname if these match
    return path if URI(path).scheme.present? || main_only_path?(path)

    t(:path) + path
  end

  # Wheter if we show the language selector or not
  # On the case of the blog, case studies and partners sections we don't,
  # as we don't translate all their content to all the locales
  #
  # @return [Boolean]
  def show_language_selector?
    !main_only_path?(current_page.path)
  end

  # Sections that are only generated in the main locale.
  def main_only_path?(path)
    path.match?(%r{\A/?(?:blog|case-studies|partners)(?:/|$)})
  end

  # Return the display name for a locale, as defined in data/languages.yml.
  # Falls back to the locale code when it isn't listed.
  #
  # @param [Symbol] loc The locale
  # @return [String]
  def language_name_for_locale(loc = I18n.locale)
    language = data.languages.find { |lang| lang.path.to_s == loc.to_s }
    language&.name || loc.to_s
  end

  # Returns the correct PDF for the transparency portal depending on the locale
  # @param [Symbol]
  # @return [String]
  def transparency_portal_pdf_for_locale(loc = I18n.locale)
    case loc
    when :ca
      "/pdf/transparency-portal-ca.pdf"
    when :es
      "/pdf/transparency-portal-es.pdf"
    else
      "/pdf/transparency-portal-en.pdf"
    end
  end
end
