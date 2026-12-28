target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v37 = alloca [8 x i8], align 4
  %v38 = alloca i32, align 4
  %v39 = alloca [8 x i8], align 4
  %v40 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v37, i8 0, i64 8, i1 false)
  store i32 0, ptr %v37, align 4
  %t0 = getelementptr inbounds i8, ptr %v37, i64 4
  store i32 0, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 0, ptr %m0, align 4
  %t1 = call ptr @"??$?4UQ@@@?$Holder@UQ@@@@QEAAAEAU0@$$QEAUQ@@@Z"(ptr %v37, ptr %m0)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %v38, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v39, i8 0, i64 8, i1 false)
  %t4 = getelementptr inbounds i8, ptr %v39, i64 4
  store i32 0, ptr %t4, align 4
  store i32 7, ptr %m1, align 4
  %t5 = call ptr @"??$?4H@?$Holder@H@@QEAAAEAU0@$$QEAH@Z"(ptr %v39, ptr %m1)
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %v40, align 4
  %t7 = load i32, ptr %v38, align 4
  %t8 = load i32, ptr %v40, align 4
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define linkonce_odr dso_local ptr @"??$?4UQ@@@?$Holder@UQ@@@@QEAAAEAU0@$$QEAUQ@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??4Q@@QEAAAEAU0@$$QEAU0@@Z"(ptr %t1, ptr %t0)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  store i32 10, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?4UQ@@@?$Holder@UQ@@@@QEAAAEAU0@$$QEAUQ@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?4H@?$Holder@H@@QEAAAEAU0@$$QEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  store i32 10, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?4H@?$Holder@H@@QEAAAEAU0@$$QEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??4Q@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t0, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  ret ptr %t1
}

$"??4Q@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

