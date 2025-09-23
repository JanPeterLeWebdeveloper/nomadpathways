class NomadApprenticesController < ApplicationController
  before_action :authenticate_user!

  def index
    @apprentices = current_user.nomad_apprentices || NomadApprentice.all
  end

  def show
    @apprentice = NomadApprentice.find(params[:id])
  end

  def new
    @coach = NomadCoach.find(params[:nomad_coach_id])
    @apprentice = @coach.nomad_apprentices.build
  end

  def create
    coach = NomadCoach.find(params[:nomad_coach_id])
    @apprentice = coach.nomad_apprentices.build(user: current_user, progress: 0)
    if @apprentice.save
      redirect_to nomad_coach_path(coach), notice: "Du bist jetzt Auszubildender von #{coach.name}."
    else
      redirect_to nomad_coach_path(coach), alert: @apprentice.errors.full_messages.join(", ")
    end
  end
end
