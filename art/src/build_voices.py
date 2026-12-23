"""Speaks every line in the game into game/voices, one small file per line.

    python art/src/build_voices.py FOLDER_WITH_KOKORO [--all] [--list] [--part 1/3]

Lines are read straight out of the game's scripts, so run this again after changing any words.
A real recording always wins: put it at game/voices/<key>.ogg and add the key to art/voice/recorded.txt.
--list prints every line with its key.

The voice maker is Kokoro 82M (Apache 2.0): kokoro-v1.0.onnx and voices-v1.0.bin from
github.com/thewh1teagle/kokoro-onnx, release model-files-v1.0. Needs kokoro-onnx, soundfile and ffmpeg.
"""
import glob, hashlib, os, re, subprocess, sys, tempfile

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '../..')
OUT = os.path.join(ROOT, 'game/voices')

NOSE = 'equalizer=f=1250:t=q:w=1.1:g=5,equalizer=f=300:t=q:w=1:g=-4'


def up(k):
    """Higher and smaller, at the same speed."""
    return f'asetrate={int(24000 * k)},aresample=24000,atempo={1 / k:.4f}'


GOO = 'chorus=0.7:0.6:18:0.35:3.1:1.6'
HALL = 'aecho=0.8:0.6:60|130:0.35|0.22'
PA = 'highpass=f=420,lowpass=f=3200,aecho=0.8:0.7:110|240:0.45|0.25'
SET = 'highpass=f=350,lowpass=f=2900,asoftclip=type=tanh:threshold=0.6'
PHONE = 'highpass=f=500,lowpass=f=2500,asoftclip=type=tanh:threshold=0.45'
# who: ({voice: share}, speed, the sound of them)
CAST = {
    'Norb': ({'am_puck': 0.55, 'am_echo': 0.45}, 1.06, up(1.05) + ',' + NOSE),
    'Mom': ({'af_sarah': 0.5, 'bf_emma': 0.2, 'af_bella': 0.3}, 1.04, up(0.95)),
    'Mrs. Hendershot': ({'bf_isabella': 0.5, 'af_nova': 0.5}, 0.95, up(0.93) + ',tremolo=f=6:d=0.14'),
    'Sheriff Buckley': ({'am_onyx': 0.6, 'am_santa': 0.4}, 0.92, 'anull'),
    'Gus': ({'am_santa': 0.7, 'am_adam': 0.3}, 0.84, up(0.92)),
    'Wanda': ({'af_bella': 0.6, 'af_aoede': 0.4}, 0.96, 'anull'),
    'Kiran': ({'am_liam': 0.7, 'am_michael': 0.3}, 1.05, 'anull'),
    'Dot': ({'af_alloy': 0.8, 'af_river': 0.2}, 0.9, 'anull'),
    'Ms. Quill': ({'bf_alice': 0.7, 'af_nicole': 0.3}, 0.95, 'anull'),
    'Brad': ({'am_fenrir': 0.7, 'am_puck': 0.3}, 1.14, up(1.02)),
    'Regular Steve': ({'am_michael': 0.5, 'am_adam': 0.5}, 0.86, up(0.94) + ',tremolo=f=38:d=0.3'),
    'Cow 47': ({'af_kore': 0.6, 'af_alloy': 0.4}, 0.92, up(0.84)),
    'Plorb': ({'bm_fable': 0.7, 'am_puck': 0.3}, 1.08, up(1.2) + ',' + GOO),
    'Guard': ({'bm_daniel': 0.7, 'bm_lewis': 0.3}, 0.95, up(1.12) + ',' + GOO),
    'Blurna': ({'am_onyx': 1.0}, 0.85, up(0.82) + ',' + GOO),
    'Vleem': ({'bf_lily': 0.7, 'af_sky': 0.3}, 1.05, up(1.2) + ',' + GOO),
    'Vleem 2': ({'bm_george': 0.7, 'am_eric': 0.3}, 0.98, up(1.24) + ',' + GOO),
    'Vleem 3': ({'af_jessica': 0.8, 'af_sky': 0.2}, 1.12, up(1.22) + ',' + GOO),
    'Little Vleem': ({'af_sky': 0.6, 'af_jessica': 0.4}, 1.05, up(1.5) + ',' + GOO),
    'Glorna': ({'bf_emma': 0.6, 'bf_lily': 0.4}, 1.0, up(1.13) + ',' + GOO),
    'Zib': ({'am_echo': 0.5, 'am_liam': 0.5}, 1.1, up(1.2) + ',' + NOSE + ',' + GOO),
    'The Auditor': ({'bm_lewis': 0.6, 'bm_george': 0.4}, 0.86, up(0.84) + ',' + HALL),
    'Loudspeaker': ({'af_sky': 0.5, 'bf_alice': 0.5}, 0.94, up(1.1) + ',' + PA),
}
CAST.update({
    'Agent Beige': ({'am_eric': 0.6, 'am_michael': 0.4}, 0.95, 'anull'),
    'Agent Taupe': ({'am_echo': 0.5, 'bm_daniel': 0.5}, 0.98, up(1.04)),
    'Agent Khaki': ({'am_eric': 0.5, 'am_onyx': 0.5}, 0.9, 'anull'),
    'Agent Ecru': ({'af_kore': 0.5, 'bf_alice': 0.5}, 0.92, 'anull'),
    'The Mattress King': ({'am_eric': 0.4, 'am_adam': 0.6}, 0.88, up(0.98)),
    'The Mattress Queen': ({'af_nova': 0.6, 'bf_emma': 0.4}, 0.96, up(0.97)),
    'Desmond': ({'bm_george': 0.6, 'am_onyx': 0.4}, 0.9, 'anull'),
    'Ranger Pip': ({'af_heart': 0.7, 'af_sky': 0.3}, 1.12, up(1.05)),
    'Carl': ({'am_adam': 0.6, 'am_santa': 0.4}, 0.88, up(0.97)),
    'Bird Man': ({'am_fenrir': 0.5, 'am_onyx': 0.5}, 1.0, up(0.95)),
    'Soup Man': ({'bm_fable': 0.5, 'am_liam': 0.5}, 0.95, up(0.97)),
    'Kevin': ({'am_michael': 0.5, 'am_santa': 0.5}, 0.9, up(0.98)),
    'Reginald': ({'bm_george': 0.7, 'bm_lewis': 0.3}, 0.88, 'anull'),
    'Tammy': ({'af_bella': 0.4, 'af_jessica': 0.6}, 1.02, up(1.02)),
    'Hank': ({'am_adam': 0.7, 'am_fenrir': 0.3}, 0.95, up(0.93)),
    'Santa': ({'am_santa': 1.0}, 0.86, up(0.92)),
    'Gary': ({'am_michael': 0.4, 'am_liam': 0.6}, 0.92, up(0.96)),
    'Night Guard Phil': ({'am_adam': 0.5, 'am_michael': 0.5}, 0.92, up(0.96)),
    'Night Guard Bill': ({'am_onyx': 0.6, 'am_liam': 0.4}, 0.95, 'anull'),
    'Ms. Toque': ({'bf_emma': 0.6, 'af_nova': 0.4}, 0.92, up(0.94)),
    'Late Visitor': ({'af_heart': 0.6, 'bf_lily': 0.4}, 0.96, 'anull'),
    'Gate Vleem': ({'af_bella': 0.6, 'af_sky': 0.4}, 1.12, up(1.18) + ',' + GOO),
    'Ride Vleem': ({'am_puck': 0.7, 'am_eric': 0.3}, 1.14, up(1.2) + ',' + GOO),
    'Line Vleem': ({'bf_isabella': 0.7, 'bf_emma': 0.3}, 0.86, up(1.12) + ',' + GOO),
    'Lawn Vleem': ({'am_michael': 0.6, 'bm_lewis': 0.4}, 1.06, up(1.16) + ',' + GOO),
    'Fry Vleem': ({'am_liam': 0.6, 'am_echo': 0.4}, 1.04, up(1.22) + ',' + GOO),
    'Director Vlan': ({'bm_fable': 0.5, 'bm_george': 0.5}, 1.1, up(1.12) + ',' + GOO),
    'Norb #1': ({'am_adam': 0.6, 'am_onyx': 0.4}, 0.9, up(1.1) + ',' + NOSE + ',' + GOO),
    'Norb #2': ({'am_fenrir': 0.6, 'am_eric': 0.4}, 0.98, up(1.24) + ',' + NOSE + ',' + GOO),
    'Norb #3': ({'am_puck': 0.5, 'bm_daniel': 0.5}, 0.95, up(1.3) + ',' + GOO),
    'Judge Pike': ({'bm_george': 0.5, 'am_onyx': 0.5}, 0.9, 'anull'),
    'Skullcrusher': ({'bf_isabella': 0.5, 'af_nova': 0.5}, 0.95, up(0.93) + ',tremolo=f=6:d=0.14'),
    'Brad, level one': ({'am_fenrir': 0.7, 'am_puck': 0.3}, 1.14, up(1.02)),
    'Not The Sheriff': ({'am_onyx': 0.6, 'am_santa': 0.4}, 0.92, 'anull'),
    'The Chair': ({'am_liam': 0.7, 'am_michael': 0.3}, 1.0, 'anull'),
    'The Barmaid (Norb)': ({'am_puck': 0.55, 'am_echo': 0.45}, 1.06, up(1.34) + ',' + NOSE),
    'The Guard (Norb)': ({'am_puck': 0.55, 'am_echo': 0.45}, 1.0, up(0.86) + ',' + NOSE),
    'The Old Man (Norb)': ({'am_puck': 0.55, 'am_echo': 0.45}, 0.84, up(0.97) + ',' + NOSE + ',tremolo=f=7:d=0.45'),
    'The Twin (Norb)': ({'am_puck': 0.55, 'am_echo': 0.45}, 0.88, up(1.1) + ',' + NOSE + ',tremolo=f=8:d=0.45'),
    'The Triplet (Norb)': ({'am_puck': 0.55, 'am_echo': 0.45}, 1.2, up(1.22) + ',' + NOSE + ',tremolo=f=9:d=0.4'),
    'The Troll (Norb)': ({'am_puck': 0.55, 'am_echo': 0.45}, 0.92, up(0.76) + ',' + NOSE),
    'The Dragon (Norb)': ({'am_puck': 0.55, 'am_echo': 0.45}, 0.9, up(0.7) + ',' + NOSE + ',aecho=0.8:0.7:70|130:0.5|0.35'),
    'Lorraine': ({'af_bella': 0.5, 'af_nova': 0.5}, 1.02, up(1.06)),
    'Duane': ({'am_onyx': 0.5, 'am_michael': 0.5}, 0.94, up(0.93)),
    'Captain Marcel': ({'am_michael': 0.4, 'bm_george': 0.6}, 0.88, up(0.93) + ',highpass=f=320,lowpass=f=3400,acompressor=ratio=4,volume=1.5'),
    'Mr. Olmstead': ({'am_adam': 0.4, 'am_eric': 0.6}, 0.94, up(1.04)),
    'Mrs. Pell': ({'af_kore': 0.5, 'bf_emma': 0.5}, 1.0, up(1.04)),
    'Different Lady': ({'af_nova': 0.6, 'af_heart': 0.4}, 1.06, up(1.08)),
    'Swan Lady': ({'af_sky': 0.6, 'bf_lily': 0.4}, 0.98, up(1.08)),
    'Tall Paul': ({'am_fenrir': 0.5, 'am_puck': 0.5}, 1.0, up(1.02)),
    'The Tutorial': ({'af_jessica': 0.5, 'am_puck': 0.5}, 1.14, up(1.3) + ',aecho=0.8:0.4:18:0.25'),
    'Blorb': ({'am_puck': 0.5, 'am_adam': 0.5}, 0.86, up(0.9) + ',acrusher=bits=6:mix=0.5:mode=log:aa=1'),
    'Norbs': ({'am_puck': 0.4, 'am_adam': 0.6}, 0.95, up(1.0) + ',aecho=0.8:0.7:40|75|110:0.7|0.6|0.5'),
    'Guard 2': ({'am_onyx': 0.6, 'am_eric': 0.4}, 0.95, up(0.85)),
    'Mom, version 1': ({'af_sarah': 0.5, 'bf_emma': 0.5}, 0.8, up(0.85) + ',acrusher=bits=5:mix=0.6:mode=log:aa=1'),
    'Norb, narrating': ({'am_puck': 0.35, 'am_echo': 0.35, 'am_onyx': 0.3}, 0.9, up(0.9) + ',bass=g=5,aecho=0.8:0.5:45:0.16'),
    'Mom, singing': ({'af_sarah': 0.5, 'bf_emma': 0.2, 'af_bella': 0.3}, 0.98, up(0.92)),
    'King Argyle': ({'bm_george': 0.6, 'bm_fable': 0.4}, 0.9, up(0.96)),
    'Priscilla': ({'bf_emma': 0.6, 'bf_isabella': 0.4}, 0.98, 'anull'),
    'Tube': ({'am_fenrir': 0.6, 'am_onyx': 0.4}, 1.1, up(0.97)),
    'Nan Darn': ({'bf_alice': 0.6, 'bf_lily': 0.4}, 0.88, up(1.04) + ',tremolo=f=6:d=0.12'),
    'Bootie': ({'af_sky': 0.6, 'af_jessica': 0.4}, 1.05, up(1.45)),
    'Maurice': ({'am_onyx': 0.5, 'am_santa': 0.5}, 0.82, up(0.84)),
    'Deborah': ({'af_kore': 0.5, 'af_aoede': 0.5}, 1.08, up(0.96)),
    'Mr. Batterby': ({'bm_fable': 0.6, 'am_santa': 0.4}, 1.0, up(1.08)),
    'Mr. Paverly': ({'am_adam': 0.5, 'bm_fable': 0.5}, 0.95, up(0.96)),
    'Len': ({'am_onyx': 0.7, 'am_fenrir': 0.3}, 0.98, up(0.92)),
    'Other Len': ({'am_eric': 0.6, 'bm_lewis': 0.4}, 1.02, up(1.03)),
    'Young Len': ({'am_liam': 0.7, 'am_puck': 0.3}, 1.06, up(1.12)),
    'Dad': ({'am_puck': 0.4, 'am_adam': 0.6}, 0.92, up(0.97) + ',' + NOSE),
    'Moon Lady': ({'af_river': 0.6, 'af_aoede': 0.4}, 0.86, 'anull')})
