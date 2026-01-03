class CreateLinks < ActiveRecord::Migration[8.1]
  def change
    create_table :links do |t|
      t.string :url,        null: false, limit: 2048
      t.string :short_code, null: false, limit: 10, index: { unique: true }
      t.timestamps null: false
    end
  end
end
