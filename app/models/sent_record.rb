class SentRecord
  attr_accessor :source_type
  attr_accessor :source_id
  attr_accessor :sent_time

  def initialize(source_type, source_id, sent_time)
    @source_type = source_type
    @source_id = source_id
    @sent_time = sent_time
  end

end
