class CreateHospedes < ActiveRecord::Migration[8.1]
  def change
    create_table :hospedes do |t|
      t.string :nome, null: false
      t.string :email, null: false
      t.string :telefone
      t.string :pais
      t.string :cidade

      t.timestamps
    end
  end
end
