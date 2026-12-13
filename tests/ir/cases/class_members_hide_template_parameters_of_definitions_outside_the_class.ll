target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v75 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t0 = call i32 @"?F@?$H@HULeaf@@@@QEBAHXZ"(ptr %m0)
  %t1 = icmp eq i32 %t0, 2
  br i1 %t1, label %L1, label %L2
L1:
  call void @llvm.memset.p0.i64(ptr align 1 %m1, i8 0, i64 1, i1 false)
  %t2 = call i32 @"??$G@N@?$H@HULeaf@@@@QEBAHXZ"(ptr %m1)
  %t3 = icmp eq i32 %t2, 8
  br label %L2
L2:
  %t4 = phi i1 [ false, %L0 ], [ %t3, %L1 ]
  br i1 %t4, label %L3, label %L4
L3:
  %t5 = call i32 @"??$Solve@H@?$View@H$02USparse@@@@QEBAIH@Z"(ptr %v75, i32 1)
  %t6 = icmp eq i32 %t5, 4
  br label %L4
L4:
  %t7 = phi i1 [ false, %L2 ], [ %t6, %L3 ]
  br i1 %t7, label %L5, label %L6
L5:
  %t8 = call i32 @"?Get@?$View@H$02USparse@@@@QEBAIXZ"(ptr %v75)
  %t9 = icmp eq i32 %t8, 3
  br label %L6
L6:
  %t10 = phi i1 [ false, %L4 ], [ %t9, %L5 ]
  br i1 %t10, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t11 = phi i32 [ 0, %L7 ], [ 1, %L8 ]
  ret i32 %t11
}

define weak_odr dso_local i32 @"?F@?$H@HULeaf@@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"??$Size@F@@YAHXZ"()
  ret i32 %t0
}

$"?F@?$H@HULeaf@@@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$G@N@?$H@HULeaf@@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"??$Size@N@@YAHXZ"()
  ret i32 %t0
}

$"??$G@N@?$H@HULeaf@@@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$Solve@H@?$View@H$02USparse@@@@QEBAIH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v68 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v68, align 4
  %t0 = load i32, ptr %v68, align 4
  %t1 = add i32 3, %t0
  ret i32 %t1
}

$"??$Solve@H@?$View@H$02USparse@@@@QEBAIH@Z" = comdat any

define linkonce_odr dso_local i32 @"?Get@?$View@H$02USparse@@@@QEBAIXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"?Get@?$View@H$02USparse@@@@QEBAIXZ" = comdat any

define linkonce_odr dso_local i32 @"??$Size@F@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$Size@F@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$Size@N@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

$"??$Size@N@@YAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

