class CreateHotels < ActiveRecord::Migration[8.1]
  def change
    create_table :hotels do |t|
      t.string :nome
      t.string :endereco
      t.string :cidade
      t.string :telefone

      t.timestamps
    end
  end
end
