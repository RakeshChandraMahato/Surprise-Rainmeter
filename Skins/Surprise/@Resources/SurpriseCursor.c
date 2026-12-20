typedef struct { long x,y; } Point;
__declspec(dllimport) int __stdcall GetCursorPos(Point*);
__declspec(dllexport) double Update(void* data) {
    Point p;
    if (!GetCursorPos(&p)) return 0;
    return (p.y+1048576.0)*2097152.0 + (p.x+1048576.0);
}
__declspec(dllexport) void Initialize(void** data, void* rm) { *data=0; }
__declspec(dllexport) void Reload(void* data, void* rm, double* maximum) { *maximum=4398046511104.0; }
int _fltused=0;
