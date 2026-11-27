For the current instructions for running and checking the complete portfolio, use the “Bootcamp Assignment 4: Cumulative computing portfolio” section below. The earlier Assignment 1–3 sections are retained as records of the formative submissions.

Bootcamp Assignment 1: Unix, Shell and Git

Project purpose
This repository contains my UNIX practical answers and shell scripts for simple text file conversions. The FASTA file gives one single-line UNIX command for each numbered answer, with a short explanation of what it does. The scripts convert tab-seperated input to comma-separated output (tabtocsv,sh) and comma-separated input to space-separated output(csvtospace.sh)

Project structure

README.md
.gitignore
code/
  unixPrac1.txt
  tabtocsv.sh
  csvtospace.sh
data/
  fasta/
    407228326.fasta
    407228412.fasta
    e_coli.fasta
  temperatures/
    1800.csv
    1801.csv
    1802.csv
    1803.csv
  tab-example.tsv
results/    
sandbox/  

Requirements
A UNIX-like terminal with Bash and common commands such as mkdir, tr
Run the scripts from the code/directory
No Python packages are needed


Usage
From the repository root:
cd code
bash tabtocsv.sh ../data/tab-example.tsv
bash csvtospace.sh ../data/temperatures/1800.csv
bash csvtospace.sh ../data/temperatures/1801.csv
bash csvtospace.sh ../data/temperatures/1802.csv
bash csvtospace.sh ../data/temperatures/1803.csv

Data 
The FASTA and temperature data were supplied with the MulQuaBio MQB course materials: https://github.com/MulQuaBio/MQB
tab-example.tsv is a small example I created myself to test tabtocsv.sh scripts.

Authors
Isabel Zixiao Luo
email: izl26@ic.ac.uk


Bootcamp Assignment 2: Validating tree-survey records

Purpose
This assignment uses Python to validate and clean a synthetic tree-survey dataset according to the supplied metadata. The program identifies invalid records, standardises permitted values, and counts accepted oak records by species.

Project Structure

README.md
.gitignore
code/
  unixPrac1.txt
  tabtocsv.sh
  csvtospace.sh
  clean_silwood_trees.py
  test_silwood_trees.py
data/
  fasta/
    407228326.fasta
    407228412.fasta
    e_coli.fasta
  temperatures/
    1800.csv
    1801.csv
    1802.csv
    1803.csv
  tab-example.tsv
  silwood_trees_metadata.md
  silwood_trees_raw.csv
results/
  oak_species_counts.csv
  silwood_tree_issues.csv
  silwood_trees_clean.csv    
sandbox/

Requirements
A UNIX-like terminal with Bash and common commands such as mkdir, tr
No Python packages are needed

Usage
Open the terminal and navigate to the project root directory:
cd ~/Documents/CMEECourseWork
Run python:
python3 code/clean_silwood_trees.py

Data
All data were supplied with the MulQuaBio MQB course materials: https://mulquabio.github.io/MQB/notebooks/python.html#practical-validating-tree-survey-records


AI Assistance
ChatGPT (OpenAI) was used to review previously learned Python concepts, provide hints for this coursework, and help identify and correct errors in the code.

Author
Isabel Zixiao Luo
email: izl26@ic.ac.uk


Bootcamp Assignment 3: Tree-height practicals, Practical: cultivation timing and plant species richness at Pound Hill


Purpose
Tree-height practicals
Calculates tree heights using distance and angle measurements.

Practical: cultivation timing and plant species richness at Pound Hill
Investigates differences in plant species richness among three cultivation treatments at Pound Hill. Also compares species richness with total plant abundance.

Project Structure

README.md
.gitignore
code/
  unixPrac1.txt
  tabtocsv.sh
  csvtospace.sh
  clean_silwood_trees.py
  test_silwood_trees.py
  TreeHeight.R
  get_TreeHeight.R
  run_get_TreeHeight.sh
  pound_hill_analysis.R
