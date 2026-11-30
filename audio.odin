package zame

import "core:fmt"
import "core:os"
import ma "vendor:miniaudio"

data_callback :: proc "c" (device: ^ma.device, output: rawptr, input: rawptr, frame_count: u32) {
	decoder := (^ma.decoder)(device.pUserData)
	if decoder == nil {
		return
	}

	ma.decoder_read_pcm_frames(decoder, output, u64(frame_count), nil)
}

decoder: ma.decoder
device: ma.device

playaudio :: proc() {
	result := ma.decoder_init_file("chug-riff.wav", nil, &decoder)
	if result != .SUCCESS {
		fmt.println("Couldn't load file")
		os.exit(-2)
	}

	device_config := ma.device_config_init(.playback)
	device_config.playback.format = decoder.outputFormat
	device_config.playback.channels = decoder.outputChannels
	device_config.sampleRate = decoder.outputSampleRate
	device_config.dataCallback = data_callback
	device_config.pUserData = &decoder

	if (ma.device_init(nil, &device_config, &device) != .SUCCESS) {
		fmt.eprintln("Failed to open playback device")
		os.exit(-3)
	}

	ma.device_start(&device)
}

deconaudio :: proc() {
	ma.device_uninit(&device)
	ma.decoder_uninit(&decoder)
}
