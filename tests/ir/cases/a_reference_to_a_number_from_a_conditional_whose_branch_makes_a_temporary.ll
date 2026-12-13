target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ended@@3HA" = internal global i32 0, align 4

define dso_local i32 @"?pick@@YAHPEBUProxy@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  store i8 0, ptr %m1, align 1
  %m2 = alloca [8 x i8], align 8
  %v21 = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  %v24 = alloca i32, align 4
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %v21, align 8
  store i8 1, ptr %m1, align 1
  call void @"?handle@Proxy@@QEBA?AUHandle@@XZ"(ptr %t2, ptr sret([8 x i8]) align 8 %m0)
  %t3 = call i64 @"?get@Handle@@QEBA_KXZ"(ptr %m0)
  br label %L3
L2:
  %t4 = sext i32 0 to i64
  br label %L3
L3:
  %t5 = phi i64 [ %t3, %L1 ], [ %t4, %L2 ]
  store i64 %t5, ptr %m2, align 8
  store ptr %m2, ptr %v23, align 8
  %t6 = load i8, ptr %m1, align 1
  %t7 = icmp ne i8 %t6, 0
  br i1 %t7, label %L4, label %L5
L4:
  call void @"??1Handle@@QEAA@XZ"(ptr %m0)
  store i8 0, ptr %m1, align 1
  br label %L5
L5:
  %t8 = load i32, ptr @"?ended@@3HA", align 4
  store i32 %t8, ptr %v24, align 4
  %t9 = load ptr, ptr %v23, align 8
  %t10 = load i64, ptr %t9, align 8
  %t11 = trunc i64 %t10 to i32
  %t12 = mul nsw i32 %t11, 10
  %t13 = load i32, ptr %v24, align 4
  %t14 = add nsw i32 %t12, %t13
  ret i32 %t14
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v26 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v26, i8 0, i64 8, i1 false)
  %t0 = sext i32 4 to i64
  store i64 %t0, ptr %v26, align 8
  %t1 = call i32 @"?pick@@YAHPEBUProxy@@@Z"(ptr %v26)
  %t2 = call i32 @"?pick@@YAHPEBUProxy@@@Z"(ptr null)
  %t3 = mul nsw i32 %t2, 1000
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr @"?ended@@3HA", align 4
  %t6 = mul nsw i32 %t5, 100000
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define linkonce_odr dso_local void @"?handle@Proxy@@QEBA?AUHandle@@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i64, ptr %t0, align 8
  store i64 %t1, ptr %ret, align 8
  ret void
}

$"?handle@Proxy@@QEBA?AUHandle@@XZ" = comdat any

define linkonce_odr dso_local i64 @"?get@Handle@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i64, ptr %t0, align 8
  ret i64 %t1
}

$"?get@Handle@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local void @"??1Handle@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ended@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Handle@@QEAA@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

