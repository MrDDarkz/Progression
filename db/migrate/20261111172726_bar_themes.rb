class BarThemes < ActiveRecord::Migration[8.1]
  def change
    add_column :bars, :theme, :string, default: "none"
  end
end
