enum FMOD_DEBUG_FLAGS 
{
	LEVEL_NONE = 0x00000000,
	LEVEL_ERROR = 0x00000001,
	LEVEL_WARNING = 0x00000002,
	LEVEL_LOG = 0x00000004,
	TYPE_MEMORY = 0x00000100,
	TYPE_FILE = 0x00000200,
	TYPE_CODEC = 0x00000400,
	TYPE_TRACE = 0x00000800,
	DISPLAY_TIMESTAMPS = 0x00010000,
	DISPLAY_LINENUMBERS = 0x00020000,
	DISPLAY_THREAD = 0x00040000
}
enum FMOD_MEMORY_TYPE 
{
	NORMAL = 0x00000000,
	STREAM_FILE = 0x00000001,
	STREAM_DECODE = 0x00000002,
	SAMPLEDATA = 0x00000004,
	DSP_BUFFER = 0x00000008,
	PLUGIN = 0x00000010,
	PERSISTENT = 0x00200000,
	ALL = 0xFFFFFFFF
}
enum FMOD_INIT 
{
	NORMAL = 0x00000000,
	STREAM_FROM_UPDATE = 0x00000001,
	MIX_FROM_UPDATE = 0x00000002,
	RIGHTHANDED_3D = 0x00000004,
	CLIP_OUTPUT = 0x00000008,
	CHANNEL_LOWPASS = 0x00000100,
	CHANNEL_DISTANCEFILTER = 0x00000200,
	PROFILE_ENABLE = 0x00010000,
	VOL0_BECOMES_VIRTUAL = 0x00020000,
	GEOMETRY_USECLOSEST = 0x00040000,
	PREFER_DOLBY_DOWNMIX = 0x00080000,
	THREAD_UNSAFE = 0x00100000,
	PROFILE_METER_ALL = 0x00200000,
	MEMORY_TRACKING = 0x00400000
}
enum FMOD_DRIVER_STATE 
{
	CONNECTED = 0x00000001,
	DEFAULT = 0x00000002
}
enum FMOD_TIMEUNIT 
{
	MS = 0x00000001,
	PCM = 0x00000002,
	PCMBYTES = 0x00000004,
	RAWBYTES = 0x00000008,
	PCMFRACTION = 0x00000010,
	MODORDER = 0x00000100,
	MODROW = 0x00000200,
	MODPATTERN = 0x00000400
}
enum FMOD_SYSTEM_CALLBACK 
{
	DEVICELISTCHANGED = 0x00000001,
	DEVICELOST = 0x00000002,
	MEMORYALLOCATIONFAILED = 0x00000004,
	THREADCREATED = 0x00000008,
	BADDSPCONNECTION = 0x00000010,
	PREMIX = 0x00000020,
	POSTMIX = 0x00000040,
	ERROR = 0x00000080,
	MIDMIX = 0x00000100,
	THREADDESTROYED = 0x00000200,
	PREUPDATE = 0x00000400,
	POSTUPDATE = 0x00000800,
	RECORDLISTCHANGED = 0x00001000,
	BUFFEREDNOMIX = 0x00002000,
	DEVICEREINITIALIZE = 0x00004000,
	OUTPUTUNDERRUN = 0x00008000,
	RECORDPOSITIONCHANGED = 0x00010000,
	ALL = 0xFFFFFFFF
}
enum FMOD_MODE
{
	DEFAULT = 0x00000000,
	LOOP_OFF = 0x00000001,
	LOOP_NORMAL = 0x00000002,
	LOOP_BIDI = 0x00000004,
	AS_2D = 0x00000008,
	AS_3D = 0x00000010,
	CREATESTREAM = 0x00000080,
	CREATESAMPLE = 0x00000100,
	CREATECOMPRESSEDSAMPLE = 0x00000200,
	OPENUSER = 0x00000400,
	OPENMEMORY = 0x00000800,
	OPENMEMORY_POINT = 0x10000000,
	OPENRAW = 0x00001000,
	OPENONLY = 0x00002000,
	ACCURATETIME = 0x00004000,
	MPEGSEARCH = 0x00008000,
	NONBLOCKING = 0x00010000,
	UNIQUE = 0x00020000,
	AS_3D_HEADRELATIVE = 0x00040000,
	AS_3D_WORLDRELATIVE = 0x00080000,
	AS_3D_INVERSEROLLOFF = 0x00100000,
	AS_3D_LINEARROLLOFF = 0x00200000,
	AS_3D_LINEARSQUAREROLLOFF = 0x00400000,
	AS_3D_INVERSETAPEREDROLLOFF = 0x00800000,
	AS_3D_CUSTOMROLLOFF = 0x04000000,
	AS_3D_IGNOREGEOMETRY = 0x40000000,
	IGNORETAGS = 0x02000000,
	LOWMEM = 0x08000000,
	MODEVIRTUAL_PLAYFROMSTART = 0x80000000
}
enum FMOD_CHANNELMASK
{
	FRONT_LEFT = 0x00000001,
	FRONT_RIGHT = 0x00000002,
	FRONT_CENTER = 0x00000004,
	LOW_FREQUENCY = 0x00000008,
	SURROUND_LEFT = 0x00000010,
	SURROUND_RIGHT = 0x00000020,
	BACK_LEFT = 0x00000040,
	BACK_RIGHT = 0x00000080,
	BACK_CENTER = 0x00000100,
	MONO = (FMOD_CHANNELMASK.FRONT_LEFT),
	STEREO = (FMOD_CHANNELMASK.FRONT_LEFT | FMOD_CHANNELMASK.FRONT_RIGHT),
	LRC = (FMOD_CHANNELMASK.STEREO | FMOD_CHANNELMASK.FRONT_CENTER),
	QUAD = (FMOD_CHANNELMASK.STEREO | FMOD_CHANNELMASK.SURROUND_LEFT | FMOD_CHANNELMASK.SURROUND_RIGHT),
	SURROUND = (FMOD_CHANNELMASK.LRC | FMOD_CHANNELMASK.SURROUND_LEFT | FMOD_CHANNELMASK.SURROUND_RIGHT),
	SURROUND_5POINT1 = (FMOD_CHANNELMASK.SURROUND | FMOD_CHANNELMASK.LOW_FREQUENCY),
	SURROUND_5POINT1_REARS = (FMOD_CHANNELMASK.LRC | FMOD_CHANNELMASK.LOW_FREQUENCY | FMOD_CHANNELMASK.BACK_LEFT | FMOD_CHANNELMASK.BACK_RIGHT),
	SURROUND_7POINT0 = (FMOD_CHANNELMASK.SURROUND | FMOD_CHANNELMASK.BACK_LEFT | FMOD_CHANNELMASK.BACK_RIGHT),
	SURROUND_7POINT1 = (FMOD_CHANNELMASK.SURROUND_7POINT0 | FMOD_CHANNELMASK.LOW_FREQUENCY)
}
enum FMOD_PORT_INDEX
{
	NONE = 0xFFFFFFFFFFFFFFFF,
	FLAG_VR_CONTROLLER = 0x1000000000000000
}
enum FMOD_THREAD_PRIORITY
{
	PLATFORM_MIN = (-32 * 1024),
	PLATFORM_MAX = (32 * 1024),
	DEFAULT = (FMOD_THREAD_PRIORITY.PLATFORM_MIN - 1),
	LOW = (FMOD_THREAD_PRIORITY.PLATFORM_MIN - 2),
	MEDIUM = (FMOD_THREAD_PRIORITY.PLATFORM_MIN - 3),
	HIGH = (FMOD_THREAD_PRIORITY.PLATFORM_MIN - 4),
	VERY_HIGH = (FMOD_THREAD_PRIORITY.PLATFORM_MIN - 5),
	EXTREME = (FMOD_THREAD_PRIORITY.PLATFORM_MIN - 6),
	CRITICAL = (FMOD_THREAD_PRIORITY.PLATFORM_MIN - 7),
	MIXER = FMOD_THREAD_PRIORITY.EXTREME,
	FEEDER = FMOD_THREAD_PRIORITY.CRITICAL,
	STREAM = FMOD_THREAD_PRIORITY.VERY_HIGH,
	FILE = FMOD_THREAD_PRIORITY.HIGH,
	NONBLOCKING = FMOD_THREAD_PRIORITY.HIGH,
	RECORD = FMOD_THREAD_PRIORITY.HIGH,
	GEOMETRY = FMOD_THREAD_PRIORITY.LOW,
	PROFILER = FMOD_THREAD_PRIORITY.MEDIUM,
	STUDIO_UPDATE = FMOD_THREAD_PRIORITY.MEDIUM,
	STUDIO_LOAD_BANK = FMOD_THREAD_PRIORITY.MEDIUM,
	STUDIO_LOAD_SAMPLE = FMOD_THREAD_PRIORITY.MEDIUM,
	CONVOLUTION1 = FMOD_THREAD_PRIORITY.VERY_HIGH,
	CONVOLUTION2 = FMOD_THREAD_PRIORITY.VERY_HIGH
}
enum FMOD_THREAD_STACK_SIZE
{
	DEFAULT = 0,
	MIXER = (80 * 1024),
	FEEDER = (16 * 1024),
	STREAM = (96 * 1024),
	FILE = (64 * 1024),
	NONBLOCKING = (112 * 1024),
	RECORD = (16 * 1024),
	GEOMETRY = (48 * 1024),
	PROFILER = (128 * 1024),
	STUDIO_UPDATE = (96 * 1024),
	STUDIO_LOAD_BANK = (96 * 1024),
	STUDIO_LOAD_SAMPLE = (96 * 1024),
	CONVOLUTION1 = (16 * 1024),
	CONVOLUTION2 = (16 * 1024)
}
enum FMOD_THREAD_AFFINITY
{
	GROUP_DEFAULT = 0x4000000000000000,
	GROUP_A = 0x4000000000000001,
	GROUP_B = 0x4000000000000002,
	GROUP_C = 0x4000000000000003,
	MIXER = FMOD_THREAD_AFFINITY.GROUP_A,
	FEEDER = FMOD_THREAD_AFFINITY.GROUP_C,
	STREAM = FMOD_THREAD_AFFINITY.GROUP_C,
	FILE = FMOD_THREAD_AFFINITY.GROUP_C,
	NONBLOCKING = FMOD_THREAD_AFFINITY.GROUP_C,
	RECORD = FMOD_THREAD_AFFINITY.GROUP_C,
	GEOMETRY = FMOD_THREAD_AFFINITY.GROUP_C,
	PROFILER = FMOD_THREAD_AFFINITY.GROUP_C,
	STUDIO_UPDATE = FMOD_THREAD_AFFINITY.GROUP_B,
	STUDIO_LOAD_BANK = FMOD_THREAD_AFFINITY.GROUP_C,
	STUDIO_LOAD_SAMPLE = FMOD_THREAD_AFFINITY.GROUP_C,
	CONVOLUTION1 = FMOD_THREAD_AFFINITY.GROUP_C,
	CONVOLUTION2 = FMOD_THREAD_AFFINITY.GROUP_C,
	CORE_ALL = 0,
	CORE_0 = (1 << 0),
	CORE_1 = (1 << 1),
	CORE_2 = (1 << 2),
	CORE_3 = (1 << 3),
	CORE_4 = (1 << 4),
	CORE_5 = (1 << 5),
	CORE_6 = (1 << 6),
	CORE_7 = (1 << 7),
	CORE_8 = (1 << 8),
	CORE_9 = (1 << 9),
	CORE_10 = (1 << 10),
	CORE_11 = (1 << 11),
	CORE_12 = (1 << 12),
	CORE_13 = (1 << 13),
	CORE_14 = (1 << 14),
	CORE_15 = (1 << 15)
}
enum FMOD_THREAD_TYPE
{
    MIXER,
    FEEDER,
    STREAM,
    FILE,
    NONBLOCKING,
    RECORD,
    GEOMETRY,
    PROFILER,
    STUDIO_UPDATE,
    STUDIO_LOAD_BANK,
    STUDIO_LOAD_SAMPLE,
    CONVOLUTION1,
    CONVOLUTION2,
    MAX
}
enum FMOD_RESULT
{
	OK,
    ERR_BADCOMMAND,
    ERR_CHANNEL_ALLOC,
    ERR_CHANNEL_STOLEN,
    ERR_DMA,
    ERR_DSP_CONNECTION,
    ERR_DSP_DONTPROCESS,
    ERR_DSP_FORMAT,
    ERR_DSP_INUSE,
    ERR_DSP_NOTFOUND,
    ERR_DSP_RESERVED,
    ERR_DSP_SILENCE,
    ERR_DSP_TYPE,
    ERR_FILE_BAD,
    ERR_FILE_COULDNOTSEEK,
    ERR_FILE_DISKEJECTED,
    ERR_FILE_EOF,
    ERR_FILE_ENDOFDATA,
    ERR_FILE_NOTFOUND,
    ERR_FORMAT,
    ERR_HEADER_MISMATCH,
    ERR_HTTP,
    ERR_HTTP_ACCESS,
    ERR_HTTP_PROXY_AUTH,
    ERR_HTTP_SERVER_ERROR,
    ERR_HTTP_TIMEOUT,
    ERR_INITIALIZATION,
    ERR_INITIALIZED,
    ERR_INTERNAL,
    ERR_INVALID_FLOAT,
    ERR_INVALID_HANDLE,
    ERR_INVALID_PARAM,
    ERR_INVALID_POSITION,
    ERR_INVALID_SPEAKER,
    ERR_INVALID_SYNCPOINT,
    ERR_INVALID_THREAD,
    ERR_INVALID_VECTOR,
    ERR_MAXAUDIBLE,
    ERR_MEMORY,
    ERR_MEMORY_CANTPOINT,
    ERR_NEEDS3D,
    ERR_NEEDSHARDWARE,
    ERR_NET_CONNECT,
    ERR_NET_SOCKET_ERROR,
    ERR_NET_URL,
    ERR_NET_WOULD_BLOCK,
    ERR_NOTREADY,
    ERR_OUTPUT_ALLOCATED,
    ERR_OUTPUT_CREATEBUFFER,
    ERR_OUTPUT_DRIVERCALL,
    ERR_OUTPUT_FORMAT,
    ERR_OUTPUT_INIT,
    ERR_OUTPUT_NODRIVERS,
    ERR_PLUGIN,
    ERR_PLUGIN_MISSING,
    ERR_PLUGIN_RESOURCE,
    ERR_PLUGIN_VERSION,
    ERR_RECORD,
    ERR_REVERB_CHANNELGROUP,
    ERR_REVERB_INSTANCE,
    ERR_SUBSOUNDS,
    ERR_SUBSOUND_ALLOCATED,
    ERR_SUBSOUND_CANTMOVE,
    ERR_TAGNOTFOUND,
    ERR_TOOMANYCHANNELS,
    ERR_TRUNCATED,
    ERR_UNIMPLEMENTED,
    ERR_UNINITIALIZED,
    ERR_UNSUPPORTED,
    ERR_VERSION,
    ERR_EVENT_ALREADY_LOADED,
    ERR_EVENT_LIVEUPDATE_BUSY,
    ERR_EVENT_LIVEUPDATE_MISMATCH,
    ERR_EVENT_LIVEUPDATE_TIMEOUT,
    ERR_EVENT_NOTFOUND,
    ERR_STUDIO_UNINITIALIZED,
    ERR_STUDIO_NOT_LOADED,
    ERR_INVALID_STRING,
    ERR_ALREADY_LOCKED,
    ERR_NOT_LOCKED,
    ERR_RECORD_DISCONNECTED,
    ERR_TOOMANYSAMPLES
}
enum FMOD_CHANNELCONTROL_TYPE
{
    CHANNEL,
    CHANNELGROUP,
    MAX
}
enum FMOD_OUTPUTTYPE
{
    AUTODETECT,
    UNKNOWN,
    NOSOUND,
    WAVWRITER,
    NOSOUND_NRT,
    WAVWRITER_NRT,
    WASAPI,
    ASIO,
    PULSEAUDIO,
    ALSA,
    COREAUDIO,
    AUDIOTRACK,
    OPENSL,
    AUDIOOUT,
    AUDIO3D,
    WEBAUDIO,
    NNAUDIO,
    WINSONIC,
    AAUDIO,
    AUDIOWORKLET,
    PHASE,
    MAX
}
enum FMOD_DEBUG_MODE
{
    TTY,
    FILE,
    CALLBACK
}
enum FMOD_SPEAKERMODE
{
    DEFAULT,
    RAW,
    MONO,
    STEREO,
    QUAD,
    SURROUND,
    _5POINT1,
    _7POINT1,
    _7POINT1POINT4,
    MAX
}
enum FMOD_SPEAKER
{
    NONE = -1,
    FRONT_LEFT = 0,
    FRONT_RIGHT,
    FRONT_CENTER,
    LOW_FREQUENCY,
    SURROUND_LEFT,
    SURROUND_RIGHT,
    BACK_LEFT,
    BACK_RIGHT,
    TOP_FRONT_LEFT,
    TOP_FRONT_RIGHT,
    TOP_BACK_LEFT,
    TOP_BACK_RIGHT,
    MAX
}
enum FMOD_CHANNELORDER
{
    DEFAULT,
    WAVEFORMAT,
    PROTOOLS,
    ALLMONO,
    ALLSTEREO,
    ALSA,
    MAX
}
enum FMOD_PLUGINTYPE
{
    OUTPUT,
    CODEC,
    DSP,
    MAX
}
enum FMOD_SOUND_TYPE
{
    UNKNOWN,
    AIFF,
    ASF,
    DLS,
    FLAC,
    FSB,
    IT,
    MIDI,
    MOD,
    MPEG,
    OGGVORBIS,
    PLAYLIST,
    RAW,
    S3M,
    USER,
    WAV,
    XM,
    XMA,
    AUDIOQUEUE,
    AT9,
    VORBIS,
    MEDIA_FOUNDATION,
    MEDIACODEC,
    FADPCM,
    OPUS,
    MAX
}
enum FMOD_SOUND_FORMAT
{
    NONE,
    PCM8,
    PCM16,
    PCM24,
    PCM32,
    PCMFLOAT,
    BITSTREAM,
    MAX
}
enum FMOD_OPENSTATE
{
    READY,
    LOADING,
    ERROR,
    CONNECTING,
    BUFFERING,
    SEEKING,
    PLAYING,
    SETPOSITION,
    MAX
}
enum FMOD_SOUNDGROUP_BEHAVIOR
{
    FAIL,
    MUTE,
    STEALLOWEST,
    MAX
}
enum FMOD_CHANNELCONTROL_CALLBACK_TYPE
{
    END,
    VIRTUALVOICE,
    SYNCPOINT,
    OCCLUSION,
    MAX
}
enum FMOD_CHANNELCONTROL_DSP_INDEX
{
    HEAD = -1,
    FADER = -2,
    TAIL = -3
}
enum FMOD_ERRORCALLBACK_INSTANCETYPE
{
    NONE,
    SYSTEM,
    CHANNEL,
    CHANNELGROUP,
    CHANNELCONTROL,
    SOUND,
    SOUNDGROUP,
    DSP,
    DSPCONNECTION,
    GEOMETRY,
    REVERB3D,
    STUDIO_SYSTEM,
    STUDIO_EVENTDESCRIPTION,
    STUDIO_EVENTINSTANCE,
    STUDIO_PARAMETERINSTANCE,
    STUDIO_BUS,
    STUDIO_VCA,
    STUDIO_BANK,
    STUDIO_COMMANDREPLAY
}
enum FMOD_DSP_RESAMPLER
{
    DEFAULT,
    NOINTERP,
    LINEAR,
    CUBIC,
    SPLINE,
    MAX
}
enum FMOD_DSP_CALLBACK_TYPE
{
    DATAPARAMETERRELEASE,
    MAX
}
enum FMOD_DSPCONNECTION_TYPE
{
    STANDARD,
    SIDECHAIN,
    SEND,
    SEND_SIDECHAIN,
    MAX
}
enum FMOD_TAGTYPE
{
    UNKNOWN,
    ID3V1,
    ID3V2,
    VORBISCOMMENT,
    SHOUTCAST,
    ICECAST,
    ASF,
    MIDI,
    PLAYLIST,
    FMOD,
    USER,
    MAX
}
enum FMOD_TAGDATATYPE
{
    BINARY,
    INT,
    FLOAT,
    STRING,
    STRING_UTF16,
    STRING_UTF16BE,
    STRING_UTF8,
    MAX
}
enum FMOD_PORT_TYPE
{
    MUSIC,
    COPYRIGHT_MUSIC,
    VOICE,
    CONTROLLER,
    PERSONAL,
    VIBRATION,
    AUX,
    MAX
}
enum FMOD_CODEC_SEEK_METHOD 
{
	SET = 0,
	CURRENT = 1,
	END = 2
}
enum FMOD_DSP_TYPE
{
	UNKNOWN,
    MIXER,
    OSCILLATOR,
    LOWPASS,
    ITLOWPASS,
    HIGHPASS,
    ECHO,
    FADER,
    FLANGE,
    DISTORTION,
    NORMALIZE,
    LIMITER,
    PARAMEQ,
    PITCHSHIFT,
    CHORUS,
    ITECHO,
    COMPRESSOR,
    SFXREVERB,
    LOWPASS_SIMPLE,
    DELAY,
    TREMOLO,
    SEND,
    RETURN,
    HIGHPASS_SIMPLE,
    PAN,
    THREE_EQ,
    FFT,
    LOUDNESS_METER,
    CONVOLUTIONREVERB,
    CHANNELMIX,
    TRANSCEIVER,
    OBJECTPAN,
    MULTIBAND_EQ,
    MULTIBAND_DYNAMICS,
    MAX
}
enum FMOD_DSP_OSCILLATOR
{
    TYPE,
    RATE
}
enum FMOD_DSP_LOWPASS
{
    CUTOFF,
    RESONANCE
}
enum FMOD_DSP_ITLOWPASS
{
    CUTOFF,
    RESONANCE
}
enum FMOD_DSP_HIGHPASS
{
    CUTOFF,
    RESONANCE
}
enum FMOD_DSP_ECHO
{
    DELAY,
    FEEDBACK,
    DRYLEVEL,
    WETLEVEL
}
enum FMOD_DSP_FADER
{
    GAIN,
    OVERALL_GAIN
}
enum FMOD_DSP_FLANGE
{
    MIX,
    DEPTH,
    RATE
}
enum FMOD_DSP_DISTORTION
{
    LEVEL
}
enum FMOD_DSP_NORMALIZE
{
    FADETIME,
    THRESHOLD,
    MAXAMP
}
enum FMOD_DSP_LIMITER
{
    RELEASETIME,
    CEILING,
    MAXIMIZERGAIN,
    MODE
}
enum FMOD_DSP_PARAMEQ
{
    CENTER,
    BANDWIDTH,
    GAIN
}
enum FMOD_DSP_MULTIBAND_EQ
{
    A_FILTER,
    A_FREQUENCY,
    A_Q,
    A_GAIN,
    B_FILTER,
    B_FREQUENCY,
    B_Q,
    B_GAIN,
    C_FILTER,
    C_FREQUENCY,
    C_Q,
    C_GAIN,
    D_FILTER,
    D_FREQUENCY,
    D_Q,
    D_GAIN,
    E_FILTER,
    E_FREQUENCY,
    E_Q,
    E_GAIN
}
enum FMOD_DSP_MULTIBAND_EQ_FILTER_TYPE
{
    DISABLED,
    LOWPASS_12DB,
    LOWPASS_24DB,
    LOWPASS_48DB,
    HIGHPASS_12DB,
    HIGHPASS_24DB,
    HIGHPASS_48DB,
    LOWSHELF,
    HIGHSHELF,
    PEAKING,
    BANDPASS,
    NOTCH,
    ALLPASS
}
enum FMOD_DSP_PITCHSHIFT
{
    PITCH,
    FFTSIZE,
    OVERLAP,
    MAXCHANNELS
}
enum FMOD_DSP_CHORUS
{
    MIX,
    RATE,
    DEPTH
}
enum FMOD_DSP_ITECHO
{
    WETDRYMIX,
    FEEDBACK,
    LEFTDELAY,
    RIGHTDELAY,
    PANDELAY
}
enum FMOD_DSP_COMPRESSOR
{
    THRESHOLD, 
    RATIO, 
    ATTACK,
    RELEASE,
    GAINMAKEUP,
    USESIDECHAIN,
    LINKED
}
enum FMOD_DSP_SFXREVERB
{
    DECAYTIME,
    EARLYDELAY,
    LATEDELAY,
    HFREFERENCE,
    HFDECAYRATIO,
    DIFFUSION,
    DENSITY,
    LOWSHELFFREQUENCY,
    LOWSHELFGAIN,
    HIGHCUT,
    EARLYLATEMIX,
    WETLEVEL,
    DRYLEVEL
}
enum FMOD_DSP_LOWPASS_SIMPLE
{
    CUTOFF
}
enum FMOD_DSP_DELAY
{
    CH0,
    CH1,
    CH2,
    CH3,
    CH4,
    CH5,
    CH6,
    CH7,
    CH8,
    CH9,
    CH10,
    CH11,
    CH12,
    CH13,
    CH14,
    CH15,
    MAXDELAY
}
enum FMOD_DSP_TREMOLO
{
    FREQUENCY,
    DEPTH,
    SHAPE,
    SKEW,
    DUTY,
    SQUARE,
    PHASE,
    SPREAD
}
enum FMOD_DSP_SEND
{
    RETURNID,
    LEVEL
}
enum FMOD_DSP_RETURN
{
    ID,
    INPUT_SPEAKER_MODE
}
enum FMOD_DSP_HIGHPASS_SIMPLE
{
    CUTOFF
}
enum FMOD_DSP_PAN_2D_STEREO_MODE_TYPE
{
    DISTRIBUTED,
    DISCRETE
}
enum FMOD_DSP_PAN_MODE_TYPE
{
    MONO,
    STEREO,
    SURROUND
}
enum FMOD_DSP_PAN_3D_ROLLOFF_TYPE
{
    LINEARSQUARED,
    LINEAR,
    INVERSE,
    INVERSETAPERED,
    CUSTOM
}
enum FMOD_DSP_PAN_3D_EXTENT_MODE_TYPE
{
    AUTO,
    USER,
    OFF
}
enum FMOD_DSP_PAN
{
    MODE,
    _2D_STEREO_POSITION,
    _2D_DIRECTION,
    _2D_EXTENT,
    _2D_ROTATION,
    _2D_LFE_LEVEL,
    _2D_STEREO_MODE,
    _2D_STEREO_SEPARATION,
    _2D_STEREO_AXIS,
    ENABLED_SPEAKERS,
    _3D_POSITION,
    _3D_ROLLOFF,
    _3D_MIN_DISTANCE,
    _3D_MAX_DISTANCE,
    _3D_EXTENT_MODE,
    _3D_SOUND_SIZE,
    _3D_MIN_EXTENT,
    _3D_PAN_BLEND,
    LFE_UPMIX_ENABLED,
    OVERALL_GAIN,
    SURROUND_SPEAKER_MODE,
    _2D_HEIGHT_BLEND,
    ATTENUATION_RANGE,
    OVERRIDE_RANGE
}
enum FMOD_DSP_THREE_EQ_CROSSOVERSLOPE_TYPE
{
    _12DB,
    _24DB,
    _48DB
}
enum FMOD_DSP_THREE_EQ
{
    LOWGAIN,
    MIDGAIN,
    HIGHGAIN,
    LOWCROSSOVER,
    HIGHCROSSOVER,
    CROSSOVERSLOPE
}
enum FMOD_DSP_FFT_WINDOW_TYPE
{
    RECT,
    TRIANGLE,
    HAMMING,
    HANNING,
    BLACKMAN,
    BLACKMANHARRIS
}
enum FMOD_DSP_FFT
{
	WINDOWSIZE,
	WINDOW_TYPE,
	BAND_START_FREQ,
	BAND_STOP_FREQ,
	SPECTRUMDATA,
	RMS,
	SPECTRAL_CENTROID,
	IMMEDIATE_MODE,
	DOWNMIX,
	CHANNEL
}
enum FMOD_DSP_LOUDNESS_METER
{
    STATE,
    WEIGHTING,
    INFO
}
enum FMOD_DSP_LOUDNESS_METER_STATE_TYPE
{
    RESET_INTEGRATED = -3,
    RESET_MAXPEAK = -2,
    RESET_ALL = -1,
    PAUSED = 0,
    ANALYZING = 1
}
enum FMOD_DSP_ENVELOPEFOLLOWER
{
    ATTACK,
    RELEASE,
    ENVELOPE,
    USESIDECHAIN
}
enum FMOD_DSP_CONVOLUTION_REVERB_PARAM
{
    IR,
    WET,
    DRY,
    LINKED
}
enum FMOD_DSP_CHANNELMIX_OUTPUT
{
    DEFAULT,
    ALLMONO,
    ALLSTEREO,
    ALLQUAD,
    ALL5POINT1,
    ALL7POINT1,
    ALLLFE,
    ALL7POINT1POINT4
}
enum FMOD_DSP_CHANNELMIX
{
    OUTPUTGROUPING,
    GAIN_CH0,
    GAIN_CH1,
    GAIN_CH2,
    GAIN_CH3,
    GAIN_CH4,
    GAIN_CH5,
    GAIN_CH6,
    GAIN_CH7,
    GAIN_CH8,
    GAIN_CH9,
    GAIN_CH10,
    GAIN_CH11,
    GAIN_CH12,
    GAIN_CH13,
    GAIN_CH14,
    GAIN_CH15,
    GAIN_CH16,
    GAIN_CH17,
    GAIN_CH18,
    GAIN_CH19,
    GAIN_CH20,
    GAIN_CH21,
    GAIN_CH22,
    GAIN_CH23,
    GAIN_CH24,
    GAIN_CH25,
    GAIN_CH26,
    GAIN_CH27,
    GAIN_CH28,
    GAIN_CH29,
    GAIN_CH30,
    GAIN_CH31,
    OUTPUT_CH0,
    OUTPUT_CH1,
    OUTPUT_CH2,
    OUTPUT_CH3,
    OUTPUT_CH4,
    OUTPUT_CH5,
    OUTPUT_CH6,
    OUTPUT_CH7,
    OUTPUT_CH8,
    OUTPUT_CH9,
    OUTPUT_CH10,
    OUTPUT_CH11,
    OUTPUT_CH12,
    OUTPUT_CH13,
    OUTPUT_CH14,
    OUTPUT_CH15,
    OUTPUT_CH16,
    OUTPUT_CH17,
    OUTPUT_CH18,
    OUTPUT_CH19,
    OUTPUT_CH20,
    OUTPUT_CH21,
    OUTPUT_CH22,
    OUTPUT_CH23,
    OUTPUT_CH24,
    OUTPUT_CH25,
    OUTPUT_CH26,
    OUTPUT_CH27,
    OUTPUT_CH28,
    OUTPUT_CH29,
    OUTPUT_CH30,
    OUTPUT_CH31
}
enum FMOD_DSP_TRANSCEIVER_SPEAKERMODE
{
    AUTO = -1,
    MONO = 0,
    STEREO,
    SURROUND,
}
enum FMOD_DSP_TRANSCEIVER
{
    TRANSMIT,
    GAIN,
    CHANNEL,
    TRANSMITSPEAKERMODE
}
enum FMOD_DSP_OBJECTPAN
{
    _3D_POSITION,
    _3D_ROLLOFF,
    _3D_MIN_DISTANCE,
    _3D_MAX_DISTANCE,
    _3D_EXTENT_MODE,
    _3D_SOUND_SIZE,
    _3D_MIN_EXTENT,
    OVERALL_GAIN,
    OUTPUTGAIN,
    ATTENUATION_RANGE,
    OVERRIDE_RANGE
}
enum FMOD_OUTPUT_METHOD
{
	MIX_DIRECT = 0,
	MIX_BUFFERED = 1
}
enum FMOD_STUDIO_INIT 
{
	NORMAL = 0x00000000,
	LIVEUPDATE = 0x00000001,
	ALLOW_MISSING_PLUGINS = 0x00000002,
	SYNCHRONOUS_UPDATE = 0x00000004,
	DEFERRED_CALLBACKS = 0x00000008,
	LOAD_FROM_UPDATE = 0x00000010,
	MEMORY_TRACKING = 0x00000020
}
enum FMOD_STUDIO_PARAMETER_FLAGS 
{
	READONLY = 0x00000001,
	AUTOMATIC = 0x00000002,
	GLOBAL = 0x00000004,
	DISCRETE = 0x00000008,
	LABELED = 0x00000010
}
enum FMOD_STUDIO_SYSTEM_CALLBACK 
{
	PREUPDATE = 0x00000001,
	POSTUPDATE = 0x00000002,
	BANK_UNLOAD = 0x00000004,
	LIVEUPDATE_CONNECTED = 0x00000008,
	LIVEUPDATE_DISCONNECTED = 0x00000010,
	ALL = 0xFFFFFFFF
}
enum FMOD_STUDIO_EVENT_CALLBACK 
{
	CREATED = 0x00000001,
	DESTROYED = 0x00000002,
	STARTING = 0x00000004,
	STARTED = 0x00000008,
	RESTARTED = 0x00000010,
	STOPPED = 0x00000020,
	START_FAILED = 0x00000040,
	CREATE_PROGRAMMER_SOUND = 0x00000080,
	DESTROY_PROGRAMMER_SOUND = 0x00000100,
	PLUGIN_CREATED = 0x00000200,
	PLUGIN_DESTROYED = 0x00000400,
	TIMELINE_MARKER = 0x00000800,
	TIMELINE_BEAT = 0x00001000,
	SOUND_PLAYED = 0x00002000,
	SOUND_STOPPED = 0x00004000,
	REAL_TO_VIRTUAL = 0x00008000,
	VIRTUAL_TO_REAL = 0x00010000,
	START_EVENT_COMMAND = 0x00020000,
	NESTED_TIMELINE_BEAT = 0x00040000,
	ALL = 0xFFFFFFFF
}
enum FMOD_STUDIO_LOAD_BANK 
{
	NORMAL = 0x00000000,
	NONBLOCKING = 0x00000001,
	DECOMPRESS_SAMPLES = 0x00000002,
	UNENCRYPTED = 0x00000004
}
enum FMOD_STUDIO_COMMANDCAPTURE 
{
	NORMAL = 0x00000000,
	FILEFLUSH = 0x00000001,
	SKIP_INITIAL_STATE = 0x00000002
}
enum FMOD_STUDIO_COMMANDREPLAY
{
	NORMAL = 0x00000000,
	SKIP_CLEANUP = 0x00000001,
	FAST_FORWARD = 0x00000002,
	SKIP_BANK_LOAD = 0x00000004
}
enum FMOD_STUDIO_LOADING_STATE
{
    UNLOADING,
    UNLOADED,
    LOADING,
    LOADED,
    ERROR
}
enum FMOD_STUDIO_LOAD_MEMORY_MODE
{
    MEMORY,
    MEMORY_POINT
}
enum FMOD_STUDIO_PARAMETER_TYPE
{
    GAME_CONTROLLED,
    AUTOMATIC_DISTANCE,
    AUTOMATIC_EVENT_CONE_ANGLE,
    AUTOMATIC_EVENT_ORIENTATION,
    AUTOMATIC_DIRECTION,
    AUTOMATIC_ELEVATION,
    AUTOMATIC_LISTENER_ORIENTATION,
    AUTOMATIC_SPEED,
    AUTOMATIC_SPEED_ABSOLUTE,
    AUTOMATIC_DISTANCE_NORMALIZED,
    MAX
}
enum FMOD_STUDIO_USER_PROPERTY_TYPE
{
    INTEGER,
    BOOLEAN,
    FLOAT,
    STRING
}
enum FMOD_STUDIO_EVENT_PROPERTY
{
    CHANNELPRIORITY,
    SCHEDULE_DELAY,
    SCHEDULE_LOOKAHEAD,
    MINIMUM_DISTANCE,
    MAXIMUM_DISTANCE,
    COOLDOWN,
    MAX
}
enum FMOD_STUDIO_PLAYBACK_STATE
{
    PLAYING,
    SUSTAINING,
    STOPPED,
    STARTING,
    STOPPING
}
enum FMOD_STUDIO_STOP_MODE
{
    ALLOWFADEOUT,
    IMMEDIATE
}
enum FMOD_STUDIO_INSTANCETYPE
{
    NONE,
    SYSTEM,
    EVENTDESCRIPTION,
    EVENTINSTANCE,
    PARAMETERINSTANCE,
    BUS,
    VCA,
    BANK,
    COMMANDREPLAY
}
global.Fmod3dDefaults = 
{
    position: {x: 0, y: 0, z: 0},
    velocity: {x: 0, y: 0, z: 0},
    forward: {x: 0, y: 0, z: 1},
    up: {x: 0, y: 1, z: 0}
}
global.FMOD_existingEvents = []
function FMODget_eventLength(arg0){return fmod_studio_event_description_get_length(fmod_studio_system_get_event(arg0))}
function FMODevent_isplaying(arg0){return fmod_studio_event_instance_get_playback_state(arg0) == FMOD_STUDIO_PLAYBACK_STATE.PLAYING}
function FMODevent_isstarting(arg0){return fmod_studio_event_instance_get_playback_state(arg0) == FMOD_STUDIO_PLAYBACK_STATE.STARTING}
function FMODget_path(arg0){return fmod_studio_event_description_get_path(fmod_studio_event_instance_get_description(arg0))}
function FMODcreate_event(arg0)
{
    var _inst = fmod_studio_event_description_create_instance(fmod_studio_system_get_event(arg0))
    array_push(global.FMOD_existingEvents, _inst)
    return _inst
}
function FMODevent_oneshot(arg0, arg1 = "", arg2 = "")
{
    var _inst = FMODcreate_event(arg0)
    if arg1 != "" && arg2 != ""
        FMODSet3dPos(_inst, arg1, arg2)
	fmod_studio_event_instance_start(_inst)
    fmod_studio_event_instance_release(_inst)
    return _inst
}
function FMODSet3dPos(arg0, arg1, arg2)
{
    var _att = global.Fmod3dDefaults
    _att.position = {x: arg1, y: arg2, z: 0}
    fmod_studio_event_instance_set_3d_attributes(arg0, _att)
}
function FMODsetPauseAll(arg0)
{
    for (var i = array_length(global.FMOD_existingEvents)-1; i >= 0; i--)
    {
        if fmod_studio_event_instance_is_valid(global.FMOD_existingEvents[i])
            fmod_studio_event_instance_set_paused(global.FMOD_existingEvents[i], arg0);
    }
}
function FMODstopAll()
{
    for (var i = array_length(global.FMOD_existingEvents)-1; i >= 0; i--)
    {
        if fmod_studio_event_instance_is_valid(global.FMOD_existingEvents[i])
		{
            fmod_studio_event_instance_stop(global.FMOD_existingEvents[i], FMOD_STUDIO_STOP_MODE.ALLOWFADEOUT)
			fmod_studio_event_instance_release(global.FMOD_existingEvents[i])
		}
		array_delete(global.FMOD_existingEvents, i, 1)
    }
}
function fmod_handle_async_events() 
{
	static _async_buffer = buffer_create(2024, buffer_grow, 1)
	buffer_poke(_async_buffer, 0, buffer_u8, BUFFER_UNDEFINED)
	var _size = fmod_fetch_callbacks(buffer_get_address(_async_buffer), buffer_get_size(_async_buffer))
	if _size < 0
		return buffer_resize(_async_buffer, -_size * 2)
	buffer_seek(_async_buffer, buffer_seek_start, 0)
	var _map_array = ext_buffer_unpack(_async_buffer, true)
	if is_undefined(_map_array)
		return 0
	var _array_size = array_length(_map_array)
	for (var _i = 0; _i < _array_size; _i++)
		event_perform_async(ev_async_social, _map_array[_i])
}
function FmodVector() constructor
{
	x = 0
	y = 0
	z = 0
}
function FmodCPUUsage() constructor
{
	dsp = 0
	stream = 0
	geometry = 0
	update = 0
	convolution1 = 0
	convolution2 = 0
}
function FmodCPUTimeUsage() constructor
{
	inclusive = 0
	exclusive = 0
}
function FmodLoopPoints() constructor
{
	loop_start = 0
	loop_end = 0
}
function FmodMinMaxDistance() constructor
{
	min_distance = 0
	max_distance = 0
}
function FmodReverbProperties() constructor
{
	decay_time = 1500
	early_delay = 7
	late_delay = 11
	hf_reference = 5000
	hf_decay_ratio = 50
	diffusion = 50
	density = 100
	low_shelf_frequency = 250
	low_shelf_gain = 0
	high_cut = 200000
	early_late_mix = 0
	wet_level = -6
}
function Fmod3DConeSettings() constructor
{
	inside_cone_angle = 0
	outside_cone_angle = 0
	outside_volume = 0
}
function Fmod3DAttributes() constructor
{
	position = new FmodVector()
	velocity = new FmodVector()
	forward = new FmodVector()
	up = new FmodVector()
}
function FmodMemoryStats() constructor
{
	current_alloced = 0
	max_alloced = 0
}
function fmod_memory_get_stats(_blocking)
{
	fmod_memory_get_stats_multiplatform(_blocking, ext_return_buffer_address())
	return ext_buffer_unpack(ext_return_buffer())
}
function fmod_debug_initialize(_flags, _mode = FMOD_DEBUG_MODE.TTY, _filename = pointer_null)
{
	return fmod_debug_initialize_multiplatform(_flags, _mode, _filename)
}
function FmodSystemCreateSoundExInfo() constructor
{
	length = 0
	file_offset = 0
	num_channels = 0
	default_frequency = 0
	format = 0
	decode_buffer_size = 0
	initial_subsound = 0
	num_subsounds = 0
	inclusion_list_num = 0
	dls_name = pointer_null
	encryption_key = pointer_null
	max_polyphony = 64
	suggested_sound_type = 0
	file_buffer_size = 0
	channel_order = 0
	initial_seek_position = 0
	initial_seek_pos_type = 0
	ignore_set_filesystem = 0
	audio_queue_policy = 0
	min_midi_granularity = 512
	non_block_thread_id = 0
}
function fmod_system_create_sound(_name_or_buff, _mode, _extra = {})
{
	return fmod_system_create_sound_multiplatform(!is_string(_name_or_buff) ? buffer_get_address(_name_or_buff) : _name_or_buff, _mode, ext_pack_args([[_extra, undefined]]))
}
function fmod_system_create_stream(_name_or_buff, _mode, _extra = {})
{
	return fmod_system_create_stream_multiplatform(!is_string(_name_or_buff) ? buffer_get_address(_name_or_buff) : _name_or_buff, _mode, ext_pack_args([[_extra, undefined]]))
}
function FmodSystemAdvancedSettings() constructor
{
	max_mpeg_codecs = 32
	max_adpcm_codecs = 32
	max_xma_codecs = 32
	max_vorbis_codecs = 32
	max_at9_codecs = 32
	max_fadpcm_codecs = 32
	max_pcm_codecs = 32
	asio_num_channels = 0
	vol0_virtual_vol = 0
	default_decode_buffer_size = 400
	profile_port = 9264
	geometry_max_fade_time = 500
	distance_filter_center_freq = 1500
	reverb_3d_instance = 0
	dsp_buffer_pool_size = 8
	resampler_method = 0
	random_seed = 0
	max_convolution_threads = 3
	max_opus_codecs = 32
}
function fmod_system_set_advanced_settings(_settings)
{
	return fmod_system_set_advanced_settings_multiplatform(ext_pack_args([[_settings, undefined]]))
}
function fmod_system_get_advanced_settings()
{
	fmod_system_get_advanced_settings_multiplatform(ext_return_buffer_address())
	return ext_buffer_unpack(ext_return_buffer())
}
function fmod_system_play_sound(_sound_ref, _pause, _channel_group_ref = undefined)
{
	_channel_group_ref ??= fmod_system_get_master_channel_group()
	return fmod_system_play_sound_multiplatform(_sound_ref, _channel_group_ref, _pause)
}
function fmod_system_play_dsp(_dsp_ref, _pause, _channel_group_ref = undefined)
{
	_channel_group_ref ??= fmod_system_get_master_channel_group()
	return fmod_system_play_dsp_multiplatform(_dsp_ref, _channel_group_ref, _pause)
}
function fmod_system_get_default_mix_matrix(_source_speaker_mode, _target_speaker_mode, _matrix_hop)
{
	fmod_system_get_default_mix_matrix_multiplatform(_source_speaker_mode, _target_speaker_mode, _matrix_hop, ext_return_buffer_address())
	return ext_buffer_unpack(ext_return_buffer())

}
function FmodSystemDriverInfo() constructor
{
	index = 0
	name = ""
	guid = ""
	system_rate = 0
	speaker_mode = 0
	speaker_mode_channels = 0
}
function fmod_system_get_driver_info(_driver_index)
{
	fmod_system_get_driver_info_multiplatform(_driver_index, ext_return_buffer_address())
	return ext_buffer_unpack(ext_return_buffer())
}
function FmodSystemSoftwareFormat() constructor
{
	sample_rate = 0
	speaker_mode = 0
	num_raw_speakers = 0
}
function fmod_system_get_software_format()
{
	fmod_system_get_software_format_multiplatform(ext_return_buffer_address())
	return ext_buffer_unpack(ext_return_buffer())
}
function FmodSystemDSPBufferSize() constructor
{
	buff_size = 0
	num_buffers = 0
}
function fmod_system_get_dsp_buffer_size()
{
	fmod_system_get_dsp_buffer_size_multiplatform(ext_return_buffer_address())
	return ext_buffer_unpack(ext_return_buffer())
}
function FmodSystemStreamBufferSize() constructor
{
	file_buffer_size = 0
	file_buffer_size_type = 0
}
function fmod_system_get_stream_buffer_size()
{
	fmod_system_get_stream_buffer_size_multiplatform(ext_return_buffer_address())
	return ext_buffer_unpack(ext_return_buffer())
}
function FmodSystemSpeakerPosition() constructor
{
	x = 0
	y = 0
	active = false
}
function fmod_system_get_speaker_position(_speaker)
{
	fmod_system_get_speaker_position_multiplatform(_speaker, ext_return_buffer_address())
	return ext_buffer_unpack(ext_return_buffer())
}
function FmodSystem3DSettings() constructor
{
	doppler_scale = 0
	distance_factor = 0
	rolloff_scale = 0
}
function fmod_system_get_3d_settings()
{
	fmod_system_get_3d_settings_multiplatform(ext_return_buffer_address())
	return ext_buffer_unpack(ext_return_buffer())
}
function FmodSystemChannelsPlaying() constructor
{
	doppler_scale = 0
	distance_factor = 0
	rolloff_scale = 0
}
function fmod_system_get_channels_playing()
{
	fmod_system_get_channels_playing_multiplatform(ext_return_buffer_address())
	return ext_buffer_unpack(ext_return_buffer())
}
function fmod_system_get_cpu_usage()
{
	fmod_system_get_cpu_usage_multiplatform(ext_return_buffer_address())
	return ext_buffer_unpack(ext_return_buffer())
}
function FmodSystemFileUsage() constructor
{
	sample_bytes_read = 0
	stream_bytes_read = 0
	other_bytes_read = 0
}
function fmod_system_get_file_usage()
{
	fmod_system_get_file_usage_multiplatform(ext_return_buffer_address())
	return ext_buffer_unpack(ext_return_buffer())
}
function fmod_system_set_3d_listener_attributes(_listener_index, _position, _velocity, _forward, _up)
{
	return fmod_system_set_3d_listener_attributes_multiplatform(_listener_index, ext_pack_args([[_position, buffer_f32],[_velocity, buffer_f32],[_forward, buffer_f32],[_up, buffer_f32]]))
}
function fmod_system_get_3d_listener_attributes(_listener_index)
{
	fmod_system_get_3d_listener_attributes_multiplatform(_listener_index, ext_return_buffer_address())
	return ext_buffer_unpack(ext_return_buffer())
}
function fmod_system_attach_channel_group_to_port(_port_type, _port_index, _channel_group_ref, _pass_thru = true)
{
	return fmod_system_attach_channel_group_to_port_multiplatform(ext_pack_args([[_port_type, buffer_s32], [_port_index, buffer_u64],[_channel_group_ref, buffer_u64], [_pass_thru, buffer_bool]]))
}
function FmodSystemRecordNumDrivers() constructor
{
	num_drivers = 0
	num_connected = 0
}
function fmod_system_get_record_num_drivers()
{
	fmod_system_get_record_num_drivers_multiplatform(ext_return_buffer_address())
	return ext_buffer_unpack(ext_return_buffer())
}
function FmodSystemRecordDriverInfo() constructor
{
	name = ""
	guid = ""
	system_rate = 0
	speaker_mode = 0
	speaker_mode_channels = 0
	state = 0
}
function fmod_system_get_record_driver_info(_record_driver_index)
{
	fmod_system_get_record_driver_info_multiplatform(_record_driver_index, ext_return_buffer_address())
	return ext_buffer_unpack(ext_return_buffer())
}
function FmodSystemGeometryOcclusion() constructor
{
	direct = 0
	reverb = 0
	listener = new FmodVector()
	source = new FmodVector()
}
function fmod_system_get_geometry_occlusion()
{
	fmod_system_get_geometry_occlusion_multiplatform(ext_return_buffer_address())
	return ext_buffer_unpack(ext_return_buffer())
}
function fmod_system_set_reverb_properties(_reverb_instance_index, _properties)
{
	return fmod_system_set_reverb_properties_multiplatform(_reverb_instance_index, ext_pack_args([[_properties, buffer_f32]]))
}
function fmod_system_get_reverb_properties(_reverb_instance_index)
{
	fmod_system_get_reverb_properties_multiplatform(_reverb_instance_index, ext_return_buffer_address())
	return ext_buffer_unpack(ext_return_buffer())
}
function fmod_system_load_geometry(_buffer_id, _length)
{
	return fmod_system_load_geometry_multiplatform(ext_pack_args([[_buffer_id, BUFFER_BUFFER]]), _length)
}
function fmod_system_update()
{
	fmod_handle_async_events()
	return fmod_system_update_multiplatform()
}
function fmod_channel_get_loop_points(_channel_ref, _loop_start_type, _loop_end_type)
{
	fmod_channel_get_loop_points_multiplatform(_channel_ref, _loop_start_type, _loop_end_type, ext_return_buffer_address())
	return ext_buffer_unpack(ext_return_buffer())
}
function fmod_channel_group_add_group(_channel_group_ref, _child_channel_group_ref, _propagate_dsp_clock = true)
{
	return fmod_channel_group_add_group_multiplatform(_channel_group_ref, _child_channel_group_ref, _propagate_dsp_clock)
}
function fmod_channel_control_set_3d_attributes(_control_ref, _pos, _vel)
{
	return fmod_channel_control_set_3d_attributes_multiplatform(_control_ref, ext_pack_args([[_pos, buffer_f32],[_vel, buffer_f32]]))
}
function FmodControl3DAttributes() constructor
{
	pos = new FmodVector()
	vel = new FmodVector()
}
function fmod_channel_control_get_3d_attributes(_control_ref)
{
	fmod_channel_control_get_3d_attributes_multiplatform(_control_ref, ext_return_buffer_address())
	return ext_buffer_unpack(ext_return_buffer())
}
function fmod_channel_control_set_3d_cone_orientation(_control_ref, _orientation)
{
	return fmod_channel_control_set_3d_cone_orientation_multiplatform(_control_ref, ext_pack_args([[_orientation, buffer_f32]]))
}
function fmod_channel_control_get_3d_cone_orientation(_control_ref)
{
	fmod_channel_control_get_3d_cone_orientation_multiplatform(_control_ref, ext_return_buffer_address())
	return ext_buffer_unpack(ext_return_buffer())
}

