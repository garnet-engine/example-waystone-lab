require "garnet-engine"
require "garnet-ecs/gameplay"
require "garnet-ui/plugin"

module Garnet::Examples::WaystoneLab
  include Garnet::Prelude
  alias G = Garnet::Graphics
  alias S = Garnet::Scene::Components

  CLEAR      = Color.new(0.009, 0.028, 0.038, 1)
  SLATE      = Color.new(0.072, 0.24, 0.20, 1)
  MOSS       = Color.new(0.12, 0.32, 0.16, 1)
  STONE      = Color.new(0.28, 0.32, 0.28, 1)
  PATH       = Color.new(0.35, 0.31, 0.20, 1)
  GOLD       = Color.new(0.93, 0.48, 0.11, 1)
  JADE       = Color.new(0.085, 0.93, 0.74, 1)
  # Magenta tells the diorama shader to paint the pixel-art traveler.
  SPRITE     = Color.new(1, 0, 1, 1)
  # UI colours are the original UIKit (sRGB) values.
  BACKGROUND = Color.srgb(0.058, 0.11, 0.15)
  TITLE      = Color.srgb(0.89, 0.96, 0.92)
  HINT       = Color.srgb(0.62, 0.78, 0.76)
  # Radians of orbit per logical unit dragged, and per second of `:look`.
  DRAG_ORBIT = 0.009_f32
  LOOK_ORBIT = 2.4_f32
  # Upper bound on the 3D view's longer side, in pixels.
  MAX_PIXELS = 900

  BOX = G::Mesh3D.new(G::Stream(Float32).new([
    -0.5_f32, -0.5_f32, -0.5_f32, 0.5_f32, -0.5_f32, -0.5_f32,
    0.5_f32, 0.5_f32, -0.5_f32, -0.5_f32, 0.5_f32, -0.5_f32,
    -0.5_f32, -0.5_f32, 0.5_f32, 0.5_f32, -0.5_f32, 0.5_f32,
    0.5_f32, 0.5_f32, 0.5_f32, -0.5_f32, 0.5_f32, 0.5_f32,
  ]), G::Stream(UInt32).new([
    0_u32, 2_u32, 1_u32, 0_u32, 3_u32, 2_u32, 4_u32, 5_u32, 6_u32, 4_u32, 6_u32, 7_u32,
    0_u32, 1_u32, 5_u32, 0_u32, 5_u32, 4_u32, 3_u32, 7_u32, 6_u32, 3_u32, 6_u32, 2_u32,
    0_u32, 4_u32, 7_u32, 0_u32, 7_u32, 3_u32, 1_u32, 2_u32, 6_u32, 1_u32, 6_u32, 5_u32,
  ]))

  CRYSTAL = G::Mesh3D.new(G::Stream(Float32).new([
    0_f32, 0.72_f32, 0_f32, -0.5_f32, 0_f32, -0.5_f32, 0.5_f32, 0_f32, -0.5_f32,
    0.5_f32, 0_f32, 0.5_f32, -0.5_f32, 0_f32, 0.5_f32, 0_f32, -0.5_f32, 0_f32,
  ]), G::Stream(UInt32).new([
    0_u32, 1_u32, 2_u32, 0_u32, 2_u32, 3_u32, 0_u32, 3_u32, 4_u32, 0_u32, 4_u32, 1_u32,
    5_u32, 2_u32, 1_u32, 5_u32, 3_u32, 2_u32, 5_u32, 4_u32, 3_u32, 5_u32, 1_u32, 4_u32,
  ]))

  BILLBOARD = G::Mesh3D.new(G::Stream(Float32).new([
    -0.5_f32, -0.5_f32, 0_f32, 0.5_f32, -0.5_f32, 0_f32,
    0.5_f32, 0.5_f32, 0_f32, -0.5_f32, 0.5_f32, 0_f32,
  ]), G::Stream(UInt32).new([0_u32, 1_u32, 2_u32, 0_u32, 2_u32, 3_u32]))

  # Terrain, crystal and traveler shading (Metal).
  SHADER = G::Fragment3D.new(metal: {{ read_file("#{__DIR__}/diorama.metal") }})

  # Spins an entity about its local Y axis.
  struct Spin < Component
    getter radians_per_second : Float32

    def initialize(@radians_per_second)
    end
  end

  # Where the camera orbits: yaw about the diorama's vertical axis.
  struct Orbit < Component
    getter yaw : Float32

    def initialize(@yaw = 0.48_f32)
    end
  end

  struct DioramaRoot < Component
  end

  struct DioramaCamera < Component
  end

  struct DioramaStage < Component
  end

  struct DioramaView < Component
  end

  class OrbitDrag
    getter active = {} of UInt64 => Float32
  end

  class StageTarget
    property size : Tuple(Int32, Int32)? = nil
  end

  # Stone ruins, a hovering crystal and a pixel-art traveler, orbited by
  # dragging (or the `:look` action) and shown in the HUD's stage panel.
  class Diorama
    include Plugin

    def initialize(@title : Garnet::Text::FontFamily, @hint : Garnet::Text::FontFamily = title)
    end

    def build(world : World) : Nil
      world.resource(OrbitDrag) { OrbitDrag.new }
      world.resource(StageTarget) { StageTarget.new }

      # A 3D root: 2D cameras skip it; the stage shows it through View3D.
      root = world.spawn(Name.new("diorama"), DioramaRoot.new, S::Scene3DRoot.new)
      props(world, root)
      crystal = world.spawn(Name.new("crystal"), Spin.new(0.85),
        S::Transform3D.new(position: Vec3.new(0, 1.06, -1.9), scale: Vec3.new(0.66, 1.06, 0.66)),
        S::MeshDrawable3D.new(CRYSTAL, material(JADE)), parent: root)
      # Hover: y = 1.18 ± 0.12, a sine with a period of π seconds.
      crystal.tween(S::Transform3D, to: {position: Vec3.new(0, 1.30, -1.9)}, over: (::Math::PI / 2).seconds,
        ease: :in_out_sine, repeat: Garnet::Tween::FOREVER, yoyo: true)
      world.spawn(Name.new("traveler"), S::Billboard3D.new(upright: true),
        S::Transform3D.new(position: Vec3.new(-0.55, 0.74, 0.65), scale: Vec3.new(1.08, 1.4, 1)),
        S::MeshDrawable3D.new(BILLBOARD, material(SPRITE)), parent: root)
      world.spawn(Name.new("camera"), DioramaCamera.new, Orbit.new,
        S::Camera3D.perspective(0.8, 0.1, 80), S::Transform3D.new, parent: root)
      hud_root = build_hud
      world.add_plugin(UI::Plugin.new(hud_root))
      world.adopt(hud_root)

      world.schedule.add(:update, name: "waystone.orbit") { |w, seconds| orbit(w, seconds) }
      world.schedule.add(:update, 10, name: "waystone.spin") do |w, seconds|
        w.query(Mut(S::Transform3D), Spin) do |_, transform, spin|
          turn = Quaternion.axis_angle(Vec3.new(0, 1, 0), spin.radians_per_second * seconds)
          transform.rotation = turn * transform.rotation
        end
      end
      world.schedule.add(:post_update, Scene::TRANSFORM_ORDER - 50, name: "waystone.view") { |w, _| frame_view(w) }
    end

    # Horizontal drags that begin on the stage, plus `:look`, turn the camera.
    private def orbit(world : World, seconds : Float32) : Nil
      drag = world.resource(OrbitDrag).active
      delta = world.resource(Actions).vec2(:look).x * LOOK_ORBIT * seconds
      world.events(Input::TouchEvent) do |touch|
        case touch.phase
        in .begin?          then drag[touch.id] = touch.x
        in .move?, .end?
          if previous = drag[touch.id]?
            delta += (touch.x - previous) * DRAG_ORBIT
            drag[touch.id] = touch.x
          end
          drag.delete(touch.id) if touch.phase.end?
        in .cancel?         then drag.delete(touch.id)
        end
      end
      return if delta == 0
      world.query(Mut(Orbit), DioramaCamera) do |_, orbit_comp, _|
        orbit_comp.yaw = (orbit_comp.yaw + delta) % (2_f32 * ::Math::PI.to_f32)
      end
    end

    # Sizes the 3D view to the stage and aims the camera from its orbit.
    private def frame_view(world : World) : Nil
      frame = world.plugin?(UI::Plugin).try(&.frame) || return
      stage = first_entity(world, DioramaStage) || return
      view = first_entity(world, DioramaView) || return
      root = first_entity(world, DioramaRoot) || return
      camera = first_entity(world, DioramaCamera) || return

      box = frame.box(stage)
      return unless box.width > 4 && box.height > 4
      scale = {world.resource(Screen).scale, MAX_PIXELS / {box.width, box.height}.max}.min
      width, height = {(box.width * scale).round.to_i, 1}.max, {(box.height * scale).round.to_i, 1}.max
      target = world.resource(StageTarget)
      if target.size != {width, height}
        target.size = {width, height}
        view << S::View3D.new(root, camera, G::RenderTarget.new(width, height), CLEAR)
        view << S::Affine.new(Mat4.identity.scale(box.width / width, box.height / height))
      end
      aspect = width.to_f32 / height
      camera << S::Camera3D.perspective(2_f32 * ::Math.atan(0.39_f32 / {aspect, 1_f32}.min), 0.1, 80)
      yaw = camera[Orbit].yaw
      eye = Mat4.identity.translate(0_f32, 0_f32, -14.5_f32).rotate_x(0.58_f32).rotate_y(-yaw).translate(0_f32, -0.45_f32, 0_f32)
      camera << S::Transform3D.new(eye.inverse_affine_3d?.not_nil!)
    end

    private def first_entity(world : World, marker : T.class) : Entity? forall T
      found : Entity? = nil
      world.query(marker) do |entity, _|
        found = entity
        break
      end
      found
    end

    private def props(world : World, root : Entity) : Nil
      box(world, root, 0, -0.73, 0, 6.7, 0.4, 5.2, SLATE)
      box(world, root, 0, -0.44, 0, 7.5, 0.46, 5.9, SLATE)
      box(world, root, 0, -0.11, 0, 7.7, 0.22, 6.1, MOSS)
      8.times do |step|
        box(world, root, 0, 0.035, 2.62 - step * 0.63, 1.4, 0.07, 0.56, PATH.lerp(STONE, step.even? ? 0.35_f32 : 0.1_f32))
      end
      # Two weathered columns and the bridge they support.
      [-1.15, 1.15].each do |x|
        box(world, root, x, 0.12, -0.2, 0.82, 0.24, 0.83, SLATE)
        4.times do |course|
          box(world, root, x, 0.36 + course * 0.39, -0.2, 0.54, 0.36, 0.64, STONE.lerp(SLATE, course.even? ? 0.15_f32 : 0.4_f32))
        end
        box(world, root, x, 1.83, -0.2, 0.8, 0.21, 0.84, STONE)
      end
      box(world, root, 0, 2.04, -0.2, 2.95, 0.25, 0.68, STONE)
      box(world, root, 0, 2.26, -0.2, 0.55, 0.29, 0.79, SLATE)
      box(world, root, 0, 2.27, 0.21, 0.18, 0.18, 0.05, GOLD, roll: 0.79_f32)
      box(world, root, 0, 0.1, -1.9, 1.3, 0.2, 1.1, STONE)
      box(world, root, 0, 0.24, -1.9, 0.86, 0.15, 0.76, SLATE)
      [[-2.8, -2.0], [2.65, -1.7], [-2.9, 1.45], [2.85, 1.22], [1.9, 2.27]].each_with_index do |(x, z), index|
        box(world, root, x, 0.15, z, 0.76, 0.3, 0.66, SLATE, angle: index.to_f32 * 0.68_f32)
        box(world, root, x - 0.17, 0.37, z, 0.58, 0.23, 0.48, MOSS, angle: index.to_f32 * 0.91_f32)
      end
      [-1.42, 1.42].each do |x|
        box(world, root, x, 0.37, 2.16, 0.15, 0.74, 0.15, SLATE)
        box(world, root, x, 0.76, 2.16, 0.27, 0.27, 0.27, GOLD)
        box(world, root, x, 0.92, 2.16, 0.32, 0.09, 0.32, STONE)
      end
    end

    private def box(world : World, root : Entity, x, y, z, width, height, depth, color : Color, *, angle = 0_f32, roll = 0_f32) : Nil
      transform = Mat4.identity.translate(x.to_f32, y.to_f32, z.to_f32)
        .rotate_y(angle).rotate_z(roll).scale(width.to_f32, height.to_f32, depth.to_f32)
      world.spawn(S::Transform3D.new(transform), S::MeshDrawable3D.new(BOX, material(color)), parent: root)
    end

    private def material(color : Color) : G::Material3D
      G::Material3D.new(tint: color, program: SHADER)
    end

    # Title, the stage holding the 3D view, and a hint.
    private def build_hud : Entity
      root = UI::Widgets.panel(UI::Style.new(layout: Layout::Style.new(padding: 18_f32, gap: 12_f32)))
      root << label("Waystone Lab", @title, 34, TITLE)
      stage = UI::Widgets.panel(UI::Style.new(layout: Layout::Style.new(grow: 1_f32, basis: Layout::Length.points(0_f32)), clip: true))
      stage << DioramaStage.new
      stage << UI::Semantics.new(:image, "Stone ruins, a floating crystal, and a pixel art traveler")
      view = UI::Widgets.panel(UI::Style.new(layout: Layout::Style.new(absolute: true)))
      view << DioramaView.new
      stage << view
      root << stage
      hint = label("Drag to orbit", @hint, 15, HINT)
      row = UI::Widgets.panel(UI::Style.new(layout: Layout::Style.new(direction: :row)))
      row << UI::Widgets.panel(UI::Style.new(layout: Layout::Style.new(grow: 1_f32)))
      row << hint
      row << UI::Widgets.panel(UI::Style.new(layout: Layout::Style.new(grow: 1_f32)))
      root << row
      root
    end

    private def label(text : String, family : Garnet::Text::FontFamily, size : Number, color : Color) : Entity
      node = UI::Widgets.label(UI::Label.new(text, family, size.to_f32))
      node << UI::Foreground.new(color)
      node
    end
  end
end
