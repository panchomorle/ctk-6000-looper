-- CTK6000_AutoArm_Sync.lua
-- Companion ReaScript for CTK6000_Looper.jsfx (Ticket 08)
--
-- Automatically sets REAPER Record Arm (I_RECARM) on source tracks that send
-- audio to the currently selected looper track's input channel pair:
--   * Shared "Bus 1/2" mode (input_mode == 0): arms sends targeting dst_chan == 0 (ch 1/2),
--     unarms dedicated-pair sends (dst_chan > 0) targeting the looper track.
--   * Dedicated "In X/Y" mode (input_mode == 1): arms sends targeting dst_chan == sel_track * 2,
--     unarms other audio sends targeting the looper track.
--   * Unrelated tracks that do not send to the looper track are NEVER modified.
--   * When Auto-Arm is toggled OFF in the JSFX (gmem[1] == 0), this script stops
--     modifying any track arm states immediately.

local GMEM_NS = "CTK6000_Looper"
reaper.gmem_attach(GMEM_NS)

local last_seq = -1
local last_key = ""
local initialized_unarm = false

local function find_looper_track()
  local track_count = reaper.CountTracks(0)
  for i = 0, track_count - 1 do
    local tr = reaper.GetTrack(0, i)
    local fx_count = reaper.TrackFX_GetCount(tr)
    for fx = 0, fx_count - 1 do
      local _, fx_name = reaper.TrackFX_GetFXName(tr, fx, "")
      local low = fx_name and fx_name:lower() or ""
      if low:find("ctk6000_looper", 1, true) or low:find("ctk-6000 12-track live looper", 1, true) then
        return tr
      end
    end
  end
  return nil
end

local function sync_source_tracks(looper_tr, sel_track, input_mode, is_midi)
  local target_dst = (is_midi == 1) and -999 or ((input_mode == 1) and (sel_track * 2) or 0)
  local track_count = reaper.CountTracks(0)

  for i = 0, track_count - 1 do
    local src_tr = reaper.GetTrack(0, i)
    if src_tr ~= looper_tr then
      local num_sends = reaper.GetTrackNumSends(src_tr, 0) -- 0 = sends
      local sends_to_looper = false
      local matches_target = false

      for s = 0, num_sends - 1 do
        local dest_tr = reaper.GetTrackSendInfo_Value(src_tr, 0, s, "P_DESTTRACK")
        if dest_tr == looper_tr then
          local dst_chan = math.floor(reaper.GetTrackSendInfo_Value(src_tr, 0, s, "I_DSTCHAN"))
          -- Ignore MIDI-only sends (dst_chan == -1)
          if dst_chan >= 0 then
            sends_to_looper = true
            local base_chan = dst_chan & 1023
            if base_chan == target_dst then
              matches_target = true
            end
          end
        end
      end

      if sends_to_looper then
        local cur_arm = math.floor(reaper.GetMediaTrackInfo_Value(src_tr, "I_RECARM"))
        local want_arm = matches_target and 1 or 0
        if cur_arm ~= want_arm then
          reaper.SetMediaTrackInfo_Value(src_tr, "I_RECARM", want_arm)
        end
      end
    end
  end
end

local function main_loop()
  local active = reaper.gmem_read(0)
  local auto_arm = reaper.gmem_read(1)
  local sel_track = math.floor(reaper.gmem_read(2))
  local input_mode = math.floor(reaper.gmem_read(3))
  local is_midi = math.floor(reaper.gmem_read(4))
  local seq = reaper.gmem_read(5)

  if active == 1 and auto_arm == 1 and seq ~= last_seq then
    last_seq = seq
    local key = string.format("%d:%d:%d", sel_track, input_mode, is_midi)
    if not initialized_unarm then
      initialized_unarm = true
      last_key = key
      local looper_tr = find_looper_track()
      if looper_tr then
        sync_source_tracks(looper_tr, -1, 1, 1)
      end
    elseif key ~= last_key then
      last_key = key
      local looper_tr = find_looper_track()
      if looper_tr then
        sync_source_tracks(looper_tr, sel_track, input_mode, is_midi)
      end
    end
  elseif auto_arm == 0 then
    last_key = ""
    initialized_unarm = false
  end

  reaper.defer(main_loop)
end

main_loop()
