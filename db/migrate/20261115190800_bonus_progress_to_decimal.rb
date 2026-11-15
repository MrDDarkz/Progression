class BonusProgressToDecimal < ActiveRecord::Migration[8.1]
  def change
    change_column :bars, :bonus_progress, :decimal, precision: 8, scale: 2
  end
end
