class HomeController < ApplicationController
  def index
    @model1 = ModelBigint.all
    @model2 = ModelUuid.all
  end

  def new
  end

  def create
  end

  def show
  end

  def delete
  end
end
