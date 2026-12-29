target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v49 = alloca [2 x i8], align 1
  %v50 = alloca [10 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v49, ptr align 1 @.const.0, i64 2, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v50, ptr align 1 @.const.1, i64 10, i1 false)
  %t0 = call i32 @"?size@?$ar@D$01@@QEBAHXZ"(ptr %v49)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"?size@?$ar@D$09@@QEBAHXZ"(ptr %v50)
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = sext i32 0 to i64
  %t6 = getelementptr inbounds i8, ptr %v49, i64 %t5
  %t7 = load i8, ptr %t6, align 1
  %t8 = sext i8 %t7 to i32
  %t9 = add nsw i32 %t4, %t8
  %t10 = sext i32 8 to i64
  %t11 = getelementptr inbounds i8, ptr %v50, i64 %t10
  %t12 = load i8, ptr %t11, align 1
  %t13 = sext i8 %t12 to i32
  %t14 = add nsw i32 %t9, %t13
  %t15 = call i32 @"??$sized@UW@@@@YAHXZ"()
  %t16 = add nsw i32 %t14, %t15
  ret i32 %t16
}

define linkonce_odr dso_local i32 @"?size@?$ar@D$01@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?size@?$ar@D$01@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?size@?$ar@D$09@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 10
}

$"?size@?$ar@D$09@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$sized@UW@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 32 to i32
  ret i32 %t0
}

$"??$sized@UW@@@@YAHXZ" = comdat any

@.const.0 = private unnamed_addr constant [2 x i8] c"W\00", align 1

@.const.1 = private unnamed_addr constant [10 x i8] c"constint*\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

