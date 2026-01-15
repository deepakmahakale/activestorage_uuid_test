json.extract! model_uuid, :id, :name, :file, :images, :created_at, :updated_at
json.url model_uuid_url(model_uuid, format: :json)
json.file url_for(model_uuid.file)
json.images do
  json.array!(model_uuid.images) do |image|
    json.id image.id
    json.url url_for(image)
  end
end
