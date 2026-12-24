# insert-links-and-images

## Installation

Using nix with flakes, run
```
nix profile add github:ericjohannesson/insert-links-and-images
```

## Usage

Running
```
insert-links-and-images PATH-TO-HTML-FILE
```
or, alternatively,
```
cat PATH-TO-HTML-FILE | insert-links-and-images
```

prints to stdout the result of, in the html file, replacing every occurrence of

- 
  ```
  <PROTO://ADDRESS>
  ```
  with
  ```
  <a class="inserted_url_link" href="PROTO://ADDRESS">ADDRESS</a>
  ```
  where `PROTO` is either `http` or `https`,

-
  ```
  <mailto:EMAIL-ADDRESS>
  ```
  with
  ```
  <a class="inserted_mailto_link" href="mailto:EMAIL-ADDRESS">EMAIL-ADDRESS<\/a>
  ```

  and

-
  ```
  <PREFIX.SUFFIX>
  ```
  with
  ```
  <img class="inserted_image" alt="PREFIX.SUFFIX" src="PREFIX.SUFFIX">
  ```
  where `SUFFIX` is either of `jpg`, `png`, `svg`, `webp`, or `gif`.


