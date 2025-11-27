precision mediump float;

uniform float u_time;
uniform vec2 u_resolution;

// 10 Control Uniforms
uniform float u_param1; // Speed
uniform float u_param2; // Scale
uniform float u_param3; // Rotation Speed
uniform float u_param4; // Geometry Thickness
uniform float u_param5; // Color Red
uniform float u_param6; // Color Green
uniform float u_param7; // Color Blue
uniform float u_param8; // Density / Fog Falloff
uniform float u_param9; // Grid Size
uniform float u_param10; // Travel Speed

// Rotation matrix helper
// Original: #define r(t) mat2(cos( t*T + vec4(0,11,33,0)))
mat2 r(float t, float T) {
    vec4 v = vec4(0.0, 11.0, 33.0, 0.0);
    return mat2(cos(t * T + v));
}

void main() {
    vec2 u = gl_FragCoord.xy;
    vec4 o = vec4(1.2); // Initial color/brightness
    
    // Parameters
    float speed = 0.5 + u_param1 * 2.0;
    float T = u_time * speed;
    
    float l = 1.0;
    float a, b;
    
    // Resolution independent UV
    vec3 p = vec3(u, 0.0) / u_resolution.y - 0.5;
    p.x -= 0.4; // Center offset
    
    // Scale (Zoom)
    float zoom = 0.5 + u_param2 * 2.0;
    p *= zoom;
    
    vec3 d = p; // Ray direction
    
    // Rotation
    float rotScale = 0.13 + u_param3 * 0.2;
    p.xz *= r(rotScale, T);
    p.yz *= r(0.2, T);
    
    d = p; // Update direction after rotation? 
    // Original: d = p; p.z += 5.*T;
    // So d is the rotated vector.
    
    // Travel
    float travel = 5.0 + u_param10 * 20.0;
    p.z += travel * T;
    
    // Loop params
    float density = 0.012 + u_param8 * 0.03;
    float thickness = 0.7 + u_param4 * 0.8;
    float gridSize = 8.0 + u_param9 * 10.0;
    
    vec3 q, A;
    
    // Raymarching loop
    for (int i = 0; i < 100; i++) {
        // Break conditions: o.x <= 0 (too dark) or l <= 0.01 (hit surface)
        if (o.x <= 0.0 || l <= 0.01) break;
        
        o -= density; // Fade out
        
        q = mod(p, gridSize) - gridSize * 0.5;
        
        // Harmonic mean distance function
        // M(a,b) = 1 / (1/len(a) + 1/len(b))
        float len_xy = length(q.xy);
        float len_yz = length(q.yz);
        float len_xz = length(q.xz);
        
        // Safe inverse to avoid division by zero
        len_xy = max(len_xy, 0.001);
        len_yz = max(len_yz, 0.001);
        len_xz = max(len_xz, 0.001);
        
        float m_inner = 1.0 / (1.0/len_yz + 1.0/len_xz);
        float m_outer = 1.0 / (1.0/len_xy + 1.0/m_inner);
        
        l = m_outer - thickness;
        
        // D(-) -> s = -0.2
        A = abs(fract(p) - 0.2);
        a = min(A.x, min(A.y, A.z));
        
        // D() -> s = +0.2
        A = abs(fract(p) + 0.2);
        b = min(A.x, min(A.y, A.z));
        
        // Combine distances
        l = sqrt(l*l + min(a*a, b*b));
        
        p -= d * l;
    }
    
    // Color tinting
    vec3 tint = vec3(u_param5, u_param6, u_param7);
    // Default tint if params are low
    if (length(tint) < 0.1) tint = vec3(1.0, 0.9, 0.8);
    
    // Final color
    // o.x is the remaining brightness
    gl_FragColor = vec4(o.xyz * tint, 1.0);
}
