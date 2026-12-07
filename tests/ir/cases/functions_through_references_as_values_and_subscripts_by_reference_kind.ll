target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?twice@@YAHH@Z"(i32 %a0) {
L0:
  %v36 = alloca i32, align 4
  store i32 %a0, ptr %v36, align 4
  %t0 = load i32, ptr %v36, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?bind_both@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %t0 = call i32 @"??$bind@A6AHH@Z@@YAHA6AHH@Z@Z"(ptr @"?twice@@YAHH@Z")
  store ptr @"?twice@@YAHH@Z", ptr %m0, align 8
  %t1 = call i32 @"??$bind@P6AHH@Z@@YAH$$QEAP6AHH@Z@Z"(ptr %m0)
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?subscripts@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v58 = alloca [16 x i8], align 8
  %v59 = alloca [4 x i8], align 4
  %v60 = alloca ptr, align 8
  %v61 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v58, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v59, i8 0, i64 4, i1 false)
  store i32 7, ptr %v59, align 4
  store ptr %v59, ptr %v60, align 8
  %t0 = load ptr, ptr %v60, align 8
  %t1 = call ptr @"??AArgs@@QEAAAEAU0@AEBUWidget@@@Z"(ptr %v58, ptr %t0)
  %t2 = load i32, ptr %v58, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = getelementptr inbounds i8, ptr %v58, i64 8
  %t5 = load ptr, ptr %t4, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t3, %t6
  store i32 %t7, ptr %v61, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 3, ptr %m0, align 4
  %t8 = call ptr @"??AArgs@@QEAAAEAU0@$$QEAUWidget@@@Z"(ptr %v58, ptr %m0)
  %t9 = load i32, ptr %v61, align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = load i32, ptr %v58, align 4
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?bind_both@@YAHXZ"()
  %t1 = call i32 @"?subscripts@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$bind@A6AHH@Z@@YAHA6AHH@Z@Z"(ptr %a0) comdat {
L0:
  %v39 = alloca ptr, align 8
  %v42 = alloca [16 x i8], align 1
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = call ptr @"??$fwd@A6AHH@Z@@YAA6AHH@ZA6AHH@Z@Z"(ptr %t0)
  %t2 = call ptr @"??$?0A6AHH@Z@?$Owned@P6AHH@Z@@QEAA@A6AHH@Z@Z"(ptr %v42, ptr %t1)
  store ptr %v42, ptr %v43, align 8
  %t3 = load ptr, ptr %v43, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = call i32 %t4(i32 4)
  ret i32 %t5
}

$"??$bind@A6AHH@Z@@YAHA6AHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$bind@P6AHH@Z@@YAH$$QEAP6AHH@Z@Z"(ptr %a0) comdat {
L0:
  %v39 = alloca ptr, align 8
  %v42 = alloca [16 x i8], align 1
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = call ptr @"??$fwd@P6AHH@Z@@YA$$QEAP6AHH@ZAEAP6AHH@Z@Z"(ptr %t0)
  %t2 = call ptr @"??$?0P6AHH@Z@?$Owned@P6AHH@Z@@QEAA@$$QEAP6AHH@Z@Z"(ptr %v42, ptr %t1)
  store ptr %v42, ptr %v43, align 8
  %t3 = load ptr, ptr %v43, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = call i32 %t4(i32 4)
  ret i32 %t5
}

$"??$bind@P6AHH@Z@@YAH$$QEAP6AHH@Z@Z" = comdat any

define linkonce_odr dso_local ptr @"??AArgs@@QEAAAEAU0@AEBUWidget@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v55, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t0, align 4
  %t1 = load ptr, ptr %v55, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store ptr %t1, ptr %t3, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??AArgs@@QEAAAEAU0@AEBUWidget@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??AArgs@@QEAAAEAU0@$$QEAUWidget@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v53, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t0, align 4
  %t1 = load ptr, ptr %v53, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store ptr %t1, ptr %t3, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??AArgs@@QEAAAEAU0@$$QEAUWidget@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$fwd@A6AHH@Z@@YAA6AHH@ZA6AHH@Z@Z"(ptr %a0) comdat {
L0:
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  ret ptr %t0
}

$"??$fwd@A6AHH@Z@@YAA6AHH@ZA6AHH@Z@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0A6AHH@Z@?$Owned@P6AHH@Z@@QEAA@A6AHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v33, align 8
  %t3 = call ptr @"??$fwd@A6AHH@Z@@YAA6AHH@ZA6AHH@Z@Z"(ptr %t2)
  store ptr %t3, ptr %t1, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0A6AHH@Z@?$Owned@P6AHH@Z@@QEAA@A6AHH@Z@Z" = comdat any

define linkonce_odr dso_local ptr @"??$fwd@P6AHH@Z@@YA$$QEAP6AHH@ZAEAP6AHH@Z@Z"(ptr %a0) comdat {
L0:
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  ret ptr %t0
}

$"??$fwd@P6AHH@Z@@YA$$QEAP6AHH@ZAEAP6AHH@Z@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0P6AHH@Z@?$Owned@P6AHH@Z@@QEAA@$$QEAP6AHH@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v33, align 8
  %t3 = call ptr @"??$fwd@P6AHH@Z@@YA$$QEAP6AHH@ZAEAP6AHH@Z@Z"(ptr %t2)
  %t4 = load ptr, ptr %t3, align 8
  store ptr %t4, ptr %t1, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0P6AHH@Z@?$Owned@P6AHH@Z@@QEAA@$$QEAP6AHH@Z@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

