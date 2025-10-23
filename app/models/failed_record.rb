class FailedRecord
  attr_accessor :source_type
  attr_accessor :source_id
  attr_accessor :failed_time

  def initialize(source_type, source_id, sent_time)
    @source_type = source_type
    @source_id = source_id
    @failed_time = failed_time
  end

end
