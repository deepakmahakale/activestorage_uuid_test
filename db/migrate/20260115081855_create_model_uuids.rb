class CreateModelUuids < ActiveRecord::Migration[8.1]
  def change
    create_table :model_uuids, id: :uuid, default: -> { "uuidv7()" } do |t|
      t.string :name

      t.timestamps
    end
  end
end
