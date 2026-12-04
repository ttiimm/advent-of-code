import std::collections::map;
import std::io;
import std::io::file;

const char[] WAYPOINTS = "roygbv";
const char[] MAX_DIST  = "rvbgyo";

// part 1
const char[] TEST1 = "obbvb";
const char[] TEST2 = "roygbv";
const char[] TEST3 = "vbgyor";
const char[] TEST4 = "vvvvvv";

// part 2
const char[] TEST5 = "rybryb";
const char[] TEST6 = "vrvbvg";
const char[] TEST7 = "groovyyoyo";
const char[] TEST8 = "roygbvroygbvroygbv";

fn int part1()
{
	char[]? input = file::load_temp("input/day02.txt");

	if (catch err = input)
	{
		io::eprintfn("Error: could not load file");
		return 1;
	}

	int total = 0;
	foreach (seek : input[:^1])
	{
		int dist = 0;
		int pos  = total % WAYPOINTS.len;
		while (pos < WAYPOINTS.len)
		{
			char curr = WAYPOINTS[pos % WAYPOINTS.len];
			// io::printfn("total=%d; dist=%d; pos=%d; seek=%c; curr=%c", total, dist, pos, seek, curr);
			if (dist > 0 && curr == seek)
			{
				total += dist;
				break;
			}
			dist++;
			pos++;
			pos = pos % WAYPOINTS.len;
		}
	}

	io::printfn("Total %s", total);
	return 0;
}

fn void part2()
{
	char[]? input = file::load_temp("input/day02.txt");

	if (catch err = input)
	{
		io::eprintfn("Error: could not load file");
		return;
	}

	HashMap{char, int} map;
	map.tinit();
	foreach (c : input[:^1])
	{
		int* count = map.get_or_create_ref(c);
		(*count)++;
	}

	foreach (c : MAX_DIST)
	{
		if (catch err = printif(c, map.get(c)))
		{
			io::printn("skip");
		}
	}
}

fn int printif(char c, int i)
{
	io::printfn("Key %c Value %d", c, i);
	return i;
}

fn int main()
{
	part1();
	part2();
	return 0;
}