CAST.update({
    'Lonesome Lou': ({'am_onyx': 0.7, 'am_adam': 0.3}, 0.84, up(0.94)),
    'The Guru': ({'bm_fable': 0.6, 'am_santa': 0.4}, 0.82, 'anull'),
    'June': ({'bf_emma': 0.5, 'bf_isabella': 0.5}, 0.9, up(0.96)),
    'Earl': ({'am_adam': 0.5, 'am_onyx': 0.5}, 0.88, up(0.92)),
    'Dale': ({'am_eric': 0.7, 'am_michael': 0.3}, 0.94, PHONE),
    'Big Cheryl': ({'af_alloy': 0.5, 'af_nova': 0.5}, 0.95, up(0.88) + ',' + SET),
    'Tiny': ({'am_onyx': 1.0}, 0.9, up(0.86) + ',' + SET),
    'Dispatch': ({'af_river': 0.7, 'af_kore': 0.3}, 1.0, SET),
    'Announcer': ({'am_fenrir': 0.6, 'am_onyx': 0.4}, 1.0, HALL + ',' + SET),
    'The Nurse': ({'af_bella': 0.7, 'af_jessica': 0.3}, 1.12, SET),
    'Dr. Lance': ({'am_michael': 0.6, 'am_onyx': 0.4}, 0.9, SET),
    'The Preacher': ({'am_santa': 0.4, 'am_adam': 0.6}, 0.88, HALL + ',' + SET),
    'The Swap Man': ({'am_liam': 0.5, 'am_puck': 0.5}, 1.12, SET),
    'Swap caller': ({'am_adam': 0.6, 'am_eric': 0.4}, 0.9, PHONE),
    'A tired dad': ({'am_michael': 0.7, 'am_echo': 0.3}, 0.82, SET),
    'Drive-through': ({'af_jessica': 0.6, 'af_sky': 0.4}, 0.98, PHONE),
    'A hungry man': ({'am_fenrir': 0.5, 'am_adam': 0.5}, 0.98, PHONE),
    'Golf whisperer': ({'bm_george': 0.5, 'af_nicole': 0.5}, 0.84, SET),
    'A calm lady': ({'af_nicole': 0.8, 'bf_emma': 0.2}, 0.86, SET),
    'The Time Lady': ({'bf_alice': 0.6, 'bf_isabella': 0.4}, 0.92, PHONE)})
