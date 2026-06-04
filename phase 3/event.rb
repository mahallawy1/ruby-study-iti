class Event
  attr_reader :type, :text, :minutes

  def initialize(type, text, minutes)
    @type = type
    @text = text
    @minutes = minutes
  end
end