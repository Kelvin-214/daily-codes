-- video_notes.lua
-- VLC Lua extension: Add notes to video with persistent storage

-- Extension descriptor:
function descriptor()
    return {
        title = "Video Notes",
        version = "1.0",
        author = "MightBeKelvin + Laila",
        shortdesc = "Add notes to video timestamps",
        capabilities = {"input-listener", "meta-listener"}
    }
end

-- Globals:
notes = {}        -- stores notes as {timestamp = note}
json_file = "vlc_notes.json"  -- will save in VLC working dir

-- Activate extension:
function activate()
    load_notes()
    show_dialog()
end

-- Deactivate:
function deactivate()
    save_notes()
end

-- Menu dialog:
function show_dialog()
    dlg = vlc.dialog("Video Notes")

    dlg:add_label("Current time: ", 1, 1, 1, 1)
    time_label = dlg:add_label("0", 2, 1, 1, 1)

    dlg:add_button("Add Note", add_note, 1, 2, 2, 1)
    dlg:add_button("Refresh Notes", refresh_notes, 1, 3, 2, 1)

    note_list = dlg:add_textview("", 1, 4, 2, 5)

    update_timer()
end

-- Timer to update current time:
function update_timer()
    local input = vlc.object.input()
    if input then
        local time = vlc.var.get(input, "time")
        time_label:set_text(tostring(time))
    end
    vlc.misc.mwait(vlc.misc.mdate() + 500000) -- 0.5 sec
    if dlg then update_timer() end
end

-- Add note at current timestamp:
function add_note()
    local input = vlc.object.input()
    if not input then return end
    local time = vlc.var.get(input, "time")
    local note = vlc.dialogs.input("Enter note for timestamp " .. time .. ":")
    if note and note ~= "" then
        notes[time] = note
        refresh_notes()
        save_notes()
    end
end

-- Refresh note list display:
function refresh_notes()
    local text = ""
    for t,n in pairs(notes) do
        text = text .. string.format("Time: %s -> %s\n", t, n)
    end
    note_list:set_text(text)
end

-- Save notes to JSON file
function save_notes()
    local f = io.open(json_file, "w")
    if f then
        f:write("{\n")
        local first = true
        for t,n in pairs(notes) do
            if not first then f:write(",\n") end
            f:write(string.format('"%s": "%s"', t, n:gsub('"','\\"')))
            first = false
        end
        f:write("\n}")
        f:close()
    end
end

-- Load notes from JSON file:
function load_notes()
    local f = io.open(json_file, "r")
    if f then
        local content = f:read("*all")
        f:close()
        for t,n in string.gmatch(content, '"(.-)"%s*:%s*"(.-)"') do
            notes[tonumber(t)] = n
        end
    end
end


