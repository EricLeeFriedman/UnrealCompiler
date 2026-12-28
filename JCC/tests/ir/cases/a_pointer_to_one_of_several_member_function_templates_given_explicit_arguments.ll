target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v85 = alloca [4 x i8], align 4
  %v86 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v85, i8 0, i64 4, i1 false)
  store i32 100, ptr %v85, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v86, i8 0, i64 4, i1 false)
  store i32 0, ptr %v86, align 4
  call void @"??$Bind@UMode1@@UMode2@@@Binder@@SAXPEAUObj@@AEAUDel@@@Z"(ptr %v85, ptr %v86)
  %t0 = load i32, ptr %v86, align 4
  ret i32 %t0
}

define linkonce_odr dso_local void @"??$Bind@UMode1@@UMode2@@@Binder@@SAXPEAUObj@@AEAUDel@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v80 = alloca ptr, align 8
  %v81 = alloca ptr, align 8
  store ptr %a0, ptr %v80, align 8
  store ptr %a1, ptr %v81, align 8
  %t0 = load ptr, ptr %v81, align 8
  %t1 = load ptr, ptr %v80, align 8
  call void @"??$BindU@UObj@@$$V@Del@@QEAAXPEAUObj@@P81@EAAXAEAUCtx@@@Z@Z"(ptr %t0, ptr %t1, ptr @"??$Count@UMode1@@UMode2@@@Obj@@QEAAXAEAUCtx@@@Z")
  ret void
}

$"??$Bind@UMode1@@UMode2@@@Binder@@SAXPEAUObj@@AEAUDel@@@Z" = comdat any

define linkonce_odr dso_local void @"??$Count@UMode1@@UMode2@@@Obj@@QEAAXAEAUCtx@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v68 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v68, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 10
  %t3 = add nsw i32 %t2, 20
  %t4 = load ptr, ptr %v68, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, %t3
  store i32 %t6, ptr %t4, align 4
  ret void
}

$"??$Count@UMode1@@UMode2@@@Obj@@QEAAXAEAUCtx@@@Z" = comdat any

define linkonce_odr dso_local void @"??$BindU@UObj@@$$V@Del@@QEAAXPEAUObj@@P81@EAAXAEAUCtx@@@Z@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  %v56 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v40, align 8
  store ptr %a1, ptr %v43, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v56, i8 0, i64 4, i1 false)
  store i32 5, ptr %v56, align 4
  %t0 = load ptr, ptr %v40, align 8
  %t1 = load ptr, ptr %v43, align 8
  call void %t1(ptr %t0, ptr %v56)
  %t2 = load i32, ptr %v56, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t3, align 4
  ret void
}

$"??$BindU@UObj@@$$V@Del@@QEAAXPEAUObj@@P81@EAAXAEAUCtx@@@Z@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