data/
  fasta/
    407228326.fasta
    407228412.fasta
    e_coli.fasta
  temperatures/
    1800.csv
    1801.csv
    1802.csv
    1803.csv
  tab-example.tsv
  silwood_trees_metadata.md
  silwood_trees_raw.csv
  pound_hill_data.csv
  pound_hill_meta_data.csv
  trees.csv
results/
  oak_species_counts.csv
  silwood_tree_issues.csv
  silwood_trees_clean.csv
  TreeHts.csv
  trees_treeheights.csv
  pound_hill_plot_richness.csv
  pound_hill_plot_richness.pdf
sandbox/

Requirements
R
A UNIX-like terminal
No additional R packages are required.

Usage
Open the terminal and navigate to the project root directory:
cd ~/Documents/CMEECourseWork

Run the tree-height analysis:
Rscript code/TreeHeight.R
Generalize the height calculation to another CSV:
Rscript code/run_get_TreeHeight.sh 

Run the Pound Hill analysis:
Rscript code/pound_hill_analysis.R

Data
All datasets were supplied with the MulQuaBio MQB course materials.

Tree Heights:
https://mulquabio.github.io/MQB/notebooks/r.html#calculate-tree-heights

Pound Hill Species Richness:
https://mulquabio.github.io/MQB/notebooks/data-r.html#practical-cultivation-timing-and-plant-species-richness-at-pound-hill


Outputs

Tree Heights
TreeHts.csv contains the calculated tree heights based on the supplied distance and angle measurements. The generated results/TreeHts.csv can be recreated.

You can generalize the height calculation to another CSV with the same three columns as trees.csv: Species, Distance.m and Angle.degrees.
code/run_get_TreeHeight.sh to run Rscript code/get_TreeHeight.R data/trees.csv from the project root and stop if the command fails. The result is trees_treeheights.csv

Pound Hill
pound_hill_plot_richness.csv contains a table containing Cultivation, Block, Plot and MeanRichness. Each of the 12 plots appear exactly once. 

pound_hill_plot_richness.pdf compares plot-level mean species richness among the March, May and October cultivation treatments.



AI Assistance
ChatGPT (OpenAI) was used to review previously learned Python concepts, provide hints for this coursework, and help identify and correct errors in the code.

Author
Isabel Zixiao Luo
email: izl26@ic.ac.uk


# Bootcamp Assignment 4: Cumulative computing portfolio

## Project overview

This portfolio brings together my Unix, shell, Python and R work from Assignments 1–3 and the in-class practice scripts.

I improved the work based on the formative feedback, corrected small mistakes in the earlier versions, and checked the revised scripts again to confirm that they worked as intended.

The aim is to make the complete portfolio clear, tested and reproducible, so another reader can understand the work and run it using this README.

## Repository structure

```text
README.md
.gitignore
code/
 unixPrac1.txt;
 tabtocsv.sh;
 csvtospace.sh;
 clean_silwood_trees.py;
 test_silwood_trees.py;
 TreeHeight.R;
 get_TreeHeight.R;
 run_get_TreeHeight.sh;
 pound_hill_analysis.R.
 variables.sh;
 MyExampleScript.sh;
 boilerplate.sh;
 CheckLabel.sh;
 CountLines.sh;
 ConcatenateTwoFiles.sh;
 tiff2_png.sh;
 loops.py;
 cfexercises1.py;
 cfexercises2.py;
 MyExampleScript.py;
 boilerplate.py;
 using_name.py;
 sysargv.py;
 control_flow.py;
 test_control_flow.py;
 observations_practice.py;
 test_observations_practice.py;
 debugme.py;
 basic_io.R;
 boilerplate.R;
 control_flow.R;
 r_conditionals.R;
 break.R;
 next.R;
 try.R;
 browse.R;
 observations_practice.R;
 data_wrang.R;
 data_wrang_tidy.R.
data/
 fasta/
   407228326.fasta
   407228412.fasta
   e_coli.fasta
 temperatures/
   1800.csv
   1801.csv
   1802.csv
   1803.csv
 bootcamp_observations.csv
 bootcamp_observations_boundary.csv
 bootcamp_observations_invalid.csv
 tab-example.tsv
 silwood_trees_metadata.md
 silwood_trees_raw.csv
 pound_hill_data.csv
 pound_hill_meta_data.csv
 trees.csv
results/    # Created by scripts for generated tables and figures.
sandbox/
```

