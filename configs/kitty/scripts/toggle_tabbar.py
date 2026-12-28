from kittens.tui.handler import result_handler


def main(args):
	pass


@result_handler(no_ui=True)
def handle_result(args, answer, target_window_id, boss):
	window = boss.window_id_map.get(target_window_id)
	if window is None:
		return
	tm = boss.os_window_map.get(window.os_window_id)
	if tm is None:
		return

	tm.tab_bar_hidden = not tm.tab_bar_hidden
	if tm.tab_bar_hidden:
		tm.tab_bar.blank_rects = ()  # drop leftover tab bar background
	tm.mark_tab_bar_dirty()  # reserve or release the space
	tm.resize()  # relayout the terminal windows
