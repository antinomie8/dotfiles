#import "@preview/cetz:0.5.2"
#import cetz.draw: *
#import cetz.angle: *
#import cetz.decorations: *

#import "/utils/internal.typ": argparse
#import "/utils/complex.typ": *

#let label(point, content, ..args, dir: none) = {
	let args = argparse((content: ("anchor", "angle", "name", "padding")), args)

	if args.content.at("anchor", default: auto) == auto {
		args.content.anchor = 180deg + calc.atan2(..point)
	}
	if dir != none {
		let angle = if type(dir) == int or type(dir) == float {
			calc.atan(dir * calc.pi / 180)
		} else {
			calc.atan2(..dir)
		}
		args.content.anchor = 180deg + angle
	}

	cetz.draw.content(point, text(..args.default, content), ..args.content)
}

#let dot(..args) = {
	let points = args.pos()
	let args = argparse(
		(label: ("padding", "fill", "anchor", "dir"), dot: ("label",)),
		args,
	)

	args.default.insert("fill", args.label.at("fill", default: black))

	let draw-label = args.dot.at("label", default: none)
	for point in points {
		cetz.draw.circle(point, radius: 0.15em, ..args.default)
		if draw-label != none {
			label(point, args.dot.label, ..args.label)
		}
	}
}

#let blob(name: none, ..args) = {
	// @typstyle off
	cetz.draw.hobby(
		(-4, 3), (-5, 1), (-4.7, 0), (-4.1, -2), (-4, -3),
		(-1, -3.3), (1, -3.2), (4, -3), (4.3, -1),
		(4.1, 0.5), (4, 3), (2, 3.3), (0, 3.1), (-3, 2.9),
		close: true,
		fill: rgb("#e5e5ff"),
		stroke: black,
		..args,
	)
	if name != none {
		label((4, 3), name, dir: 5, padding: 0.7em)
	}
}

#let O = (0, 0)

#let right-angle = cetz.angle.right-angle.with(label: none, radius: 1cm / 3)

#let dir(angle) = (
	calc.cos(angle * calc.pi / 180),
	calc.sin(angle * calc.pi / 180),
)

#let unitcircle = cetz.draw.circle.with((0, 0), radius: 1)

#let circle(..args, rotate: 0deg) = {
	cetz.draw.rotate(rotate)
	cetz.draw.circle(..args)
	cetz.draw.rotate(-rotate)
}

#let ellipse(foci1, foci2, focal-sum: none, ..args) = {
	let mid = div(add(foci1, foci2), 2)
	let dist = norm(sub(foci1, foci2))
	if focal-sum == none { focal-sum = dist } // circle with diameter
	let major = focal-sum - dist
	let minor = calc.sqrt(calc.pow(focal-sum / 2, 2) + calc.pow(dist / 2, 2))
	cetz.draw.circle(mid, radius: (major, minor), ..args)
}

#let brace(start, end, ..args) = {
	cetz.decorations.brace(
		start,
		end,
		amplitude: 0.1,
		name: "brace",
		content-offset: -0.02,
		..args,
	)
	if args.named().keys().contains("content") {
		let flip = args.at("flip", default: false)
		let pt = sub(end, start)
		let angle = 0
		let anchor = if calc.abs(im(pt)) < 10e-9 {
			// horizontal
			if flip != (re(pt) > 0) { "south" } else { "north" }
		} else if calc.abs(re(pt)) < 10e-9 {
			// vertical
			if flip != (im(pt) > 0) { "east" } else { "west" }
		} else {
			let arg = arg(pt)
			angle = if (calc.abs(arg) < calc.pi / 2) { arg } else { calc.pi + arg }
			if flip != (calc.abs(arg) < calc.pi / 2) { "south" } else { "north" }
		}
		cetz.draw.content(
			"brace.content",
			args.at("content"),
			angle: args.at("angle", default: angle * 1rad),
			anchor: args.at("anchor", default: anchor),
		)
	}
}

#let foot(p, l) = {
	let (a, b) = (l.first(), l.last())
	let theta = arg(sub(b, a))
	add(a, mul(re(div(sub(p, a), expi(theta))), expi(theta)))
}

#let vec(
	O,
	P,
	label: none,
	anchor: auto,
	flip-label: false,
	rotate-label: false,
	position: 50%,
	..args,
) = {
	line(O, P, mark: (end: "curved-stealth"), name: "_vec-line", ..args)
	if label != none {
		let theta = arg(sub(P, O))
		let anchor = -(calc.pi / 2 - theta) * 1rad
		if flip-label {
			anchor = calc.pi * 1rad + anchor
		}
		let angle = if rotate-label { theta * 1rad } else { 0rad }
		content(
			("_vec-line.start", position, "_vec-line.end"),
			anchor: anchor,
			angle: angle,
			label,
		)
	}
}

#import "/coordinates/plane.typ": complex-plane, plane, trig-circle
#let plane = plane.with(canvas: false)
#let complex-plane = complex-plane.with(canvas: false)
#let trig-circle = trig-circle.with(canvas: false)