for name in ('Lonesome Lou', 'Sheriff Buckley', 'June', 'Earl', 'Kevin', 'Norb', 'Mom', 'Gus', 'Wanda', 'Dot', 'Brad', 'Kiran', 'Ms. Quill', 'Mrs. Hendershot'):
    CAST[name + ', radio'] = CAST[name][:2] + (CAST[name][2] + ',' + SET,)
CAST['The Numbers'] = CAST['Mrs. Hendershot'][:2] + (CAST['Mrs. Hendershot'][2] + ',' + SET,)
CAST.update({
    'Blad': ({'am_fenrir': 0.7, 'am_puck': 0.3}, 1.14, up(1.18) + ',' + GOO),
    'Professor Gloob': ({'bm_george': 0.6, 'bm_fable': 0.4}, 0.94, up(1.08) + ',' + GOO),
    'Costume seller': ({'bf_lily': 0.5, 'af_bella': 0.5}, 1.0, up(1.18) + ',' + GOO),
    'Human Fan': ({'af_sky': 0.7, 'af_jessica': 0.3}, 1.18, up(1.4) + ',' + GOO)})
CAST.update({
    'Ranger Peg': ({'af_kore': 0.5, 'af_nova': 0.5}, 0.9, up(0.92)),
    'The Grand Brim': ({'bm_george': 0.5, 'am_santa': 0.5}, 0.82, up(0.92)),
    'Brother Len': ({'am_onyx': 0.5, 'am_eric': 0.5}, 0.84, up(0.96)),
    'Brother Gerald': ({'am_michael': 0.6, 'am_puck': 0.4}, 0.86, up(0.98)),
    'Todd': ({'am_puck': 0.7, 'am_liam': 0.3}, 1.12, up(1.03))})
