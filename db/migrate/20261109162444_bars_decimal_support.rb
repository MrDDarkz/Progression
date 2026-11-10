class BarsDecimalSupport < ActiveRecord::Migration[8.1]
  def change
    change_column :bars, :progress, :decimal, precision: 8, scale: 2
    change_column :bars, :goal, :decimal, precision: 8, scale: 2
  end
end
