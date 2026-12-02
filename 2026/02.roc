import "input/02" as input : Str

main! = |_args| {
	result : (U64, U64)
	result = input.trim_end().to_utf8().fold(
		(0, 0),
		|acc, c|
			{
				next = match c {
					'r' => 0
					'o' => 1
					'y' => 2
					'g' => 3
					'b' => 4
					'v' => 5
					_ => crash "invalid character"
				}
				(acc.0 + (5 + next - acc.1) % 6 + 1, next)
			},
	)

	echo!("Part 1: ${result.0.to_str()}\n")

	echo!("Part 2: ${(input.trim_end().to_utf8().len() * 6 - 5).to_str()}\n")

	Ok({})
}
