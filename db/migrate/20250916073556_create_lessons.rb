class CreateLessons < ActiveRecord::Migration[8.0]
  def change
    create_table :lessons do |t|
      t.integer :grade
      t.string :operation
      t.string :description

      t.timestamps
    end
  end
end
