--!strict
-- Uses lune features

local TagReference = require("./tag_reference")
local fs = require("@lune/fs")

function GenerateMarkdown(tag: string, data: TagReference.Tag): string
    local markdown: string = `# {tag}\
\
{data.Description}\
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

function GetTagDestination(tag: string): string
    return `src/map-making/tag-reference/generated/{tag}.md`
end

function GetDirectoryDestination(tag: string): string
    return `map-making/tag-reference/generated/{tag}.md`
end

function GenerateDirectory(tags: TagReference.Tags): string
    -- Sort alphabetically
    local sortedTags = {}
    for tag, _ in tags do
        table.insert(sortedTags, tag)
    end
    table.sort(sortedTags)

    -- Gen directory
    local str = ""
    for _, tag in sortedTags do
        str ..= `  - [{tag}]({GetDirectoryDestination(tag)})\n`
    end
    str = str:gsub("%s+$", "")
    return str
end

function PrintTagsMarkdown(tags: TagReference.Tags)
    -- Print generated tags
    local generated = GenerateTagsMarkdown(tags)
    for tag, markdown in generated do
        print(`<!-- Tag: {tag} Destination: {GetTagDestination(tag)} -->`)
        print(markdown)
        print(`<!-- End {tag} -->`)
    end

    -- Print directory
    print('<!-- Directory -->')
    print(GenerateDirectory(tags))
    print('<!-- End directory -->')
end

function WriteTagsMarkdown(tags: TagReference.Tags)
    -- Write individual tag documentation to their own files
    local generated = GenerateTagsMarkdown(tags)
    for tag, markdown in generated do
        fs.writeFile(GetTagDestination(tag), markdown)
    end

    -- Write summary
    fs.writeFile("src/SUMMARY.md", fs.readFile("src/DIRECTORY.md") .. GenerateDirectory(tags))
end

PrintTagsMarkdown(TagReference.Tags)
WriteTagsMarkdown(TagReference.Tags)
