target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0Moved@@QEAA@H@Z"(ptr @"?other@@3UBase@@A", i32 9)
  ret void
}

@"?other@@3UBase@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define dso_local ptr @"??0Made@@QEAA@AEBUSource@@@Z"(ptr %this, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v54 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v54, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0Moved@@QEAA@H@Z"(ptr %t0, i32 5)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

define dso_local ptr @"??0Source@@QEAA@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0Made@@QEAA@AEBUSource@@@Z"(ptr %t0, ptr %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

define dso_local i32 @"?value@@YAHUBase@@@Z"(ptr %a0) {
L0:
  %v57 = alloca ptr, align 8
  store ptr %a0, ptr %v57, align 8
  %t0 = load ptr, ptr %v57, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?value_of_made@@YAHUMade@@@Z"(ptr %a0) {
L0:
  %v59 = alloca ptr, align 8
  store ptr %a0, ptr %v59, align 8
  %t0 = load ptr, ptr %v59, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v62 = alloca [4 x i8], align 4
  %v63 = alloca [4 x i8], align 4
  %v64 = alloca [4 x i8], align 4
  %v65 = alloca [4 x i8], align 4
  %v66 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0Moved@@QEAA@H@Z"(ptr %v62, i32 1)
  %t1 = call ptr @"??0Moved@@QEAA@H@Z"(ptr %v63, i32 2)
  %t2 = call ptr @"??0Moved@@QEAA@H@Z"(ptr %v64, i32 3)
  %t3 = call ptr @"??0Source@@QEAA@XZ"(ptr %v65)
  %t4 = call ptr @"??0Moved@@QEAA@$$QEAU0@@Z"(ptr %v66, ptr %v64)
  %t5 = call ptr @"??0Moved@@QEAA@$$QEAU0@@Z"(ptr %m0, ptr %v62)
  %t6 = call i32 @"?value@@YAHUBase@@@Z"(ptr %m0)
  %t7 = icmp eq i32 %t6, 1
  br i1 %t7, label %L1, label %L2
L1:
  %t8 = call ptr @"??0Moved@@QEAA@$$QEAU0@@Z"(ptr %m1, ptr %v63)
  %t9 = call i32 @"?value@@YAHUBase@@@Z"(ptr %m1)
  %t10 = icmp eq i32 %t9, 2
  br label %L2
L2:
  %t11 = phi i1 [ false, %L0 ], [ %t10, %L1 ]
  br i1 %t11, label %L3, label %L4
L3:
  %t12 = load i32, ptr %v66, align 4
  %t13 = icmp eq i32 %t12, 3
  br label %L4
L4:
  %t14 = phi i1 [ false, %L2 ], [ %t13, %L3 ]
  br i1 %t14, label %L5, label %L6
L5:
  %t15 = call ptr @"??0Made@@QEAA@AEBUSource@@@Z"(ptr %m2, ptr %v65)
  %t16 = call i32 @"?value_of_made@@YAHUMade@@@Z"(ptr %m2)
  %t17 = icmp eq i32 %t16, 5
  br label %L6
L6:
  %t18 = phi i1 [ false, %L4 ], [ %t17, %L5 ]
  br i1 %t18, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t19 = phi i32 [ 0, %L7 ], [ 1, %L8 ]
  ret i32 %t19
}

define linkonce_odr dso_local ptr @"??0Moved@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v14, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Moved@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Moved@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v16, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %v16, align 8
  store i32 0, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Moved@@QEAA@$$QEAU0@@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

