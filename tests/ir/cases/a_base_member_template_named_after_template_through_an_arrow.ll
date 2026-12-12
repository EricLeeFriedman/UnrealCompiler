target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?f@@YAXU?$Ref@UD@@@@AEAH@Z"(i64 %a0, ptr %a1) {
L0:
  %m0 = alloca [2 x i8], align 2
  %v28 = alloca [8 x i8], align 8
  %v29 = alloca ptr, align 8
  store i64 %a0, ptr %v28, align 8
  store ptr %a1, ptr %v29, align 8
  %t0 = call ptr @"??C?$Ref@UD@@@@QEBAPEAUD@@XZ"(ptr %v28)
  %t1 = load ptr, ptr %v29, align 8
  %t2 = trunc i32 3 to i16
  store i16 %t2, ptr %m0, align 2
  call void @"??$Set@F@B@@QEAAXAEAHAEBF@Z"(ptr %t0, ptr %t1, ptr %m0)
  ret void
}

define dso_local void @"?g@@YAXPEAUD@@AEAH@Z"(ptr %a0, ptr %a1) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v31 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  store ptr %a1, ptr %v32, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = load ptr, ptr %v32, align 8
  %t2 = sext i32 1 to i64
  store i64 %t2, ptr %m0, align 8
  call void @"??$Set@_J@B@@QEAAXAEAHAEB_J@Z"(ptr %t0, ptr %t1, ptr %m0)
  %t3 = load ptr, ptr %v31, align 8
  %t4 = load ptr, ptr %v32, align 8
  call void @"?Set@D@@QEAAXAEAH@Z"(ptr %t3, ptr %t4)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %v35 = alloca [1 x i8], align 1
  %v36 = alloca i32, align 4
  %v37 = alloca ptr, align 8
  store i32 0, ptr %v36, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  store ptr %v35, ptr %m0, align 8
  %t0 = load i64, ptr %m0, align 8
  call void @"?f@@YAXU?$Ref@UD@@@@AEAH@Z"(i64 %t0, ptr %v36)
  call void @"?g@@YAXPEAUD@@AEAH@Z"(ptr %v35, ptr %v36)
  store ptr %v35, ptr %v37, align 8
  %t1 = load ptr, ptr %v37, align 8
  %t2 = trunc i32 2 to i8
  store i8 %t2, ptr %m1, align 1
  call void @"??$Set@D@B@@QEAAXAEAHAEBD@Z"(ptr %t1, ptr %v36, ptr %m1)
  %t3 = load i32, ptr %v36, align 4
  ret i32 %t3
}

define linkonce_odr dso_local ptr @"??C?$Ref@UD@@@@QEBAPEAUD@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??C?$Ref@UD@@@@QEBAPEAUD@@XZ" = comdat any

define linkonce_odr dso_local void @"??$Set@F@B@@QEAAXAEAHAEBF@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v14, align 8
  store ptr %a1, ptr %v15, align 8
  %t0 = trunc i64 2 to i32
  %t1 = mul nsw i32 %t0, 10
  %t2 = load ptr, ptr %v15, align 8
  %t3 = load i16, ptr %t2, align 2
  %t4 = sext i16 %t3 to i32
  %t5 = add nsw i32 %t1, %t4
  %t6 = load ptr, ptr %v14, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t7, %t5
  store i32 %t8, ptr %t6, align 4
  ret void
}

$"??$Set@F@B@@QEAAXAEAHAEBF@Z" = comdat any

define linkonce_odr dso_local void @"??$Set@_J@B@@QEAAXAEAHAEB_J@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v14, align 8
  store ptr %a1, ptr %v15, align 8
  %t0 = trunc i64 8 to i32
  %t1 = mul nsw i32 %t0, 10
  %t2 = load ptr, ptr %v15, align 8
  %t3 = load i64, ptr %t2, align 8
  %t4 = trunc i64 %t3 to i32
  %t5 = add nsw i32 %t1, %t4
  %t6 = load ptr, ptr %v14, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t7, %t5
  store i32 %t8, ptr %t6, align 4
  ret void
}

$"??$Set@_J@B@@QEAAXAEAHAEB_J@Z" = comdat any

define linkonce_odr dso_local void @"?Set@D@@QEAAXAEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1000
  store i32 %t2, ptr %t0, align 4
  ret void
}

$"?Set@D@@QEAAXAEAH@Z" = comdat any

define linkonce_odr dso_local void @"??$Set@D@B@@QEAAXAEAHAEBD@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v14, align 8
  store ptr %a1, ptr %v15, align 8
  %t0 = trunc i64 1 to i32
  %t1 = mul nsw i32 %t0, 10
  %t2 = load ptr, ptr %v15, align 8
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i32
  %t5 = add nsw i32 %t1, %t4
  %t6 = load ptr, ptr %v14, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t7, %t5
  store i32 %t8, ptr %t6, align 4
  ret void
}

$"??$Set@D@B@@QEAAXAEAHAEBD@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

