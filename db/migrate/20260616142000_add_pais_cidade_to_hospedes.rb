class AddPaisCidadeToHospedes < ActiveRecord::Migration[8.1]
  def change
    add_column :hospedes, :pais, :string
    add_column :hospedes, :cidade, :string
  end
end
