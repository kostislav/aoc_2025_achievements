<?php

function remove_accessible(array &$grid): int {
    $num_rows = sizeof($grid);
    $num_columns = sizeof($grid[0]);

    $to_remove = [];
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
                    $to_remove[] = [$row, $column];
                }
            }
        }
    }
    foreach ($to_remove as $coordinate) {
            $grid[$coordinate[0]][$coordinate[1]] = '.';
    }

    return sizeof($to_remove);
}

function parse_grid(string $data): array {
    return array_map(str_split(...), explode("\n", trim($data)));
}

function part_1(string $data): int {
    $grid = parse_grid($data);
    return remove_accessible($grid);
}

function part_2(string $data): int {
    $grid = parse_grid($data);
    $result = 0;
    while (true) {
        $iteration_result = remove_accessible($grid);
        if ($iteration_result == 0) {
            return $result;
        } else {
            $result += $iteration_result;
        }
    } 
}

function main(string $filename) {
    $data = file_get_contents($filename);

    $part_1_result = part_1($data);
    print("part1: {$part_1_result}\n");
    $part_2_result = part_2($data);
    print("part4: {$part_2_result}\n");
}

main($argv[1]);
