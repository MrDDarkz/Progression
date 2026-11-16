class ThemeNoneToDefault < ActiveRecord::Migration[8.1]
  def change
    change_column :bars, :theme, :string, default: "Default"
  end
end
