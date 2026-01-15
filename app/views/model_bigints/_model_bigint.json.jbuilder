json.extract! model_bigint, :id, :name, :file, :images, :created_at, :updated_at
json.url model_bigint_url(model_bigint, format: :json)
json.file url_for(model_bigint.file)
json.images do
  json.array!(model_bigint.images) do |image|
    json.id image.id
    json.url url_for(image)
  end
end
