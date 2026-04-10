if(!instance_exists(target_p)) exit;
    
x = lerp(x, target_p.x, 0.5);
y = lerp(y, target_p.y - cam_v/2, 0.5);
camera_set_view_pos(view_camera[0], x - cam_h/2, y - cam_v / 2);