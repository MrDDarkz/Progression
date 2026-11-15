class SubmissionStudentId < ActiveRecord::Migration[8.1]
  def change
    add_column :submissions, :student_id, :integer
  end
end
