class ModelUuidsController < ApplicationController
  before_action :set_model_uuid, only: %i[ show edit update destroy ]

  # GET /model_uuids or /model_uuids.json
  def index
    @model_uuids = ModelUuid.all
  end

  # GET /model_uuids/1 or /model_uuids/1.json
  def show
  end

  # GET /model_uuids/new
  def new
    @model_uuid = ModelUuid.new
  end

  # GET /model_uuids/1/edit
  def edit
  end

  # POST /model_uuids or /model_uuids.json
  def create
    @model_uuid = ModelUuid.new(model_uuid_params)

    respond_to do |format|
      if @model_uuid.save
        format.html { redirect_to @model_uuid, notice: "Model uuid was successfully created." }
        format.json { render :show, status: :created, location: @model_uuid }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @model_uuid.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /model_uuids/1 or /model_uuids/1.json
  def update
    respond_to do |format|
      if @model_uuid.update(model_uuid_params)
        format.html { redirect_to @model_uuid, notice: "Model uuid was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @model_uuid }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @model_uuid.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /model_uuids/1 or /model_uuids/1.json
  def destroy
    @model_uuid.destroy!

    respond_to do |format|
      format.html { redirect_to model_uuids_path, notice: "Model uuid was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_model_uuid
      @model_uuid = ModelUuid.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def model_uuid_params
      params.expect(model_uuid: [ :name, :file, images: [] ])
    end
end
