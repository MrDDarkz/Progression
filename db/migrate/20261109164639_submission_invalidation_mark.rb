class SubmissionInvalidationMark < ActiveRecord::Migration[8.1]
  def change
    add_column :submissions, :invalid, :boolean, default: false, null: false
  end
end
