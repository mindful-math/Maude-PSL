Usage: ./psl.py <FILENAME>.psl

or

./psl.sh <FILENAME>.psl

Both commands only accept PSL specification files (<FILENAME>.psl). 
PSL's lexer only understands `//` line comments, `/* */` block comments and
the PSL section headings Theory/Protocol/Intruder/Attacks/Start -- it does
not understand Maude syntax such as `---` or `***(...)` comments and exits
with status 1. psl.sh is run with `set -euo pipefail`, so it stops without
generating a <FILENAME>.maude and without starting Maude. Earlier versions
loaded Maude-NPA whether or not psl.py succeeded.

The program will generate one file:
<FILENAME>.maude.

<FILENAME>.maude
contains the Maude-NPA modules that can be loaded into the Maude-NPA.

Running the pre-generated examples in npa-examples/
---------------------------------------------------
The *.maude files in npa-examples/ are hand-written / pre-generated
Maude-NPA modules. Load them directly into
Maude-NPA like

`./maude27 -no-prelude prelude.maude maude-npa.maude npa-examples/homo-hpc.maude`

or use the bundled wrapper e.g., `bash npa-examples/homo-hpc-command`

which loads the example and runs genGrammars followed by a series of
summary(N) / run(N) commands (expected output is recorded in
npa-examples/homo-hpc-output). Note that the analysis of some examples
(homo-hpc included) is long-running and may exceed any short timeout while
still making legitimate progress; this is expected and is not an error.

On macOS/arm64 `./maude27` is a shim that runs the linux/amd64 `maude27.bin`
through Docker Desktop's emulation, mounting the current directory at /work;
Docker Desktop must be running. `maude27` is Maude 2.7++ built Sep  9 2014
with additional hooks. On other
platforms, use the appropriate Maude build directly.

Maude-NPA version note
----------------------
Note that although the translation program itself works with Maude 2.6, the
Maude-NPA
version
that the generated modules are compatible with relies on a version of Maude
that is
not-quite-ready for release. Therefore, in addition to the translation code,
included
is an experimental version of Maude, the Maude prelude, and the Maude-NPA that
these modules are compatible with.

To load <FILENAME>.maude into the Maude-NPA, type:

./maude27 -no-prelude prelude.maude maude-npa.maude <FILENAME>.maude

For more details about PSL, see psl_description.pdf (a draft of Andrew Cholewa's
Spring 2015 Masters Thesis at University of Illinois at Urbana-Champaign),
included with this repository.
