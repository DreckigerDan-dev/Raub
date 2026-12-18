extends RefCounted

## Erzeugt Texturen im Code. Keine Downloads, keine Lizenzen, keine Dateien.


@warning_ignore("integer_division")
static func brick(base: Color, seed_value: int = 7) -> ImageTexture:
	## Ziegelmauer: 256 x 256, versetzte Reihen, Mörtelfugen, leichte Farbschwankung.
	var size := 256
	var brick_w := 64
	var brick_h := 32
	var img := Image.create(size, size, false, Image.FORMAT_RGB8)
	var grain := FastNoiseLite.new()
	grain.seed = seed_value
	grain.frequency = 0.28
	for y in size:
		var row := y / brick_h
		var offset := brick_w / 2 if (row % 2) == 1 else 0
		for x in size:
			var local_x := (x + offset) % brick_w
			if (y % brick_h) < 3 or local_x < 3:
				img.set_pixel(x, y, Color(0.34, 0.33, 0.31))
			else:
				var column := (x + offset) / brick_w
				var shade := 0.82 + 0.3 * fposmod(float(column * 7 + row * 3), 5.0) / 5.0
				var noise_value := grain.get_noise_2d(float(x), float(y)) * 0.05
				var color := base * (shade + noise_value)
				img.set_pixel(x, y, Color(minf(color.r, 1.0), minf(color.g, 1.0), minf(color.b, 1.0)))
	return ImageTexture.create_from_image(img)


static func noise_texture(frequency: float, dark: float, light: float, seed_value: int) -> NoiseTexture2D:
	## Weiche, nahtlose Rauschtextur. Wird als Farbdetail oder Rauheit benutzt.
	var noise := FastNoiseLite.new()
	noise.seed = seed_value
	noise.frequency = frequency
	noise.noise_type = FastNoiseLite.TYPE_SIMPLEX_SMOOTH
	var ramp := Gradient.new()
	ramp.offsets = PackedFloat32Array([0.0, 1.0])
	ramp.colors = PackedColorArray([Color(dark, dark, dark), Color(light, light, light)])
	var texture := NoiseTexture2D.new()
	texture.width = 256
	texture.height = 256
	texture.seamless = true
	texture.noise = noise
	texture.color_ramp = ramp
	return texture
