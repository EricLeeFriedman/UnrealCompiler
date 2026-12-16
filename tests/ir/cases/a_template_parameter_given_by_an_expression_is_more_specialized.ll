target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %v58 = alloca [3 x i32], align 4
  %v59 = alloca [4 x i8], align 4
  %v60 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v58, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  store ptr %v58, ptr %m0, align 8
  %t0 = load i64, ptr %m0, align 8
  %t1 = load i8, ptr %m1, align 1
  %t2 = call ptr @"??$?0H$0A@$00@?$Extents@$02$0GD@$02$0GD@@@QEAA@U?$Span@H$01@@U?$Seq@$0A@$00@@@Z"(ptr %v59, i64 %t0, i8 %t1)
  call void @llvm.memset.p0.i64(ptr align 8 %m2, i8 0, i64 8, i1 false)
  store ptr %v58, ptr %m2, align 8
  %t3 = load i64, ptr %m2, align 8
  %t4 = load i8, ptr %m3, align 1
  %t5 = call ptr @"??$?0H$03$0A@$00@?$Extents@$02$0GD@$02$0GD@@@QEAA@U?$Span@H$03@@U?$Seq@$0A@$00@@@Z"(ptr %v60, i64 %t3, i8 %t4)
  %t6 = load i32, ptr %v59, align 4
  %t7 = load i32, ptr %v60, align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t6, %t8
  call void @llvm.memset.p0.i64(ptr align 8 %m4, i8 0, i64 8, i1 false)
  store ptr %v58, ptr %m4, align 8
  %t10 = load i64, ptr %m4, align 8
  %t11 = call i32 @"??$pick@H@?$Fixed@$02@@SAHU?$Span@H$02@@@Z"(i64 %t10)
  %t12 = mul nsw i32 %t11, 100
  %t13 = add nsw i32 %t9, %t12
  call void @llvm.memset.p0.i64(ptr align 8 %m5, i8 0, i64 8, i1 false)
  store ptr %v58, ptr %m5, align 8
  %t14 = load i64, ptr %m5, align 8
  %t15 = call i32 @"??$pick@H$01@?$Fixed@$02@@SAHU?$Span@H$01@@@Z"(i64 %t14)
  %t16 = mul nsw i32 %t15, 1000
  %t17 = add nsw i32 %t13, %t16
  ret i32 %t17
}

define linkonce_odr dso_local ptr @"??$?0H$0A@$00@?$Extents@$02$0GD@$02$0GD@@@QEAA@U?$Span@H$01@@U?$Seq@$0A@$00@@@Z"(ptr %this, i64 %a0, i8 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca [8 x i8], align 8
  %v33 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v32, align 8
  store i8 %a1, ptr %v33, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0H$0A@$00@?$Extents@$02$0GD@$02$0GD@@@QEAA@U?$Span@H$01@@U?$Seq@$0A@$00@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0H$03$0A@$00@?$Extents@$02$0GD@$02$0GD@@@QEAA@U?$Span@H$03@@U?$Seq@$0A@$00@@@Z"(ptr %this, i64 %a0, i8 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v39 = alloca [8 x i8], align 8
  %v40 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v39, align 8
  store i8 %a1, ptr %v40, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0H$03$0A@$00@?$Extents@$02$0GD@$02$0GD@@@QEAA@U?$Span@H$03@@U?$Seq@$0A@$00@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pick@H@?$Fixed@$02@@SAHU?$Span@H$02@@@Z"(i64 %a0) comdat {
L0:
  %v49 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v49, align 8
  ret i32 1
}

$"??$pick@H@?$Fixed@$02@@SAHU?$Span@H$02@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pick@H$01@?$Fixed@$02@@SAHU?$Span@H$01@@@Z"(i64 %a0) comdat {
L0:
  %v54 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v54, align 8
  ret i32 2
}

$"??$pick@H$01@?$Fixed@$02@@SAHU?$Span@H$01@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

