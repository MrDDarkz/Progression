class CreateSubmissions < ActiveRecord::Migration[8.1]
  def change
    create_table :submissions do |t|
      t.references :bar, null: false, foreign_key: true
      t.decimal :value, precision: 8, scale: 2

      t.timestamps
    end
  end
end
