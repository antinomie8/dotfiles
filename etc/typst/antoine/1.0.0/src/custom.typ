#import "definitions.typ": *

// symbols
#let prod = sym.product
#let setminus = sym.without
#let cap = sym.inter
#let cup = sym.union
#let iff = sym.arrow.l.r.double.long
#let pm = sym.plus.minus
#let mp = sym.minus.plus
#let tensor = sym.times.o
#let int = sym.integral
#let oint = sym.integral.cont
#let iint = sym.integral.double
#let oiint = sym.integral.surf
#let iiint = sym.integral.triple
#let oiiint = sym.integral.vol

#let sumcyc = $sum_("cyc")$
#let sumsym = $sum_("sym")$
#let iRR = $i RR$
#let ZpZ = $ZZ \/ p ZZ$
#let ZnZ = $ZZ \/ n ZZ$
#let dx = $dif x$
#let dy = $dif y$
#let dt = $dif t$

#let ord = math.op("ord")
#let sgn = math.op("sgn")
#let pgcd = math.op("pgcd")
#let ppcm = math.op("ppcm")
#let Spec = math.op("Spec")

#let card = math.abs
#let bar = math.overline
#let conj = math.overline

#let pmod(x) = $space (mod #x)$
#let cbrt(x) = $root(3, #x)$
#let dbbracket(lhs, rhs) = {
	if type(lhs) == array { lhs = lhs.join() }
	if type(rhs) == array { rhs = rhs.join() }
	math.lr[$⟦ lhs ; rhs ⟧$]
}
#let proj(point) = {
	math.attach([$=$], t: [$#point$])
}
#let open(x, y) = $lr(\]#x\; #y\[)$
#let leftopen(x, y) = $lr(\]#x\; #y\])$
#let rightopen(x, y) = $lr(\[#x\; #y\[)$

// commands
#let vocab(it) = {
	show math.equation: set text(weight: "bold")
	text(weight: "bold", ..colors.env.vocab, it)
}
#let bf(x) = $bold(upright(#x))$
#let u = underline
#let scr(it) = math.class("normal", box({
	show math.equation: set text(stylistic-set: 1)
	$cal(it)$
}))

#let boxed(x, ..args) = box(stroke: .05em, outset: (x: 2pt, y: 3pt), x, ..args)
#let bigbox(x, color: auto, ..args) = {
	align(center, box(
		stroke: (thickness: .07em, paint: auto),
		inset: .8em,
		x,
		..args,
	))
}

#let toc = outline.with(title: get_env_name("toc"))

#let oly(name, page: none, ..args) = {
	let text = args.pos().at(0, default: name)
	let url = "oly://gen?name=" + name
	if page != none {
		url += "&page=" + str(page)
	}
	link(url, text)
}

#let hatch(size, stroke: .3pt) = {
	import "@preview/modpattern:0.2.0": modpattern
	if type(size) != array { size = (size, size) }
	modpattern(size: size)[
		#move(dx: 50%, line(start: (0%, 100%), end: (100%, 0%), stroke: stroke))
	]
}
