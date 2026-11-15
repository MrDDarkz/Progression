class DefaultBonusProgressAgain < ActiveRecord::Migration[8.1]
  def change
    change_column :bars, :bonus_progress, :integer, default: 0, null: false
  end
end
