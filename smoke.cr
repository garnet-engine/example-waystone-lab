require "./diorama"

module Garnet::Examples::WaystoneLab
  # Orbits one way then back with the `:look` stick, then checks the orbit
  # returned and that the presented frame shows the jade crystal and the
  # traveler's purple robe.
  class Smoke
    include Plugin

    FRAMES = 36
    TAPE   = Input::Tape.build do |script|
      script.wait(8).stick(look_x: 1).wait(4).stick(look_x: -1).wait(4).stick(look_x: 0).wait
    end

    class Samples
      getter yaws = [] of Float32
    end

    def initialize(@directory : String? = nil)
    end

    def build(world : World) : Nil
      world.resource(Samples) { Samples.new }
      capture = world.add_plugin(App::Capture.new(frames: FRAMES, tape: TAPE, directory: @directory))
      world.schedule.add(:post_update, name: "waystone.smoke") do |w, _|
        yaws = w.resource(Samples).yaws
        w.query(Orbit, DioramaCamera) do |_, orbit, _|
          yaws << orbit.yaw
        end
      end
      capture.on_finish do |w|
        yaws = w.resource(Samples).yaws
        orbited = yaws.size >= 2 && yaws.max - yaws.min > 0.05_f32 && (yaws.last - yaws.first).abs < 0.001_f32
        crystal = traveler = false
        if image = w.resource?(App::Presenter).try(&.readback)
          image.pixels.each_slice(4, reuse: true) do |pixel|
            r, g, b = pixel
            crystal ||= r < 80 && g > 155 && b > 125
            traveler ||= r > 125 && g < 85 && b > 155
          end
        end
        STDERR.puts "GARNET_WAYSTONE_COMPLETE frames=#{capture.count} orbit=#{orbited} crystal=#{crystal} traveler=#{traveler}"
        raise "Waystone smoke failed" unless orbited && crystal && traveler
      end
    end
  end
end
