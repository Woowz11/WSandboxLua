extern Image alpha;
extern number trasparency;
extern Image sprite;
extern number PosX;
extern number PosY;

vec4 effect( vec4 color, Image basesprite, vec2 uv, vec2 screen_coords ){
	vec4 pixel = Texel(sprite,vec2((uv.x+PosX)*0.1,(uv.y+PosY)*0.1));
	number alpha = Texel(alpha,uv).r;
	return vec4(pixel.r,pixel.g,pixel.b,min(alpha*trasparency,pixel.a*trasparency));
}