## Software and packages

The project requires Bash, Python 3, R and `Rscript`.

The shell scripts use standard Unix commands such as `cat`, `grep`, `tr`, `wc`, `head`, `tail` and `mkdir`.

The Python scripts use the standard library.

The data-reshaping scripts require the R packages `reshape2`, `dplyr` and `tidyr`. Install these packages once from an R console if needed:

```r
install.packages(c("reshape2", "dplyr", "tidyr"))
```

`bc` is required to repeat the FASTA ratio calculation in `code/unixPrac1.txt`. Check whether it is available:

```bash
command -v bc
```

`tiff2_png.sh` requires ImageMagick with the `convert` command available. Check before running the exercise:

```bash
convert -version
```

If the command is unavailable, install ImageMagick first.

## Running and checking the scripts

Run Terminal commands from the repository root: the directory containing `code/`, `data/` and this README.

Commands beginning with `bash`, `python3` or `Rscript` are run in Terminal.

For interactive R examples, start R from the repository root:

```bash
R
```

Then enter the indicated `source()` command in the R console. To leave R without saving the workspace, use:

```r
q(save = "no")
```

In Terminal, `echo "$?"` checks the exit status of the immediately preceding command. A status of 0 indicates successful completion, but the output and test results must also be checked.

Assertion tests may finish silently when all checks pass. An assertion error indicates that a checked condition failed.

## Revised work from Assignments 1–3

### FASTA exercises: unixPrac1.txt

The answers, commands and explanations for all five FASTA questions are recorded in `code/unixPrac1.txt`.

The required inputs are:

```text
data/fasta/407228326.fasta
data/fasta/407228412.fasta
data/fasta/e_coli.fasta
```

Read the answer file from the repository root:

```bash
cat code/unixPrac1.txt
```

The recorded commands use `../data/fasta/`, relative to `code/`. To repeat them, start a shell inside `code/`:

```bash
(cd code && bash)
```

Run the recorded commands there, then enter `exit` to return to the repository-root shell.

The original FASTA calculations were retained because the Assignment 1 feedback confirmed that all five answers were correct. The notes below explain how the length and motif calculations handle the FASTA file format.

FASTA header lines begin with `>` and identify the sequences. They are not part of the sequence itself, so they are excluded before calculating sequence length or searching for a sequence motif.

For question 3, I counted the bytes remaining after removing the header lines. This count includes both the sequence characters and the newline characters used to divide the sequence across lines. I therefore subtracted the newline count to obtain the sequence length.

This method is valid for the supplied ASCII files with LF line endings: each sequence character occupies one byte, and each LF newline also occupies one byte. The subtraction removes the formatting characters without removing sequence characters.

For the motif question, I removed the headers and joined the sequence lines before searching. A sequence is continuous even when it is displayed across several lines in a FASTA file. A motif can therefore begin at the end of one line and finish at the start of the next.

Joining the sequence lines allows these matches to be counted. Searching each line separately could miss them and underestimate the motif count.

The FASTA ratio command uses `bc -l` for decimal division. To repeat this calculation, `bc` must be available on the computer. Viewing the answer file does not require it.

### tabtocsv.sh

This script replaces tab separators with commas.

Run:

```bash
bash code/tabtocsv.sh data/tab-example.tsv
```

Input:

```text
data/tab-example.tsv
```

Output:

```text
results/tab-example.tsv.csv
```

The script checks that exactly one readable input file is supplied, creates the output folder and checks whether conversion succeeds.

Inspect the result:

```bash
cat results/tab-example.tsv.csv
wc -l results/tab-example.tsv.csv
```

The checked output contained four lines:

```text
sample,DNA,length
1,ATCG,4
2,GGTA,4
3,,0
```

The empty field was preserved, and repeating the conversion did not append extra rows.

Check missing arguments and a missing file:

