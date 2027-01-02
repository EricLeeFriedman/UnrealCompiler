target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0NonLiteral@@QEAA@XZ"(ptr @"?nl@@3UNonLiteral@@A")
  ret void
}

@"?nl@@3UNonLiteral@@A" = dso_local global [1 x i8] zeroinitializer, align 1

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v33 = alloca i32, align 4
  store i32 0, ptr %v33, align 4
  %t0 = load i32, ptr %v33, align 4
  %t1 = add nsw i32 %t0, 10
  store i32 %t1, ptr %v33, align 4
  %t2 = load i32, ptr %v33, align 4
  ret i32 %t2
}

define linkonce_odr dso_local ptr @"??0NonLiteral@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0NonLiteral@@QEAA@XZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

