import std::collections::map;
import std::io;
import std::io::file;
import std::sort;


fn int compare_counts(Entry{int, int} a, Entry{int, int} b)
{
	if (a.value > b.value) return -1;
	if (a.value < b.value) return 1;

	if (a.key < b.key) return -1;
	if (a.key > b.key) return 1;

	return 0;
}

fn int main()
{
	char[]? input = file::load_temp("input/day01/input.txt");

    if (catch err = input)
    {
        io::eprintfn("Error: could not load file");
        return 1;
    }

	String text = (String) input;
	String[] lines = text.tsplit("\n", skip_empty: true);
	HashMap{int, int} map;
	map.tinit();

	foreach (String line : lines)
	{
		line = line.trim();
		int? number = line.to_int();

		if (catch err = number)
		{
			io::eprintf("Invalid integer '%s': %s", line, err);
			return 1;
		}

		int* count = map.get_or_create_ref(number);
		(*count)++;
	}

	Entry{int, int}[] entries = mem::talloc_array(Entry{int, int}, map.len());
	sz i = 0;

	foreach (Entry{int, int} e : map.iter())
	{
		entries[i++] = e;
	}

	sort::quicksort(entries, &compare_counts);
	
	foreach (Entry{int, int} e : entries)
	{
		io::printfn("Key %d Value %d", e.key, e.value);
	}
	return 0;
}