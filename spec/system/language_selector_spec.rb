# frozen_string_literal: true

require "spec_helper"

RSpec.describe "language selector", type: :feature do
  before do
    visit "/ca"
  end

  it "has the correct h1 element" do
    expect(page).to have_css "h1"
  end

  it "displays the correct title header content in Catalan" do
    within "h1" do
      expect(page).to have_content "Decidim és una plataforma digital de participació ciutadana"
    end
  end

  it "has a navigation with a details element" do
    expect(page).to have_css "nav details"
  end

  it "displays the current language name in the summary" do
    within first("details.no-animate summary") do
      expect(page).to have_content "Català"
    end
  end

  it "does not display the locale code in the summary" do
    within first("details.no-animate summary") do
      expect(page).to have_no_content "CA"
    end
  end

  it "displays Castellano in the language selector" do
    expect(page).to have_css "details.no-animate", text: "Castellano"
  end

  it "displays Català in the language selector" do
    expect(page).to have_css "details.no-animate", text: "Català"
  end

  it "displays English in the language selector" do
    expect(page).to have_css "details.no-animate", text: "English"
  end

  it "displays Français in the language selector" do
    expect(page).to have_css "details.no-animate", text: "Français"
  end

  it "changes the locale to English when clicked" do
    within first("details.no-animate") do
      click_link "English", visible: false
    end

    expect(page).to have_content "A digital platform for participation and community governance."
  end

  it "links to sections only generated in the main locale without the locale prefix", :aggregate_failures do
    expect(page).to have_link(nil, href: "/blog", visible: :all)
    expect(page).to have_link(nil, href: "/case-studies", visible: :all)
    expect(page).to have_link(nil, href: "/partners", visible: :all)
    expect(page).to have_no_link(nil, href: %r{\A/ca/(?:blog|case-studies|partners)}, visible: :all)
    expect(page).to have_link(nil, href: "/ca/privacy-policy", visible: :all)
  end

  it "does not show the selector on the blog", :aggregate_failures do
    visit "/blog"

    expect(page).to have_css "h1"
    expect(page).to have_no_css "details.no-animate"
  end

  it "does not show the selector on case studies", :aggregate_failures do
    visit "/case-studies"

    expect(page).to have_css "h1"
    expect(page).to have_no_css "details.no-animate"
  end

  it "does not show the selector on a case study", :aggregate_failures do
    visit "/case-studies/the-japanese-case"

    expect(page).to have_css "h1"
    expect(page).to have_no_css "details.no-animate"
  end

  it "does not show the selector on partners", :aggregate_failures do
    visit "/partners"

    expect(page).to have_css "h1"
    expect(page).to have_no_css "details.no-animate"
  end

  it "still shows the selector on a localised page with a similar name" do
    visit "/ca/partnership-policy"

    expect(page).to have_css "details.no-animate"
  end
end
