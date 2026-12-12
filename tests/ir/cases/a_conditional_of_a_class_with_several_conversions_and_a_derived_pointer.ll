target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v33 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v33, i8 0, i64 4, i1 false)
  store i32 3, ptr %v33, align 4
  %t0 = call i32 @"?pick@@YAHHPEAUV@@@Z"(i32 1, ptr %v33)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"?pick@@YAHHPEAUV@@@Z"(i32 0, ptr %v33)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?pick@@YAHHPEAUV@@@Z"(i32 %a0, ptr %a1) {
L0:
  %v28 = alloca i32, align 4
  %v29 = alloca ptr, align 8
  %v31 = alloca [8 x i8], align 8
  store i32 %a0, ptr %v28, align 4
  store ptr %a1, ptr %v29, align 8
  %t0 = load i32, ptr %v28, align 4
  %t1 = icmp eq i32 %t0, 1
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %v29, align 8
  call void @"?derive@@YA?AURef@@PEAUV@@@Z"(ptr sret([8 x i8]) align 8 %v31, ptr %t2)
  br label %L3
L2:
  %t3 = call ptr @"?Get@Poison@@SAPEAU1@XZ"()
  %t4 = call ptr @"??0Ref@@QEAA@PEAUV@@@Z"(ptr %v31, ptr %t3)
  br label %L3
L3:
  %t5 = call ptr @"??CRef@@QEBAPEAUV@@XZ"(ptr %v31)
  %t6 = load i32, ptr %t5, align 4
  ret i32 %t6
}

define internal void @"?derive@@YA?AURef@@PEAUV@@@Z"(ptr sret([8 x i8]) align 8 %ret, ptr %a0) {
L0:
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %v26, align 8
  %t1 = call ptr @"??0Ref@@QEAA@PEAUV@@@Z"(ptr %ret, ptr %t0)
  ret void
}

define linkonce_odr dso_local ptr @"?Get@Poison@@SAPEAU1@XZ"() comdat {
L0:
  store i32 7, ptr @"?p@?1??Get@Poison@@SAPEAU2@XZ@4U2@A", align 4
  ret ptr @"?p@?1??Get@Poison@@SAPEAU2@XZ@4U2@A"
}

$"?Get@Poison@@SAPEAU1@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Ref@@QEAA@PEAUV@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v21, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Ref@@QEAA@PEAUV@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??CRef@@QEBAPEAUV@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??CRef@@QEBAPEAUV@@XZ" = comdat any

$"?p@?1??Get@Poison@@SAPEAU2@XZ@4U2@A" = comdat any

@"?p@?1??Get@Poison@@SAPEAU2@XZ@4U2@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

