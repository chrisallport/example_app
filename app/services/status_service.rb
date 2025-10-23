class StatusService
  def initialize(connection_feed)
    @connection_feed = connection_feed
  end

  def process_record(source_record)
    @connection_feed.destination_service.push_termination_or_rehire(source_record,
                                                                    @connection_feed.feed_type == 'Termination') 
  end
end
