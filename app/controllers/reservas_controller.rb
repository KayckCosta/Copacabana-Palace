class ReservasController < ApplicationController
  before_action :set_reserva, only: %i[show edit update destroy]
  before_action :set_collections, only: %i[new edit create update]

  def index
    @reservas = Reserva.includes(:hotel, :hospede).order(:checkin)
  end

  def show
  end

  def new
    @reserva = Reserva.new
  end

  def create
    @reserva = Reserva.new(reserva_params)

    if @reserva.save
      redirect_to @reserva, notice: "Reserva criada com sucesso."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @reserva.update(reserva_params)
      redirect_to @reserva, notice: "Reserva atualizada com sucesso."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @reserva.destroy
    redirect_to reservas_url, notice: "Reserva removida."
  end

  private

  def set_reserva
    @reserva = Reserva.find(params[:id])
  end

  def set_collections
    @hotels = Hotel.order(:nome)
    @hospedes = Hospede.order(:nome)
  end

  def reserva_params
    params.require(:reserva).permit(:hotel_id, :hospede_id, :quarto_num, :checkin, :checkout, :regime, :numeropessoas, :status)
  end
end
