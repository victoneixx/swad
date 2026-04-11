var _myfont = font_add_sprite_ext(spr_font, global.my_font, 0, 0);
draw_set_font(_myfont);
draw_set_color(c_black);
draw_rectangle(0, +24, 320, 240, false);
draw_set_color(c_white);

draw_set_halign(1);
draw_set_valign(1);

var _health_txt = string_format(health, 2, 0);
var _health = string_replace_all(_health_txt, " ", "0");

draw_text_ext_transformed(gui_h/2, gui_v/2, "WORLD " + "1-1", 0, 9999, 1, 1, 0);
draw_text_ext_transformed(gui_h/2, gui_v/2+16, "LIFESx" + _health, 0, 9999, 1, 1, 0);

draw_set_halign(0);
draw_set_valign(0);
draw_set_font(-1);