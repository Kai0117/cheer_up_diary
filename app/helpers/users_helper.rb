module UsersHelper


  def gravatar_for(user, options = { size: 80 })
  size    = options[:size]
  icon_no = (user.id % 8) + 1
  image_tag(
    image_path("meigen/meigen#{icon_no}.png"),
    alt: user.name,
    size: "#{size}x#{size}",
    class: "gravatar"
  )
end
end

