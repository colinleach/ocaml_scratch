# Instructions

In this exercise you will be processing lines from a log file.

Each log line is a string with the format `"[<LEVEL>]: <MESSAGE>"`, such as `"[ERROR]: Disk full"`.
There is always exactly one space after the colon, and the message runs to the end of the line.

There are three log levels:

- `INFO`
- `WARNING`
- `ERROR`

All strings in this exercise use only English letters, digits and punctuation.

## 1. Get the log level from a log line

Define the function `log_level`, of type `string -> string`.
It takes a log line, and returns its log level, in upper case as in the line:

```ocaml
log_level "[ERROR]: Invalid operation" (* => "ERROR" *)
```

## 2. Get the message from a log line

Define the function `message`, of type `string -> string`.
It takes a log line, and returns its message:

```ocaml
message "[ERROR]: Invalid operation" (* => "Invalid operation" *)
```

The message can contain any characters, including more colons.

## 3. Reformat a log line

Define the function `reformat`, of type `string -> string`.
It takes a log line, and returns it with the message first, then the log level in lower case and in parentheses:

```ocaml
reformat "[INFO]: Operation completed" (* => "Operation completed (info)" *)
```

## 4. Convert to the short format

Another program reads logs in a shorter format, with a number in place of the log level, then a colon, then the message.
There is no space after the colon.

| Level     | Number |
| --------- | ------ |
| `INFO`    | 1      |
| `WARNING` | 2      |
| `ERROR`   | 3      |

Define the function `short_format`, of type `string -> string`.
It takes a log line, and returns it in the short format:

```ocaml
short_format "[ERROR]: Invalid operation" (* => "3:Invalid operation" *)
```

## 5. Convert back to the long format

Define the function `long_format`, of type `string -> string`.
It takes a log line in the short format, and returns it in the original format:

```ocaml
long_format "2:Disk almost full" (* => "[WARNING]: Disk almost full" *)
```
