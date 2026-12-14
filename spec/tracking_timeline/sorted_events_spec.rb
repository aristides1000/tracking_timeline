# frozen_string_literal: true

require 'spec_helper'

RSpec.describe TrackingTimeline, '.sorted_events' do
  include_context 'with carrier scan events'

  it 'orders events chronologically and maps codes to Symbols' do
    expect(described_class.sorted_events(events: events).first[:code]).to eq(:label_created)
  end

  it 'detects whether a delivered milestone exists in the stream' do
    expect(described_class.delivered?(events: events)).to be(true)
  end
end
