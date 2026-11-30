# Desktop build of Waystone Lab (Metal: the diorama shader is Metal Shading
# Language). J/L or the right stick orbit; capture variables apply.
require "garnet-engine/desktop"
require "garnet-text-system"
require "./diorama"
require "./smoke"

alias Waystone = Garnet::Examples::WaystoneLab

smoke = ARGV.includes?("--smoke")
world = Garnet::World.new
world.add_plugins(
  Garnet::DefaultPlugins.new(
    project_dir: __DIR__,
    title: "Waystone Lab",
    width: 430,
    height: 932,
    clear_color: Waystone::BACKGROUND,
    capture_from_env: !smoke,
  )
)
world.add_plugin(Waystone::Diorama.new(Garnet::Text.system_family))
world.add_plugin(Waystone::Smoke.new(ENV["GARNET_CAPTURE_DIR"]?)) if smoke
world.run
