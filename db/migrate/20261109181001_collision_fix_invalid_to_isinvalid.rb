class CollisionFixInvalidToIsinvalid < ActiveRecord::Migration[8.1]
  def change
    rename_column :submissions, :invalid, :is_invalid
  end
end
