class PdfGeneratorService
  MONTSERRAT_FONT_PATH = Rails.root.join(
    'app/assets/fonts/montserrat.medium.ttf'
  )

  def initialize(hospedes)
    @hospedes = hospedes

    @pdf = Prawn::Document.new
    @document_width = @pdf.bounds.width

    @pdf.font_families.update(
      'montserrat' => {
        normal: MONTSERRAT_FONT_PATH
      }
    )
  end

  def generate_pdf
    header
    @pdf.move_down 20

    mid_section
    @pdf.move_down 20

    result_section

    @pdf.render
  end

  def header
    @pdf.text "Relatório de Hóspedes",
              size: 20,
              style: :bold

    @pdf.move_down 20
  end

  def mid_section
    @pdf.text "Quantidade de hóspedes: #{@hospedes.count}"
    @pdf.move_down 15
  end

  def result_section
    dados = [
      ["Nome", "Email", "Telefone", "Cidade", "País"]
    ]

    @hospedes.each do |hospede|
      dados << [
        hospede.nome,
        hospede.email,
        hospede.telefone,
        hospede.cidade,
        hospede.pais
      ]
    end

    @pdf.table(
      dados,
      header: true,
      width: @document_width
    ) do |table|
      table.row(0).font_style = :bold
      table.row(0).background_color = "EDEFF5"
    end
  end
end