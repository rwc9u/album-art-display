# frozen_string_literal: true

require_relative "test_helper"
require "albumart/quiet_hours"

class QuietHoursTest < Minitest::Test
  # 2026-11-10 is a Tuesday; 2026-11-13 is a Friday.
  def mode_at(hour, minute, day: 10)
    Albumart::QuietHours.mode_at(Time.new(2026, 11, day, hour, minute, 0, "-07:00"))
  end

  def test_full_rotation_from_eight_until_six
    assert_equal :full, mode_at(8, 0)
    assert_equal :full, mode_at(12, 30)
    assert_equal :full, mode_at(17, 59)
  end

  def test_dimmed_clock_from_six_until_eleven
    assert_equal :dim, mode_at(18, 0)
    assert_equal :dim, mode_at(22, 59)
  end

  def test_off_from_eleven_until_eight
    assert_equal :off, mode_at(23, 0)
    assert_equal :off, mode_at(0, 30)
    assert_equal :off, mode_at(7, 59)
  end

  def test_friday_daytime_runs_as_usual
    assert_equal :full, mode_at(12, 0, day: 13)
    assert_equal :full, mode_at(17, 59, day: 13)
  end

  def test_dark_from_friday_evening
    assert_equal :off, mode_at(18, 0, day: 13)
    assert_equal :off, mode_at(20, 0, day: 13)
  end

  def test_dark_all_weekend
    assert_equal :off, mode_at(12, 0, day: 14)
    assert_equal :off, mode_at(19, 0, day: 14)
    assert_equal :off, mode_at(12, 0, day: 15)
    assert_equal :off, mode_at(19, 0, day: 15)
  end

  def test_back_on_monday_morning
    assert_equal :off, mode_at(7, 59, day: 16)
    assert_equal :full, mode_at(8, 0, day: 16)
    assert_equal :dim, mode_at(18, 0, day: 16)
  end
end
