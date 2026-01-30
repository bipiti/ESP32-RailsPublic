class AddTemperatureToSensorReadings < ActiveRecord::Migration[8.1]
  def change
    add_column :sensor_readings, :temperature, :float
  end
end
