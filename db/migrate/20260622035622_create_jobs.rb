class CreateJobs < ActiveRecord::Migration[8.1]
  def change
    create_table :jobs do |t|
      t.string :title
      t.string :company
      t.string :location
      t.string :category
      t.string :employment_type
      t.boolean :remote
      t.integer :salary_min
      t.integer :salary_max
      t.text :description

      t.timestamps
    end
  end
end
