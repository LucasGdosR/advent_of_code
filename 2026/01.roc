import "input/01" as input : Str

main! = |_args| {
	ids : List(Str)
	ids = input.split_on("r\n")

	counts : List((U32, U32))
	counts = ids.fold(
		Dict.empty(),
		|d, id|
			match U32.from_str(id) {
				Ok(k) => d.update(
					k,
					|v|
						match v {
							Ok(c) => Ok(c + 1)
							Err(Missing) => Ok(1)
						},
				)
				Err(_) => d
			},
	).to_list()

	sorted_counts : List((U32, U32))
	sorted_counts = counts.sort_by(|a| a.1)

	product : U32, (U32, U32) -> U32
	product = |acc, next| acc * next.0

	p1 : U32
	p1 = sorted_counts.take_first(3).fold(1, product)
	echo!("Part 1: ${p1.to_str()}\n")

	p2 : U32
	p2 = sorted_counts.take_last(3).fold(1, product)
	echo!("Part 2: ${p2.to_str()}")

	Ok({})
}
