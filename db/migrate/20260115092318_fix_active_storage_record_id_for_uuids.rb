class FixActiveStorageRecordIdForUuids < ActiveRecord::Migration[8.1]
  def up
    # Change column type to string to support both UUIDs and bigints
    # This will automatically cast existing integer IDs to strings
    change_column :active_storage_attachments, :record_id, :string
  end

  def down
    # Convert string record_ids back to bigint (will fail for UUIDs)
    change_column :active_storage_attachments, :record_id, :bigint
  end
end
