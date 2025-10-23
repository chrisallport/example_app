class ConnectionFeed
  attr_accessor :source_service
  attr_accessor :destination_service
  attr_accessor :feed_type

  def initialize(feed_type)
    @source_service = StatusService.new(self)
    @destination_service = DestinationService.new(self)
    @feed_type = feed_type
  end
end
