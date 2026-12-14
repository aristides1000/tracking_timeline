# frozen_string_literal: true

require 'spec_helper'

RSpec.describe TrackingTimeline, '.transit_days' do
  it 'computes whole transit days between Date values' do
    days = described_class.transit_days(dispatched_date: '2026-12-10', delivered_date: '2026-12-13')

    expect(days).to eq(3)
  end
end
