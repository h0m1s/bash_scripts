#!/bin/bash

source ./data.sh

source ./print.sh

echo "$output"

source ./save_output.sh
save_to_file "$output"