/// @param {real} control_ref
/// @returns {struct.Fmod3DConeSettings}
function fmod_channel_control_get_3d_cone_settings(_control_ref)
{
	// Get return buffer address
	var _return_buffer_address = ext_return_buffer_address();

	// Call to fmod extensions
	fmod_channel_control_get_3d_cone_settings_multiplatform(_control_ref, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());
	
	return _return_value;
}

/// @param {real} control_ref
/// @param {array[struct.FmodVector]} points
function fmod_channel_control_set_3d_custom_rolloff(_control_ref, _points)
{
	var _args = [
		// [ value, forced_type ]
		[ _points, buffer_f32 ], // array<struct<float>>
	]
	
	var _args_buffer_address = ext_pack_args(_args);
	
	return fmod_channel_control_set_3d_custom_rolloff_multiplatform(_control_ref, _args_buffer_address);
}

/// @param {real} control_ref
/// @returns {array[struct.FmodVector]}
function fmod_channel_control_get_3d_custom_rolloff(_control_ref)
{	
	// Get return buffer address
	var _return_buffer_address = ext_return_buffer_address();

	// Call to fmod extensions
	fmod_channel_control_get_3d_custom_rolloff_multiplatform(_control_ref, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());
	
	return _return_value ?? [];
}

function FmodControl3DDistanceFilter() constructor {
	custom = false;
	custom_level = 0;
	center_freq = 0;
}

