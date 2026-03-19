class CreateRestaurants < ActiveRecord::Migration[8.1]
  def change
    create_table :restaurants do |t|
      t.string :name
      t.string :address
      t.string :city
      t.float :rating
      t.float :latitude
      t.float :longitude

      t.timestamps
    end
  end
end
