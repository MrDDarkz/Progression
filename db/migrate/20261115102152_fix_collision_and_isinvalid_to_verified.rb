class FixCollisionAndIsinvalidToVerified < ActiveRecord::Migration[8.1]
  def change
    remove_column :submissions, :invalid, :boolean
    change_column :submissions, :verified, :boolean, default: false, null: false
  end
end