CAST.update({
    'Mr. Underhill': ({'bm_lewis': 0.6, 'bm_daniel': 0.4}, 0.88, up(1.02)),
    'Marjorie': ({'bf_alice': 0.6, 'bf_lily': 0.4}, 0.98, up(1.05)),
    'Duke': ({'am_onyx': 0.6, 'am_michael': 0.4}, 0.92, up(0.92)),
    'Doris': ({'af_nova': 0.5, 'af_nicole': 0.5}, 0.9, up(0.94)),
    'Clarence': ({'bm_fable': 0.6, 'bm_george': 0.4}, 0.86, up(0.96))})
CAST.update({
    'Carl, fair': CAST['Carl'],
    'Madame Ounce': ({'bf_isabella': 0.5, 'af_nova': 0.5}, 0.9, up(0.94)),
    'Lonnie': ({'am_eric': 0.6, 'am_fenrir': 0.4}, 1.06, up(1.0)),
    'Nan': ({'bf_emma': 0.6, 'af_nicole': 0.4}, 0.88, up(1.03)),
    'Skip': ({'am_liam': 0.7, 'am_echo': 0.3}, 0.84, up(0.98)),
    'Chuck': ({'am_adam': 0.5, 'am_puck': 0.5}, 1.08, PA),
    'Vern': ({'am_onyx': 0.4, 'am_michael': 0.6}, 0.84, up(0.94)),
    'Ruthie': ({'af_sarah': 0.4, 'bf_lily': 0.6}, 0.92, up(1.05)),
    'Gleeb': ({'am_puck': 0.6, 'am_santa': 0.4}, 0.98, up(1.2) + ',' + GOO),
    'Sploosh': ({'bf_lily': 0.6, 'af_kore': 0.4}, 1.0, up(1.22) + ',' + GOO),
    'Lost Dad': ({'am_michael': 0.7, 'am_liam': 0.3}, 1.04, up(1.0)),
    'Clown On A Break': ({'am_echo': 0.7, 'am_onyx': 0.3}, 0.84, up(0.95)),
    'Goldfish Winner': ({'af_sky': 0.6, 'af_nicole': 0.4}, 0.94, up(1.04)),
    'Balloon Lady': ({'af_heart': 0.5, 'af_jessica': 0.5}, 0.98, up(1.02))})
