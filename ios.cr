# iPhone entry point. Link engine/native/ios/host.m and text-system/native/system_font.c.
# `--smoke` orbits through App::Capture and checks the rendered scene.
require "garnet-engine/ios"
require "garnet-text-system"
require "./diorama"
require "./smoke"

alias Waystone = Garnet::Examples::WaystoneLab

world = Garnet::World.new
world.add_plugins(
  Garnet::DefaultPlugins.new(
    project_dir: __DIR__,
    clear_color: Waystone::BACKGROUND,
  )
)
world.add_plugin(Waystone::Diorama.new(Garnet::Text::SystemFont.family))
world.add_plugin(Waystone::Smoke.new) if ARGV.includes?("--smoke")
world.run
