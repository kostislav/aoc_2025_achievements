<?php

$data = file_get_contents($argv[1]);
$grid = array_map(str_split(...), explode("\n", trim($data)));
$num_rows = sizeof($grid);
$num_columns = sizeof($grid[0]);

$result = 0;
for ($row = 0; $row < $num_rows; $row++) {
    for ($column = 0; $column < $num_columns; $column++) {
        if ($grid[$row][$column] == '@') {
            $num_neighbors = 0;
            foreach ([-1, 0, 1] as $row_offset) {
                foreach ([-1, 0, 1] as $column_offset) {
                    if (($row_offset != 0 || $column_offset != 0) && (($grid[$row + $row_offset] ?? [])[$column + $column_offset] ?? '.') == '@') {
                        $num_neighbors++;
                    }
                }
            }
            if ($num_neighbors < 4) {
                $result++;
            }
        }
    }
}

print("part1: {$result}\n");