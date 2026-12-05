package zame

import ma "vendor:miniaudio"

decoder: ma.decoder
device: ma.device

data_callback :: proc "c" (device: ^ma.device, output: rawptr, input: rawptr, frame_count: u32) {
	decoder := (^ma.decoder)(device.pUserData)
	if decoder == nil {
		return
	}

	ma.decoder_read_pcm_frames(decoder, output, u64(frame_count), nil)
}

play :: proc() {
    ma.decoder_init_file("chug-riff.wav", nil, &decoder)
    device_config := ma.device_config_init(.playback)
	device_config.playback.format   = decoder.outputFormat
	device_config.playback.channels = decoder.outputChannels
	device_config.sampleRate        = decoder.outputSampleRate
	device_config.dataCallback      = data_callback
	device_config.pUserData         = &decoder

    ma.device_init(nil, &device_config, &device)
    ma.device_start(&device)
}

stop :: proc() {
    ma.device_uninit(&device)
    ma.decoder_uninit(&decoder)
}