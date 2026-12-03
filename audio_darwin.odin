package zame

import "core:fmt"
import NS "vendor:darwin/AppKit"

track: ^NS.Sound

play :: proc() {
	fmt.println("PLAYING")
	track = NS.Sound.alloc()->initWithContentsOfFile(NS.AT("chug-riff.wav"), true)
	track->play()
}

stop :: proc() {
	fmt.println("STOPPING")
	if (track->isPlaying()) {
		track->stop()
	}
}
