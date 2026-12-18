# Pure-Janet JetBrains-style language intelligence for kotlin.

(def- kotlin-keywords ["abstract" "actual" "annotation" "as" "break" "by" "catch" "class" "companion" "const" "constructor" "continue" "crossinline" "data" "do" "else" "enum" "expect" "external" "false" "final" "finally" "for" "fun" "if" "import" "in" "infix" "init" "inline" "inner" "interface" "internal" "is" "lateinit" "noinline" "null" "object" "open" "operator" "out" "override" "package" "private" "protected" "public" "reified" "return" "sealed" "super" "suspend" "this" "throw" "true" "try" "typealias" "val" "var" "vararg" "when" "where" "while"])
(def- kotlin-stdlib ["println" "listOf" "mutableListOf" "mapOf" "mutableMapOf" "setOf" "require" "check" "error" "TODO" "also" "apply" "let" "run" "with"])
(def- kotlin-symbol-rules [["fun " "function"] ["suspend fun " "function"] ["class " "class"] ["data class " "struct"] ["sealed class " "class"] ["interface " "interface"] ["object " "module"] ["enum class " "enum"] ["package " "module"]])
(def- kotlin-import-prefixes ["import "])

(lang-intel/define "kotlin"
  {:keywords kotlin-keywords
    :completions (janet-intel/context-completions "kotlin" kotlin-stdlib)
    :formatter (fn [text &] (janet-format/brace text {:indent 4}))
    :analyze (fn [buf path text]
               (janet-intel/analyze-text "kotlin" buf path text kotlin-symbol-rules kotlin-import-prefixes))
    :hover (janet-intel/hover-with-ast "kotlin")
    :inspections [(janet-intel/todo-inspection "kotlin")
                  (janet-intel/trailing-ws-inspection "kotlin")]
    :intentions [(janet-intel/flip-eq-intention "kotlin")
                 (janet-intel/doc-comment-intention "kotlin" "//")]})
