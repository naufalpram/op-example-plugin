module ToolbarHelper
  # Renders a toolbar with a title and optional items list.
  # Usage: <%= toolbar(title: t(:label_kittens)) do %> ... <% end %>
  def toolbar(title:, &block)
    content_tag(:div, class: "toolbar-container") do
      content_tag(:div, class: "toolbar") do
        safe_join([
          content_tag(:h2, title, class: "toolbar-title"),
          content_tag(:ul, capture(&block), class: "toolbar-items")
        ])
      end
    end
  end
end