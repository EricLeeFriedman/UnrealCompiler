target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?a@A@@2HA" = comdat any

@"?a@A@@2HA" = weak_odr dso_local dllexport global i32 0, comdat, align 4

$"?b@A@@2HA" = comdat any

@"?b@A@@2HA" = weak_odr dso_local dllexport global i32 1, comdat, align 4

$"?c@A@@2HB" = comdat any

@"?c@A@@2HB" = weak_odr dso_local dllexport constant i32 2, comdat, align 4

$"?d@A@@2HB" = comdat any

@"?d@A@@2HB" = weak_odr dso_local dllexport constant i32 3, comdat, align 4

$"?n@C@B@@2HA" = comdat any

@"?n@C@B@@2HA" = weak_odr dso_local dllexport global i32 0, comdat, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?b@A@@2HA", align 4
  %t1 = add nsw i32 %t0, 2
  %t2 = call i32 @"?at@V@@QEAAHH@Z"(ptr @"?made@W@@2UV@@A", i32 1)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local ptr @"??0V@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 16, i1 false)
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 2, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 3, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 12
  store i32 4, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0V@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?at@V@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v26, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v26, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

$"?at@V@@QEAAHH@Z" = comdat any

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?made@W@@2UV@@A@@YAXXZ", ptr @"?made@W@@2UV@@A" }]

@llvm.used = appending global [1 x ptr] [ptr @"?made@W@@2UV@@A"], section "llvm.metadata"

define linkonce_odr dso_local void @"??__E?made@W@@2UV@@A@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0V@@QEAA@XZ"(ptr @"?made@W@@2UV@@A")
  ret void
}

$"??__E?made@W@@2UV@@A@@YAXXZ" = comdat any

$"?made@W@@2UV@@A" = comdat any

@"?made@W@@2UV@@A" = weak_odr dso_local dllexport global [16 x i8] zeroinitializer, comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

