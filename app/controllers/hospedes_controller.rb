class HospedesController < ApplicationController
  before_action :set_hospede, only: %i[show edit update destroy]

  def index
    @hospedes = Hospede.order(:nome).page params[:page]
  end

  def show
  end

  def new
    @hospede = Hospede.new
  end

  def create
    @hospede = Hospede.new(hospede_params)

    if @hospede.save
      redirect_to @hospede, notice: "Hóspede criado com sucesso."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @hospede.update(hospede_params)
      redirect_to @hospede, notice: "Hóspede atualizado com sucesso."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @hospede.destroy
    redirect_to hospedes_url, notice: "Hóspede removido."
  end

  private

  def set_hospede
    @hospede = Hospede.find(params[:id])
  end

  def hospede_params
    params.require(:hospede).permit(:nome, :email, :telefone, :pais, :cidade)
  end
end

def generate_pdf
  hospedes = Hospede.order(:nome)

  pdf_content = PdfGeneratorService.new(hospedes).generate_pdf

  send_data(
    pdf_content,
    filename: "hospedes.pdf",
    type: "application/pdf",
    disposition: "attachment"
  )
end