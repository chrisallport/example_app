class DestinationService
  def push_termination_or_rehire(record,
                                 is_termination)
    if is_termination
      push_url = "https://xyz.com/employee/#{record[:id]}/terminate"
      source_type = "employee - termination"
    else
      push_url = "https://xyz.com/employee/#{record[:id]}/rehire"
      source_type = "employee - rehire"
    end
    if push_data
      SentRecord.new(source_id: record[:id], source_type: source_type, sent_time: DateTime.now)
    else
      FailedRecord.new(source_id: record[:id], source_type: source_type, failed_time: DateTime.now)
    end
  end

  def push_data(url, record)
    # just a stubbed method to pretend we are pushing data somewhere
    true
  end

end
