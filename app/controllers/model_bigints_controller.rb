class ModelBigintsController < ApplicationController
  before_action :set_model_bigint, only: %i[ show edit update destroy ]

  # GET /model_bigints or /model_bigints.json
  def index
    @model_bigints = ModelBigint.all
  end

  # GET /model_bigints/1 or /model_bigints/1.json
  def show
  end

  # GET /model_bigints/new
  def new
    @model_bigint = ModelBigint.new
  end

  # GET /model_bigints/1/edit
  def edit
  end

  # POST /model_bigints or /model_bigints.json
  def create
    @model_bigint = ModelBigint.new(model_bigint_params)

    respond_to do |format|
      if @model_bigint.save
        format.html { redirect_to @model_bigint, notice: "Model bigint was successfully created." }
        format.json { render :show, status: :created, location: @model_bigint }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @model_bigint.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /model_bigints/1 or /model_bigints/1.json
  def update
    handle_attachment_removals

    respond_to do |format|
      if @model_bigint.update(model_bigint_params)
        format.html { redirect_to @model_bigint, notice: "Model bigint was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @model_bigint }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @model_bigint.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /model_bigints/1 or /model_bigints/1.json
  def destroy
    @model_bigint.destroy!

    respond_to do |format|
      format.html { redirect_to model_bigints_path, notice: "Model bigint was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_model_bigint
      @model_bigint = ModelBigint.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def model_bigint_params
      allowed_params = params.expect(model_bigint: [ :name, :file, images: [] ])

      # Remove file and images params if they're empty to preserve existing attachments
      if allowed_params[:file].present?
        allowed_params.delete(:file) if allowed_params[:file].is_a?(ActionDispatch::Http::UploadedFile) && allowed_params[:file].size == 0
        allowed_params.delete(:file) if allowed_params[:file].blank?
      end

      if allowed_params[:images].present?
        # Filter out empty images
        allowed_params[:images] = allowed_params[:images].reject { |img| img.blank? || (img.respond_to?(:size) && img.size == 0) }
        allowed_params.delete(:images) if allowed_params[:images].empty?
      end

      allowed_params
    end

    def handle_attachment_removals
      return unless params[:model_bigint].present?

      # Handle file removal
      if params[:model_bigint][:remove_file] == '1' && @model_bigint.file.attached?
        @model_bigint.file.purge
      end

      # Handle individual image removals
      if @model_bigint.images.attached?
        @model_bigint.images.each_with_index do |image, index|
          if params[:model_bigint]["remove_images_#{index}"] == '1'
            image.purge
          end
        end
      end
    end
end