/// @param {real} control_ref
/// @returns {struct.FmodControl3DDistanceFilter}
function fmod_channel_control_get_3d_distance_filter(_control_ref)
{
	// Get return buffer address
	var _return_buffer_address = ext_return_buffer_address();

	// Call to fmod extensions
	fmod_channel_control_get_3d_distance_filter_multiplatform(_control_ref, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());
	
	return _return_value;
}

function FmodControl3DMinMaxDistance() constructor {
	min_dist = 0;
	max_dist = 0;
}

/// @param {real} control_ref
/// @returns {struct.FmodControl3DMinMaxDistance}
function fmod_channel_control_get_3d_min_max_distance(_control_ref)
{
	// Get return buffer address
	var _return_buffer_address = ext_return_buffer_address();

	// Call to fmod extensions
	fmod_channel_control_get_3d_min_max_distance_multiplatform(_control_ref, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());
	
	return _return_value;
}

function FmodControl3DOcclusion() constructor {
	direct = 0;
	reverb = 0;
}

/// @param {real} control_ref
/// @returns {struct.FmodControl3DOcclusion}
function fmod_channel_control_get_3d_occlusion(_control_ref)
{
	// Get return buffer address
	var _return_buffer_address = ext_return_buffer_address();

	// Call to fmod extensions
	fmod_channel_control_get_3d_occlusion_multiplatform(_control_ref, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());
	
	return _return_value;
}

