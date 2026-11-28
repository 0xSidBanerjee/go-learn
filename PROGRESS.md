# PROGRESS — The Go Programming Language

Updated: 2026-11-28

**Current focus:** Round 1 · Ch 1.2 Command-Line Arguments — Exercises 1.1 and 1.2 (echo)

Legend: `[ ]` todo · `[~]` in progress · `[?]` needs review · `[x]` done · `[-]` skipped

Source of truth for exercise wording is the book. Titles below are just labels.

## Ch 1 · Tutorial
### 1.1 Hello, World
- [~] program `ch1/helloworld`
### 1.2 Command-Line Arguments
- [~] program `ch1/echo1`
- [~] program `ch1/echo2`
- [~] program `ch1/echo3`
- [x] Ex 1.1: Modify the echo program to also print os.Args[0], the name of the command that invoked it.
- [x] Ex 1.2: Modify the echo program to print the index and value of each of its arguments, one per line.
- [ ] Ex 1.3: Experiment to measure the difference in running time between our potentially inefficient versions and the one that uses strings.Join.
### 1.3 Finding Duplicate Lines
- [ ] program `ch1/dup1`
- [ ] program `ch1/dup2`
- [ ] program `ch1/dup3`
- [ ] Ex 1.4: Modify dup2 to print the names of all files in which each duplicated line occurs.
### 1.4 Animated GIFs
- [ ] program `ch1/lissajous`
- [ ] Ex 1.5: Change the Lissajous program’s color palette to green on black, for added authenticity.
- [ ] Ex 1.6: Modify the Lissajous program to produce images in multiple colors by adding more values to palette and then displaying them by changing the third argument of…
### 1.5 Fetching a URL
- [ ] program `ch1/fetch`
- [ ] Ex 1.7: The function call io.Copy(dst, src) reads from src and writes to dst.
- [ ] Ex 1.8: Modify fetch to add the prefix http:// to each argument URL if it is missing.
- [ ] Ex 1.9: Modify fetch to also print the HTTP status code, found in resp.Status.
### 1.6 Fetching URLs Concurrently
- [ ] program `ch1/fetchall`
- [ ] Ex 1.10: Find a web site that produces a large amount of data.
- [ ] Ex 1.11: Try fetchall with longer argument lists, such as samples from the top million web sites available at alexa.com.
### 1.7 A Web Server
- [ ] program `ch1/server1`
- [ ] program `ch1/server2`
- [ ] program `ch1/server3`
- [ ] Ex 1.12: Modify the Lissajous server to read parameter values from the URL.

## Ch 2 · Program Structure
### 2.2 Declarations
- [ ] program `ch2/boiling`
- [ ] program `ch2/ftoc`
### 2.3 Variables
- [ ] program `ch2/echo4`
### 2.5 Type Declarations
- [ ] program `ch2/tempconv0`
### 2.6 Packages and Files
- [ ] program `ch2/tempconv`
- [ ] program `ch2/cf`
- [ ] program `ch2/popcount`
- [ ] Ex 2.1: Add types, constants, and functions to tempconv for processing temperatures in the Kelvin scale, where zero Kelvin is −273.15°C and a difference of 1K has the same…
- [ ] Ex 2.2: Write a general-purpose unit-conversion program analogous to cf that reads numbers from its command-line arguments or from the standard input if there are no…
- [ ] Ex 2.3: Rewrite PopCount to use a loop instead of a single expression.
- [ ] Ex 2.4: Write a version of PopCount that counts bits by shifting its argument through 64 bit positions, testing the rightmost bit each time.
- [ ] Ex 2.5: The expression x&(x-1) clears the rightmost non-zero bit of x.

