package zame

import "base:runtime"
import NS "vendor:darwin/AppKit"

running := true
title: ^NS.String = NS.AT("Zame")

play_clicked :: proc "c" (_: rawptr, _: NS.SEL, sender: ^NS.Object) {
	context = runtime.default_context()
	play()
}

stop_clicked :: proc "c" (_: rawptr, _: NS.SEL, sender: ^NS.Object) {
	context = runtime.default_context()
	stop()
}

drawwindow :: proc() {
	app := NS.Application.sharedApplication()
	app->setActivationPolicy(.Regular)
	vs := NS.Screen.mainScreen()->visibleFrame()
	rect := NS.Rect{{0, 0}, vs.size}
	style := NS.WindowStyleMask{.Titled, .Closable, .Resizable, .Miniaturizable}
	template := NS.WindowDelegateTemplate {
		windowWillClose = windowWillClose,
	}

	window: ^NS.Window = NS.Window.alloc()->initWithContentRect(rect, style, .Buffered, false)

	delegate := NS.window_delegate_register_and_alloc(template, "Zame", nil)
	window->setDelegate(delegate)
	window->orderFront(nil)
	window->setTitle(title)

	app->finishLaunching()
	app->activate()

	play_item := NS.MenuItem.registerActionCallback("playClicked", play_clicked)
	stop_item := NS.MenuItem.registerActionCallback("stopClicked", stop_clicked)

	play := NS.Button.buttonWithTitle(NS.AT("Play"), nil, play_item)
	stop := NS.Button.buttonWithTitle(NS.AT("Stop"), nil, stop_item)
	view := window->contentView()
	stack: ^NS.StackView = NS.StackView.alloc()->initWithFrame(NS.Rect{{20, 20}, {200, 40}})
	stack->addArrangedSubview(play)
	stack->addArrangedSubview(stop)
	window->contentView()->addSubview(stack)

	for running {
		NS.scoped_autoreleasepool()
		event := app->nextEventMatchingMask(
			NS.EventMaskAny,
			NS.Date.distantFuture(),
			NS.DefaultRunLoopMode,
			true,
		)
		app->sendEvent(event)
	}
}

windowWillClose :: proc(_: ^NS.Notification) {
	running = false
}
