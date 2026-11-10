class BarProgressToBonus < ActiveRecord::Migration[8.1]
  def change
    rename_column :bars, :progress, :bonus_progress
  end
end