CAST.update({
    'Worried caller': ({'af_sarah': 0.6, 'af_bella': 0.4}, 1.04, PHONE),
    'Old timer': ({'am_santa': 0.5, 'am_onyx': 0.5}, 0.86, PHONE),
    'Bored teenager': ({'af_sky': 0.7, 'af_nicole': 0.3}, 0.96, PHONE),
    'Night driver': ({'am_eric': 0.6, 'am_fenrir': 0.4}, 0.9, PHONE)})
CAST.update({
    'Barb': (CAST['Mom'][0], 1.08, up(1.03)),
    'Little Norb': ({'af_sky': 0.5, 'am_puck': 0.5}, 0.98, up(1.42) + ',' + NOSE),
    'Little Zib': ({'af_sky': 0.5, 'am_echo': 0.5}, 0.98, up(1.5) + ',' + GOO),
    'Little Brad': ({'am_puck': 0.5, 'af_jessica': 0.5}, 1.12, up(1.36)),
    'Dale, 1989': (CAST['Sheriff Buckley'][0], 1.06, up(1.12)),
    'Wanda, 1989': (CAST['Wanda'][0], 1.06, up(1.04)),
    'Ida, 1989': (CAST['Mrs. Hendershot'][0], 1.02, up(1.01)),
    'Walt, 1989': (CAST['Dad'][0], 1.0, up(1.02) + ',' + NOSE),
    'The Mattress Prince': ({'am_liam': 0.6, 'am_fenrir': 0.4}, 1.0, up(1.04))})
CAST.update({
    'The Tender King': ({'am_onyx': 0.6, 'am_santa': 0.4}, 0.84, up(0.84) + ',' + HALL),
    'The Crumb': ({'am_puck': 0.6, 'af_sky': 0.4}, 1.02, up(1.4)),
    'The First Gnome': ({'am_santa': 0.7, 'bm_george': 0.3}, 0.82, up(1.08)),
    'The Judge': ({'bm_lewis': 0.5, 'bf_alice': 0.5}, 0.9, up(0.88) + ',' + HALL),
    'My Pants': ({'am_michael': 0.5, 'am_fenrir': 0.5}, 0.96, HALL),
    'My Chair': ({'am_adam': 0.6, 'am_onyx': 0.4}, 0.82, up(0.9)),
    'First Guy': ({'am_liam': 0.6, 'am_puck': 0.4}, 1.14, up(1.06)),
    'Source Guy': ({'am_eric': 0.7, 'am_echo': 0.3}, 1.0, up(1.02) + ',' + NOSE),
    'The Lurker': ({'af_nicole': 0.6, 'af_river': 0.4}, 0.9, 'anull')})
CAST['Mr. Moss'] = ({'am_santa': 0.5, 'bm_fable': 0.5}, 0.86, up(0.96))
CAST['The PA'] = CAST['Mr. Moss'][:2] + (CAST['Mr. Moss'][2] + ',' + PA,)
CAST['A human'] = CAST['Norb'][:2] + (CAST['Norb'][2] + ',' + SET,)
CAST['Everybody'] = ({'af_bella': 0.4, 'am_michael': 0.3, 'bf_emma': 0.3}, 1.05, 'chorus=0.6:0.8:45|60|75:0.8|0.7|0.6:0.4|0.5|0.3:2|2.6|3.1,' + HALL)
CAST['Mom, bowling'] = CAST['Mom']
CAST['The Radio'] = CAST['Zib'][:2] + (CAST['Zib'][2] + ',' + SET,)
CAST['Voice behind the curtain'] = CAST['Zib'][:2] + (CAST['Zib'][2] + ',lowpass=f=1500',)
CAST['A voice from above'] = CAST['Plorb'][:2] + (CAST['Plorb'][2] + ',' + PA,)

STR = r'"((?:[^"\\]|\\.)*)"'


def key(who, line):
    return hashlib.md5((who + '|' + line).encode()).hexdigest()[:12]


def plain(s):
    return s.replace('\\"', '"').replace('\\n', '\n').replace('\\\\', '\\')


def read(name):
    return open(os.path.join(ROOT, 'game', name)).read()


