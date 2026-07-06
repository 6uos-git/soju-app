#include <windows.h>
static HFONT gTitle,gSub;
LRESULT CALLBACK WndProc(HWND h, UINT m, WPARAM w, LPARAM l){
    switch(m){
    case WM_CREATE:{
        NONCLIENTMETRICSW ncm; ncm.cbSize=sizeof(ncm);
        SystemParametersInfoW(SPI_GETNONCLIENTMETRICS,sizeof(ncm),&ncm,0);
        LOGFONTW lf=ncm.lfMessageFont;
        LOGFONTW lt=lf; lt.lfHeight=-52; lt.lfWeight=FW_BOLD; gTitle=CreateFontIndirectW(&lt);
        LOGFONTW ls=lf; ls.lfHeight=-24; gSub=CreateFontIndirectW(&ls);
        return 0;}
    case WM_PAINT:{
        PAINTSTRUCT ps; HDC dc=BeginPaint(h,&ps);
        RECT rc; GetClientRect(h,&rc);
        HBRUSH bg=CreateSolidBrush(RGB(250,250,246)); FillRect(dc,&rc,bg); DeleteObject(bg);
        SetBkMode(dc,TRANSPARENT);
        SelectObject(dc,gTitle); SetTextColor(dc,RGB(30,140,60));
        RECT r2={0,rc.bottom/2-70,rc.right,rc.bottom/2+0};
        DrawTextW(dc,L"SUCCESS!",-1,&r2,DT_CENTER|DT_SINGLELINE);
        SelectObject(dc,gSub); SetTextColor(dc,RGB(100,100,100));
        RECT r3={0,rc.bottom/2+10,rc.right,rc.bottom/2+55};
        DrawTextW(dc,L"It works! The program ran successfully.",-1,&r3,DT_CENTER|DT_SINGLELINE);
        EndPaint(h,&ps); return 0;}
    case WM_DESTROY: DeleteObject(gTitle);DeleteObject(gSub); PostQuitMessage(0); return 0;
    }
    return DefWindowProc(h,m,w,l);
}
int WINAPI WinMain(HINSTANCE hi,HINSTANCE hp,LPSTR cl,int sh){
    const wchar_t* cls=L"SmileTest";
    WNDCLASSW wc={0}; wc.lpfnWndProc=WndProc; wc.hInstance=hi; wc.lpszClassName=cls;
    wc.hCursor=LoadCursor(0,IDC_ARROW); wc.hbrBackground=(HBRUSH)(COLOR_WINDOW+1);
    RegisterClassW(&wc);
    HWND h=CreateWindowW(cls,L"Test - Success",WS_OVERLAPPED|WS_CAPTION|WS_SYSMENU,
        CW_USEDEFAULT,CW_USEDEFAULT,470,260,0,0,hi,0);
    ShowWindow(h,sh); UpdateWindow(h);
    MSG msg; while(GetMessage(&msg,0,0,0)){TranslateMessage(&msg);DispatchMessage(&msg);}
    return 0;
}
