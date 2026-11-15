class DefaultBonusProgressNilTo0 < ActiveRecord::Migration[8.1]
  def change
    change_column_null :bars, :bonus_progress, false, 0
  end
end
