class HotelsController < ApplicationController
  include CsvExportable
  before_action :set_hotel, only: %i[show edit update destroy]

  def index
    @hotels = Hotel.order(:nome).page params[:page]

    respond_to do |format|
      format.html
      format.csv do
        send_data generate_csv(
          ["Nome", "Endereço", "Cidade", "Telefone", "Criado em"],
          @hotels.map do |hotel|
            [
              hotel.nome,
              hotel.endereco,
              hotel.cidade,
              hotel.telefone,
              hotel.created_at&.strftime('%Y-%m-%d %H:%M:%S')
            ]
          end
        ),
        filename: "hotels-#{Time.zone.now.strftime('%Y%m%d%H%M%S')}.csv",
        type: 'text/csv; charset=utf-8; header=present'
      end
      format.pdf do
        pdf = Prawn::Document.new
        pdf.text "Relatório de Hotéis", size: 20, style: :bold
        pdf.move_down 20

        dados = [["Nome", "Endereço", "Cidade", "Telefone"]]
        @hotels.each do |hotel|
          dados << [hotel.nome, hotel.endereco, hotel.cidade, hotel.telefone]
        end

        pdf.table(dados, header: true, width: pdf.bounds.width) do |table|
          table.row(0).font_style = :bold
          table.row(0).background_color = 'EDEFF5'
        end

        send_data pdf.render,
                  filename: "hotels-#{Time.zone.now.strftime('%Y%m%d%H%M%S')}.pdf",
                  type: 'application/pdf',
                  disposition: 'attachment'
      end
    end
  end

  def show
  end

  def new
    @hotel = Hotel.new
  end

  def create
    @hotel = Hotel.new(hotel_params)

    if @hotel.save
      redirect_to @hotel, notice: "Hotel criado com sucesso."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @hotel.update(hotel_params)
      redirect_to @hotel, notice: "Hotel atualizado com sucesso."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @hotel.destroy
    redirect_to hotels_url, notice: "Hotel removido."
  end

  private

  def set_hotel
    @hotel = Hotel.find(params[:id])
  end

  def hotel_params
    params.require(:hotel).permit(:nome, :endereco, :cidade, :telefone)
  end
end