/// @param {real} control_ref
/// @param {array<real>} levels
function fmod_channel_control_set_mix_levels_input(_control_ref, _levels)
{
	var _args = [
		// [ value, forced_type ]
		[ _levels, buffer_f32 ], // array<float>
	];
	
	var _args_buffer_address = ext_pack_args(_args);
	
	return fmod_channel_control_set_mix_levels_input_multiplatform(_control_ref, _args_buffer_address);
}

/// @param {real} control_ref
/// @param {array<real>} matrix
/// @param {real} out_channels
/// @param {real} in_channels
/// @param {real} in_channel_hop
function fmod_channel_control_set_mix_matrix(_control_ref, _matrix, _out_channels, _in_channels, _in_channel_hop = 0)
{
	var _args = [
		// [ value, forced_type ]
		[ _matrix ?? [], buffer_f32 ],		// array<float>
		[ _out_channels, buffer_s32 ],		// s32
		[ _in_channels, buffer_s32 ],		// s32
		[ _in_channel_hop, buffer_s32 ],	// s32
	];
	
	var _args_buffer_address = ext_pack_args(_args);
	
	return fmod_channel_control_set_mix_matrix_multiplatform(_control_ref, _args_buffer_address);
}

function FmodControlMixMatrix() constructor {
	matrix = [];
	out_channels = 0;
	in_channels = 0;
}

