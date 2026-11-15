class DefaultInvalidTrue < ActiveRecord::Migration[8.1]
  def change
    change_column :submissions, :invalid, :boolean, default: true, null: false
  end
end
