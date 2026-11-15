class CollisionFixInvalidToIsinvalid < ActiveRecord::Migration[8.1]
  def change
    rename_column :submissions, :invalid, :verified
  end
end
