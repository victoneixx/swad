var _myfont = font_add_sprite_ext(spr_font, global.my_font, 0, 0);
draw_set_font(_myfont);

draw_set_halign(0);
draw_set_valign(0);

var _scl = 1.2;

draw_text_ext_transformed(2, 2, "MARCOS 03", 0, 9999, _scl, _scl, 0);
draw_text_ext_transformed(2, 16, "000000000", 0, 9999, _scl, _scl, 0);

draw_set_halign(1);
draw_set_valign(0);

draw_text_ext_transformed(gui_h/2-38, 2, "COIN", 0, 9999, _scl, _scl, 0);
draw_text_ext_transformed(gui_h/2-38, 16, "99", 0, 9999, _scl, _scl, 0);

draw_text_ext_transformed(gui_h/2+38, 2, "LEVEL", 0, 9999, _scl, _scl, 0);
draw_text_ext_transformed(gui_h/2+38, 16, "1-1", 0, 9999, _scl, _scl, 0);

draw_set_halign(2);
draw_set_valign(0);

draw_text_ext_transformed(gui_h-2, 2, "TIMER", 0, 9999, _scl, _scl, 0);
draw_text_ext_transformed(gui_h-2, 16, "400", 0, 9999, _scl, _scl, 0);

draw_set_halign(0);
draw_set_valign(0);
draw_set_font(-1);