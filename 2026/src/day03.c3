import std::io;
import std::collections::range;

excuse OUTSIDE_GRID;

fn char? cell_at(String[] grid, int x, int y)
{
	if (y < 0 || y >= grid.len) return OUTSIDE_GRID~;
	if (x < 0 || x >= grid[y].len) return OUTSIDE_GRID~;
	return grid[y][x];
}

fn String? make_sq(String[] grid, int x, int y, int length)
{
	return {
		cell_at(grid, x, y)!,
		cell_at(grid, x + length, y)!,
		cell_at(grid, x, y + length)!,
		cell_at(grid, x + length, y + length)!,
	};
}

fn void main()
{
	char[]? input = file::load_temp("input/day03.txt");

	if (catch err = input)
	{
		io::eprintfn("Error: could not load file");
		return;
	}

	String text   = (String)input;
	String[] grid = text.tsplit("\n");

	int total = 0;
	foreach (length : range::exclusive((sz)1, grid.len))
	{
		for (int y = 0; y < grid.len; y++)
		{
			for (int x = 0; x < grid[y].len; x++)
			{
				if (try corners = make_sq(grid, x, y, (int)length) && corners == "####")
				{
					total++;
				}
			}
		}
	}
	io::printfn("Squares %d", total);
}
