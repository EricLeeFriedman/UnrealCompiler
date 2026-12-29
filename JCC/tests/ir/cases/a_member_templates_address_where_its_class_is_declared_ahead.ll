target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v84 = alloca [4 x i8], align 4
  %v85 = alloca [4 x i8], align 4
  %v86 = alloca [4 x i8], align 4
  %v87 = alloca [4 x i8], align 4
  %v88 = alloca [4 x i8], align 4
  %v89 = alloca [4 x i8], align 4
  %v90 = alloca [4 x i8], align 4
  %v91 = alloca [4 x i8], align 4
  store i32 0, ptr %v84, align 4
  store i32 0, ptr %v85, align 4
  store i32 0, ptr %v86, align 4
  store i32 0, ptr %v87, align 4
  store i32 0, ptr %v88, align 4
  call void @"?all@?$Proxy@H@@QEAAXAEAUCalls@@@Z"(ptr %v88, ptr %v84)
  store i32 0, ptr %v89, align 4
  call void @"?all@?$Proxy@M@@QEAAXAEAUCalls@@@Z"(ptr %v89, ptr %v85)
  store i32 0, ptr %v90, align 4
  call void @"?all@?$Proxy@PEAH@@QEAAXAEAUCalls@@@Z"(ptr %v90, ptr %v86)
  store i32 0, ptr %v91, align 4
  call void @"??$bind@UDerived@@@Calls@@QEAAXPEAUDerived@@P81@EAAXAEAUCtx@@@Z@Z"(ptr %v87, ptr %v91, ptr @"??$add@U?$Traits@H@@@?$Proxy@H@@QEAAXAEAUCtx@@@Z")
  %t0 = load i32, ptr %v84, align 4
  %t1 = icmp eq i32 %t0, 36
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v85, align 4
  %t3 = icmp eq i32 %t2, 24
  br label %L2
L2:
  %t4 = phi i1 [ false, %L0 ], [ %t3, %L1 ]
  br i1 %t4, label %L3, label %L4
L3:
  %t5 = load i32, ptr %v86, align 4
  %t6 = icmp eq i32 %t5, 300
  br label %L4
L4:
  %t7 = phi i1 [ false, %L2 ], [ %t6, %L3 ]
  br i1 %t7, label %L5, label %L6
L5:
  %t8 = load i32, ptr %v87, align 4
  %t9 = icmp eq i32 %t8, 3
  br label %L6
L6:
  %t10 = phi i1 [ false, %L4 ], [ %t9, %L5 ]
  %t11 = zext i1 %t10 to i32
  ret i32 %t11
}

define linkonce_odr dso_local void @"?all@?$Proxy@H@@QEAAXAEAUCalls@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v69 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v69, align 8
  %t0 = load ptr, ptr %v69, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"??$bind@U?$Proxy@H@@@Calls@@QEAAXPEAU?$Proxy@H@@P81@EAAXAEAUCtx@@@Z@Z"(ptr %t0, ptr %t1, ptr @"??$add@U?$Traits@H@@@?$Proxy@H@@QEAAXAEAUCtx@@@Z")
  %t2 = load ptr, ptr %v69, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  call void @"??$bind@U?$Proxy@H@@@Calls@@QEAAXPEAU?$Proxy@H@@P81@EAAXAEAUCtx@@@Z@Z"(ptr %t2, ptr %t3, ptr @"?plain@?$Proxy@H@@QEAAXAEAUCtx@@@Z")
  ret void
}

$"?all@?$Proxy@H@@QEAAXAEAUCalls@@@Z" = comdat any

define linkonce_odr dso_local void @"?all@?$Proxy@M@@QEAAXAEAUCalls@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v69 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v69, align 8
  %t0 = load ptr, ptr %v69, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"??$bind@U?$Proxy@M@@@Calls@@QEAAXPEAU?$Proxy@M@@P81@EAAXAEAUCtx@@@Z@Z"(ptr %t0, ptr %t1, ptr @"??$add@U?$Traits@M@@@?$Proxy@M@@QEAAXAEAUCtx@@@Z")
  %t2 = load ptr, ptr %v69, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  call void @"??$bind@U?$Proxy@M@@@Calls@@QEAAXPEAU?$Proxy@M@@P81@EAAXAEAUCtx@@@Z@Z"(ptr %t2, ptr %t3, ptr @"?plain@?$Proxy@M@@QEAAXAEAUCtx@@@Z")
  ret void
}

$"?all@?$Proxy@M@@QEAAXAEAUCalls@@@Z" = comdat any

define linkonce_odr dso_local void @"?all@?$Proxy@PEAH@@QEAAXAEAUCalls@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v79 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v79, align 8
  %t0 = load ptr, ptr %v79, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"??$bind@U?$Proxy@PEAH@@@Calls@@QEAAXPEAU?$Proxy@PEAH@@P81@EAAXAEAUCtx@@@Z@Z"(ptr %t0, ptr %t1, ptr @"??$add@U?$Traits@H@@@?$Proxy@PEAH@@QEAAXAEAUCtx@@@Z")
  ret void
}

$"?all@?$Proxy@PEAH@@QEAAXAEAUCalls@@@Z" = comdat any