```bash
bash code/tabtocsv.sh
echo "$?"

bash code/tabtocsv.sh data/not_present.tsv
echo "$?"
```

Both invalid calls should report an error and return status 1.

A filename containing spaces was also tested successfully.

### csvtospace.sh

This script replaces commas with spaces.

Run it on the four supplied temperature files:

```bash
bash code/csvtospace.sh data/temperatures/1800.csv
bash code/csvtospace.sh data/temperatures/1801.csv
bash code/csvtospace.sh data/temperatures/1802.csv
bash code/csvtospace.sh data/temperatures/1803.csv
```

Each command creates a corresponding `.csv.txt` file under `results/`, such as `results/1800.csv.txt`.

Inspect an output:

```bash
head results/1800.csv.txt
```

All four files were converted successfully, and the beginning of the 1800 output was inspected.

Check invalid calls:

```bash
bash code/csvtospace.sh
echo "$?"

bash code/csvtospace.sh data/not_present.csv
echo "$?"
```

Both invalid calls should report an error and return status 1.

A filename containing spaces and a record with an empty field were also checked. Consecutive separators were preserved rather than squeezed together.

These two converters perform simple separator replacement rather than general parsing of quoted CSV fields.

### clean_silwood_trees.py and test_silwood_trees.py

The cleaner reads `data/silwood_trees_raw.csv` and follows the rules in `data/silwood_trees_metadata.md`.

Run the tests and cleaner:

```bash
python3 code/test_silwood_trees.py
python3 code/clean_silwood_trees.py
```

The cleaner creates:

```text
results/silwood_trees_clean.csv
results/silwood_tree_issues.csv
results/oak_species_counts.csv
```

The workflow loads records, validates and cleans them, separates accepted and rejected records, summarises accepted oak records and writes the three tables.

The clean table contains accepted records. The issues table includes the source row, record ID and rejection reasons. The oak table counts accepted Quercus records by species.

Inspect the outputs:

```bash
head results/silwood_trees_clean.csv
cat results/silwood_tree_issues.csv
cat results/oak_species_counts.csv
```

The checked outputs contained 24 accepted records and 12 rejected records. The oak summary was:

```text
species,count
petraea,4
robur,4
```

The tests cover validation, accepted/rejected record separation and oak summaries.

A small workflow test uses one valid record and one invalid record, checking that the rejected record does not contribute to the oak summary.

The tests also write all three tables to a temporary directory, read them back and compare their headers and contents with the helper results.

Regression tests check missing location and missing genus. The completed test script passed.

I reran the cleaner and checked that the raw input and all three generated CSV files were unchanged.

### TreeHeight.R

This script calculates tree heights for the fixed input `data/trees.csv`.

Run:

```bash
Rscript code/TreeHeight.R
```

Output:

```text
results/TreeHts.csv
```

The required input columns, in order, are:

```text
Species,Distance.m,Angle.degrees
```

The function takes angle first and horizontal distance second. It converts degrees to radians and calculates:

```text
height = distance × tan(angle in radians)
```

Distances and heights are in metres.

The script checks that the input CSV has the required columns in the correct order. It also checks numeric and finite values and the permitted distance and angle ranges.

The saved table contained 120 rows and four columns, including `height_m`.

### get_TreeHeight.R and run_get_TreeHeight.sh

The generalised R script accepts an input CSV filename from the command line.

Run the Bash wrapper:

```bash
bash code/run_get_TreeHeight.sh
```

The wrapper runs `get_TreeHeight.R` with `data/trees.csv`.

Output:

```text
results/trees_treeheights.csv
```

The R script can also be run directly:

```bash
Rscript code/get_TreeHeight.R data/trees.csv
```

In this command, `data/trees.csv` is the input-file argument. To process another existing CSV with the same required columns, replace this argument with its path.

The output filename is based on the input filename. Inputs with the same filename in different folders would write to the same output path.

Both tree-height routes produced identical tables, preserving the original input columns and row order.

I compared `TreeHeight(45, 8)` with `8 * tan(45 * pi / 180)`. Both gave 8 metres, within a tolerance of `1e-10`.

