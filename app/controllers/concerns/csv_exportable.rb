module CsvExportable
  extend ActiveSupport::Concern

  private

  def generate_csv(columns, rows)
    csv_lines = [csv_row(columns)]
    rows.each { |fields| csv_lines << csv_row(fields) }

    bom = "\xEF\xBB\xBF"
    (bom + csv_lines.join("\r\n")).encode('UTF-8', invalid: :replace, undef: :replace, replace: '?')
  end

  def csv_row(fields)
    fields.map { |value| csv_escape(value.to_s) }.join(",")
  end

  def csv_escape(value)
    if value.include?(",") || value.include?("\n") || value.include?("\r") || value.include?("\"")
      "\"#{value.gsub('"', '""')}\""
    else
      value
    end
  end
end