define linkonce_odr dso_local void @"??$add@U?$Traits@H@@@?$Proxy@H@@QEAAXAEAUCtx@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v60, align 8
  %t0 = load ptr, ptr %v60, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  ret void
}

$"??$add@U?$Traits@H@@@?$Proxy@H@@QEAAXAEAUCtx@@@Z" = comdat any

define linkonce_odr dso_local void @"??$bind@UDerived@@@Calls@@QEAAXPEAUDerived@@P81@EAAXAEAUCtx@@@Z@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  %v42 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v37, align 8
  store ptr %a1, ptr %v39, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v42, i8 0, i64 4, i1 false)
  store i32 3, ptr %v42, align 4
  %t0 = load ptr, ptr %v37, align 8
  %t1 = load ptr, ptr %v39, align 8
  call void %t1(ptr %t0, ptr %v42)
  %t2 = load ptr, ptr %v37, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, %t3
  store i32 %t6, ptr %t4, align 4
  ret void
}

$"??$bind@UDerived@@@Calls@@QEAAXPEAUDerived@@P81@EAAXAEAUCtx@@@Z@Z" = comdat any

define linkonce_odr dso_local void @"??$bind@U?$Proxy@H@@@Calls@@QEAAXPEAU?$Proxy@H@@P81@EAAXAEAUCtx@@@Z@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  %v42 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v37, align 8
  store ptr %a1, ptr %v39, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v42, i8 0, i64 4, i1 false)
  store i32 3, ptr %v42, align 4
  %t0 = load ptr, ptr %v37, align 8
  %t1 = load ptr, ptr %v39, align 8
  call void %t1(ptr %t0, ptr %v42)
  %t2 = load ptr, ptr %v37, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, %t3
  store i32 %t6, ptr %t4, align 4
  ret void
}

$"??$bind@U?$Proxy@H@@@Calls@@QEAAXPEAU?$Proxy@H@@P81@EAAXAEAUCtx@@@Z@Z" = comdat any

define linkonce_odr dso_local void @"?plain@?$Proxy@H@@QEAAXAEAUCtx@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v67 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v67, align 8
  %t0 = load ptr, ptr %v67, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 10, %t1
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, %t2
  store i32 %t5, ptr %t3, align 4
  ret void
}

$"?plain@?$Proxy@H@@QEAAXAEAUCtx@@@Z" = comdat any

define linkonce_odr dso_local void @"??$add@U?$Traits@M@@@?$Proxy@M@@QEAAXAEAUCtx@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v64 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v64, align 8
  %t0 = load ptr, ptr %v64, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = sub nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  ret void
}

$"??$add@U?$Traits@M@@@?$Proxy@M@@QEAAXAEAUCtx@@@Z" = comdat any

define linkonce_odr dso_local void @"??$bind@U?$Proxy@M@@@Calls@@QEAAXPEAU?$Proxy@M@@P81@EAAXAEAUCtx@@@Z@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  %v42 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v37, align 8
  store ptr %a1, ptr %v39, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v42, i8 0, i64 4, i1 false)
  store i32 3, ptr %v42, align 4
  %t0 = load ptr, ptr %v37, align 8
  %t1 = load ptr, ptr %v39, align 8
  call void %t1(ptr %t0, ptr %v42)
  %t2 = load ptr, ptr %v37, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, %t3
  store i32 %t6, ptr %t4, align 4
  ret void
}

$"??$bind@U?$Proxy@M@@@Calls@@QEAAXPEAU?$Proxy@M@@P81@EAAXAEAUCtx@@@Z@Z" = comdat any

define linkonce_odr dso_local void @"?plain@?$Proxy@M@@QEAAXAEAUCtx@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v67 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v67, align 8
  %t0 = load ptr, ptr %v67, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 10, %t1
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, %t2
  store i32 %t5, ptr %t3, align 4
  ret void
}

$"?plain@?$Proxy@M@@QEAAXAEAUCtx@@@Z" = comdat any

define linkonce_odr dso_local void @"??$add@U?$Traits@H@@@?$Proxy@PEAH@@QEAAXAEAUCtx@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v76 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v76, align 8
  %t0 = load ptr, ptr %v76, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 100, %t1
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, %t2
  store i32 %t5, ptr %t3, align 4
  ret void
}

$"??$add@U?$Traits@H@@@?$Proxy@PEAH@@QEAAXAEAUCtx@@@Z" = comdat any

define linkonce_odr dso_local void @"??$bind@U?$Proxy@PEAH@@@Calls@@QEAAXPEAU?$Proxy@PEAH@@P81@EAAXAEAUCtx@@@Z@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  %v42 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v37, align 8
  store ptr %a1, ptr %v39, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v42, i8 0, i64 4, i1 false)
  store i32 3, ptr %v42, align 4
  %t0 = load ptr, ptr %v37, align 8
  %t1 = load ptr, ptr %v39, align 8
  call void %t1(ptr %t0, ptr %v42)
  %t2 = load ptr, ptr %v37, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, %t3
  store i32 %t6, ptr %t4, align 4
  ret void
}

$"??$bind@U?$Proxy@PEAH@@@Calls@@QEAAXPEAU?$Proxy@PEAH@@P81@EAAXAEAUCtx@@@Z@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

