shader_type canvas_item;

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	float gray = (COLOR.r + COLOR.g + COLOR.b) / 3.0;
	if (COLOR.r > 0.3 && COLOR.a > 0.1) {
		COLOR = vec4(gray, gray, gray, 1);
	}
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