/// @param {real} control_ref
/// @returns {struct.FmodControlMixMatrix}
function fmod_channel_control_get_mix_matrix(_control_ref, _in_channel_hop)
{
	// Get return buffer address
	var _return_buffer_address = ext_return_buffer_address();

	// Call to fmod extensions
	fmod_channel_control_get_mix_matrix_multiplatform(_control_ref, _in_channel_hop, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());
	
	return _return_value;
}

function FmodControlDSPClock() constructor {
	dsp_clock = 0;
	parent_clock = 0;
}

/// @param {real} control_ref
/// @returns {struct.FmodControlDSPClock}
function fmod_channel_control_get_dsp_clock(_control_ref)
{
	// Get return buffer address
	var _return_buffer_address = ext_return_buffer_address();

	// Call to fmod extensions
	fmod_channel_control_get_dsp_clock_multiplatform(_control_ref, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());
	
	return _return_value;
}

/// @param {real} control_ref
/// @param {real} dsp_clock_start
/// @param {real} dsp_clock_end
/// @param {bool} stop_channels
function fmod_channel_control_set_delay(_control_ref, _dsp_clock_start = 0, _dsp_clock_end = 0, _stop_channels = true)
{
	var _args = [
		// [ value, forced_type ]
		[ _dsp_clock_start, buffer_u64 ],
		[ _dsp_clock_end, buffer_u64 ],
		[ _stop_channels, buffer_bool ],
	];
	
	var _args_buffer_address = ext_pack_args(_args);
	
	return fmod_channel_control_set_delay_multiplatform(_control_ref, _args_buffer_address);
}

function FmodControlDelay() constructor {
	dsp_clock_start = 0;
	dsp_clock_end = 0;
	stop_channels = false;
}

/// @param {real} control_ref
/// @returns {struct.FmodControlDelay}
function fmod_channel_control_get_delay(_control_ref)
{
	// Get return buffer address
	var _return_buffer_address = ext_return_buffer_address();

	// Call to fmod extensions
	fmod_channel_control_get_delay_multiplatform(_control_ref, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());
	
	return _return_value;
}

/// @param {real} control_ref
/// @param {real} dsp_clock
/// @param {real} volume
function fmod_channel_control_add_fade_point(_control_ref, _dsp_clock, _volume)
{
	var _args = [
		// [ value, forced_type ]
		[ _dsp_clock, buffer_u64 ],
		[ clamp(_volume, 0, infinity), buffer_f32 ],
	];
	
	var _args_buffer_address = ext_pack_args(_args);
	
	return fmod_channel_control_add_fade_point_multiplatform(_control_ref, _args_buffer_address);
}

/// @param {real} control_ref
/// @param {real} dsp_clock
/// @param {real} volume
function fmod_channel_control_set_fade_point_ramp(_control_ref, _dsp_clock, _volume)
{
	var _args = [
		// [ value, forced_type ]
		[ _dsp_clock, buffer_u64 ],
		[ clamp(_volume, 0, infinity), buffer_f32 ],
	];
	
	var _args_buffer_address = ext_pack_args(_args);
	
	return fmod_channel_control_set_fade_point_ramp_multiplatform(_control_ref, _args_buffer_address);
}

/// @param {real} control_ref
/// @param {real} dsp_clock_start
/// @param {real} dsp_clock_end
function fmod_channel_control_remove_fade_points(_control_ref, _dsp_clock_start, _dsp_clock_end)
{
	var _args = [
		// [ value, forced_type ]
		[ _dsp_clock_start, buffer_u64 ],
		[ _dsp_clock_end, buffer_u64 ],
	];
	
	var _args_buffer_address = ext_pack_args(_args);
	
	return fmod_channel_control_remove_fade_points_multiplatform(_control_ref, _args_buffer_address);
}

function FmodControlFadePoints() constructor {
	num_points = 0;
	point_dsp_clock = [];
	point_volume = [];
}

/// @param {real} control_ref
/// @returns {struct.FmodControlFadePoints}
function fmod_channel_control_get_fade_points(_control_ref)
{
	// Get return buffer address
	var _return_buffer_address = ext_return_buffer_address();

	// Call to fmod extensions
	fmod_channel_control_get_fade_points_multiplatform(_control_ref, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());

	return _return_value;
}
/// @param {real} dsp_ref
/// @param {real} dsp_input_ref
/// @param {enum.FMOD_DSPCONNECTION_TYPE} dsp_connection_type
function fmod_dsp_add_input(_dsp_ref, _dsp_input_ref, _dsp_connection_type = FMOD_DSPCONNECTION_TYPE.STANDARD)
{
	return fmod_dsp_add_input_multiplatform(_dsp_ref, _dsp_input_ref, _dsp_connection_type);
}

function FmodDSPConnectionData() constructor {
	dsp_ref = 0;
	dsp_connection_ref = 0;
}

/// @param {real} dsp_ref
/// @returns {struct.FmodDSPConnectionData}
function fmod_dsp_get_input(_dsp_ref, _dsp_chain_index)
{
	// Get return buffer address
	var _return_buffer_address = ext_return_buffer_address();

	// Call to fmod extensions
	fmod_dsp_get_input_multiplatform(_dsp_ref, _dsp_chain_index, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());
	
	return _return_value;
}

/// @param {real} dsp_ref
/// @returns {struct.FmodDSPConnectionData}
function fmod_dsp_get_output(_dsp_ref, _dsp_chain_index)
{
	// Get return buffer address
	var _return_buffer_address = ext_return_buffer_address();

	// Call to fmod extensions
	fmod_dsp_get_output_multiplatform(_dsp_ref, _dsp_chain_index, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());
	
	return _return_value;
}

/// @param {real} dsp_ref
/// @param {real} parameter_index
/// @param {Id.Buffer} buffer
/// @param {real} length
function fmod_dsp_set_parameter_data(_dsp_ref, _parameter_index, _buffer, _length = undefined)
{
	_length ??= buffer_get_size(_buffer);
	fmod_dsp_set_parameter_data_multiplatform(_dsp_ref, _parameter_index, buffer_get_address(_buffer), _length);
}

/// @param {real} dsp_ref
/// @param {real} parameter_index
/// @param {Id.Buffer} buffer
/// @param {real} length
function fmod_dsp_get_parameter_data(_dsp_ref, _parameter_index, _buffer, _length = undefined)
{
	_length ??= buffer_get_size(_buffer);
	return fmod_dsp_get_parameter_data_multiplatform(_dsp_ref, _parameter_index, buffer_get_address(_buffer), _length);
}

function FmodDspParameterDescValue() constructor {
	default_val = 0;
	maximum = 0;
	minimum = 0;
}

function FmodDspParameterDesc() constructor {
	type = 0;
	name = "";
	label = "";
	description = "";
	int_value = new FmodDspParameterDescValue();
	float_value = new FmodDspParameterDescValue();
	bool_value = new FmodDspParameterDescValue();
}

/// @param {real} dsp_ref
/// @returns {struct.FmodDspParameterDesc}
function fmod_dsp_get_parameter_info(_dsp_ref, _parameter_index)
{
	// Get return buffer address
	var _return_buffer_address = ext_return_buffer_address();

	// Call to fmod extensions
	fmod_dsp_get_parameter_info_multiplatform(_dsp_ref, _parameter_index, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());
	
	return _return_value ?? new FmodDspParameterDesc(); 
}

function FmodDSPChannelFormat() constructor {
	channel_mask = 0;
	num_channels = 0;
	speaker_mode = 0;
}

/// @param {real} dsp_ref
/// @returns {struct.FmodDSPChannelFormat}
function fmod_dsp_get_channel_format(_dsp_ref)
{
	// Get return buffer address
	var _return_buffer_address = ext_return_buffer_address();

	// Call to fmod extensions
	fmod_dsp_get_channel_format_multiplatform(_dsp_ref, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());
	
	return _return_value ?? new FmodDSPChannelFormat();
}

/// @param {real} dsp_ref
/// @param {enum.FMOD_CHANNELMASK} channel_mask_in
/// @param {real} num_channels_in
/// @param {enum.FMOD_SPEAKERMODE} speaker_mode_in
/// @returns {struct.FmodDSPChannelFormat}
function fmod_dsp_get_output_channel_format(_dsp_ref, _channel_mask_in, _num_channels_in, _speaker_mode_in)
{
	var _args = [
		// [ value, forced_type ]
		[ _channel_mask_in, buffer_u32 ],
		[ _num_channels_in, buffer_s32 ],
		[ _speaker_mode_in, buffer_u32 ],
	];
	
	// Get arguments and return buffer addresses
	var _args_buffer_address = ext_pack_args(_args);
	var _return_buffer_address = ext_return_buffer_address();

	// Call to fmod extensions
	fmod_dsp_get_output_channel_format_multiplatform(_dsp_ref, _args_buffer_address, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());
	
	return _return_value ?? new FmodDSPChannelFormat();
}

function FmodDSPMeteringInfo() constructor {
	num_samples = 0;
	peak_level = [];
	rms_level = [];
	num_channels = 0;
}

function FmodDSPInOutMeteringInfo() constructor {
	in = new FmodDSPMeteringInfo();
	out = new FmodDSPMeteringInfo();
}

