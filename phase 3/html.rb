require_relative "handler"

class Html < Handler

  def initialize
    @events = []
  end

  def handle(event)
    @events << event

    File.open("dashboard.html","w") do |f|

      f.puts "<html>"
      f.puts "<body>"
      f.puts "<h1>events</h1>"

      @events.each do |e|
        f.puts "<p>#{e.type} - #{e.text} - #{e.minutes}</p>"
      end

      f.puts "</body>"
      f.puts "</html>"
    end
  end
end