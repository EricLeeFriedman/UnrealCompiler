target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?MakeNull@@YA?AUNullable@@XZ"(ptr sret([8 x i8]) align 4 %ret) {
L0:
  %t0 = call ptr @"??0Nullable@@QEAA@$$T@Z"(ptr %ret, ptr null)
  ret void
}

define dso_local i32 @"?pick@@YAH_NAEBUID@@@Z"(i1 zeroext %a0, ptr %a1) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %v25 = alloca i8, align 1
  %v26 = alloca ptr, align 8
  %v28 = alloca [8 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v25, align 1
  store ptr %a1, ptr %v26, align 8
  %t1 = load i8, ptr %v25, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v26, align 8
  %t4 = call ptr @"??0ID@@QEAA@AEBU0@@Z"(ptr %m0, ptr %t3)
  br label %L3
L2:
  call void @"?MakeNull@@YA?AUNullable@@XZ"(ptr sret([8 x i8]) align 4 %m1)
  %t5 = call ptr @"??0ID@@QEAA@AEBU0@@Z"(ptr %m0, ptr %m1)
  br label %L3
L3:
  %t6 = call ptr @"??0Nullable@@QEAA@UID@@@Z"(ptr %v28, ptr %m0)
  %t7 = load i32, ptr %v28, align 4
  %t8 = getelementptr inbounds i8, ptr %v28, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t7, %t10
  ret i32 %t11
}

define dso_local ptr @"?choose@@YAAEAH_NAEAUBase@@AEAUDerived@@@Z"(i1 zeroext %a0, ptr %a1, ptr %a2) {
L0:
  %v35 = alloca i8, align 1
  %v36 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v35, align 1
  store ptr %a1, ptr %v36, align 8
  store ptr %a2, ptr %v37, align 8
  %t1 = load i8, ptr %v35, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v36, align 8
  br label %L3
L2:
  %t4 = load ptr, ptr %v37, align 8
  br label %L3
L3:
  %t5 = phi ptr [ %t3, %L1 ], [ %t4, %L2 ]
  ret ptr %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v40 = alloca [4 x i8], align 4
  %v41 = alloca [4 x i8], align 4
  %v42 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0ID@@QEAA@XZ"(ptr %v40)
  store i32 4, ptr %v40, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v41, i8 0, i64 4, i1 false)
  store i32 1, ptr %v41, align 4
  store i32 2, ptr %v42, align 4
  %t1 = getelementptr inbounds i8, ptr %v42, i64 4
  store i32 3, ptr %t1, align 4
  %t2 = call ptr @"?choose@@YAAEAH_NAEAUBase@@AEAUDerived@@@Z"(i1 zeroext false, ptr %v41, ptr %v42)
  store i32 5, ptr %t2, align 4
  %t3 = call i32 @"?pick@@YAH_NAEBUID@@@Z"(i1 zeroext true, ptr %v40)
  %t4 = call i32 @"?pick@@YAH_NAEBUID@@@Z"(i1 zeroext false, ptr %v40)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = load i32, ptr %v42, align 4
  %t8 = mul nsw i32 %t7, 10000
  %t9 = add nsw i32 %t6, %t8
  %t10 = load i32, ptr %v41, align 4
  %t11 = mul nsw i32 %t10, 100000
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define linkonce_odr dso_local ptr @"??0Nullable@@QEAA@$$T@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0ID@@QEAA@XZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store i32 7, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Nullable@@QEAA@$$T@Z" = comdat any

define linkonce_odr dso_local ptr @"??0ID@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v15, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0ID@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Nullable@@QEAA@UID@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v22, align 8
  %t2 = call ptr @"??0ID@@QEAA@AEBU0@@Z"(ptr %t0, ptr %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  store i32 9, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Nullable@@QEAA@UID@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0ID@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0ID@@QEAA@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

