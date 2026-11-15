class BarUnit < ActiveRecord::Migration[8.1]
  def change
    add_column :bars, :unit, :string, default: nil
  end
end
