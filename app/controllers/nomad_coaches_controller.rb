class NomadCoachesController < ApplicationController
  before_action :set_nomad_coach, only: %i[show edit update destroy]
  before_action :authenticate_user!, except: %i[index show]

  def index
    @nomad_coaches = NomadCoach.all.order(:name)
  end

  def show
    @apprentices = @nomad_coach.nomad_apprentices.includes(:user)
  end

  def new
    @nomad_coach = NomadCoach.new
  end

  def create
    @nomad_coach = NomadCoach.new(nomad_coach_params)
    if @nomad_coach.save
      redirect_to @nomad_coach, notice: "Coach erstellt."
    else
      render :new
    end
  end

  def edit; end

  def update
    if @nomad_coach.update(nomad_coach_params)
      redirect_to @nomad_coach, notice: "Coach aktualisiert."
    else
      render :edit
    end
  end

  def destroy
    @nomad_coach.destroy
    redirect_to nomad_coaches_path, notice: "Coach gelöscht."
  end

  private

  def set_nomad_coach
    @nomad_coach = NomadCoach.find(params[:id])
  end

  def nomad_coach_params
    params.require(:nomad_coach).permit(:name, :bio, :hourly_rate)
  end
end
