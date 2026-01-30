module Api
  class DataController < ApplicationController
    # skip_forgery_protection # Allow requests without CSRF token
    include ActionController::RequestForgeryProtection
    protect_from_forgery with: :exception
    skip_forgery_protection
      # POST /api/data
      def create
        # Parse JSON parameters
        device_id = params[:device_id]
        temperature = params[:temperature]
        humidity = params[:humidity]

        # Validate required fields
        if device_id.blank?
          return render json: {
            status: "error",
            message: "device_id is required"
          }, status: :bad_request
        end

        # Create sensor reading record
        sensor_reading = SensorReading.new(
          device_id: device_id,
          temperature: temperature,
          humidity: humidity,
          recorded_at: Time.current
        )
        if sensor_reading.save
          Rails.logger.info("✓ Sensor data saved - Device: #{device_id}, Temp: #{temperature}°C, Humidity: #{humidity}%")

          render json: {
            status: "success",
            message: "Data received and saved",
            data: {
            id: sensor_reading.id,
            device_id: sensor_reading.device_id,
            recorded_at: sensor_reading.recorded_at.iso8601
          }
        }, status: :created
        else
          Rails.logger.error("✗ Failed to save sensor data: #{sensor_reading.errors.full_messages}")

          render json: {
            status: "error",
            message: "Failed to save data",
            errors: sensor_reading.errors.full_messages
          }, status: :unprocessable_entity
        end
      end

      # GET /api/data - Optional: retrieve latest readings
      def index
        readings = SensorReading.order(recorded_at: :desc).limit(100)
        render json: readings
      end

      # GET /api/data/:device_id - Optional: get readings for specific device
      def show
        readings = SensorReading.where(device_id: params[:id])
          .order(recorded_at: :desc)
          .limit(50)
        render json: readings
      end
  end
end
