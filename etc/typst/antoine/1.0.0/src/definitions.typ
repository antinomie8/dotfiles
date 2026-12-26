#let document-class = state("document class", "normal")
#let classes = (
	"normal": (:),
	"pofm": (
		first-page-header: true,
		rules: body => {
			show title: it => {
				v(0.9em)
				align(center, smallcaps(text(
					font: "New Computer Modern 08",
					weight: "bold",
					size: 22pt,
					it,
				)))
				v(0.4em)
			}
			body
		},
		text-size: 12pt,
		env-header-args: arguments(
			style: "italic",
			font: "ITC Zapf Chancery Std Roman",
			size: 14pt,
		),
		boxed-envs: false,
		env-first-letter-size: (
			exercise: 18pt,
		),
	),
)

#let fonts = (
	text: ("New Computer Modern", "Noto Color Emoji"),
	sans: ("New Computer Modern Sans", "Noto Color Emoji"),
	mono: ("JetBrainsMono NF", "DejaVu Sans Mono"),
	math: ("New Computer Modern Math", "Noto Color Emoji"),
)

#let colors = (
	page: luma(30%),
	heading: (
		number: luma(50%),
		text: rgb("#476B98"),
		title: black,
	),
	label: rgb("#7f0000"),
	hyperlink: blue,
	strong: rgb("#000055"),
	toc: (
		title: rgb("#00007f"),
		entries: rgb("#00007f"),
	),
	env: (
		proof: rgb("#0a0aaa"),
		theorem: (
			accent: rgb("#475aff"),
			stroke: rgb("#475aff"),
			fill: rgb("#f1f9fa"),
		),
		example: (
			accent: rgb("#964108"),
			stroke: rgb("#964108") + 0.7pt,
			fill: rgb("#fcf8f8"),
		),
		definition: (
			accent: rgb("#8839cc"),
			stroke: rgb("#8839cc"),
		),
		problem: (
			body-color: rgb("#f2ecf5"),
			header-color: rgb("#5c5477"),
		),
		reformulation: (accent-color: rgb("#8839ee")),
		lemma: (accent-color: rgb("#008a55")),
		exercise: (accent-color: rgb("#00007f")),
		algorithm: (accent-color: rgb("#00bfa5")),
		vocab: (fill: rgb("#8839cc")),
		plain: (accent-color: rgb("#0a0aaa")),
	),
)

// language
#let env_names = (
	"fr": (
		"theorem": "Théorème",
		"corollary": "Corollaire",
		"lemma": "Lemme",
		"proof": "Preuve",
		"alternative-proof": "Preuve alternative",
		"proposition": "Proposition",
		"definition": "Définition",
		"notation": "Notation",
		"exercise": "Exercice",
		"example": "Exemple",
		"remark": "Remarque",
		"solution": "Solution",
		"alternative-solution": "Solution alternative",
		"conjecture": "Conjecture",
		"problem": "Problème",
		"algorithm": "Algorithme",
		"reformulation": "Reformulation",
		"properties": "Propriétés",
		"toc": "Table des matières",
	),
	"en": (
		"theorem": "Theorem",
		"corollary": "Corollary",
		"lemma": "Lemma",
		"proof": "Proof",
		"alternative-proof": "Alternative proof",
		"proposition": "Proposition",
		"definition": "Definition",
		"notation": "Notation",
		"exercise": "Exercise",
		"example": "Example",
		"remark": "Remark",
		"solution": "Solution",
		"alternative-solution": "Alternative solution",
		"conjecture": "Conjecture",
		"problem": "Problem",
		"algorithm": "Algorithm",
		"reformulation": "Reformulation",
		"properties": "Properties",
		"toc": "Table of contents",
	),
)

#let get_env_name(env, override: none, split-first-letter: false) = {
	if type(env) != str { return env }
	if split-first-letter {
		let env_name = if override != none {
			override
		} else {
			env_names
				.at(text.lang, default: env_names.at("en"))
				.at(env, default: upper(env.at(0)) + env.slice(1)) // capitalize first letter
		}
		return (env_name.first(), env_name.slice(1))
	}
	return if override != none {
		override
	} else {
		context env_names
			.at(text.lang, default: env_names.at("en"))
			.at(env, default: upper(env.at(0)) + env.slice(1)) // capitalize first letter
	}
}

#let months = (
	"fr": (
		"January": "Janvier",
		"February": "Février",
		"March": "Mars",
		"April": "Avril",
		"May": "Mai",
		"June": "Juin",
		"July": "Juillet",
		"August": "Août",
		"September": "Septembre",
		"October": "Octobre",
		"November": "Novembre",
		"December": "Décembre",
	),
)