def lines():
    found = {}

    def add(who, line):
        line = plain(line)
        if who in CAST and re.search('[A-Za-z]', line):
            found[key(who, line)] = (who, line)

    story = read('story.gd') + '\n' + read('wednesday.gd') + '\n' + read('moon.gd') + '\n' + read('mayor.gd') + '\n' + read('school.gd') + '\n' + read('nightsky.gd') + '\n' + read('noel.gd') + '\n' + read('flock.gd').split('class Press')[0] + '\n' + read('plant.gd').split('class Boat')[0] + '\n' + read('lint.gd').split('class Creep')[0] + '\n' + read('noir.gd').replace('[ME, ', '["Norb, narrating", ').replace('say(ME, ', 'say("Norb, narrating", ').split('class Lamp')[0] + '\n' + read('sim.gd').split('class Wiggle')[0] + '\n' + read('hair.gd').split('class Scan')[0] + '\n' + read('decaf.gd') + '\n' + read('quest.gd').split('class Roll')[0] + '\n' + read('heist.gd').split('class Rope')[0] + '\n' + read('tuesday.gd').split('class Called')[0] + '\n' + read('ohio.gd').split('class Commute')[0] + '\n' + read('court.gd').split('class Cross')[0] + '\n' + read('study.gd') + '\n' + read('weather.gd') + '\n' + read('gossip.gd').split('class Reply')[0]
    for src in (story, read('game.gd'), read('cases.gd'), read('chores.gd'), read('onair.gd'), read('openline.gd'), read('life.gd')):
        for row in src.split('\n'):
            m = re.search(r'\bsay\(' + STR + r', (.*)', row)
            if m:
                rest = re.split(r'\](?:\[|\.pick)|"\)$', m.group(2) + ('"' if m.group(2).endswith('"') else ''))[0]
                for s in re.findall(STR, m.group(2)[:len(rest) + 1]):
                    add(m.group(1), s)
            for who, s in re.findall(r'\[' + STR + ', ' + STR + r'\]', row):
                add(who, s)
            for m in re.finditer(r'\b(?:bark|dropped)\((.*)', row):
                if not m.group(1).startswith(('who', 'p,')):
                    for s in re.findall(STR, m.group(1)):
                        add('Norb', s)
    for c in re.findall(r'\n\t\t"at": "([^"]+)", .*?"wrong": \[(.*?)\],\n', read('cases.gd'), re.S):
        for s in re.findall(STR, c[1]):
            add(c[0][1:] if c[0][0] == '@' else 'Norb', s)
    life = read('life.gd')
    for row in life[life.index('const PASSING'):life.index('const ODD')].split('\n'):
        m = re.match(r'\s*' + STR + r': \[(.*)', row)
        if m:
            for l in re.findall(STR, m.group(2)):
                add(m.group(1), l)
    add('Agent Taupe', 'NOTHING TO SEE.')
    mum = re.search(r'l = \[("Thirty years.*?)\] \+ l', story).group(1)
    for s in re.findall(STR, mum):
        add('Mom', s)
    for row in story[story.index('const CHATS'):story.index('func _chat')].split('\n'):
        m = re.match(r'\s*' + STR + r': \[\[(.*)', row)
        if m:
            for s in re.findall(STR, m.group(2)):
                add(m.group(1), s)
    noel = read('noel.gd')
    for row in noel[noel.index('const SHUT'):noel.index('var s: Story')].split('\n'):
        for l in re.findall(STR + ': ' + STR, row):
            add('Norb', l[1])
    tips = read('tips.gd')
    for m in re.finditer(r'\t\["\w+", ' + STR + ', ' + STR + ', ' + STR + ', ' + STR + r',\n(.*)\n(.*)\n', tips):
        add(m.group(2), m.group(3))
        add('Norb', m.group(4))
        for row in (m.group(5), m.group(6)):
            add('Norb', re.findall(STR, row)[3])
    for m in re.finditer(r'\t\["It\'s [^"]*", ' + STR, tips):
        add('Norb', m.group(1))
    for k in ('HELLOS', 'DONE'):
        for s in re.findall(STR, re.search('const ' + k + r' := \[(.*)\]', tips).group(1)):
            add('Norb', s)
    watch = read('stakeout.gd')
    for block in watch[watch.index('const LIST'):watch.index('## What he writes')].split('{"id": ')[1:]:
        who = re.search('"who": ' + STR, block).group(1)
        them, notes = ('Mom', 'Mom') if who == 'Norb' else (who, 'Norb')
        add('Norb', re.search('"from": ' + STR, block).group(1))
        for l in re.findall(r'\["\d+:\d+", ' + STR, block):
            add(notes, l)
        for claim, reply in re.findall(r'\[' + r'"(?:[^"\\]|\\.)*", ' + STR + ', ' + STR + r'\][,\]]', block[block.index('"says"'):block.index('"after"')]):
            add('Norb', claim)
            add(them, reply)
        for by, l in re.findall(r'\[' + STR + ', ' + STR + r'\]', block[block.index('"after"'):]):
            add(by, l)
    for l in re.findall(STR, watch[watch.index('const BLINKED'):watch.index('static func find')]):
        add('Norb', l)
    down = read('openline.gd')
    for l in re.findall(r'\n\t' + STR + ',', down[down.index('const MOM'):down.index('const POSTS')]):
        add('Mom', l)
    for l in re.findall(r'\t\["(?:[^"\\]|\\.)*", ' + STR + r'\]', read('notices.gd')):
        add('Norb', l)
    dreams = read('dreams.gd')
    for row in dreams[:dreams.index('const FOLK')].split('\n'):
        for who, l in re.findall(r'\[' + STR + ', ' + STR + r'\]', row) + re.findall(r'\[' + STR[:0] + r'"(?:[^"\\]|\\.)*", ' + STR + ', ' + STR + r'\]', row):
            add(who, l)
        for l in re.findall(r'"wake": ' + STR, row):
            add('Norb', l)
    for l in re.findall(r'bark\(' + STR, dreams) + re.findall(STR, re.search(r'else \[(.*?)\]\.pick', dreams).group(1)):
        add('Norb', l)
    for who, l in re.findall(r'say\(' + STR + ', ' + STR + r'\)', dreams):
        add(who, l)
    traits = read('traits.gd')
    for row in traits[traits.index('const SKILLS'):traits.index('const TOP')].split('\n'):
        for l in re.findall(STR, row)[3:]:
            add('Norb', l)
    zib = read('zibs.gd')
    for hero, zib in (('Zib', zib[:zib.index('class Footage')]), ('Barb', read('mom.gd').split('class Eleven')[0])):
        for row in zib[:zib.index('const FILES')].split('\n'):
            for l in re.findall(r'(?:": |\[|, )' + STR + r'(?=[,\]])', row):
                add(hero, l)
        add(hero, re.search(r'const FILES := ' + STR, zib).group(1))
        for row in zib[zib.index('func steps'):].split('\n'):
            m = re.search(r'\bsay\(' + STR + r', (.*)', row)
            if m:
                for l in re.findall(STR, m.group(2)):
                    add(m.group(1), l)
            for who, l in re.findall(r'\[' + STR + ', ' + STR + r'\]', row):
                add(who, l)
            for l in re.findall(r'\bbark\(' + STR, row):
                add(hero, l)
    block = story[story.index('const CLAIMS'):story.index('func _debate')]
    for row in block.split('\n'):
        row = row.strip()
        m = re.match(r'(?:const CLAIMS.*|\[?' + STR + r'.*?)$', row)
        first = re.match(r'\[' + STR, row)
        if first:
            add('The Auditor', first.group(1))
        elif row.startswith('"Well'):
            add('Norb', re.match(STR, row).group(1))
        elif row.startswith('"'):
            add('The Auditor', re.match(STR, row).group(1))
    for who, l in re.findall(r'\[' + STR + r', \[(.*?)\]\.pick_random', story): # one of several
        for s in re.findall(STR, l):
            add(who, s)
    wed = read('wednesday.gd')
    for s in re.findall(STR, wed[wed.index('const SHOOED'):wed.index(']', wed.index('const SHOOED'))]):
        add('Agent Khaki', s)
    moon = read('moon.gd')
    for s in re.findall(STR, moon[moon.index('const SPOTTED'):moon.index('\n', moon.index('const SPOTTED'))]):
        add('Loudspeaker', s)
    beds = wed[wed.index('const BEDS'):wed.index('const SHOOED')]
    for s in re.findall(r'": ' + STR, beds):
        add('Norb', s)
    quiz = wed[wed.index('[["How was your'):wed.index('var ok: int')]
    for s in re.findall(STR, quiz):
        if s and not s.startswith('\\"'):
            add('Agent Ecru', s)
    for a, b in (('func muse', 'func _news'), ('func _news', '# ----'), ('func _ship_doors', 'if id in open')):
        i = story.index(a)
        for s in re.findall(STR, story[i:story.index(b, i)]):
            if ' ' in s:
                add('Norb', s)
    for s in re.findall(r'"grounded": ' + STR, story):
        add('Norb', s)
    game = read('game.gd')
    i = game.index('const ACTUALLYS')
    for s in re.findall(STR, game[i:game.index(']', i)]):
        add('Norb', s)
    chores = read('chores.gd')
    for s in re.findall(STR, chores[chores.index('static func furnish'):chores.index('G.owned and not')]):
        if ' ' in s and s[-1:] in '.!?':
            add('Norb', s)
    places = read('places.gd') + '\n' + read('places2.gd') + '\n' + read('places3.gd') + '\n' + read('places4.gd') + '\n' + read('places5.gd') + '\n' + read('places6.gd') + '\n' + read('places7.gd') + '\n' + read('places8.gd') + '\n' + read('places9.gd') + '\n' + read('places10.gd') + '\n' + '\n'.join(read(f'places{n}.gd') for n in range(11, 21))
    for s in re.findall(r'\bu\([^,]+, ' + STR + ', ' + STR, places):
        add('Norb', s[1])
    for s in re.findall(r'"lock": ' + STR, places):
        add('Norb', s)
    for s in re.findall(r'\n\t\t' + STR + r'\],', read('prints.gd')): # what he says about what's on the walls
        add('Norb', s)
    for who, s in re.findall(r'\n\t' + STR + r': ' + STR + r',', read('photos.gd').split('const SAYS')[1].split('\n}')[0]): # what they say to his camera
        if s:
            add(who, s)
    for row in places.split('\n'): # lists of looks, and doors
        if 'u(' in row or 'sd.call(' in row or re.match(r'\s*(for |\[|var )', row):
            for s in re.findall(STR, row):
                if ' ' in s and s[-1:] in '.!?"' and len(s) > 14 and '\\n' not in s:
                    add('Norb', s)
    return found


