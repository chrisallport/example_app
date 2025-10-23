class DestinationService
  def initialize(connection_feed)
    @connection_feed = connection_feed
  end

  def push_termination_or_rehire(record,
                                 is_termination)
    if is_termination
      push_url = "https://xyz.com/employee/#{record[:id]}/terminate"
      source_type = "employee - termination"
    else
      push_url = "https://xyz.com/employee/#{record[:id]}/rehire"
      source_type = "employee - rehire"
    end
    if push_data(push_url, record)
      SentRecord.new(source_type, record[:id], DateTime.now)
    else
      FailedRecord.new(source_type, record[:id], DateTime.now)
    end
  end

  def push_data(url, record)
    # just a stubbed method to pretend we are pushing data somewhere
    true
  end

end
