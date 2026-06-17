class HospedesController < ApplicationController
  include CsvExportable
  before_action :set_hospede, only: %i[show edit update destroy]

  def index
    @hospedes = Hospede.order(:nome).page params[:page]

    respond_to do |format|
      format.html
      format.csv do
        send_data generate_csv(
          ["Nome", "Email", "Telefone", "País", "Cidade", "Criado em"],
          @hospedes.map do |hospede|
            [
              hospede.nome,
              hospede.email,
              hospede.telefone,
              hospede.pais,
              hospede.cidade,
              hospede.created_at&.strftime('%Y-%m-%d %H:%M:%S')
            ]
          end
        ),
        filename: "hospedes-#{Time.zone.now.strftime('%Y%m%d%H%M%S')}.csv",
        type: 'text/csv; charset=utf-8; header=present'
      end
      format.pdf do
        pdf_content = PdfGeneratorService.new(@hospedes).generate_pdf

        send_data(
          pdf_content,
          filename: "hospedes-#{Time.zone.now.strftime('%Y%m%d%H%M%S')}.pdf",
          type: 'application/pdf',
          disposition: 'attachment'
        )
      end
    end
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

  

  # collection-level exports handled in index (CSV already present, PDF added)
  private

  def set_hospede
    @hospede = Hospede.find(params[:id])
  end

  def hospede_params
    params.require(:hospede).permit(:nome, :email, :telefone, :pais, :cidade)
  end
end