CAST.update({
    'Jogging Man': ({'am_liam': 0.6, 'am_fenrir': 0.4}, 1.2, up(1.0)),
    'Lady With A Leash': ({'bf_isabella': 0.6, 'af_aoede': 0.4}, 0.92, up(0.98)),
    'Paperboy': ({'am_adam': 0.5, 'am_puck': 0.5}, 1.0, up(0.95)),
    'Some Kid': ({'af_sky': 0.6, 'am_puck': 0.4}, 1.05, up(1.32)),
    'One Peterson': ({'am_michael': 0.6, 'am_eric': 0.4}, 0.95, 'anull'),
    'The Other Peterson': ({'am_michael': 0.6, 'am_eric': 0.4}, 0.95, 'anull'),
    'Man With A Ladder': ({'am_onyx': 0.5, 'am_michael': 0.5}, 0.88, up(0.95)),
    'Town Mime': ({'bm_lewis': 0.7, 'am_onyx': 0.3}, 0.8, up(0.8)),
    'Big Lorraine': ({'af_nova': 0.5, 'af_kore': 0.5}, 0.92, up(0.88)),
    'Hitchhiker': ({'am_echo': 0.6, 'am_santa': 0.4}, 0.88, up(0.98)),
    'Bev': ({'af_bella': 0.5, 'bf_emma': 0.5}, 1.12, up(1.02)),
    'Lorna': ({'af_river': 0.5, 'af_nova': 0.5}, 1.05, up(0.95)),
    'Stargazer': ({'am_puck': 0.4, 'am_santa': 0.6}, 0.8, up(1.02)),
    'Birdwatcher': ({'bm_fable': 0.6, 'bm_daniel': 0.4}, 0.98, up(1.03)),
    'Commuter': ({'bm_george': 0.8, 'am_santa': 0.2}, 0.85, up(0.97)),
    'Tour Guide': ({'bf_alice': 0.6, 'af_kore': 0.4}, 1.05, up(1.2) + ',' + GOO),
    'Late Vleem': ({'am_liam': 0.6, 'bm_fable': 0.4}, 1.25, up(1.25) + ',' + GOO),
    'Definitely A Human': ({'bm_daniel': 0.5, 'am_eric': 0.5}, 0.88, up(1.1) + ',' + GOO),
})
KEEP = {'TV', 'DMV', 'UFO', 'AM', 'PM', 'AA', 'B.P.', 'PS', 'OK'}


