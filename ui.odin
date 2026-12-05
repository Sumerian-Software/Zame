package zame

import "gui:skald"

State :: struct {}
Msg :: enum {}

init :: proc() -> State { return {} }

update :: proc(s: State, m: Msg) -> (State, skald.Command(Msg)) {
    return s, {}
}

view :: proc(s: State, ctx: ^skald.Ctx(Msg)) -> skald.View {
    return skald.col()
}

ui :: proc() {
    play()
    skald.run(skald.App(State, Msg) {
        title = "Zame",
        size = {600, 400},
        theme = skald.theme_dark(),
        init = init,
        update = update,
        view = view,
        window_flags = {.MAXIMIZED, .RESIZABLE}
    })
    stop()
}