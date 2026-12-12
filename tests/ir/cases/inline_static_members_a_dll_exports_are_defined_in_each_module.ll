target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define linkonce_odr dso_local void @"??__E?Classes@Registry@@2UArr@@A@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0Arr@@QEAA@XZ"(ptr @"?Classes@Registry@@2UArr@@A")
  %t1 = call i32 @atexit(ptr @"static.end.0")
  ret void
}

$"??__E?Classes@Registry@@2UArr@@A@@YAXXZ" = comdat any

$"?Classes@Registry@@2UArr@@A" = comdat any

@"?Classes@Registry@@2UArr@@A" = weak_odr dso_local dllexport global [16 x i8] zeroinitializer, comdat, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"?Register@Registry@@SAXH@Z"(i32 5)
  %t0 = load ptr, ptr @"?Classes@Registry@@2UArr@@A", align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define internal void @"static.end.0"() {
L0:
  call void @"??1Arr@@QEAA@XZ"(ptr @"?Classes@Registry@@2UArr@@A")
  ret void
}

define linkonce_odr dso_local ptr @"??0Arr@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Arr@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?Register@Registry@@SAXH@Z"(i32 %a0) comdat {
L0:
  %v23 = alloca i32, align 4
  store i32 %a0, ptr %v23, align 4
  %t0 = load i32, ptr %v23, align 4
  call void @"?Add@Arr@@QEAAXH@Z"(ptr @"?Classes@Registry@@2UArr@@A", i32 %t0)
  ret void
}

$"?Register@Registry@@SAXH@Z" = comdat any

define linkonce_odr dso_local void @"??1Arr@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L2, label %L3
L2:
  call void @"??_V@YAXPEAX@Z"(ptr %t1)
  br label %L3
L3:
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Arr@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?Add@Arr@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  %v19 = alloca ptr, align 8
  %v20 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 1
  %t4 = sext i32 %t3 to i64
  %t5 = mul i64 %t4, 4
  %t6 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t5)
  store ptr %t6, ptr %v19, align 8
  store i32 0, ptr %v20, align 4
  br label %L1
L1:
  %t7 = load i32, ptr %v20, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = icmp slt i32 %t7, %t10
  br i1 %t11, label %L2, label %L4
L2:
  %t12 = load ptr, ptr %this.addr, align 8
  %t13 = load ptr, ptr %t12, align 8
  %t14 = load i32, ptr %v20, align 4
  %t15 = sext i32 %t14 to i64
  %t16 = mul i64 %t15, 4
  %t17 = getelementptr inbounds i8, ptr %t13, i64 %t16
  %t18 = load i32, ptr %t17, align 4
  %t19 = load ptr, ptr %v19, align 8
  %t20 = load i32, ptr %v20, align 4
  %t21 = sext i32 %t20 to i64
  %t22 = mul i64 %t21, 4
  %t23 = getelementptr inbounds i8, ptr %t19, i64 %t22
  store i32 %t18, ptr %t23, align 4
  br label %L3
L3:
  %t24 = load i32, ptr %v20, align 4
  %t25 = add nsw i32 %t24, 1
  store i32 %t25, ptr %v20, align 4
  br label %L1
L4:
  %t26 = load i32, ptr %v17, align 4
  %t27 = load ptr, ptr %v19, align 8
  %t28 = load ptr, ptr %this.addr, align 8
  %t29 = getelementptr inbounds i8, ptr %t28, i64 8
  %t30 = load i32, ptr %t29, align 4
  %t31 = add nsw i32 %t30, 1
  store i32 %t31, ptr %t29, align 4
  %t32 = sext i32 %t30 to i64
  %t33 = mul i64 %t32, 4
  %t34 = getelementptr inbounds i8, ptr %t27, i64 %t33
  store i32 %t26, ptr %t34, align 4
  %t35 = load ptr, ptr %this.addr, align 8
  %t36 = load ptr, ptr %t35, align 8
  %t37 = icmp ne ptr %t36, null
  br i1 %t37, label %L5, label %L6
L5:
  call void @"??_V@YAXPEAX@Z"(ptr %t36)
  br label %L6
L6:
  %t38 = load ptr, ptr %v19, align 8
  %t39 = load ptr, ptr %this.addr, align 8
  store ptr %t38, ptr %t39, align 8
  ret void
}

$"?Add@Arr@@QEAAXH@Z" = comdat any

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?Classes@Registry@@2UArr@@A@@YAXXZ", ptr @"?Classes@Registry@@2UArr@@A" }]

declare dso_local i32 @atexit(ptr)

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

