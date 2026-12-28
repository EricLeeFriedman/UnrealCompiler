target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?g@@YAHH@Z"(i32 %a0) {
L0:
  %v45 = alloca i32, align 4
  store i32 %a0, ptr %v45, align 4
  %t0 = load i32, ptr %v45, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v48 = alloca i32, align 4
  %v49 = alloca [4 x i8], align 4
  %v50 = alloca [4 x i8], align 4
  %v51 = alloca [8 x i8], align 4
  %v52 = alloca [8 x i8], align 4
  store i32 3, ptr %v48, align 4
  %t0 = call ptr @"??0W@@QEAA@H@Z"(ptr %v49, i32 1)
  %t1 = call ptr @"??$mv@TW@@@@YA$$QEATW@@AEAT0@@Z"(ptr %v49)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v50, ptr align 4 %t1, i64 4, i1 false)
  store i32 2, ptr %m0, align 4
  %t2 = call ptr @"??$?0H@S@@QEAA@D$$QEAH@Z"(ptr %v51, i8 97, ptr %m0)
  %t3 = call ptr @"??$mv@US@@@@YA$$QEAUS@@AEAU0@@Z"(ptr %v51)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v52, ptr align 4 %t3, i64 4, i1 false)
  %t4 = getelementptr inbounds i8, ptr %v52, i64 4
  %t5 = getelementptr inbounds i8, ptr %t3, i64 4
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %t4, align 4
  %t7 = load i32, ptr %v50, align 4
  %t8 = load i32, ptr %v52, align 4
  %t9 = add nsw i32 %t7, %t8
  %t10 = add nsw i32 %t9, 1
  %t11 = add nsw i32 %t10, 0
  %t12 = add nsw i32 %t11, 0
  ret i32 %t12
}

define linkonce_odr dso_local ptr @"??0W@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v22, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v22, align 4
  %t3 = call ptr @"??0NC@@QEAA@H@Z"(ptr %t1, i32 %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0W@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??$mv@TW@@@@YA$$QEATW@@AEAT0@@Z"(ptr %a0) comdat {
L0:
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %v40, align 8
  ret ptr %t0
}

$"??$mv@TW@@@@YA$$QEATW@@AEAT0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0H@S@@QEAA@D$$QEAH@Z"(ptr %this, i8 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca i8, align 1
  %v54 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v33, align 1
  store ptr %a1, ptr %v54, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v54, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = call ptr @"??0W@@QEAA@H@Z"(ptr %t1, i32 %t3)
  %t5 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 1, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??$?0H@S@@QEAA@D$$QEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$mv@US@@@@YA$$QEAUS@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %v40, align 8
  ret ptr %t0
}

$"??$mv@US@@@@YA$$QEAUS@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0NC@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v13 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v13, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v13, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0NC@@QEAA@H@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