The first input row gave approximately 27.802116 metres by direct calculation, matching both saved outputs.

Both R programs were separately tested with a zero-distance record in a temporary copy. Both reported the expected invalid-distance error and stopped with exit status 1.

### pound_hill_analysis.R

This script analyses plant species richness at Pound Hill.

Run:

```bash
Rscript code/pound_hill_analysis.R
```

Inputs:

```text
data/pound_hill_data.csv
data/pound_hill_meta_data.csv
```

Outputs:

```text
results/pound_hill_plot_richness.csv
results/pound_hill_plot_richness.pdf
```

According to the metadata, blank species counts mean observed absence and are converted to zero.

Richness counts species with positive counts in a quadrat, whereas abundance counts individuals. The analysis calculates quadrat richness and then mean richness within each plot. Each plotted point represents one plot.

The data contained 41 species and 59 quadrats. The saved summary contained 12 rows, one per plot, with these columns:

```text
Cultivation,Block,Plot,MeanRichness
```

I manually checked plot 1, October, block a. Q1 had seven species with positive counts, matching its calculated richness of 7.

The five quadrat richness values were 7, 8, 7, 5 and 8, giving a plot mean of 7. This matched the saved CSV.

I opened the PDF and compared all 12 plotted values with the table. Each cultivation treatment had four points, and the axis labels correctly described the variables.

The script also ran in a temporary copy with no existing `results/` directory and created both required outputs.

I reran the analysis and checked that the generated CSV was unchanged.

## In-class practice scripts

### Shell scripts

#### variables.sh

Run:

```bash
bash code/variables.sh oak "two words"
```

This demonstrates command-line parameters, variables and interactive input. Run this command separately because the script waits for keyboard input. When prompted for a string, type `oak` and press Enter. When prompted for two integers, type `2 3` on the same line and press Enter. The sum should be `5`. Wait until the Terminal prompt returns before running the next command.

I checked arguments containing spaces and running without arguments. Entering 2 and 3 gave a sum of 5.

No files are read or written.

#### MyExampleScript.sh

Run:

```bash
bash code/MyExampleScript.sh
```

This prints a greeting using the `USER` environment variable.

No files are read or written.

#### boilerplate.sh

Run:

```bash
bash code/boilerplate.sh
```

This demonstrates a shell-script template and its documentation header. Check that the example message is printed.

No data files are used.

#### CheckLabel.sh

Run these checks:

```bash
bash code/CheckLabel.sh oak
echo "$?"

bash code/CheckLabel.sh
echo "$?"

bash code/CheckLabel.sh birch
echo "$?"

bash code/CheckLabel.sh oak birch
echo "$?"
```

These check an accepted label, a missing argument, a rejected label and too many arguments.

The expected exit statuses are 0, 2, 1 and 2 respectively.

No files are created.

#### CountLines.sh

Run and compare the two results:

```bash
bash code/CountLines.sh data/tab-example.tsv
wc -l < data/tab-example.tsv
```

The script counts newline characters in a readable file. A final line without a newline character is not included in this count.

Check invalid calls:

```bash
bash code/CountLines.sh
echo "$?"

bash code/CountLines.sh data/not_present.txt
echo "$?"
```

The missing-argument case returns status 2, and the missing-file case returns status 1.

A two-line test file was also checked successfully.

No output file is created.

#### ConcatenateTwoFiles.sh

Create small test inputs and run:

```bash
mkdir -p results
printf 'oak\n' > results/concat_test_first.txt
printf 'pine\n' > results/concat_test_second.txt

bash code/ConcatenateTwoFiles.sh \
 results/concat_test_first.txt \
 results/concat_test_second.txt \
 results/concat_test_combined.txt
```

The output should contain:

```text
oak
pine
```

The script checks arguments and input readability and creates the output directory when needed.

Missing arguments and missing input files were rejected. Using an input file as the output was also rejected, leaving the input unchanged.

#### tiff2_png.sh

This converts lowercase `.tif` files in the current directory to PNG files.

Create and convert a test image from the repository root:

```bash
mkdir -p results/tiff_check

convert -size 100x100 xc:blue results/tiff_check/example.tif

(cd results/tiff_check && bash ../../code/tiff2_png.sh)
```

Expected output:

```text
results/tiff_check/example.png
```

I inspected a converted blue image and confirmed that the PNG opened correctly. The original TIFF is retained.

### Python scripts

#### loops.py

Run:

```bash
python3 code/loops.py
```

This demonstrates `for` and `while` loops, iteration over different values and updating a running value.

Checks include the 0–4 loop and the while-loop output from 1 to 100.

No files are read or written.

#### cfexercises1.py

Run:

```bash
python3 code/cfexercises1.py
```

This demonstrates functions, conditions, sorting and factorials using a for loop, recursion and a while loop.

The demonstration calls check a square root, selection of the larger value, sorting and factorial results.

I added function docstrings and placed the demonstration calls under the main guard. I also corrected the recursive factorial function to handle zero and compared the three factorial methods using 0, 1 and 5.

The factorial of 5 should be 120, and the factorials of 0 and 1 should both be 1. All three methods should agree.

No files are read or written.

#### cfexercises2.py

Run:

```bash
python3 code/cfexercises2.py
```

This demonstrates how loop conditions affect repeated output.

The six examples produce 4, 4, 14, 5, 8 and 6 greeting messages respectively. The final example prints numbered greetings from 0 to 5.

No files are read or written.

#### MyExampleScript.py

Run:

```bash
python3 code/MyExampleScript.py
```

This demonstrates defining and calling a function. The example calculates the square of 2 as 4.

No files are read or written.

#### boilerplate.py

Run:

```bash
python3 code/boilerplate.py
```

This demonstrates a Python script template and a `main()` function. Check that the boilerplate message is printed.

No data files are used.

#### using_name.py

Run directly:

```bash
python3 code/using_name.py
```

Direct execution prints `This module's name is: __main__`.

Importing the module alone produces no output because its demonstration call is protected by the main guard. To display its name after importing, run:

```bash
(cd code && python3 -c "import using_name; print(using_name.module_name())")
```

This should print `using_name`.

This demonstrates the different values of `__name__` when a file is run directly or imported.

No files are read or written.

#### sysargv.py

Run with and without arguments:

```bash
python3 code/sysargv.py
python3 code/sysargv.py oak 12
```

This demonstrates reading command-line arguments with `sys.argv`. The second command supplies two arguments, both as strings.

No files are read or written.

#### control_flow.py and test_control_flow.py

Run:

```bash
python3 code/control_flow.py
python3 code/test_control_flow.py
python3 -m doctest -v code/control_flow.py
```

These demonstrate conditions, loops, prime-number functions and testing.

The assertion tests cover ordinary values, small and non-positive values, and invalid types where relevant.

The assertion tests passed, and the doctest run reported three passing examples.

No files are created.

#### observations_practice.py and test_observations_practice.py

Run:

```bash
python3 code/observations_practice.py
python3 code/test_observations_practice.py
```

These demonstrate count parsing, record validation, duplicate handling and site summaries.

The tests also use:

```text
data/bootcamp_observations.csv
data/bootcamp_observations_boundary.csv
data/bootcamp_observations_invalid.csv
```

The ordinary summaries are A = `(2, 1)` and B = `(0, 0)`, giving the known total and missing-count number.

The boundary summaries include C = `(None, 2)` and D = `(0, 0)`.

Exact duplicates are counted once, invalid records are rejected, and the input remains unchanged.

The deliberately incorrect total example shows why an all-missing total should not become zero.

The completed tests passed.

No result files are written.

#### debugme.py

Run:

```bash
python3 code/debugme.py
```

This demonstrates investigating errors and handling exceptions.

The revised example reports the division error at the final iteration instead of ending with an unexplained traceback. The error message is an expected part of the demonstration.

No files are read or written.

### R scripts

Use an R session started from the repository root for the following `source()` examples.

#### basic_io.R

Run in R:

```r
source("code/basic_io.R")
```

