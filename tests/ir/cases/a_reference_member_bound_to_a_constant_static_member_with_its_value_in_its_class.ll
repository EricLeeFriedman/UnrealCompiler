target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v29 = alloca [16 x i8], align 8
  %v30 = alloca i32, align 4
  %v31 = alloca [8 x i8], align 4
  %v32 = alloca [16 x i8], align 8
  %t0 = call ptr @"??0KI@@QEAA@XZ"(ptr %v29)
  store i32 3, ptr %v30, align 4
  %t1 = call ptr @"??0K@@QEAA@HH@Z"(ptr %v31, i32 1, i32 1)
  %t2 = call ptr @"??0KI@@QEAA@AEBUK@@AEBH@Z"(ptr %v32, ptr %v31, ptr %v30)
  %t3 = load ptr, ptr %v29, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = getelementptr inbounds i8, ptr %v29, i64 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t5, %t9
  %t11 = getelementptr inbounds i8, ptr %v29, i64 8
  %t12 = load ptr, ptr %t11, align 8
  %t13 = icmp eq ptr %t12, @"?InvalidIndex@KI@@2HB"
  br i1 %t13, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t14 = phi i32 [ 5, %L1 ], [ 0, %L2 ]
  %t15 = add nsw i32 %t10, %t14
  %t16 = getelementptr inbounds i8, ptr %v32, i64 8
  %t17 = load ptr, ptr %t16, align 8
  %t18 = load i32, ptr %t17, align 4
  %t19 = add nsw i32 %t15, %t18
  %t20 = load ptr, ptr %v29, align 8
  %t21 = icmp eq ptr %t20, @"?InvalidKey@KI@@2UK@@B"
  br i1 %t21, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t22 = phi i32 [ 1000, %L4 ], [ 0, %L5 ]
  %t23 = add nsw i32 %t19, %t22
  ret i32 %t23
}

define linkonce_odr dso_local ptr @"??0K@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  store i32 %a1, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v16, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0K@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0KI@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr @"?InvalidKey@KI@@2UK@@B", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store ptr @"?InvalidIndex@KI@@2HB", ptr %t2, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0KI@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0KI@@QEAA@AEBUK@@AEBH@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  store ptr %a1, ptr %v24, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v23, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v24, align 8
  store ptr %t4, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0KI@@QEAA@AEBUK@@AEBH@Z" = comdat any

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?InvalidKey@KI@@2UK@@B@@YAXXZ", ptr @"?InvalidKey@KI@@2UK@@B" }]

@llvm.used = appending global [1 x ptr] [ptr @"?InvalidKey@KI@@2UK@@B"], section "llvm.metadata"

define linkonce_odr dso_local void @"??__E?InvalidKey@KI@@2UK@@B@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0K@@QEAA@HH@Z"(ptr @"?InvalidKey@KI@@2UK@@B", i32 7, i32 2)
  ret void
}

$"??__E?InvalidKey@KI@@2UK@@B@@YAXXZ" = comdat any

$"?InvalidKey@KI@@2UK@@B" = comdat any

@"?InvalidKey@KI@@2UK@@B" = linkonce_odr dso_local global [8 x i8] zeroinitializer, comdat, align 4

$"?InvalidIndex@KI@@2HB" = comdat any

@"?InvalidIndex@KI@@2HB" = linkonce_odr dso_local constant i32 4294967295, comdat, align 4

