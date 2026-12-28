target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %m0 = alloca [4 x i8], align 4
  store i32 100, ptr %m0, align 4
  %t0 = call ptr @"??0?$Var@H@@QEAA@PEBDAEBH0I@Z"(ptr @"?Max@@3V?$Var@H@@A", ptr @.str.1, ptr %m0, ptr @.str.0, i32 0)
  ret void
}

@"?Max@@3V?$Var@H@@A" = internal global [8 x i8] zeroinitializer, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v33 = alloca [16 x i8], align 8
  store double 0x4004000000000000, ptr %m0, align 8
  %t0 = call ptr @"??0?$Var@N@@QEAA@PEBDAEBN0I@Z"(ptr %v33, ptr @.str.3, ptr %m0, ptr @.str.2, i32 0)
  %t1 = call i32 @"?Get@?$Var@H@@QEBAHXZ"(ptr @"?Max@@3V?$Var@H@@A")
  %t2 = getelementptr inbounds i8, ptr @"?Max@@3V?$Var@H@@A", i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = call double @"?Get@?$Var@N@@QEBANXZ"(ptr %v33)
  %t6 = sitofp i32 2 to double
  %t7 = fmul double %t5, %t6
  %t8 = fptosi double %t7 to i32
  %t9 = add nsw i32 %t4, %t8
  ret i32 %t9
}

define linkonce_odr dso_local ptr @"??0?$Var@H@@QEAA@PEBDAEBH0I@Z"(ptr %this, ptr %a0, ptr %a1, ptr %a2, i32 %a3) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  %v26 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  store ptr %a1, ptr %v24, align 8
  store ptr %a2, ptr %v25, align 8
  store i32 %a3, ptr %v26, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v24, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  %t5 = load i32, ptr %v26, align 4
  %t6 = add i32 %t5, 10
  store i32 %t6, ptr %t4, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0?$Var@H@@QEAA@PEBDAEBH0I@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Var@N@@QEAA@PEBDAEBN0I@Z"(ptr %this, ptr %a0, ptr %a1, ptr %a2, i32 %a3) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  %v26 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  store ptr %a1, ptr %v24, align 8
  store ptr %a2, ptr %v25, align 8
  store i32 %a3, ptr %v26, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v24, align 8
  %t3 = load double, ptr %t2, align 8
  store double %t3, ptr %t1, align 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = load i32, ptr %v26, align 4
  %t6 = add i32 %t5, 10
  store i32 %t6, ptr %t4, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0?$Var@N@@QEAA@PEBDAEBN0I@Z" = comdat any

define linkonce_odr dso_local i32 @"?Get@?$Var@H@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?Get@?$Var@H@@QEBAHXZ" = comdat any

define linkonce_odr dso_local double @"?Get@?$Var@N@@QEBANXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load double, ptr %t0, align 8
  ret double %t1
}

$"?Get@?$Var@N@@QEBANXZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [5 x i8] c"help\00", align 1

@.str.1 = private unnamed_addr constant [7 x i8] c"gc.Max\00", align 1

@.str.2 = private unnamed_addr constant [2 x i8] c"h\00", align 1

@.str.3 = private unnamed_addr constant [2 x i8] c"x\00", align 1

