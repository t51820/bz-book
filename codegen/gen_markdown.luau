--!strict
-- Uses lune features

local TagReference = require("./tag_reference")
local fs = require("@lune/fs")

function GenerateMarkdown(tag: string, data: TagReference.Tag): string
    local markdown: string = `+++\
title = "{tag}"\
weight = 1\
+++\
\
**{tag}**: {data.Description}\
<!-- more -->\
\
## Attributes\
\
`
    local numAttributes = 0
    for attr, attrData in data.Attributes do
        numAttributes += 1
        markdown ..= `- \`{attr}\` - \`{attrData.Type}\` {attrData.Description} ({if attrData.CanBeEdited then "Editable" else "Not editable"})\n`
    end
    if numAttributes == 0 then
        markdown ..= `<no attributes>`
    end
    return markdown
end

function GenerateTagsMarkdown(tags: TagReference.Tags): { [string]: string }
    local generated = {}
    for tag, data in tags do
        generated[tag] = GenerateMarkdown(tag, data)
    end
    return generated
end

function PrintTagsMarkdown(tags: TagReference.Tags)
    local generated = GenerateTagsMarkdown(tags)
    for tag, markdown in generated do
        print(markdown)
    end
end

function WriteTagsMarkdown(tags: TagReference.Tags)
    local generated = GenerateTagsMarkdown(tags)
    for tag, markdown in generated do
        fs.writeFile(`content/chapter99/{tag}.md`, markdown)
    end
end

PrintTagsMarkdown(TagReference.Tags)
WriteTagsMarkdown(TagReference.Tags)