Or run from Terminal:

```bash
Rscript code/basic_io.R
```

The input is `data/trees.csv`, and the output is `results/MyData.csv`.

This demonstrates reading, writing, appending, overwriting and changing row-name and column-name settings.

The script creates `results/` when needed, and the final file reflects the last write operation.

The append demonstration can produce the expected warning `appending column names to file`.

#### boilerplate.R

Run:

```r
source("code/boilerplate.R")
```

This demonstrates a function with two arguments and example calls.

I checked that the function was created and the calls ran.

No files are read or written.

#### control_flow.R

Run:

```r
source("code/control_flow.R")
```

This demonstrates `if`, `for` and `while`.

One condition depends on a random value, so its message can vary between runs. The loops include squares and iteration over character values.

No files are read or written.

#### r_conditionals.R

Run:

```r
source("code/r_conditionals.R")
```

This demonstrates functions for checking even numbers, powers of two and prime numbers.

Additional checks can be run in R:

```r
print(is.even(6))
print(is.power2(4))
print(is.prime(3))
print(is.prime(2))
print(is.prime(4))
```

Both 2 and 3 should be identified as prime, and 4 as composite.

The small-prime case was corrected before forming the divisor sequence. Explicit `print()` calls make the demonstration results visible when sourcing the script. Repeated demonstration calls were removed.

No files are read or written.

#### break.R

Run:

```r
source("code/break.R")
```

This demonstrates ending a loop with `break`. The checked output was 0 through 9.

No files are read or written.

#### next.R

Run:

```r
source("code/next.R")
```

This demonstrates skipping loop iterations with `next`. The checked output was 1, 3, 5, 7 and 9.

No files are read or written.

#### try.R

Run interactively in R:

```r
source("code/try.R")
```

This demonstrates catching sampling errors with `try()`.

The script sets a random seed, generates a population and draws a histogram. Both the `lapply` and for-loop examples are retained.

Sampling calls are protected by `try()`, allowing caught error messages without stopping the whole script. The result list contains 15 entries.

The unprotected failing call is not included in the sourced script.

No explicit result file is written.

#### browse.R

Run interactively in R:

```r
source("code/browse.R")
```

This demonstrates interactive debugging with `browser()`.

Inspect variables at the browser prompt, use `n` to step through code, or use `c` to continue. The browser is entered repeatedly because it is inside a loop.

I inspected the early population values and continued through the loop, producing an increasing population curve.

No explicit result file is written.

#### observations_practice.R

Run:

```r
source("code/observations_practice.R")
```

The ordinary and boundary inputs are:

```text
data/bootcamp_observations.csv
data/bootcamp_observations_boundary.csv
```

The figure is saved as:

```text
results/observations_known_totals.png
```

This demonstrates validation, missing values, exact duplicate removal, site summaries, assertions and plotting.

The checked summaries were:

```text
site  total_known  missing_count
A     2            1
B     0            0
C     NA           2
D     0            0
```

The four site assertions passed.

The figure distinguishes an unknown total from an observed zero. The note for C explains that two records have missing counts; 2 is not its known total or bar height.

Check invalid input separately in R:

```r
read_observations("data/bootcamp_observations_invalid.csv")
```

This deliberately reports an error for an invalid count, including the input path and rejected value.

#### data_wrang.R

Run from Terminal:

```bash
Rscript code/data_wrang.R
```

Or run in R:

```r
source("code/data_wrang.R")
```

The script reads:

```text
data/pound_hill_data.csv
data/pound_hill_meta_data.csv
```

The output is:

```text
results/pound_hill_long.csv
```

This uses `reshape2::melt()` to convert the data from wide to long form.

The matrix is transposed, the first row becomes column names, and blank species counts become zero according to the metadata.

The long table contains 2,419 rows and six columns. The four sampling identifiers are factors, and Count is integer.

The supplied raw files remain unchanged.

#### data_wrang_tidy.R

Run from Terminal:

```bash
Rscript code/data_wrang_tidy.R
```

Or run in R:

```r
source("code/data_wrang_tidy.R")
```

