-- Banner images of the brand, for HTML pages other than presentations
if quarto.doc.is_format("html:js") and not quarto.doc.is_format("revealjs") then
  quarto.doc.add_html_dependency({
    name = "tealium-banner",
    version = "1.0.0",
    stylesheets = { "assets/banner.css" },
    resources = {
      { name = "digits.svg", path = "assets/digits.svg" },
      { name = "digits-dark.svg", path = "assets/digits-dark.svg" }
    }
  })
end

-- Date and time of rendering
return {
  ['current_year'] = function()
    return os.date("%Y")
  end,
  ['current_date'] = function()
    return os.date("%d-%b-%Y")
  end,
  ['current_time'] = function()
    return os.date("%H:%M:%S")
  end
}
