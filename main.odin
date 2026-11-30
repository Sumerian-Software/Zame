package zame

import "gui:skald"

State :: struct {}
Msg :: union {
    Quit_Clicked,
}

Quit_Clicked :: struct{}

init :: proc() -> State { return {} }
update :: proc(s: State, m: Msg) -> (State, skald.Command(Msg)) { 
    out := s
    switch _ in m {
        case Quit_Clicked: {}
    }

    return out, {}
}
view :: proc(s: State, ctx: ^skald.Ctx(Msg)) -> skald.View {
    th := ctx.theme

    menu := skald.menu_bar(ctx, []skald.Menu_Entry(Msg) {
        {
            label = "File",
            items = []skald.Menu_Item(Msg){
                { label = "Quit", msg = Quit_Clicked{}},
            },
        }
    })

    return skald.col(
        menu,
        skald.spacer(th.spacing.lg),
    )
}

main :: proc() {
    skald.run(skald.App(State, Msg){
        title = "Zame",
        size = {640, 480},
        theme = skald.theme_system(),
        init = init,
        update = update,
        view = view,
    })
}