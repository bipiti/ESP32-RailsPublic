class SensorReading < ApplicationRecord
  validates :device_id, presence: true
  validates :temperature, numericality: { allow_nil: true }
  validates :humidity, numericality: { allow_nil: true }
  validates :recorded_at, presence: true
end
