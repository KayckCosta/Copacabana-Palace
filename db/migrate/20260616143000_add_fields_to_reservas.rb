class AddFieldsToReservas < ActiveRecord::Migration[8.1]
  def change
    add_column :reservas, :quarto_num, :integer
    add_column :reservas, :regime, :string
    add_column :reservas, :numeropessoas, :integer
    add_column :reservas, :status, :string
  end
end
