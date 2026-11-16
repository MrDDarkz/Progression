module BarsHelper
  def apply_theme(theme)
    {
      "default" => "bg-gray-300",
      "red" => "bg-red-500",
      "green" => "bg-green-500",
      "blue" => "bg-blue-500",
      "orange" => "bg-orange-500",
    }.fetch(theme, "bg-gray-300")
  end
end
