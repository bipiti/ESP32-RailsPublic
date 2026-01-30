class CreateSensorReadings < ActiveRecord::Migration[8.1]
  def change
    create_table :sensor_readings do |t|
      t.string :device_id, null: false
      t.float :temperaure
      t.float :humidity
      t.datetime :recorded_at, null: false

      t.timestamps
    end
    add_index :sensor_readings, :device_id
    add_index :sensor_readings, :recorded_at
  end
end
