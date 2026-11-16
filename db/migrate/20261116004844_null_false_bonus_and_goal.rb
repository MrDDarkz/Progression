class NullFalseBonusAndGoal < ActiveRecord::Migration[8.1]
  def change
    change_column :bars, :bonus_progress, :decimal, precision: 8, scale: 2, default: 0, null: false
    change_column :bars, :goal, :decimal, precision: 8, scale: 2, default: 0, null: false
  end
end
