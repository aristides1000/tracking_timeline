# frozen_string_literal: true

RSpec.shared_context 'with carrier scan events' do
  let(:events) do
    [
      { code: 'DELIVERED', timestamp: '2026-12-12T16:00:00Z' },
      { code: 'CREATED', timestamp: '2026-12-10T09:00:00Z' }
    ]
  end
end
