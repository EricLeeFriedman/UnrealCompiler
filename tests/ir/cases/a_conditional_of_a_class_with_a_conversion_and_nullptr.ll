target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?pick@@YA?AU?$Ptr@UThing@@@@PEBU1@@Z"(ptr sret([8 x i8]) align 8 %ret, ptr %a0) {
L0:
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %v25, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %t2, i64 8, i1 false)
  br label %L3
L2:
  %t3 = call ptr @"??0?$Ptr@UThing@@@@QEAA@$$T@Z"(ptr %ret, ptr null)
  br label %L3
L3:
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v28 = alloca [4 x i8], align 4
  %v29 = alloca [8 x i8], align 8
  %v30 = alloca [8 x i8], align 8
  %v31 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v28, i8 0, i64 4, i1 false)
  store i32 5, ptr %v28, align 4
  %t0 = call ptr @"??0?$Ptr@UThing@@@@QEAA@PEAUThing@@@Z"(ptr %v29, ptr %v28)
  call void @"?pick@@YA?AU?$Ptr@UThing@@@@PEBU1@@Z"(ptr sret([8 x i8]) align 8 %v30, ptr %v29)
  call void @"?pick@@YA?AU?$Ptr@UThing@@@@PEBU1@@Z"(ptr sret([8 x i8]) align 8 %v31, ptr null)
  %t1 = call zeroext i1 @"??B?$Ptr@UThing@@@@QEBA_NXZ"(ptr %v30)
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %v30, align 8
  %t3 = load i32, ptr %t2, align 4
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i32 [ %t3, %L1 ], [ 0, %L2 ]
  %t5 = call zeroext i1 @"??B?$Ptr@UThing@@@@QEBA_NXZ"(ptr %v31)
  br i1 %t5, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t6 = phi i32 [ 100, %L4 ], [ 1, %L5 ]
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define linkonce_odr dso_local ptr @"??0?$Ptr@UThing@@@@QEAA@$$T@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Ptr@UThing@@@@QEAA@$$T@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Ptr@UThing@@@@QEAA@PEAUThing@@@Z"(ptr %this, ptr %a0) comdat {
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

$"??0?$Ptr@UThing@@@@QEAA@PEAUThing@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??B?$Ptr@UThing@@@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  ret i1 %t2
}

$"??B?$Ptr@UThing@@@@QEBA_NXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

