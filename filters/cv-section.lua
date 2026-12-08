-- For pages built from a single CV section file: drop the section's own
-- "###" heading (the page title replaces it) and turn "####" subsection
-- headings into "##".
function Header(el)
  if el.level == 3 then
    return {}
  elseif el.level >= 4 then
    el.level = el.level - 2
    return el
  end
end
