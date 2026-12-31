
from ranger.gui.colorscheme import ColorScheme
from curses import A_BOLD, A_REVERSE


class Scheme(ColorScheme):
    progress_bar_color = 3

    def use(self, context):
        fg = -1
        bg = -1
        attr = 0

        if context.reset:
            return fg, bg, attr

        # Browser
        if context.in_browser:
            if context.selected:
                attr |= A_REVERSE

            if context.directory:
                fg = 3
            elif context.executable and not context.media:
                fg = 2
            elif context.media:
                fg = 5
            elif context.link:
                fg = 6
            elif context.fifo or context.socket:
                fg = 1
            elif context.device:
                fg = 3
            elif context.document:
                fg = 7

            if context.marked:
                fg = 3
                attr |= A_BOLD

            if context.bad or context.cut:
                fg = 1
                attr |= A_BOLD

            if context.copied:
                fg = 2
                attr |= A_BOLD

        # Titlebar
        elif context.in_titlebar:
            if context.hostname:
                fg = 3
                attr |= A_BOLD

            if context.directory:
                fg = 2

            if context.tab or context.link:
                fg = 6

            if context.good:
                fg = 2

            if context.bad:
                fg = 1

        # Statusbar
        elif context.in_statusbar:
            if context.permissions:
                fg = 3

            if context.marked:
                fg = 3
                attr |= A_BOLD

            if context.message:
                if context.bad:
                    fg = 1
                elif context.good:
                    fg = 2

        # Taskview
        elif context.in_taskview:
            if context.title:
                fg = 3
                attr |= A_BOLD

            if context.selected:
                attr |= A_REVERSE

        # Console
        elif context.in_console:
            if context.bad:
                fg = 1
                attr |= A_BOLD

            if context.prompt:
                fg = 3

        # Pager
        elif context.in_pager:
            if context.selected:
                attr |= A_REVERSE

        return fg, bg, attr
