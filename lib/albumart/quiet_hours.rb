# frozen_string_literal: true

require_relative "config"

module Albumart
  # What the panel shows at a wall-clock time: everything, a dim clock, or nothing.
  module QuietHours
    FRIDAY = 5

    def self.mode_at(time)
      hour = time.hour
      if weekend?(time) || hour < DAY_START_HOUR || hour >= NIGHT_START_HOUR
        :off
      elsif hour >= EVENING_START_HOUR
        :dim
      else
        :full
      end
    end

    # Friday evening through Sunday; Monday before DAY_START_HOUR is already off.
    def self.weekend?(time)
      time.saturday? || time.sunday? || (time.wday == FRIDAY && time.hour >= EVENING_START_HOUR)
    end
    private_class_method :weekend?
  end
end
