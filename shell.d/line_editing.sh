if [ -n "$ZSH_VERSION" ]; then
  # Auto-escape shell-special characters (?, &, *, etc.) while typing a URL,
  # so `curl https://x.com/?a=1&b=2` doesn't get globbed or backgrounded.
  autoload -U url-quote-magic
  zle -N self-insert url-quote-magic

  # Pasted text skips self-insert, so without this pasted URLs aren't escaped.
  autoload -U bracketed-paste-magic
  zle -N bracketed-paste bracketed-paste-magic
fi