/// @param {real} dsp_ref
/// @returns {struct.FmodDSPInOutMeteringInfo}
function fmod_dsp_get_metering_info(_dsp_ref)
{	
	// Get return buffer address
	var _return_buffer_address = ext_return_buffer_address();

	// Call to fmod extensions
	fmod_dsp_get_metering_info_multiplatform(_dsp_ref, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());
	
	return _return_value ?? new FmodDSPInOutMeteringInfo();
}

function FmodDSPMeteringEnableInfo() constructor {
	enabled_in = false;
	enabled_out = false;
}

/// @param {real} dsp_ref
/// @returns {struct.FmodDSPMeteringEnableInfo}
function fmod_dsp_get_metering_enabled(_dsp_ref)
{
	// Get return buffer address
	var _return_buffer_address = ext_return_buffer_address();

	// Call to fmod extensions
	fmod_dsp_get_metering_enabled_multiplatform(_dsp_ref, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());
	
	return _return_value ?? new FmodDSPMeteringEnableInfo();
}

function FmodDSPWetDryMixInfo() constructor {
	pre_wet = 0;
	post_wet = 0;
	dry = 0;
}

/// @param {real} dsp_ref
/// @returns {struct.FmodDSPWetDryMixInfo}
function fmod_dsp_get_wet_dry_mix(_dsp_ref)
{
	// Get return buffer address
	var _return_buffer_address = ext_return_buffer_address();

	// Call to fmod extensions
	fmod_dsp_get_wet_dry_mix_multiplatform(_dsp_ref, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());
	
	return _return_value ?? FmodDSPWetDryMixInfo();
}

function FmodDSPInfo() constructor {
	name = "";
	version = 0;
	channels = 0;
	config_width = 0;
	config_height = 0;
}

/// @param {real} dsp_ref
/// @returns {struct.FmodDSPInfo}
function fmod_dsp_get_info(_dsp_ref)
{	
	// Get return buffer address
	var _return_buffer_address = ext_return_buffer_address();

	// Call to fmod extensions
	fmod_dsp_get_info_multiplatform(_dsp_ref, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());
	
	return _return_value ?? new FmodDSPInfo();
}

/// @param {real} dsp_ref
/// @returns {struct.FmodCPUTimeUsage}
function fmod_dsp_get_cpu_usage(_dsp_ref)
{
	// Get return buffer address
	var _return_buffer_address = ext_return_buffer_address();

	// Call to fmod extensions
	fmod_dsp_get_cpu_usage_multiplatform(_dsp_ref, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());
	
	return _return_value ?? new FmodCPUTimeUsage();
}

/// @param {real} dsp_ref
/// @param {real} dsp_other_ref
/// @param {real} dsp_connection_ref
/// @returns {real}
function fmod_dsp_disconnect_from(_dsp_ref, _dsp_other_ref = 0, _dsp_connection_ref = 0) {
	return fmod_dsp_disconnect_from_mutliplatform(_dsp_ref, _dsp_other_ref, _dsp_connection_ref);
}
/// @param {real} dsp_connection_ref
/// @param {array<real>} matrix
/// @param {real} out_channels
/// @param {real} in_channels
/// @param {real} in_channel_hop
function fmod_dsp_connection_set_mix_matrix(_dsp_connection_ref, _matrix, _out_channels, _in_channels, _in_channel_hop = 0)
{
	var _args = [
		// [ value, forced_type ]
		[ _matrix, buffer_f32 ],
		[ _out_channels, buffer_s32 ],
		[ _in_channels, buffer_s32 ],
		[ _in_channel_hop, buffer_s32 ],
	];
	
	var _args_buffer_address = ext_pack_args(_args);
	
	return fmod_dsp_connection_set_mix_matrix_multiplatform(_dsp_connection_ref, _args_buffer_address);
}

function FmodDSPConnectionMixMatrix() constructor {
	matrix = [];
	out_channels = 0;
	in_channels = 0;
}

/// @param {real} dsp_connection_ref
/// @param {real} in_channel_hop
/// @returns {struct.FmodDSPConnectionMixMatrix}
function fmod_dsp_connection_get_mix_matrix(_dsp_ref, _in_channel_hop)
{
	// Get return buffer address
	var _return_buffer_address = ext_return_buffer_address();

	// Call to fmod extensions
	fmod_dsp_connection_get_mix_matrix_multiplatform(_dsp_ref, _in_channel_hop, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());
	
	return _return_value ?? new FmodDSPConnectionMixMatrix();
}
function FmodGeometryPolygonAttributes() constructor {
	direct_occlusion = 0;
	reverb_occlusion = 0;
	double_sided = false;
}

/// @param {real} geometry_ref
/// @param {real} polygon_index
/// @returns {struct.FmodGeometryPolygonAttributes}
function fmod_geometry_get_polygon_attributes(_geometry_ref, _polygon_index)
{
	// Get return buffer address
	var _return_buffer_address = ext_return_buffer_address();

	// Call to fmod extensions
	fmod_geometry_get_polygon_attributes_multiplatform(_geometry_ref, _polygon_index, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());
	
	return _return_value ?? new FmodGeometryPolygonAttributes();
}

/// @param {real} geometry_ref
/// @param {real} polygon_index
/// @param {real} vertex_index
/// @param {struct.FmodVector} position
function fmod_geometry_set_polygon_vertex(_geometry_ref, _polygon_index, _vertex_index, _position)
{
	var _args = [
		// [ value, forced_type ]
		[ _position, buffer_f32 ], // struct<float>
	];
	
	var _args_buffer_address = ext_pack_args(_args);
	
	return fmod_geometry_set_polygon_vertex_multiplatform(_geometry_ref, _polygon_index, _vertex_index, _args_buffer_address);
}

/// @param {real} geometry_ref
/// @param {real} polygon_index
/// @param {real} vertex_index
/// @returns {struct.FmodVector}
function fmod_geometry_get_polygon_vertex(_geometry_ref,_polygon_index,_vertex_index)
{
	// Get return buffer address
	var _return_buffer_address = ext_return_buffer_address();

	// Call to fmod extensions
	fmod_geometry_get_polygon_vertex_multiplatform(_geometry_ref, _polygon_index, _vertex_index, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());
	
	return _return_value ?? new FmodVector();
}

/// @param {real} geometry_ref
/// @param {struct.FmodVector} position
function fmod_geometry_set_position(_geometry_ref, _position)
{
	var _args = [
		// [ value, forced_type ]
		[ _position, buffer_f32 ], // struct<float>
	];
	
	var _args_buffer_address = ext_pack_args(_args);
	
	return fmod_geometry_set_position_multiplatform(_geometry_ref, _args_buffer_address);
}

/// @param {real} geometry_ref
/// @returns {struct.FmodVector}
function fmod_geometry_get_position(_geometry_ref)
{
	// Get return buffer address
	var _return_buffer_address = ext_return_buffer_address();

	// Call to fmod extensions
	fmod_geometry_get_position_multiplatform(_geometry_ref, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());
	
	return _return_value ?? new FmodVector();
}

/// @param {real} geometry_ref
/// @param {struct.FmodVector} forward
/// @param {struct.FmodVector} up
function fmod_geometry_set_rotation(_geometry_ref, _forward, _up)
{
	var _args = [
		// [ value, forced_type ]
		[ _forward, buffer_f32 ],	// struct<float>
		[ _up, buffer_f32 ],		// struct<float>
	];
	
	var _args_buffer_address = ext_pack_args(_args);
	
	return fmod_geometry_set_rotation_multiplatform(_geometry_ref, _args_buffer_address);
}

function FmodGeometryRotation() constructor {
	forward = new FmodVector();
	up = new FmodVector();
}

/// @param {real} geometry_ref
/// @returns {struct.FmodGeometryRotation} position
function fmod_geometry_get_rotation(_geometry_ref)
{
	// Get return buffer address
	var _return_buffer_address = ext_return_buffer_address();

	// Call to fmod extensions
	fmod_geometry_get_rotation_multiplatform(_geometry_ref, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());
	
	return _return_value ?? new FmodGeometryRotation();
}

/// @param {real} geometry_ref
/// @param {struct.FmodVector} scale
function fmod_geometry_set_scale(_geometry_ref, _scale)
{
	var _args = [
		// [ value, forced_type ]
		[ _scale, buffer_f32 ],	// struct<float>
	];
	
	var _args_buffer_address = ext_pack_args(_args);
	
	return fmod_geometry_set_scale_multiplatform(_geometry_ref, _args_buffer_address);
}

/// @param {real} geometry_ref
/// @returns {struct.FmodVector}
function fmod_geometry_get_scale(_geometry_ref)
{
	// Get return buffer address
	var _return_buffer_address = ext_return_buffer_address();

	// Call to fmod extensions
	fmod_geometry_get_scale_multiplatform(_geometry_ref, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());
	
	return _return_value ?? new FmodVector();
}

/// @param {real} geometry_ref
/// @param {real} direct_occlusion
/// @param {real} reverb_occlusion
/// @param {bool} double_sided
/// @param {array<struct.FmodVector>} vertices
function fmod_geometry_add_polygon(_geometry_ref, _direct_occlusion, _reverb_occlusion, _double_sided, _vertices)
{
	var _args = [
		// [ value, forced_type ]
		[ _direct_occlusion, buffer_f32 ],	// float
		[ _reverb_occlusion, buffer_f32 ],	// float
		[ _double_sided, buffer_bool ],		// bool
		[ _vertices, buffer_f32 ],			// array<struct<float>>
	];
	
	var _args_buffer_address = ext_pack_args(_args);
	
	return fmod_geometry_add_polygon_multiplatform(_geometry_ref, _args_buffer_address);
}

function FmodMaxPolygonsInfo() constructor {
	max_polygons = 0;
	max_vertices = 0;
}

/// @param {real} geometry_ref
/// @returns {struct.FmodMaxPolygonsInfo}
function fmod_geometry_get_max_polygons(_geometry_ref) {
	// Get return buffer address
	var _return_buffer_address = ext_return_buffer_address();

	// Call to fmod extensions
	fmod_geometry_get_max_polygons_multiplatform(_geometry_ref, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());
	
	return _return_value ?? new FmodMaxPolygonsInfo();
}

/// @param {real} geometry_ref
/// @param {Id.Buffer} buffer_id
/// @returns {real}
function fmod_geometry_save(_geometry_ref, _buffer_id) {

	var _args = [
		// [ value, forced_type ]
		[ _buffer_id, BUFFER_BUFFER ],
	];
	
	var _args_buffer_address = ext_pack_args(_args);
	
	return fmod_geometry_save_multiplatform(_geometry_ref, _args_buffer_address);
}

/// @param {real} reverb_3d_ref
/// @param {struct.FmodVector} position
/// @param {real} min_distance
/// @param {real} max_distance
function fmod_reverb_3d_set_3d_attributes(_reverb_3d_ref, _position, _min_distance, _max_distance)
{
	var _args = [
		// [ value, forced_type ]
		[ _position, buffer_f32 ],	// struct<float>
	];
	
	var _args_buffer_address = ext_pack_args(_args);
	
	return fmod_reverb_3d_set_3d_attributes_multiplatform(_reverb_3d_ref, _args_buffer_address, _min_distance, _max_distance);
}

function FmodReverb3DAttributes() : FmodMinMaxDistance() constructor {
	position = new FmodVector();
}

/// @param {real} reverb_3d_ref
/// @returns {struct.FmodReverb3DAttributes}
function fmod_reverb_3d_get_3d_attributes(_reverb_3d_ref)
{
	// Get return buffer address
	var _return_buffer_address = ext_return_buffer_address();

	// Call to fmod extensions
	fmod_reverb_3d_get_3d_attributes_multiplatform(_reverb_3d_ref, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());
	
	return _return_value ?? new FmodReverb3DAttributes();
}

/// @param {real} reverb_3d_ref
/// @returns {struct.FmodReverbProperties}
function fmod_reverb_3d_get_properties(_reverb_3d_ref)
{
	// Get return buffer address
	var _return_buffer_address = ext_return_buffer_address();

	// Call to fmod extensions
	fmod_reverb_3d_get_properties_multiplatform(_reverb_3d_ref, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());
	
	return _return_value ?? new FmodReverbProperties();
}

function FmodSoundFormat() constructor {
	type = FMOD_SOUND_TYPE.UNKNOWN;
	format = FMOD_SOUND_FORMAT.NONE;
	channels = 0;
	bits = 0;
}

/// @param {real} sound_ref
/// @returns {struct.FmodSoundFormat}
function fmod_sound_get_format(_sound_ref)
{
	// Get return buffer address
	var _return_buffer_address = ext_return_buffer_address();

	// Call to fmod extensions
	fmod_sound_get_format_multiplatform(_sound_ref, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());
	
	return _return_value ?? new FmodSoundFormat();
}

function FmodSoundNumTags() constructor {
	num_tags = 0;
	num_tags_updated = 0;
}

/// @param {real} sound_ref
/// @returns {struct.FmodSoundNumTags}
function fmod_sound_get_num_tags(_sound_ref)
{
	// Get return buffer address
	var _return_buffer_address = ext_return_buffer_address();

	// Call to fmod extensions
	fmod_sound_get_num_tags_multiplatform(_sound_ref, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());
	
	return _return_value ?? new FmodSoundNumTags();
}

