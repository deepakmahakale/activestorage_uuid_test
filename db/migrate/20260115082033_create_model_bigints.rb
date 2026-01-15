class CreateModelBigints < ActiveRecord::Migration[8.1]
  def change
    create_table :model_bigints, id: :bigint do |t|
      t.string :name

      t.timestamps
    end
  end
end
