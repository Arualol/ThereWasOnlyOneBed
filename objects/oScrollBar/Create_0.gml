topLimit = y - (sprite_height/2) + (image_xscale*25);
bottomLimit = y + (sprite_height/2) - (image_xscale*25);

a = instance_create_layer(x, y, "Instances", oSlider);
a.image_xscale = image_xscale;
a.image_yscale = image_xscale;
a.barLength = sprite_height;
a.topLimit = topLimit;
a.bottomLimit = bottomLimit;
a.y = topLimit;
a.depth = depth - 1;