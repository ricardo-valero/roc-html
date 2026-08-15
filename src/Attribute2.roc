module [
    Attribute,
    attribute,
    construct,
    accept,
    href,
]

Attribute : [Attribute Str Str]

## Define a non-standard attribute.
## You can use this to add attributes that are not already supported.
attribute : Str -> (Str -> Attribute)
attribute = |attr_name|
    |attr_value| Attribute(attr_name, attr_value)

Variant : [
    Accept,
    AcceptCharset,
    Accesskey,
    Action,
    Align,
    Allow,
    Alt,
    Async,
    Autocapitalize,
    Autocomplete,
    Autofocus,
    Autoplay,
    Background,
    Bgcolor,
    Border,
    Buffered,
    Capture,
    Challenge,
    Charset,
    Checked,
    Cite,
    Class,
    Code,
    Codebase,
    Color,
    Cols,
    Colspan,
    Content,
    Contenteditable,
    Contextmenu,
    Controls,
    Coords,
    Crossorigin,
    Csp,
    Data,
    Datetime,
    Decoding,
    Default,
    Defer,
    Dir,
    Dirname,
    Disabled,
    Download,
    Draggable,
    Enctype,
    Enterkeyhint,
    For,
    Form,
    Formaction,
    Formenctype,
    Formmethod,
    Formnovalidate,
    Formtarget,
    Headers,
    Height,
    Hidden,
    High,
    Href,
    Hreflang,
    HttpEquiv,
    Icon,
    Id,
    Importance,
    Inputmode,
    Integrity,
    Intrinsicsize,
    Ismap,
    Itemprop,
    Keytype,
    Kind,
    Label,
    Lang,
    Language,
    List,
    Loading,
    Loop,
    Low,
    Manifest,
    Max,
    Maxlength,
    Media,
    Method,
    Min,
    Minlength,
    Multiple,
    Muted,
    Name,
    Novalidate,
    Open,
    Optimum,
    Pattern,
    Ping,
    Placeholder,
    Poster,
    Preload,
    Radiogroup,
    Readonly,
    Referrerpolicy,
    Rel,
    Required,
    Reversed,
    Role,
    Rows,
    Rowspan,
    Sandbox,
    Scope,
    Scoped,
    Selected,
    Shape,
    Size,
    Sizes,
    Slot,
    Span,
    Spellcheck,
    Src,
    Srcdoc,
    Srclang,
    Srcset,
    Start,
    Step,
    Style,
    Summary,
    Tabindex,
    Target,
    Title,
    Translate,
    Type,
    Usemap,
    Value,
    Width,
    Wrap,
]

construct : Variant -> (Str -> Attribute)
construct = |variant|
    attribute(
        when variant is
            Accept -> "accept"
            AcceptCharset -> "accept-charset"
            Accesskey -> "accesskey"
            Action -> "action"
            Align -> "align"
            Allow -> "allow"
            Alt -> "alt"
            Async -> "async"
            Autocapitalize -> "autocapitalize"
            Autocomplete -> "autocomplete"
            Autofocus -> "autofocus"
            Autoplay -> "autoplay"
            Background -> "background"
            Bgcolor -> "bgcolor"
            Border -> "border"
            Buffered -> "buffered"
            Capture -> "capture"
            Challenge -> "challenge"
            Charset -> "charset"
            Checked -> "checked"
            Cite -> "cite"
            Class -> "class"
            Code -> "code"
            Codebase -> "codebase"
            Color -> "color"
            Cols -> "cols"
            Colspan -> "colspan"
            Content -> "content"
            Contenteditable -> "contenteditable"
            Contextmenu -> "contextmenu"
            Controls -> "controls"
            Coords -> "coords"
            Crossorigin -> "crossorigin"
            Csp -> "csp"
            Data -> "data"
            Datetime -> "datetime"
            Decoding -> "decoding"
            Default -> "default"
            Defer -> "defer"
            Dir -> "dir"
            Dirname -> "dirname"
            Disabled -> "disabled"
            Download -> "download"
            Draggable -> "draggable"
            Enctype -> "enctype"
            Enterkeyhint -> "enterkeyhint"
            For -> "for"
            Form -> "form"
            Formaction -> "formaction"
            Formenctype -> "formenctype"
            Formmethod -> "formmethod"
            Formnovalidate -> "formnovalidate"
            Formtarget -> "formtarget"
            Headers -> "headers"
            Height -> "height"
            Hidden -> "hidden"
            High -> "high"
            Href -> "href"
            Hreflang -> "hreflang"
            HttpEquiv -> "http-equiv"
            Icon -> "icon"
            Id -> "id"
            Importance -> "importance"
            Inputmode -> "inputmode"
            Integrity -> "integrity"
            Intrinsicsize -> "intrinsicsize"
            Ismap -> "ismap"
            Itemprop -> "itemprop"
            Keytype -> "keytype"
            Kind -> "kind"
            Label -> "label"
            Lang -> "lang"
            Language -> "language"
            List -> "list"
            Loading -> "loading"
            Loop -> "loop"
            Low -> "low"
            Manifest -> "manifest"
            Max -> "max"
            Maxlength -> "maxlength"
            Media -> "media"
            Method -> "method"
            Min -> "min"
            Minlength -> "minlength"
            Multiple -> "multiple"
            Muted -> "muted"
            Name -> "name"
            Novalidate -> "novalidate"
            Open -> "open"
            Optimum -> "optimum"
            Pattern -> "pattern"
            Ping -> "ping"
            Placeholder -> "placeholder"
            Poster -> "poster"
            Preload -> "preload"
            Radiogroup -> "radiogroup"
            Readonly -> "readonly"
            Referrerpolicy -> "referrerpolicy"
            Rel -> "rel"
            Required -> "required"
            Reversed -> "reversed"
            Role -> "role"
            Rows -> "rows"
            Rowspan -> "rowspan"
            Sandbox -> "sandbox"
            Scope -> "scope"
            Scoped -> "scoped"
            Selected -> "selected"
            Shape -> "shape"
            Size -> "size"
            Sizes -> "sizes"
            Slot -> "slot"
            Span -> "span"
            Spellcheck -> "spellcheck"
            Src -> "src"
            Srcdoc -> "srcdoc"
            Srclang -> "srclang"
            Srcset -> "srcset"
            Start -> "start"
            Step -> "step"
            Style -> "style"
            Summary -> "summary"
            Tabindex -> "tabindex"
            Target -> "target"
            Title -> "title"
            Translate -> "translate"
            Type -> "type"
            Usemap -> "usemap"
            Value -> "value"
            Width -> "width"
            Wrap -> "wrap",
    )

accept : Str -> Attribute
accept = construct Accept

href : Str -> Attribute
href = construct Href
