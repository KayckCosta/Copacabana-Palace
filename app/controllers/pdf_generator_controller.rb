class PdfGeneratorController < ApplicationController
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
end