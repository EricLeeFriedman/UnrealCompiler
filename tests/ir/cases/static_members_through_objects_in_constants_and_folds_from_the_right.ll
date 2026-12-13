target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0?$Cat@$02@@QEAA@XZ"(ptr @"?GCat@@3U?$Cat@$02@@A")
  ret void
}

@"?GCat@@3U?$Cat@$02@@A" = internal global [8 x i8] zeroinitializer, align 4

define dso_local i32 @"?through_object@@YAHXZ"() {
L0:
  %v25 = alloca i32, align 4
  store i32 0, ptr %v25, align 4
  %t0 = load i32, ptr %v25, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %v25, align 4
  %t2 = load i32, ptr %v25, align 4
  %t3 = add nsw i32 %t2, 10
  store i32 %t3, ptr %v25, align 4
  %t4 = load i32, ptr %v25, align 4
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?through_object@@YAHXZ"()
  %t1 = call i32 @"??$count_weights@HDJ@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$product@HHH@@YAHHHH@Z"(i32 2, i32 3, i32 4)
  %t5 = mul nsw i32 %t4, 1000
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define linkonce_odr dso_local ptr @"??0?$Cat@$02@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 8, i1 false)
  store i32 1, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Cat@$02@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$count_weights@HDJ@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 1, 0
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"??$count_weights@HDJ@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$product@HHH@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v39 = alloca i32, align 4
  %v40 = alloca i32, align 4
  %v41 = alloca i32, align 4
  store i32 %a0, ptr %v39, align 4
  store i32 %a1, ptr %v40, align 4
  store i32 %a2, ptr %v41, align 4
  %t0 = load i32, ptr %v39, align 4
  %t1 = load i32, ptr %v40, align 4
  %t2 = mul nsw i32 %t0, %t1
  %t3 = load i32, ptr %v41, align 4
  %t4 = mul nsw i32 %t2, %t3
  ret i32 %t4
}

$"??$product@HHH@@YAHHHH@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

