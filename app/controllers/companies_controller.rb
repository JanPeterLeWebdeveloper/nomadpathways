class CompaniesController < ApplicationController
  before_action :set_company, only: %i[show edit update destroy]
  before_action :authenticate_user!, except: %i[index show]

  def index
    @companies = Company.all.order(:name)
  end

  def show
    @jobs = @company.jobs
  end

  def new
    @company = Company.new
  end

  def create
    @company = Company.new(company_params)
    if @company.save
      redirect_to @company, notice: "Firma erstellt."
    else
      render :new
    end
  end

  def edit; end

  def update
    if @company.update(company_params)
      redirect_to @company, notice: "Firma aktualisiert."
    else
      render :edit
    end
  end

  def destroy
    @company.destroy
    redirect_to companies_path, notice: "Firma gelöscht."
  end

  private

  def set_company
    @company = Company.find(params[:id])
  end

  def company_params
    params.require(:company).permit(:name, :website, :description)
  end
end