The script reads:

```text
data/pound_hill_data.csv
data/pound_hill_meta_data.csv
```

The output is:

```text
results/pound_hill_long_tidy.csv
```

It carries out the same wide-to-long conversion as `data_wrang.R`, using `dplyr` and `tidyr::pivot_longer()`.

The result contains 2,419 rows and six columns. The sampling identifiers are factors, Species is character, and Count is integer.

The initial factor-conversion error was corrected by converting columns within `mutate()`.

I read back both long tables, sorted them by their sampling identifiers and species, and confirmed that their contents matched.

Repeating the tidy script produced identical CSV content.

## Changes after formative feedback

### Assignment 1

I changed the output paths in `tabtocsv.sh` and `csvtospace.sh` from `../results/` to `results/`. This allows both scripts to be run from the repository root while saving their outputs inside the project.

I added a check for output-directory creation. If `results/` cannot be created, the scripts report an error and stop before conversion.

The existing checks for one readable input file and successful conversion were retained.

I tested the supplied TSV and all four temperature CSVs from the repository root. I also checked missing arguments, missing files, filenames containing spaces and preservation of empty fields. Repeating the TSV conversion did not append extra rows.

The FASTA answers and explanations were retained because the feedback confirmed that all five answers were correct.

In this Assignment 4 README section, I added the `bc` requirement under “Software and packages” and explained its use under “FASTA exercises: unixPrac1.txt”.

### Assignment 2

I corrected a missing-location case that could use an uninitialised variable.

I also corrected a missing-genus case that could report an extra invalid-genus reason.

Regression tests were added for both cases.

Testing was extended through writing and reading back all three output tables. Their headers and contents were compared with the helper results.

A small valid/invalid-record test checks that rejected records do not contribute to the oak summary.

I inspected the outputs and checked that rerunning preserved the raw input and generated CSV contents.

### Assignment 3

I added a check that the input CSV for `TreeHeight.R` has the required columns in the correct order.

I noticed that the earlier Assignment 3 README used `Rscript` to run `run_get_TreeHeight.sh`, although it is a Bash script. As the earlier README section must remain unchanged, I have noted the correction here.

In this Assignment 4 section, under “get_TreeHeight.R and run_get_TreeHeight.sh”, the run instructions use:

```bash
bash code/run_get_TreeHeight.sh
```

That same subsection also gives the direct command:

```bash
Rscript code/get_TreeHeight.R data/trees.csv
```

It explains how to replace the input-file argument with another existing CSV path.

I added directory creation to `pound_hill_analysis.R` and removed the duplicate plot call before opening the PDF device.

Checks included direct tree-height calculations, comparison of both saved tree tables and separate zero-distance tests.

For Pound Hill, I manually traced a quadrat into its plot mean, compared the PDF with the CSV, tested output creation without an existing results directory and checked repeated CSV output.


## Final checks

On 27 November 2026, I cloned the GitHub repository into a new directory and followed the Assignment 4 instructions in this README from the cloned repository root. I checked the revised work from Assignments 1–3 and all 30 in-class practice scripts in Shell, Python and R.

The Python tests passed, both tree-height routes produced 120 records, and the Pound Hill summary contained 12 plots. I also inspected the generated tables and figures. Details of the normal, boundary, invalid-input and repeat-run checks, where applicable, are recorded in the revised-assignment and in-class practice script sections above.

During this final run, I found that a few instructions needed clearer explanations. I updated the README with more specific input instructions and clearer explanations of the interactive steps and expected output.


## AI assistance

AI Assistance
23–27 November 2026

I used ChatGPT as a tutor to help me understand the MQB course materials, including the course examples and the sections on Shell scripts, R and Python that I found challenging. It helped me understand error messages, make sense of error messages and identify errors in my existing code, and offered suggestions and help whilst I was organising this README file.

I also used ChatGPT to discuss formative feedback, give explanations on what needed to be improved, and seek hints when I encountered difficulties. It also suggested a few methods for verifying results.

## Author

Isabel Zixiao Luo

email: izl26@ic.ac.uk