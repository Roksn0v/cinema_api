class CreateCinemaSessions < ActiveRecord::Migration[7.2]
  def change
    create_table :cinema_sessions do |t|
      t.date :date
      t.string :time
      t.string :hall
      t.float :price
      t.references :movie, null: false, foreign_key: true

      t.timestamps
    end
  end
end
