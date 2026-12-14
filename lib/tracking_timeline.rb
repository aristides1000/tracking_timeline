# frozen_string_literal: true

require 'date'
require 'time'

# Sorts tracking checkpoints, computes transit days, and queries milestone events.
module TrackingTimeline
  STATUS_SYMBOLS = {
    'CREATED' => :label_created,
    'IN_TRANSIT' => :in_transit,
    'DELIVERED' => :delivered
  }.freeze

  def self.sorted_events(events:)
    events.sort_by { |ev| Time.iso8601(ev.fetch(:timestamp).to_s) }.map do |ev|
      { code: STATUS_SYMBOLS.fetch(ev.fetch(:code).to_s.upcase, :unknown), timestamp: ev.fetch(:timestamp).to_s }
    end
  end

  def self.transit_days(dispatched_date:, delivered_date:)
    (Date.iso8601(delivered_date.to_s) - Date.iso8601(dispatched_date.to_s)).to_i
  end

  def self.delivered?(events:)
    sorted_events(events: events).any? { |ev| ev[:code] == :delivered }
  end
end