## Ch 3 · Basic Data Types
### 3.2 Floating-Point Numbers
- [ ] program `ch3/surface`
- [ ] Ex 3.1: If the function f returns a non-finite float64 value, the SVG file will contain invalid <polygon> elements (although many SVG renderers handle this gracefully).
- [ ] Ex 3.2: Experiment with visualizations of other functions from the math package.
- [ ] Ex 3.3: Color each polygon based on its height, so that the peaks are colored red (#ff0000) and the valleys blue (#0000ff).
- [ ] Ex 3.4: Following the approach of the Lissajous example in Section 1.7, construct a web server that computes surfaces and writes SVG data to the client.
### 3.3 Complex Numbers
- [ ] program `ch3/mandelbrot`
- [ ] Ex 3.5: Implement a full-color Mandelbrot set using the function image.NewRGBA and the type color.RGBA or color.YCbCr.
- [ ] Ex 3.6: Supersampling is a technique to reduce the effect of pixelation by computing the color value at several points within each pixel and taking the average.
- [ ] Ex 3.7: Another simple fractal uses Newton’s method to find complex solutions to a function such as z4−1 = 0.
- [ ] Ex 3.8: Rendering fractals at high zoom levels demands great arithmetic precision.
- [ ] Ex 3.9: Write a web server that renders fractals and writes the image data to the client.
### 3.5 Strings
- [ ] program `ch3/basename1`
- [ ] program `ch3/basename2`
- [ ] program `ch3/comma`
- [ ] program `ch3/printints`
- [ ] Ex 3.10: Write a non-recursive version of comma, using bytes.Buffer instead of string concatenation.
- [ ] Ex 3.11: Enhance comma so that it deals correctly with floating-point numbers and an optional sign.
- [ ] Ex 3.12: Write a function that reports whether two strings are anagrams of each other, that is, they contain the same letters in a different order.
### 3.6 Constants
- [ ] program `ch3/netflag`
- [ ] Ex 3.13: Write const declarations for KB, MB, up through YB as compactly as you can.

## Ch 4 · Composite Types
### 4.1 Arrays
- [ ] program `ch4/sha256`
- [ ] Ex 4.1: Write a function that counts the number of bits that are different in two SHA256 hashes.
- [ ] Ex 4.2: Write a program that prints the SHA256 hash of its standard input by default but supports a command-line flag to print the SHA384 or SHA512 hash instead.
### 4.2 Slices
- [ ] program `ch4/rev`
- [ ] program `ch4/append`
- [ ] program `ch4/nonempty`
- [ ] Ex 4.3: Rewrite reverse to use an array pointer instead of a slice.
- [ ] Ex 4.4: Write a version of rotate that operates in a single pass.
- [ ] Ex 4.5: Write an in-place function to eliminate adjacent duplicates in a []string slice.
- [ ] Ex 4.6: Write an in-place function that squashes each run of adjacent Unicode spaces (see unicode.IsSpace) in a UTF-8-encoded []byte slice into a single ASCII space.
- [ ] Ex 4.7: Modify reverse to reverse the characters of a []byte slice that represents a UTF-8-encoded string, in place.
### 4.3 Maps
- [ ] program `ch4/dedup`
- [ ] program `ch4/charcount`
- [ ] program `ch4/graph`
- [ ] Ex 4.8: Modify charcount to count letters, digits, and so on in their Unicode categories, using functions like unicode.IsLetter.
- [ ] Ex 4.9: Write a program wordfreq to report the frequency of each word in an input text file.
### 4.4 Structs
- [ ] program `ch4/treesort`
- [ ] program `ch4/embed`
### 4.5 JSON
- [ ] program `ch4/movie`
- [ ] program `ch4/github`
- [ ] program `ch4/issues`
- [ ] Ex 4.10: Modify issues to report the results in age categories, say less than a month old, less than a year old, and more than a year old.
- [ ] Ex 4.11: Build a tool that lets users create, read, update, and delete GitHub issues from the command line, invoking their preferred text editor when substantial text input is…
- [ ] Ex 4.12: The popular web comic xkcd has a JSON interface.
- [ ] Ex 4.13: The JSON-based web service of the Open Movie Database lets you search https://omdbapi.com/ for a movie by name and download its poster image.
### 4.6 Text and HTML Templates
- [ ] program `ch4/issuesreport`
- [ ] program `ch4/issueshtml`
- [ ] program `ch4/autoescape`
- [ ] Ex 4.14: Create a web server that queries GitHub once and then allows navigation of the list of bug reports, milestones, and users.

## Ch 5 · Functions
### 5.2 Recursion
- [ ] program `ch5/findlinks1`
- [ ] program `ch5/outline`
- [ ] Ex 5.1: Change the findlinks program to traverse the n.FirstChild linked list using recursive calls to visit instead of a loop.
- [ ] Ex 5.2: Write a function to populate a mapping from element names—p, div, span, and so on—to the number of elements with that name in an HTML document tree.
- [ ] Ex 5.3: Write a function to print the contents of all text nodes in an HTML document tree.
- [ ] Ex 5.4: Extend the visit function so that it extracts other kinds of links from the document, such as images, scripts, and style sheets.
### 5.3 Multiple Return Values
- [ ] program `ch5/findlinks2`
- [ ] Ex 5.5: Implement countWordsAndImages.
- [ ] Ex 5.6: Modify the corner function in gopl.io/ch3/surface (§3.2) to use named results and a bare return statement.
### 5.4 Errors
- [ ] program `ch5/wait`
### 5.5 Function Values
- [ ] program `ch5/outline2`
- [ ] Ex 5.7: Develop startElement and endElement into a general HTML pretty-printer.
- [ ] Ex 5.8: Modify forEachNode so that the pre and post functions return a boolean result indicating whether to continue the traversal.
- [ ] Ex 5.9: Write a function expand(s string, f func(string) string) string that replaces each substring ‘‘$foo’’ within s by the text returned by f("foo").
### 5.6 Anonymous Functions
- [ ] program `ch5/squares`
- [ ] program `ch5/toposort`
- [ ] program `ch5/links`
- [ ] program `ch5/findlinks3`
- [ ] Ex 5.10: Rewrite topoSort to use maps instead of slices and eliminate the initial sort.
- [ ] Ex 5.11: The instructor of the linear algebra course decides that calculus is now a prerequisite.
- [ ] Ex 5.12: The startElement and endElement functions in gopl.io/ch5/outline2 (§5.5) share a global variable, depth.
- [ ] Ex 5.13: Modify crawl to make local copies of the pages it finds, creating directories as necessary.
- [ ] Ex 5.14: Use the breadthFirst function to explore a different structure.
### 5.7 Variadic Functions
- [ ] program `ch5/sum`
- [ ] Ex 5.15: Write variadic functions max and min, analogous to sum.
- [ ] Ex 5.16: Write a variadic version of strings.Join.
- [ ] Ex 5.17: Write a variadic function ElementsByTagName that, given an HTML node tree and zero or more names, returns all the elements that match one of those names.
### 5.8 Deferred Function Calls
- [ ] program `ch5/title1`
- [ ] program `ch5/title2`
- [ ] program `ch5/trace`
- [ ] program `ch5/fetch`
- [ ] Ex 5.18: Without changing its behavior, rewrite the fetch function to use defer to close the writable file.
### 5.9 Panic
- [ ] program `ch5/defer1`
- [ ] program `ch5/defer2`
### 5.10 Recover
- [ ] program `ch5/title3`
- [ ] Ex 5.19: Use panic and recover to write a function that contains no return statement yet returns a non-zero value.

## Ch 6 · Methods
### 6.1 Method Declarations
- [ ] program `ch6/geometry`
### 6.2 Methods with a Pointer Receiver
- [ ] program `ch6/urlvalues`
### 6.3 Composing Types by Struct Embedding
- [ ] program `ch6/coloredpoint`
### 6.5 Example: Bit Vector Type
- [ ] program `ch6/intset`
- [ ] Ex 6.1: Implement these additional methods: func (*IntSet) Len() int      // return the number of elements func (*IntSet) Remove(x int) // remove x from the set func…
- [ ] Ex 6.2: Define a variadic (*IntSet).AddAll(...int) method that allows a list of values to be added, such as s.AddAll(1, 2, 3).
- [ ] Ex 6.3: (*IntSet).UnionWith computes the union of two sets using |, the word-parallel bitwise OR operator.
- [ ] Ex 6.4: Add a method Elems that returns a slice containing the elements of the set, suitable for iterating over with a range loop.
- [ ] Ex 6.5: The type of each word used by IntSet is uint64, but 64-bit arithmetic may be inefficient on a 32-bit platform.

## Ch 7 · Interfaces
### 7.1 Interfaces as Contracts
- [ ] program `ch7/bytecounter`
- [ ] Ex 7.1: Using the ideas from ByteCounter, implement counters for words and for lines.
- [ ] Ex 7.2: Write a function CountingWriter with the signature below that, given an io.Writer, returns a new Writer that wraps the original, and a pointer to an int64 variable…
- [ ] Ex 7.3: Write a String method for the *tree type in gopl.io/ch4/treesort (§4.4) that reveals the sequence of values in the tree.
### 7.2 Interface Types
- [ ] Ex 7.4: The strings.NewReader function returns a value that satisfies the io.Reader interface (and others) by reading from its argument, a string.
- [ ] Ex 7.5: The LimitReader function in the io package accepts an io.Reader r and a number of bytes n, and returns another Reader that reads from r but reports an end-of-file…
### 7.4 Parsing Flags with flag.Value
- [ ] program `ch7/sleep`
- [ ] program `ch7/tempconv`
- [ ] program `ch7/tempflag`
- [ ] Ex 7.6: Add support for Kelvin temperatures to tempflag.
- [ ] Ex 7.7: Explain why the help message contains °C when the default value of 20.0 does not.
### 7.6 Sorting with sort.Interface
- [ ] program `ch7/sorting`
- [ ] Ex 7.8: Many GUIs provide a table widget with a stateful multi-tier sort: the primary sort key is the most recently clicked column head, the secondary sort key is the…
- [ ] Ex 7.9: Use the html/template package (§4.6) to replace printTracks with a function that displays the tracks as an HTML table.
- [ ] Ex 7.10: The sort.Interface type can be adapted to other uses.
### 7.7 The http.Handler Interface
- [ ] program `ch7/http1`
- [ ] program `ch7/http2`
- [ ] program `ch7/http3`
- [ ] program `ch7/http3a`
- [ ] program `ch7/http4`
- [ ] Ex 7.11: Add additional handlers so that clients can create, read, update, and delete database entries.
- [ ] Ex 7.12: Change the handler for /list to print its output as an HTML table, not text.
### 7.9 Example: Expression Evaluator
- [ ] program `ch7/eval`
- [ ] program `ch7/surface`
- [ ] Ex 7.13: Add a String method to Expr to pretty-print the syntax tree.
- [ ] Ex 7.14: Define a new concrete type that satisfies the Expr interface and provides a new operation such as computing the minimum value of its operands.
- [ ] Ex 7.15: Write a program that reads a single expression from the standard input, prompts the user to provide values for any variables, then evaluates the expression in the…
- [ ] Ex 7.16: Write a web-based calculator program.
### 7.14 Example: Token-Based XML Decoding
- [ ] program `ch7/xmlselect`
- [ ] Ex 7.17: Extend xmlselect so that elements may be selected not just by name, but by their attributes too, in the manner of CSS, so that, for instance, an element like <div…
- [ ] Ex 7.18: Using the token-based decoder API, write a program that will read an arbitrary XML document and construct a tree of generic nodes that represents it.

## Ch 8 · Goroutines and Channels
### 8.1 Goroutines
- [ ] program `ch8/spinner`
### 8.2 Example: Concurrent Clock Server
- [ ] program `ch8/clock1`
- [ ] program `ch8/netcat1`
- [ ] program `ch8/clock2`
- [ ] Ex 8.1: Modify clock2 to accept a port number, and write a program, clockwall, that acts as a client of several clock servers at once, reading the times from each one and…
- [ ] Ex 8.2: Implement a concurrent File Transfer Protocol (FTP) server.
### 8.3 Example: Concurrent Echo Server
- [ ] program `ch8/reverb1`
- [ ] program `ch8/netcat2`
- [ ] program `ch8/reverb2`
### 8.4 Channels
- [ ] program `ch8/netcat3`
- [ ] program `ch8/pipeline1`
- [ ] program `ch8/pipeline2`
- [ ] program `ch8/pipeline3`
- [ ] Ex 8.3: In netcat3, the interface value conn has the concrete type *net.TCPConn, which represents a TCP connection.
### 8.5 Looping in Parallel
- [ ] program `ch8/thumbnail`
- [ ] Ex 8.4: Modify the reverb2 server to use a sync.WaitGroup per connection to count the number of active echo goroutines.
- [ ] Ex 8.5: Take an existing CPU-bound sequential program, such as the Mandelbrot program of Section 3.3 or the 3-D surface computation of Section 3.2, and execute its main loop…
### 8.6 Example: Concurrent Web Crawler
- [ ] program `ch8/crawl1`
- [ ] program `ch8/crawl2`
- [ ] program `ch8/crawl3`
- [ ] Ex 8.6: Add depth-limiting to the concurrent crawler.
- [ ] Ex 8.7: Write a concurrent program that creates a local mirror of a web site, fetching each reachable page and writing it to a directory on the local disk.
### 8.7 Multiplexing with select
- [ ] program `ch8/countdown1`
- [ ] program `ch8/countdown2`
- [ ] program `ch8/countdown3`
- [ ] Ex 8.8: Using a select statement, add a timeout to the echo server from Section 8.3 so that it disconnects any client that shouts nothing within 10 seconds.
### 8.8 Example: Concurrent Directory Traversal
- [ ] program `ch8/du1`
- [ ] program `ch8/du2`
- [ ] program `ch8/du3`
- [ ] Ex 8.9: Write a version of du that computes and periodically displays separate totals for each of the root directories.
### 8.9 Cancellation
- [ ] program `ch8/du4`
- [ ] Ex 8.10: HTTP requests may be cancelled by closing the optional Cancel channel in the http.Request struct.
- [ ] Ex 8.11: Following the approach of mirroredQuery in Section 8.4.4, implement a variant of fetch that requests several URLs concurrently.
### 8.10 Example: Chat Server
- [ ] program `ch8/chat`
- [ ] Ex 8.12: Make the broadcaster announce the current set of clients to each new arrival.
- [ ] Ex 8.13: Make the chat server disconnect idle clients, such as those that have sent no messages in the last five minutes.
- [ ] Ex 8.14: Change the chat server’s network protocol so that each client provides its name on entering.
- [ ] Ex 8.15: Failure of any client program to read data in a timely manner ultimately causes all clients to get stuck.

## Ch 9 · Concurrency with Shared Variables
### 9.1 Race Conditions
- [ ] program `ch9/bank1`
- [ ] Ex 9.1: Add a function Withdraw(amount int) bool to the gopl.io/ch9/bank1 program.
### 9.2 Mutual Exclusion: sync.Mutex
- [ ] program `ch9/bank2`
- [ ] program `ch9/bank3`
### 9.5 Lazy Initialization: sync.Once
- [ ] Ex 9.2: Rewrite the PopCount example from Section 2.6.2 so that it initializes the lookup table using sync.Once the first time it is needed.
### 9.7 Example: Concurrent Non-Blocking Cache
- [ ] program `ch9/memo1`
- [ ] program `ch9/memo2`
- [ ] program `ch9/memo3`
- [ ] program `ch9/memo4`
- [ ] program `ch9/memo5`
- [ ] Ex 9.3: Extend the Func type and the (*Memo).Get method so that callers may provide an optional done channel through which they can cancel the operation (§8.9).
### 9.8 Goroutines and Threads
- [ ] Ex 9.4: Construct a pipeline that connects an arbitrary number of goroutines with channels.
- [ ] Ex 9.5: Write a program with two goroutines that send messages back and forth over two unbuffered channels in ping-pong fashion.
- [ ] Ex 9.6: Measure how the performance of a compute-bound parallel program (see Exercise 8.5) varies with GOMAXPROCS.

## Ch 10 · Packages and the Go Tool
### 10.5 Blank Imports
- [ ] program `ch10/jpeg`
- [ ] Ex 10.1: Extend the jpeg program so that it converts any supported input format to any output format, using image.Decode to detect the input format and a flag to select the…
- [ ] Ex 10.2: Define a generic archive file-reading function capable of reading ZIP files (archive/zip) and POSIX tar files (archive/tar).
### 10.7 The Go Tool
- [ ] program `ch10/cross`
- [ ] Ex 10.3: Using fetch http://gopl.io/ch1/helloworld?go-get=1, find out which service hosts the code samples for this book.
- [ ] Ex 10.4: Construct a tool that reports the set of all packages in the workspace that transitively depend on the packages specified by the arguments.

## Ch 11 · Testing
### 11.2 Test Functions
- [ ] program `ch11/word1`
- [ ] program `ch11/word2`
- [ ] program `ch11/echo`
- [ ] program `ch11/storage1`
- [ ] program `ch11/storage2`
- [ ] Ex 11.1: Write tests for the charcount program in Section 4.3.
- [ ] Ex 11.2: Write a set of tests for IntSet (§6.5) that checks that its behavior after each operation is equivalent to a set based on built-in maps.
- [ ] Ex 11.3: TestRandomPalindromes only tests palindromes.
- [ ] Ex 11.4: Modify randomPalindrome to exercise IsPalindrome’s handling of punctuation and spaces.
- [ ] Ex 11.5: Extend TestSplit to use a table of inputs and expected outputs.
### 11.4 Benchmark Functions
- [ ] Ex 11.6: Write benchmarks to compare the PopCount implementation in Section 2.6.2 with your solutions to Exercise 2.4 and Exercise 2.5.
- [ ] Ex 11.7: Write benchmarks for Add, UnionWith, and other methods of *IntSet (§6.5) using large pseudo-random inputs.

## Ch 12 · Reflection
### 12.2 reflect.Type and reflect.Value
- [ ] program `ch12/format`
### 12.3 Display, a Recursive Value Printer
- [ ] program `ch12/display`
- [ ] Ex 12.1: Extend Display so that it can display maps whose keys are structs or arrays.
- [ ] Ex 12.2: Make display safe to use on cyclic data structures by bounding the number of steps it takes before abandoning the recursion.
### 12.4 Example: Encoding S-Expressions
- [ ] program `ch12/sexpr`
- [ ] Ex 12.3: Implement the missing cases of the encode function.
- [ ] Ex 12.4: Modify encode to pretty-print the S-expression in the style shown above.
- [ ] Ex 12.5: Adapt encode to emit JSON instead of S-expressions.
- [ ] Ex 12.6: Adapt encode so that, as an optimization, it does not encode a field whose value is the zero value of its type.
- [ ] Ex 12.7: Create a streaming API for the S-expression decoder, following the style of json.Decoder (§4.5).
### 12.6 Example: Decoding S-Expressions
- [ ] Ex 12.8: The sexpr.Unmarshal function, like json.Marshal, requires the complete input in a byte slice before it can begin decoding.
- [ ] Ex 12.9: Write a token-based API for decoding S-expressions, following the style of xml.Decoder (§7.14).
- [ ] Ex 12.10: Extend sexpr.Unmarshal to handle the booleans, floating-point numbers, and interfaces encoded by your solution to Exercise 12.3.
### 12.7 Accessing Struct Field Tags
- [ ] program `ch12/search`
- [ ] program `ch12/params`
- [ ] Ex 12.11: Write the corresponding Pack function.
- [ ] Ex 12.12: Extend the field tag notation to express parameter validity requirements.
- [ ] Ex 12.13: Modify the S-expression encoder (§12.4) and decoder (§12.6) so that they honor the sexpr:"..." field tag in a similar manner to encoding/json (§4.5).
### 12.8 Displaying the Methods of a Type
- [ ] program `ch12/methods`

## Ch 13 · Low-Level Programming
### 13.2 unsafe.Pointer
- [ ] program `ch13/unsafeptr`
### 13.3 Example: Deep Equivalence
- [ ] program `ch13/equal`
- [ ] Ex 13.1: Define a deep comparison function that considers numbers (of any type) equal if they differ by less than one part in a billion.
- [ ] Ex 13.2: Write a function that reports whether its argument is a cyclic data structure.
### 13.4 Calling C Code with cgo
- [ ] program `ch13/bzip`
- [ ] program `ch13/bzipper`
- [ ] Ex 13.3: Use sync.Mutex to make bzip2.writer safe for concurrent use by multiple goroutines.
- [ ] Ex 13.4: Depending on C libraries has its drawbacks.

## Log
- 2026-11-27: Tracker created. Book indexed: 13 chapters, 103 sections, 124 example programs, 135 exercises.
- 2026-11-28: Starting at Chapter 1. Decided: Go installed locally, pace TBD (measure over first rounds), extra time on concurrency (Ch 8–9).
