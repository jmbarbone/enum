# Enum verification

Enum verification

## Usage

``` r
match_enum(arg)
```

## Arguments

- arg:

  The argument to match with the enum

## Value

The matched enum value

## Examples

``` r
foo <- function(x = enum(1:3)) match_enum(x)
foo(1)
#> [1] 1
try(foo(0)) # errors
#> Error : '0' is not a valid enum value
```