def spoken(s):
    """How it should be read out: shouting is for the eyes, or every other word gets spelled out."""
    s = re.sub(r"[A-Z][A-Z'.]*[A-Z]", lambda m: m.group(0) if m.group(0) in KEEP else m.group(0).lower(), s)
    s = s.replace('UFOs', 'U F Os').replace('TruthHound_88', 'Truth Hound eighty eight').replace('BelieverInSurface', 'Believer In Surface').replace('GasMan_Dale', 'Gas Man Dale')
    s = s.replace('B.P.', 'B P.').replace('TILLERY', 'Tillery').replace('...', ', ').replace('"', '')
    s = re.sub(r'\bVleem', 'Vleam', s)
    s = re.sub(r'^\W+', '', s)
    s = re.sub(r'\b(A{4,})h?!?', 'aaaaaaah!', s, flags=re.I)
    return s[:1].upper() + s[1:]


def main():
    want = lines()
    if '--list' in sys.argv:
        for k, (who, line) in want.items():
            print(k, who, '|', line)
        return
    import numpy as np
    import soundfile
    from kokoro_onnx import Kokoro
    folder = sys.argv[1]
    engine = Kokoro(os.path.join(folder, 'kokoro-v1.0.onnx'), os.path.join(folder, 'voices-v1.0.bin'))
    listed = os.path.join(ROOT, 'art/voice/recorded.txt')
    recorded = set(open(listed).read().split()) if os.path.exists(listed) else set()
    os.makedirs(OUT, exist_ok=True)
    for old in glob.glob(OUT + '/*.ogg'):
        name = os.path.basename(old)[:-4]
        if name not in want and name not in recorded:
            os.remove(old)
    todo = [k for k in want if k not in recorded and ('--all' in sys.argv or not os.path.exists(f'{OUT}/{k}.ogg'))]
    if '--part' in sys.argv:
        a, b = map(int, sys.argv[sys.argv.index('--part') + 1].split('/'))
        todo = todo[a - 1::b]
    for i, k in enumerate(todo):
        who, line = want[k]
        mix, speed, sound = CAST[who]
        style = sum(engine.get_voice_style(v) * share for v, share in mix.items())
        british = max(mix, key=mix.get)[0] == 'b'
        x, rate = engine.create(spoken(line), voice=style.astype(np.float32), speed=speed, lang='en-gb' if british else 'en-us')
        with tempfile.NamedTemporaryFile(suffix='.wav') as t:
            soundfile.write(t.name, x, rate)
            trim = 'silenceremove=start_periods=1:start_threshold=-45dB,areverse,silenceremove=start_periods=1:start_threshold=-45dB,areverse'
            subprocess.run(['ffmpeg', '-y', '-loglevel', 'error', '-i', t.name, '-af', f'{trim},{sound},loudnorm=I=-18:TP=-2,aresample=24000', '-ac', '1', '-c:a', 'libvorbis', '-q:a', '2', f'{OUT}/{k}.ogg'], check=True)
        if i % 50 == 0:
            print(i, 'of', len(todo), flush=True)
    print(len(todo), 'made,', len(want), 'lines in all')


if __name__ == '__main__':
    main()