function FmodSoundTag() constructor {
	name = "";
	type = 0;
	update = 0;
	data_len = 0;
	data_type = 0;
}

/// @param {real} sound_ref
/// @param {real} tag_index
/// @param {Id.Buffer} data_buffer
/// @returns {struct.FmodSoundTag}
function fmod_sound_get_tag(_sound_ref, _tag_index, _data_buffer)
{
	var _args = [
		// [ value, forced_type ]
		[ _data_buffer, BUFFER_BUFFER ], // Id.Buffer
	];
	
	// Get args buffer and return buffer address
	var _args_buffer_address = ext_pack_args(_args);
	var _return_buffer_address = ext_return_buffer_address();
	
	fmod_sound_get_tag_multiplatform(_sound_ref, _tag_index, _args_buffer_address, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());
	
	return _return_value ?? new FmodSoundTag();
}

/// @param {real} sound_ref
/// @returns {struct.Fmod3DConeSettings}
function fmod_sound_get_3d_cone_settings(_sound_ref)
{	
	// Get return buffer address
	var _return_buffer_address = ext_return_buffer_address();

	// Call to fmod extensions
	fmod_sound_get_3d_cone_settings_multiplatform(_sound_ref, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());
	
	return _return_value ?? new Fmod3DConeSettings();
}

/// @param {real} sound_ref
/// @param {array<struct.FmodVector>} points
function fmod_sound_set_3d_custom_rolloff(_sound_ref, _points)
{
	var _args = [
		// [ value, forced_type ]
		[ _points, buffer_f32 ], // struct<float>
	];
	
	var _args_buffer_address = ext_pack_args(_args);
	
	return fmod_sound_set_3d_custom_rolloff_multiplatform(_sound_ref, _args_buffer_address);
}

/// @param {real} sound_ref
/// @returns {array<struct.FmodVector>}
function fmod_sound_get_3d_custom_rolloff(_sound_ref)
{
	// Get return buffer address
	var _return_buffer_address = ext_return_buffer_address();

	// Call to fmod extensions
	fmod_sound_get_3d_custom_rolloff_multiplatform(_sound_ref, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());
	
	return _return_value ?? [];
}

/// @param {real} sound_ref
/// @returns {struct.FmodMinMaxDistance}
function fmod_sound_get_3d_min_max_distance(_sound_ref)
{
	// Get return buffer address
	var _return_buffer_address = ext_return_buffer_address();

	// Call to fmod extensions
	fmod_sound_get_3d_min_max_distance_multiplatform(_sound_ref, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());
	
	return _return_value ?? new FmodMinMaxDistance();
}

function FmodSoundDefaults() constructor {
	frequency = 0;
	priority = 0;
}

/// @param {real} sound_ref
/// @returns {struct.FmodSoundDefaults}
function fmod_sound_get_defaults(_sound_ref)
{
	// Get return buffer address
	var _return_buffer_address = ext_return_buffer_address();

	// Call to fmod extensions
	fmod_sound_get_defaults_multiplatform(_sound_ref, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());
	
	return _return_value ?? new FmodSoundDefaults();
}

/// @param {real} sound_ref
/// @param {real} loop_start_type
/// @param {real} loop_end_type
/// @returns {struct.FmodLoopPoints}
function fmod_sound_get_loop_points(_sound_ref, _loop_start_type, _loop_end_type)
{
	// Get return buffer address
	var _return_buffer_address = ext_return_buffer_address();

	// Call to fmod extensions
	fmod_sound_get_loop_points_multiplatform(_sound_ref, _loop_start_type, _loop_end_type, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());
	
	return _return_value ?? new FmodLoopPoints();
}

function FmodSoundOpenState() constructor {
	open_state = 0;
	percent_buffered = 0;
	starving = false;
	disk_busy = false;
}

/// @param {real} sound_ref
/// @returns {struct.FmodSoundOpenState}
function fmod_sound_get_open_state(_sound_ref)
{
	// Get return buffer address
	var _return_buffer_address = ext_return_buffer_address();

	// Call to fmod extensions
	fmod_sound_get_open_state_multiplatform(_sound_ref, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());
	
	return _return_value ?? new FmodSoundOpenState();
}

/// @param {real} sound_ref
/// @param {Id.Buffer} buff
/// @param {real} length
/// @param {real} offset
function fmod_sound_read_data(_sound_ref, _buff, _length, _offset)
{
	var _args = [
		// [ value, forced_type ]
		[ _buff, BUFFER_BUFFER ],
		[ _length, buffer_u32 ], 
		[ _offset, buffer_u32 ],
	];
	
	var _args_buffer_address = ext_pack_args(_args);
	
	return fmod_sound_read_data_multiplatform(_sound_ref, _args_buffer_address);
}

function FmodSoundLockChunck() constructor {
	length = 0;
	patch_address = pointer_null;
}

function FmodSoundLock() constructor {
	buffer1 = new FmodSoundLockChunck();
	buffer2 = new FmodSoundLockChunck();
}

/// @param {real} sound_ref
/// @param {real} offset
/// @param {real} length
/// @param {Id.Buffer} buff1
/// @param {Id.Buffer} buff2
/// @returns {struct.FmodSoundLock}
function fmod_sound_lock(_sound_ref, _offset, _length, _buff1, _buff2)
{
	var _args = [
		// [ value, forced_type ]
		[ _offset, buffer_u32 ],
		[ _length, buffer_u32 ], 
		[ _buff1, BUFFER_BUFFER ],
		[ _buff2, BUFFER_BUFFER ],
	];
	
	// Get args buffer and return buffer address
	var _args_buffer_address = ext_pack_args(_args);
	var _return_buffer_address = ext_return_buffer_address();
	
	fmod_sound_lock_multiplatform(_sound_ref, _args_buffer_address, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());
	
	return _return_value ?? new FmodSoundLock();
}

/// @param {real} sound_ref
/// @param {real} buff1
/// @param {real} len1
/// @param {real} address1
/// @param {real} buff2
/// @param {real} len2
/// @param {real} address2
function fmod_sound_unlock(_sound_ref, _buff1, _len1, _address1, _buff2 = undefined, _len2 = undefined, _address2 = undefined)
{
	var _args = [
		// [ value, forced_type ]
		[ _buff1, BUFFER_BUFFER ],
		[ _len1, buffer_u32 ],
		[ _address1, BUFFER_POINTER ],
		[ _buff2, BUFFER_BUFFER ],
		[ _len2, buffer_u32 ],
		[ _address2, BUFFER_POINTER ],
	];
	
	// Get args buffer and return buffer address
	var _args_buffer_address = ext_pack_args(_args);
	
	return fmod_sound_unlock_multiplatform(_sound_ref, _args_buffer_address);
}

function FmodSyncPoint() constructor {
	name = "";
	offset = 0;
}

/// @param {real} sound_ref
/// @param {real} point_index
/// @param {enum.FMOD_TIMEUNIT} offset_type
/// @returns {struct.FmodSyncPoint}
function fmod_sound_get_sync_point(_sound_ref, _point_index, _offset_type)
{
	// Get return buffer address
	var _return_buffer_address = ext_return_buffer_address();

	// Call to fmod extensions
	fmod_sound_get_sync_point_multiplatform(_sound_ref, _point_index, _offset_type, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());
	
	return _return_value ?? new FmodSyncPoint();
}

function FmodStudioMemoryUsage() constructor {
	inclusive = 0;
	exclusive = 0;
	sample_data = 0;
}

function FmodStudioParameter() constructor {
	value = 0;
	final_value = 0;
}

function FmodStudioParameterId() constructor {
	data1 = 0;
	data2 = 0;
}

/// @param {real} bus_ref
/// @param {real} port_index
function fmod_studio_bus_set_port_index(_bus_ref, _port_index)
{
	var _args = [
		// [ value, forced_type ]
		[ _port_index, buffer_u64 ],
	];
	
	// Get args buffer address
	var _args_buffer_address = ext_pack_args(_args);
	
	return fmod_studio_bus_set_port_index_multiplatform(_bus_ref, _args_buffer_address);
}

/// @param {real} bus_ref
/// @returns {real} port_index
function fmod_studio_bus_get_port_index(_bus_ref)
{
	// Get return buffer address
	var _return_buffer_address = ext_return_buffer_address();

	// Call to fmod extensions
	fmod_studio_bus_get_port_index_multiplatform(_bus_ref, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());
	
	return _return_value;
}

/// @param {real} bus_ref
/// @returns {struct.FmodCPUUsage}
function fmod_studio_bus_get_cpu_usage(_bus_ref)
{
	// Get return buffer address
	var _return_buffer_address = ext_return_buffer_address();

	// Call to fmod extensions
	fmod_studio_bus_get_cpu_usage_multiplatform(_bus_ref, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());

	return _return_value ?? new FmodCPUUsage();
}

/// @param {real} bus_ref
/// @returns {struct.FmodStudioMemoryUsage}
function fmod_studio_bus_get_memory_usage(_bus_ref)
{
	// Get return buffer address
	var _return_buffer_address = ext_return_buffer_address();

	// Call to fmod extensions
	fmod_studio_bus_get_memory_usage_multiplatform(_bus_ref, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());

	return _return_value ?? new FmodStudioMemoryUsage();
}

function FmodCommandReplayCurrentCommand() constructor {
	command_index = 0;
	command_time = 0;
}

/// @param {real} command_replay_ref
/// @returns {struct.FmodCommandReplayCurrentCommand}
function fmod_studio_command_replay_get_current_command(_command_replay_ref)
{
	// Get return buffer address
	var _return_buffer_address = ext_return_buffer_address();

	// Call to fmod extensions
	fmod_studio_command_replay_get_current_command_multiplatform(_command_replay_ref, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());

	return _return_value ?? new FmodCommandReplayCurrentCommand();
}

function FmodCommandReplayCommandInfo() constructor {
	command_name = "";
	parent_command_index = 0;
	frame_time = 0;
	instance_type = 0;
	output_type = 0;
	instance_handle = 0;
	output_handle = 0;
}

/// @param {real} command_replay_ref
/// @param {real} command_index
/// @returns {struct.FmodCommandReplayCommandInfo}
function fmod_studio_command_replay_get_command_info(_command_replay_ref, _command_index)
{
	// Get return buffer address
	var _return_buffer_address = ext_return_buffer_address();

	// Call to fmod extensions
	fmod_studio_command_replay_get_command_info_multiplatform(_command_replay_ref, _command_index, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());
	
	return _return_value ?? new FmodCommandReplayCommandInfo();
}

/// @param {real} event_description_ref
/// @returns {struct.FmodMinMaxDistance}
function fmod_studio_event_description_get_min_max_distance(_event_description_ref)
{
	// Get return buffer address
	var _return_buffer_address = ext_return_buffer_address();

	// Call to fmod extensions
	fmod_studio_event_description_get_min_max_distance_multiplatform(_event_description_ref, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());
	
	return _return_value ?? new FmodMinMaxDistance();
}


function FmodStudioUserProperty() constructor {
	name = "";
	type = FMOD_STUDIO_USER_PROPERTY_TYPE.BOOLEAN;
	string_value = "";
	int_value = 0;
	bool_value = false;
	float_value = 1.0
}


/// @param {real} event_description_ref
/// @param {string} name
function fmod_studio_event_description_get_user_property(_event_description_ref, _name) {
	// Get return buffer address
	var _return_buffer_address = ext_return_buffer_address();

	// Call to fmod extensions
	fmod_studio_event_description_get_user_property_multiplatform(_event_description_ref, _name, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());
	
	return _return_value ?? new FmodStudioUserProperty();
}

/// @param {real} event_description_ref
/// @param {real} index
function fmod_studio_event_description_get_user_property_by_index(_event_description_ref, _index) {
	// Get return buffer address
	var _return_buffer_address = ext_return_buffer_address();

	// Call to fmod extensions
	fmod_studio_event_description_get_user_property_by_index_multiplatform(_event_description_ref, _index, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());
	
	return _return_value ?? new FmodStudioUserProperty();
}

function FmodStudioEventInstanceVolume() constructor {
	volume = 0;
	final_volume = 0;
}

/// @param {real} event_instance_ref
/// @returns {struct.FmodStudioEventInstanceVolume}
function fmod_studio_event_instance_get_volume(_event_instance_ref)
{
	// Get return buffer address
	var _return_buffer_address = ext_return_buffer_address();

	// Call to fmod extensions
	fmod_studio_event_instance_get_volume_multiplatform(_event_instance_ref, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());
	
	return _return_value ?? new FmodStudioEventInstanceVolume();
}

/// @param {real} event_instance_ref
/// @param {struct.Fmod3DAttributes} attributes
function fmod_studio_event_instance_set_3d_attributes(_event_instance_ref, _attributes)
{
	var _args = [
		// [ value, forced_type ]
		[ _attributes, buffer_f32 ],
	];
	
	// Get args buffer address
	var _args_buffer_address = ext_pack_args(_args);
	
	return fmod_studio_event_instance_set_3d_attributes_multiplatform(_event_instance_ref, _args_buffer_address);
}

