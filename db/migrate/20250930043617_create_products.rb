class CreateProducts < ActiveRecord::Migration[8.0]
  def change
    create_table :products do |t|
      t.timestamps
      t.string :product_name
      t.string :weight
      t.integer :price
      
    end
  end
end
