class FixCollisionAndIsinvalidToVerified < ActiveRecord::Migration[8.1]
  def change
    remove_column :submissions, :invalid, :boolean
    rename_column :submissions, :verified, :verified
    change_column :submissions, :verified, :boolean, default: false, null: false
  end
end
