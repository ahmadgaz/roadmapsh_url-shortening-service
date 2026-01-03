class CreateLinkMetrics < ActiveRecord::Migration[8.1]
  def change
    create_table :link_metrics do |t|
      t.belongs_to :link, null: false, index: { unique: true }, foreign_key: true
      t.bigint :access_count, null: false, default: 0
      t.timestamps null: false
    end
  end
end
