module [Tag, construct]

Tag : [
    Area,
    Base,
    Br,
    Col,
    Embed,
    Hr,
    Img,
    Input,
    Link,
    Meta,
    Source,
    Track,
    Wbr,
]

construct : Tag -> Str
construct = |variant|
    when variant is
        Base -> "base"
        Link -> "link"
        Meta -> "meta"
        Embed -> "embed"
        Source -> "source"
        Input -> "input"
        Area -> "area"
        Img -> "img"
        Track -> "track"
        Br -> "br"
        Wbr -> "wbr"
        Col -> "col"
        Hr -> "hr"
