class Router

  def initialize
    @list = []
  end

  def add(handler)
    @list << handler
  end

  def send_event(event)

    @list.each do |h|
      h.handle(event)
    end

  end

end