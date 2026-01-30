# Patch ActiveStorage to support both UUID and integer record_ids
# This addresses the issue where record_id column is string but Rails queries with integers

# Patch the ActiveStorage::Attachment model to handle mixed ID types
# Rails.application.config.to_prepare do
#   ActiveStorage::Attachment.class_eval do
#     # Override the default scope to always convert record_id to string for queries
#     scope :for_record, ->(record) { where(record_type: record.class.polymorphic_name, record_id: record.id.to_s) }

#     # Override the record association to handle string record_ids properly
#     # NOTE: This method override interferes with file storage, so commenting out
#     # def record
#     #   @record ||= record_type.constantize.find(record_id)
#     # end
#   end
# end

# Patch attachment creation to always store record_id as string
module ActiveStorageStringRecordId
  def build_attachment
    # Call original method first
    attachment = super
    # Then override record_id to ensure it's stored as string
    attachment.record_id = record.id.to_s
    attachment
  end
end

Rails.application.config.to_prepare do
  ActiveStorage::Attached::Changes::CreateOne.prepend ActiveStorageStringRecordId
  ActiveStorage::Attached::Changes::CreateMany.prepend ActiveStorageStringRecordId
end