/// @param {real} event_instance_ref
/// @returns {struct.Fmod3DAttributes}
function fmod_studio_event_instance_get_3d_attributes(_event_instance_ref)
{
	// Get return buffer address
	var _return_buffer_address = ext_return_buffer_address();

	// Call to fmod extensions
	fmod_studio_event_instance_get_3d_attributes_multiplatform(_event_instance_ref, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());
	
	return _return_value ?? new Fmod3DAttributes();
}

/// @param {real} event_instance_ref
/// @returns {struct.FmodMinMaxDistance}
function fmod_studio_event_instance_get_min_max_distance(_event_instance_ref)
{	
	// Get return buffer address
	var _return_buffer_address = ext_return_buffer_address();

	// Call to fmod extensions
	fmod_studio_event_instance_get_min_max_distance_multiplatform(_event_instance_ref, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());
	
	return _return_value ?? new FmodMinMaxDistance();
}

/// @param {real} event_instance_ref
/// @param {string} name
/// @returns {struct.FmodStudioParameter}
function fmod_studio_event_instance_get_parameter_by_name(_event_instance_ref, _name)
{
	// Get return buffer address
	var _return_buffer_address = ext_return_buffer_address();

	// Call to fmod extensions
	fmod_studio_event_instance_get_parameter_by_name_multiplatform(_event_instance_ref, _name, _return_buffer_address);
	
	// Unpack return value
	var _return_value = ext_buffer_unpack(ext_return_buffer());
	
	return _return_value ?? new FmodStudioParameter();
}
function fmod_studio_event_instance_set_parameter_by_name(_event_instance_ref, _name, _value, _ignore_seek_speed = false)
{
	return fmod_studio_event_instance_set_parameter_by_name_multiplatform(_event_instance_ref, _name, _value, _ignore_seek_speed)
}
function fmod_studio_event_instance_set_parameter_by_id(_event_instance_ref, _paramater_id, _value, _ignore_seek_speed = false)
{
	return fmod_studio_event_instance_set_parameter_by_id_multiplatform(_event_instance_ref, ext_pack_args([[_paramater_id, buffer_u32]]), _value, _ignore_seek_speed);
}
function fmod_studio_event_instance_set_parameter_by_id_with_label(_event_instance_ref, _paramater_id, _label, _ignore_seek_speed = false)
{
	return fmod_studio_event_instance_set_parameter_by_id_with_label_multiplatform(_event_instance_ref, ext_pack_args([[_paramater_id, buffer_u32]]), _label, _ignore_seek_speed)
}
function fmod_studio_event_instance_get_parameter_by_id(_event_instance_ref, _paramater_id)
{
	fmod_studio_event_instance_get_parameter_by_id_multiplatform(_event_instance_ref, ext_pack_args([[_paramater_id, buffer_u32]]), ext_return_buffer_address())
	return ext_buffer_unpack(ext_return_buffer()) ?? new FmodStudioParameter()
}
function fmod_studio_event_instance_get_cpu_usage(_event_instance_ref)
{
	fmod_studio_event_instance_get_cpu_usage_multiplatform(_event_instance_ref, ext_return_buffer_address())
	return ext_buffer_unpack(ext_return_buffer()) ?? new FmodCPUUsage()
}
function fmod_studio_event_instance_get_memory_usage(_event_instance_ref)
{
	fmod_studio_event_instance_get_memory_usage_multiplatform(_event_instance_ref, ext_return_buffer_address())
	return ext_buffer_unpack(ext_return_buffer()) ?? new FmodStudioMemoryUsage()
}
function fmod_studio_system_load_bank_memory(_buff_data, _length, _mode, _flags)
{
	return fmod_studio_system_load_bank_memory_multiplatform(buffer_get_address(_buff_data), _length, _mode, _flags)
}
function fmod_studio_system_set_listener_attributes(_listener_index, _attributes, _attenuation = undefined)
{
	var _args = [[_attributes, buffer_f32]]
	if !is_undefined(_attenuation)
		array_push(_args, [_attenuation, buffer_f32])
	return fmod_studio_system_set_listener_attributes_multiplatform(_listener_index, ext_pack_args(_args))
}

function FmodStudioListenerAttributes() constructor
{
	attributes = new Fmod3DAttributes()
	attenuation = new FmodVector()
}
function fmod_studio_system_get_listener_attributes(_listener_index)
{
	fmod_studio_system_get_listener_attributes_multiplatform(_listener_index, ext_return_buffer_address())
	return ext_buffer_unpack(ext_return_buffer()) ?? new FmodStudioListenerAttributes()
}
function fmod_studio_system_get_parameter_by_id(_parameter_id)
{
	fmod_studio_system_get_parameter_by_id_multiplatform(ext_pack_args([[_parameter_id, buffer_u32]]), ext_return_buffer_address())
	return ext_buffer_unpack(ext_return_buffer())
}
function fmod_studio_system_set_parameter_by_id(_parameter_id, _value, _ignore_seek_speed = false)
{
	return fmod_studio_system_set_parameter_by_id_multiplatform(ext_pack_args([[_parameter_id, buffer_u32]]), _value, _ignore_seek_speed)
}
function fmod_studio_system_set_parameter_by_id_with_label(_parameter_id, _label, _ignore_seek_speed = false)
{
	return fmod_studio_system_set_parameter_by_id_with_label_multiplatform(ext_pack_args([[_parameter_id, buffer_u32]]), _label, _ignore_seek_speed)
}
function fmod_studio_system_get_parameter_by_name(_name)
{
	fmod_studio_system_get_parameter_by_name_multiplatform(_name, ext_return_buffer_address())
	return ext_buffer_unpack(ext_return_buffer()) ?? new FmodStudioParameter()
}
function fmod_studio_system_get_parameter_label_by_id(_parameter_id, _label_index)
{
	return fmod_studio_system_get_parameter_label_by_id_multiplatform(ext_pack_args([[_parameter_id, buffer_u32]]), _label_index)
}
function FmodStudioBufferInfo() constructor
{
	current_usage = 0
	peak_usage = 0
	capacity = 0
	stall_count = 0
	stall_time = 0
}
function FmodStudioBufferUsage() constructor
{
	command_queue = FmodStudioBufferInfo()
}
function fmod_studio_system_get_buffer_usage()
{
	fmod_studio_system_get_buffer_usage_multiplatform(ext_return_buffer_address())
	return ext_buffer_unpack(ext_return_buffer()) ?? new FmodStudioBufferUsage()
}
function fmod_studio_system_get_memory_usage()
{
	fmod_studio_system_get_memory_usage_multiplatform(ext_return_buffer_address())
	return ext_buffer_unpack(ext_return_buffer()) ?? new FmodStudioMemoryUsage()
}
function FmodStudioCPUUsage() constructor
{
	core = new FmodCPUUsage()
	studio = {update: 0}
}
function fmod_studio_system_get_cpu_usage()
{
	fmod_studio_system_get_cpu_usage_multiplatform(ext_return_buffer_address())
	return ext_buffer_unpack(ext_return_buffer()) ?? new FmodStudioCPUUsage()
}
function fmod_studio_system_get_bank_list()
{
	fmod_studio_system_get_bank_list_multiplatform(ext_return_buffer_address())
	return ext_buffer_unpack(ext_return_buffer()) ?? []
}
function fmod_studio_system_get_parameter_description_by_name(_name)
{
	fmod_studio_system_get_parameter_description_by_name_multiplatform(_name, ext_return_buffer_address())
	return ext_buffer_unpack(ext_return_buffer()) ?? new FmodStudioParameterDescription()
}
function fmod_studio_system_get_parameter_description_by_id(_parameter_id)
{
	fmod_studio_system_get_parameter_description_by_id_multiplatform(ext_pack_args([[_parameter_id, buffer_u32]]), ext_return_buffer_address())
	return ext_buffer_unpack(ext_return_buffer()) ?? new FmodStudioParameterDescription()
}
function fmod_studio_system_get_parameter_description_list()
{
	fmod_studio_system_get_parameter_description_list_multiplatform(ext_return_buffer_address())
	return ext_buffer_unpack(ext_return_buffer()) ?? []
}
function FmodStudioAdvancedSettings() constructor
{
	command_queue_size = 32768
	handle_initial_size = 8192 * 8
	studio_update_period = 20
	idle_sampledata_pool_size = 262144
	streaming_schedule_delay = 8192
	encryption_key = pointer_null
}
function fmod_studio_system_set_advanced_settings(_settings)
{
	return fmod_studio_system_set_advanced_settings_multiplatform(ext_pack_args([[_settings.command_queue_size, buffer_u32],[_settings.handle_initial_size, buffer_u32],[_settings.studio_update_period, buffer_s32],[_settings.idle_sample_data_pool_size, buffer_s32],[_settings.streaming_schedule_delay, buffer_u32],[_settings.encryption_key, buffer_string]]))
}
function fmod_studio_system_get_advanced_settings()
{
	fmod_studio_system_get_advanced_settings_multiplatform(ext_return_buffer_address())
	return ext_buffer_unpack(ext_return_buffer()) ?? new FmodStudioAdvancedSettings()
}
function FmodStudioSoundInfo() constructor
{
	ext_info = new FmodSystemCreateSoundExInfo()
	name_or_data = ""
	mode = 0
	sub_sound_index = 0
}
function fmod_studio_system_get_sound_info(_key)
{
	fmod_studio_system_get_sound_info_multiplatform(_key, ext_return_buffer_address())
	return ext_buffer_unpack(ext_return_buffer()) ?? new FmodStudioSoundInfo()
}
function fmod_studio_system_set_parameter_by_name(_name, _value, _ignore_seek_speed = false)
{
	return fmod_studio_system_set_parameter_by_name_multiplatform(_name, _value, _ignore_seek_speed)
}
function fmod_studio_system_set_parameter_by_name_with_label(_name, _label, _ignore_seek_speed = false)
{
	return fmod_studio_system_set_parameter_by_name_with_label_multiplatform(_name, _label, _ignore_seek_speed)
}
function fmod_studio_system_update()
{
	fmod_handle_async_events()
	return fmod_studio_system_update_multiplatform()
}
function fmod_studio_bank_get_event_description_list(_bank_ref)
{
	fmod_studio_bank_get_event_description_list_multiplatform(_bank_ref, ext_return_buffer_address())
	return ext_buffer_unpack(ext_return_buffer()) ?? []
}
function fmod_studio_bank_get_bus_list(_bank_ref)
{
	fmod_studio_bank_get_bus_list_multiplatform(_bank_ref, ext_return_buffer_address())
	return ext_buffer_unpack(ext_return_buffer()) ?? []
}
function fmod_studio_bank_get_vca_list(_bank_ref)
{
	fmod_studio_bank_get_vca_list_multiplatform(_bank_ref, ext_return_buffer_address())
	return ext_buffer_unpack(ext_return_buffer()) ?? []
}
function FmodStudioStringInfo() constructor
{
	path = ""
	guid = ""
}
function fmod_studio_bank_get_string_info(_bank_ref, _string_index)
{
	fmod_studio_bank_get_string_info_multiplatform(_bank_ref, _string_index, ext_return_buffer_address())
	return ext_buffer_unpack(ext_return_buffer()) ?? new FmodStudioStringInfo()
}
function FmodStudioParameterDescription() constructor
{
	name = ""
	parameter_id = new FmodStudioParameterId()
	minimum = 0
	maximum = 0
	default_value = 0
	type = 0
	flags = 0
	guid = 0
}
function fmod_studio_event_description_get_instance_list(_event_descriptor_ref)
{
	fmod_studio_event_description_get_instance_list_multiplatform(_event_descriptor_ref, ext_return_buffer_address())
	return ext_buffer_unpack(ext_return_buffer()) ?? []
}
function fmod_studio_event_description_get_parameter_description_by_id(_event_descriptor_ref, _parameter_id)
{	
	fmod_studio_event_description_get_parameter_description_by_id_multiplatform(_event_descriptor_ref, ext_pack_args([[_parameter_id, buffer_u32]]), ext_return_buffer_address())
	return ext_buffer_unpack(ext_return_buffer()) ?? new FmodStudioParameterDescription()
}
function fmod_studio_event_description_get_parameter_label_by_id(_event_descriptor_ref, _parameter_id, _label_index)
{
	return fmod_studio_event_description_get_parameter_label_by_id_multiplatform(_event_descriptor_ref, ext_pack_args([[_parameter_id, buffer_u32]]), _label_index)
}
function fmod_studio_event_description_get_parameter_description_by_index(_event_descriptor_ref, _parameter_index)
{
	fmod_studio_event_description_get_parameter_description_by_index_multiplatform(_event_descriptor_ref, _parameter_index, ext_return_buffer_address())
	return ext_buffer_unpack(ext_return_buffer()) ?? new FmodStudioParameterDescription()
}
function fmod_studio_event_description_get_parameter_description_by_name(_event_descriptor_ref, _name)
{
	fmod_studio_event_description_get_parameter_description_by_name_multiplatform(_event_descriptor_ref, _name, ext_return_buffer_address())
	return ext_buffer_unpack(ext_return_buffer()) ?? new FmodStudioParameterDescription()
}