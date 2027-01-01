target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 100
  %t2 = zext i1 true to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t5 = call i32 @"??BKey@@QEHAA?AW4Z@@XZ"(ptr %m0)
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"??$length@W4Named@@@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 false to i32
  %t11 = mul nsw i32 %t10, 7
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 %t13, 13
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define linkonce_odr dso_local i32 @"??BKey@@QEHAA?AW4Z@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??BKey@@QEHAA?AW4Z@@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$length@W4Named@@@@YAHXZ"() comdat {
L0:
  %v28 = alloca i32, align 4
  %v29 = alloca i32, align 4
  store i32 0, ptr %v28, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v28, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = getelementptr inbounds i8, ptr @.str.0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i32
  %t5 = icmp ne i32 %t4, 0
  br i1 %t5, label %L2, label %L3
L2:
  %t6 = load i32, ptr %v28, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %v28, align 4
  br label %L1
L3:
  store i32 0, ptr %v29, align 4
  br label %L4
L4:
  %t8 = load i32, ptr %v29, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = getelementptr inbounds i8, ptr @.str.0, i64 %t9
  %t11 = load i8, ptr %t10, align 1
  %t12 = sext i8 %t11 to i32
  %t13 = sext i8 61 to i32
  %t14 = icmp ne i32 %t12, %t13
  br i1 %t14, label %L5, label %L6
L5:
  %t15 = load i32, ptr %v29, align 4
  %t16 = add nsw i32 %t15, 1
  store i32 %t16, ptr %v29, align 4
  br label %L4
L6:
  %t17 = load i32, ptr %v28, align 4
  %t18 = load i32, ptr %v29, align 4
  %t19 = sub nsw i32 %t17, %t18
  ret i32 %t19
}

$"??$length@W4Named@@@@YAHXZ" = comdat any

@.str.0 = private unnamed_addr constant [37 x i8] c"int __cdecl length(void) [E = Named]\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

