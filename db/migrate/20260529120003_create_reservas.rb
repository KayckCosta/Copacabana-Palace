class CreateReservas < ActiveRecord::Migration[8.1]
  def change
    create_table :reservas do |t|
      t.references :hotel, null: false, foreign_key: true
      t.references :hospede, null: false, foreign_key: true
      t.integer :quarto_num, null: false
      t.date :checkin, null: false
      t.date :checkout, null: false
      t.string :regime
      t.integer :numeropessoas, null: false
      t.string :status, default: "confirmada"

      t.timestamps
    end
  end
end
