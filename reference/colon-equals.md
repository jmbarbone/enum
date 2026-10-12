# Walrus operator

Walrus operator

## Usage

``` r
`:=`(sym, val)
```

## Arguments

- sym:

  The symbol to assign to

- val:

  The value to assign

## Value

The assigned value

## Examples

``` r
something <- function(name, value) {
  structure(list(value), class = name, calls = sys.calls())
}
Thing := something(1)
class(Thing)
#> [1] "Thing"
attr(Thing, "calls")
#> [[1]]
#> pkgdown::build_site_github_pages(new_process = FALSE, install = FALSE)
#> 
#> [[2]]
#> build_site(pkg, preview = FALSE, install = install, new_process = new_process, 
#>     ...)
#> 
#> [[3]]
#> build_site_local(pkg = pkg, examples = examples, run_dont_run = run_dont_run, 
#>     seed = seed, lazy = lazy, override = override, preview = preview, 
#>     devel = devel, quiet = quiet)
#> 
#> [[4]]
#> build_reference(pkg, lazy = lazy, examples = examples, run_dont_run = run_dont_run, 
#>     seed = seed, override = override, preview = FALSE, devel = devel)
#> 
#> [[5]]
#> unwrap_purrr_error(purrr::map(topics, build_reference_topic, 
#>     pkg = pkg, lazy = lazy, examples_env = examples_env, run_dont_run = run_dont_run))
#> 
#> [[6]]
#> withCallingHandlers(code, purrr_error_indexed = function(err) {
#>     cnd_signal(err$parent)
#> })
#> 
#> [[7]]
#> purrr::map(topics, build_reference_topic, pkg = pkg, lazy = lazy, 
#>     examples_env = examples_env, run_dont_run = run_dont_run)
#> 
#> [[8]]
#> map_("list", .x, .f, ..., .progress = .progress)
#> 
#> [[9]]
#> with_indexed_errors(i = i, names = names, error_call = .purrr_error_call, 
#>     call_with_cleanup(map_impl, environment(), .type, .progress, 
#>         n, names, i))
#> 
#> [[10]]
#> withCallingHandlers(expr, error = function(cnd) {
#>     if (i == 0L) {
#>     }
#>     else {
#>         message <- c(i = "In index: {i}.")
#>         if (!is.null(names) && !is.na(names[[i]]) && names[[i]] != 
#>             "") {
#>             name <- names[[i]]
#>             message <- c(message, i = "With name: {name}.")
#>         }
#>         else {
#>             name <- NULL
#>         }
#>         cli::cli_abort(message, location = i, name = name, parent = cnd, 
#>             call = error_call, class = "purrr_error_indexed")
#>     }
#> })
#> 
#> [[11]]
#> call_with_cleanup(map_impl, environment(), .type, .progress, 
#>     n, names, i)
#> 
#> [[12]]
#> .f(.x[[i]], ...)
#> 
#> [[13]]
#> withCallingHandlers(data_reference_topic(topic, pkg, examples_env = examples_env, 
#>     run_dont_run = run_dont_run), error = function(err) {
#>     cli::cli_abort("Failed to parse Rd in {.file {topic$file_in}}", 
#>         parent = err, call = quote(build_reference()))
#> })
#> 
#> [[14]]
#> data_reference_topic(topic, pkg, examples_env = examples_env, 
#>     run_dont_run = run_dont_run)
#> 
#> [[15]]
#> run_examples(tags$tag_examples[[1]], env = if (is.null(examples_env)) NULL else new.env(parent = examples_env), 
#>     topic = tools::file_path_sans_ext(topic$file_in), run_dont_run = run_dont_run)
#> 
#> [[16]]
#> highlight_examples(code, topic, env = env)
#> 
#> [[17]]
#> downlit::evaluate_and_highlight(code, fig_save = fig_save_topic, 
#>     env = eval_env, output_handler = handler)
#> 
#> [[18]]
#> evaluate::evaluate(code, child_env(env), new_device = TRUE, output_handler = output_handler)
#> 
#> [[19]]
#> withRestarts(with_handlers({
#>     for (expr in tle$exprs) {
#>         ev <- withVisible(eval(expr, envir))
#>         watcher$capture_plot_and_output()
#>         watcher$print_value(ev$value, ev$visible, envir)
#>     }
#>     TRUE
#> }, handlers), eval_continue = function() TRUE, eval_stop = function() FALSE)
#> 
#> [[20]]
#> withRestartList(expr, restarts)
#> 
#> [[21]]
#> withOneRestart(withRestartList(expr, restarts[-nr]), restarts[[nr]])
#> 
#> [[22]]
#> doWithOneRestart(return(expr), restart)
#> 
#> [[23]]
#> withRestartList(expr, restarts[-nr])
#> 
#> [[24]]
#> withOneRestart(expr, restarts[[1L]])
#> 
#> [[25]]
#> doWithOneRestart(return(expr), restart)
#> 
#> [[26]]
#> with_handlers({
#>     for (expr in tle$exprs) {
#>         ev <- withVisible(eval(expr, envir))
#>         watcher$capture_plot_and_output()
#>         watcher$print_value(ev$value, ev$visible, envir)
#>     }
#>     TRUE
#> }, handlers)
#> 
#> [[27]]
#> eval(call)
#> 
#> [[28]]
#> eval(call)
#> 
#> [[29]]
#> withCallingHandlers(code, message = function (cnd) 
#> {
#>     watcher$capture_plot_and_output()
#>     if (on_message$capture) {
#>         watcher$push(cnd)
#>     }
#>     if (on_message$silence) {
#>         invokeRestart("muffleMessage")
#>     }
#> }, warning = function (cnd) 
#> {
#>     if (getOption("warn") >= 2 || getOption("warn") < 0) {
#>         return()
#>     }
#>     watcher$capture_plot_and_output()
#>     if (on_warning$capture) {
#>         cnd <- sanitize_call(cnd)
#>         watcher$push(cnd)
#>     }
#>     if (on_warning$silence) {
#>         invokeRestart("muffleWarning")
#>     }
#> }, error = function (cnd) 
#> {
#>     watcher$capture_plot_and_output()
#>     cnd <- sanitize_call(cnd)
#>     watcher$push(cnd)
#>     switch(on_error, continue = invokeRestart("eval_continue"), 
#>         stop = invokeRestart("eval_stop"), error = NULL)
#> })
#> 
#> [[30]]
#> withVisible(eval(expr, envir))
#> 
#> [[31]]
#> eval(expr, envir)
#> 
#> [[32]]
#> eval(expr, envir)
#> 
#> [[33]]
#> something(1, name = "Thing")
#> 
```
