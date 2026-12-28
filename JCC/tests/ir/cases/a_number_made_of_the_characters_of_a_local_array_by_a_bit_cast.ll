target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?kind@@YAHI@Z"(i32 %a0) {
L0:
  %v31 = alloca i32, align 4
  store i32 %a0, ptr %v31, align 4
  %t0 = load i32, ptr %v31, align 4
  switch i32 %t0, label %L4 [
    i32 3437424, label %L2
    i32 846230384, label %L3
  ]
L2:
  ret i32 1
L3:
  ret i32 2
L4:
  ret i32 0
L1:
  unreachable
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v34 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0?$perf_meter@$0ELEDEMFPEFEHEBFA@$$V@@QEAA@XZ"(ptr %v34)
  %t1 = call i64 @"?name@?$perf_meter@$0ELEDEMFPEFEHEBFA@$$V@@QEBA_KXZ"(ptr %v34)
  %t2 = sext i32 32 to i64
  %t3 = lshr i64 %t1, %t2
  %t4 = trunc i64 %t3 to i32
  %t5 = srem i32 %t4, 100000
  %t6 = call i32 @"?kind@@YAHI@Z"(i32 3437424)
  %t7 = mul nsw i32 %t6, 3
  %t8 = add nsw i32 %t5, %t7
  %t9 = call i32 @"?kind@@YAHI@Z"(i32 846230384)
  %t10 = mul nsw i32 %t9, 5
  %t11 = add nsw i32 %t8, %t10
  call void @"??1?$perf_meter@$0ELEDEMFPEFEHEBFA@$$V@@QEAA@XZ"(ptr %v34)
  ret i32 %t11
}

define linkonce_odr dso_local ptr @"??0?$perf_meter@$0ELEDEMFPEFEHEBFA@$$V@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = sext i32 0 to i64
  %t4 = mul i64 %t3, 8
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  store i64 5423262348352110928, ptr %t5, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$perf_meter@$0ELEDEMFPEFEHEBFA@$$V@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i64 @"?name@?$perf_meter@$0ELEDEMFPEFEHEBFA@$$V@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i64, ptr %t3, align 8
  ret i64 %t4
}

$"?name@?$perf_meter@$0ELEDEMFPEFEHEBFA@$$V@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local void @"??1?$perf_meter@$0ELEDEMFPEFEHEBFA@$$V@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$perf_meter@$0ELEDEMFPEFEHEBFA@$$V@@QEAA@XZ" = comdat any

