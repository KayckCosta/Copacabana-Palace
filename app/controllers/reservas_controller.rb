class ReservasController < ApplicationController
  include CsvExportable

  before_action :set_reserva, only: %i[show edit update destroy]
  before_action :set_collections, only: %i[new edit create update]

  def index
    @reservas = Reserva.includes(:hotel, :hospede).order(:checkin)

    respond_to do |format|
      format.html
      format.csv do
        send_data generate_csv(
          ["Hóspede", "Hotel", "Check-in", "Check-out", "Pessoas", "Status", "Criado em"],
          @reservas.map do |reserva|
            [
              reserva.hospede&.nome,
              reserva.hotel&.nome,
              reserva.checkin,
              reserva.checkout,
              reserva.numeropessoas,
              reserva.status,
              reserva.created_at&.strftime('%Y-%m-%d %H:%M:%S')
            ]
          end
        ),
        filename: "reservas-#{Time.zone.now.strftime('%Y%m%d%H%M%S')}.csv",
        type: 'text/csv; charset=utf-8; header=present'
      end
    end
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
