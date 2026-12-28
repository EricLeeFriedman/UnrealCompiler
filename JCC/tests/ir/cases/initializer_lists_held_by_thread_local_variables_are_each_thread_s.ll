target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"tls.init.0"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?tl@@3US@@A", i8 0, i64 24, i1 false)
  store i32 1, ptr @"?tl@@3US@@A", align 4
  %t0 = getelementptr inbounds i8, ptr @"?tl@@3US@@A", i64 8
  %t1 = call i32 @"?f@@YAHH@Z"(i32 2)
  store i32 %t1, ptr @"?$RT1@tl@@3US@@A", align 4
  %t2 = getelementptr inbounds i8, ptr @"?$RT1@tl@@3US@@A", i64 4
  store i32 3, ptr %t2, align 4
  store ptr @"?$RT1@tl@@3US@@A", ptr %t0, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 8
  %t4 = getelementptr inbounds i8, ptr @"?$RT1@tl@@3US@@A", i64 8
  store ptr %t4, ptr %t3, align 8
  ret void
}

@"?tl@@3US@@A" = dso_local thread_local global [24 x i8] zeroinitializer, align 8

define internal void @"tls.init.1"() {
L0:
  %t0 = call i32 @"?f@@YAHH@Z"(i32 2)
  store i32 %t0, ptr @"?$RT1@tl2@@3V?$initializer_list@H@std@@A", align 4
  %t1 = getelementptr inbounds i8, ptr @"?$RT1@tl2@@3V?$initializer_list@H@std@@A", i64 4
  store i32 3, ptr %t1, align 4
  store ptr @"?$RT1@tl2@@3V?$initializer_list@H@std@@A", ptr @"?tl2@@3V?$initializer_list@H@std@@A", align 8
  %t2 = getelementptr inbounds i8, ptr @"?tl2@@3V?$initializer_list@H@std@@A", i64 8
  %t3 = getelementptr inbounds i8, ptr @"?$RT1@tl2@@3V?$initializer_list@H@std@@A", i64 8
  store ptr %t3, ptr %t2, align 8
  ret void
}

@"?tl2@@3V?$initializer_list@H@std@@A" = dso_local thread_local global [16 x i8] zeroinitializer, align 8

define internal void @"tls.init.2"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?tl3@@3PAUS@@A", i8 0, i64 48, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 @"?tl3@@3PAUS@@A", i8 0, i64 24, i1 false)
  store i32 1, ptr @"?tl3@@3PAUS@@A", align 4
  %t0 = getelementptr inbounds i8, ptr @"?tl3@@3PAUS@@A", i64 8
  %t1 = call i32 @"?f@@YAHH@Z"(i32 2)
  store i32 %t1, ptr @"?$RT1@tl3@@3PAUS@@A", align 4
  store ptr @"?$RT1@tl3@@3PAUS@@A", ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  %t3 = getelementptr inbounds i8, ptr @"?$RT1@tl3@@3PAUS@@A", i64 4
  store ptr %t3, ptr %t2, align 8
  %t4 = getelementptr inbounds i8, ptr @"?tl3@@3PAUS@@A", i64 24
  call void @llvm.memset.p0.i64(ptr align 8 %t4, i8 0, i64 24, i1 false)
  store i32 2, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  store i32 3, ptr @"?$RT2@tl3@@3PAUS@@A", align 4
  store ptr @"?$RT2@tl3@@3PAUS@@A", ptr %t5, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = getelementptr inbounds i8, ptr @"?$RT2@tl3@@3PAUS@@A", i64 4
  store ptr %t7, ptr %t6, align 8
  ret void
}

@"?tl3@@3PAUS@@A" = dso_local thread_local global [48 x i8] zeroinitializer, align 16

define internal void @"tls.init.3"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?tl4@@3UR@@A", i8 0, i64 8, i1 false)
  %t0 = call i32 @"?f@@YAHH@Z"(i32 4)
  store i32 %t0, ptr @"?$RT1@tl4@@3UR@@A", align 4
  store ptr @"?$RT1@tl4@@3UR@@A", ptr @"?tl4@@3UR@@A", align 8
  ret void
}

@"?tl4@@3UR@@A" = dso_local thread_local global [8 x i8] zeroinitializer, align 8

define dso_local i32 @"?f@@YAHH@Z"(i32 %a0) {
L0:
  %v32 = alloca i32, align 4
  store i32 %a0, ptr %v32, align 4
  %t0 = load i32, ptr %v32, align 4
  ret i32 %t0
}

define dso_local i32 @"?sum@@YAHAEBUS@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v34 = alloca ptr, align 8
  %v36 = alloca i32, align 4
  %v37 = alloca i32, align 4
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %v36, align 4
  %t2 = load ptr, ptr %v34, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t3)
  store ptr %t4, ptr %m0, align 8
  %t5 = call ptr @"?end@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t3)
  store ptr %t5, ptr %m1, align 8
  br label %L1
L1:
  %t6 = load ptr, ptr %m0, align 8
  %t7 = load ptr, ptr %m1, align 8
  %t8 = icmp ne ptr %t6, %t7
  br i1 %t8, label %L2, label %L4
L2:
  %t9 = load ptr, ptr %m0, align 8
  %t10 = load i32, ptr %t9, align 4
  store i32 %t10, ptr %v37, align 4
  %t11 = load i32, ptr %v36, align 4
  %t12 = mul nsw i32 %t11, 10
  %t13 = load i32, ptr %v37, align 4
  %t14 = add nsw i32 %t12, %t13
  store i32 %t14, ptr %v36, align 4
  br label %L3
L3:
  %t15 = load ptr, ptr %m0, align 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 4
  store ptr %t16, ptr %m0, align 8
  br label %L1
L4:
  %t17 = load i32, ptr %v36, align 4
  ret i32 %t17
}

define dso_local void @"?smash@@YAXXZ"() {
L0:
  %v39 = alloca [64 x i32], align 4
  %v40 = alloca i32, align 4
  store i32 0, ptr %v40, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v40, align 4
  %t1 = icmp slt i32 %t0, 64
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v40, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %v39, i64 %t4
  store atomic volatile i32 99, ptr %t5 release, align 4
  br label %L3
L3:
  %t6 = load i32, ptr %v40, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %v40, align 4
  br label %L1
L4:
  ret void
}

define dso_local i32 @"t0"() {
L0:
  call void @"?smash@@YAXXZ"()
  %t0 = load i8, ptr @__tls_guard, align 1
  %t1 = icmp eq i8 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  call void @__dyn_tls_on_demand_init()
  br label %L2
L2:
  %t2 = call i32 @"?sum@@YAHAEBUS@@@Z"(ptr @"?tl@@3US@@A")
  ret i32 %t2
}

define dso_local i32 @"t1"() {
L0:
  call void @"?smash@@YAXXZ"()
  %t0 = load i8, ptr @__tls_guard, align 1
  %t1 = icmp eq i8 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  call void @__dyn_tls_on_demand_init()
  br label %L2
L2:
  %t2 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr @"?tl2@@3V?$initializer_list@H@std@@A")
  %t3 = sext i32 1 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  %t6 = load i32, ptr %t5, align 4
  ret i32 %t6
}

define dso_local i32 @"t2"() {
L0:
  call void @"?smash@@YAXXZ"()
  %t0 = load i8, ptr @__tls_guard, align 1
  %t1 = icmp eq i8 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  call void @__dyn_tls_on_demand_init()
  br label %L2
L2:
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 24
  %t4 = getelementptr inbounds i8, ptr @"?tl3@@3PAUS@@A", i64 %t3
  %t5 = call i32 @"?sum@@YAHAEBUS@@@Z"(ptr %t4)
  %t6 = mul nsw i32 %t5, 100
  %t7 = load i8, ptr @__tls_guard, align 1
  %t8 = icmp eq i8 %t7, 0
  br i1 %t8, label %L3, label %L4
L3:
  call void @__dyn_tls_on_demand_init()
  br label %L4
L4:
  %t9 = sext i32 1 to i64
  %t10 = mul i64 %t9, 24
  %t11 = getelementptr inbounds i8, ptr @"?tl3@@3PAUS@@A", i64 %t10
  %t12 = call i32 @"?sum@@YAHAEBUS@@@Z"(ptr %t11)
  %t13 = add nsw i32 %t6, %t12
  ret i32 %t13
}

define dso_local i32 @"t5"() {
L0:
  call void @"?smash@@YAXXZ"()
  %t0 = load i8, ptr @__tls_guard, align 1
  %t1 = icmp eq i8 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  call void @__dyn_tls_on_demand_init()
  br label %L2
L2:
  %t2 = load ptr, ptr @"?tl4@@3UR@@A", align 8
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"t0"()
  %t1 = mul nsw i32 %t0, 31
  %t2 = call i32 @"t1"()
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 %t3, 31
  %t5 = call i32 @"t2"()
  %t6 = add nsw i32 %t4, %t5
  %t7 = mul nsw i32 %t6, 31
  %t8 = call i32 @"t5"()
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@H@std@@QEBAPEBHXZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  ret ptr %t2
}

$"?end@?$initializer_list@H@std@@QEBAPEBHXZ" = comdat any

define internal void @__tls_init() {
L0:
  call void @"tls.init.0"()
  call void @"tls.init.1"()
  call void @"tls.init.2"()
  call void @"tls.init.3"()
  ret void
}

@"__tls_init$initializer$" = internal constant ptr @__tls_init, section ".CRT$XDU"

@llvm.used = appending global [1 x ptr] [ptr @"__tls_init$initializer$"], section "llvm.metadata"

@__tls_guard = external dso_local thread_local global i8

declare dso_local void @__dyn_tls_on_demand_init()

@"?$RT1@tl@@3US@@A" = internal thread_local global [8 x i8] zeroinitializer, align 4

@"?$RT1@tl2@@3V?$initializer_list@H@std@@A" = internal thread_local global [8 x i8] zeroinitializer, align 4

@"?$RT1@tl3@@3PAUS@@A" = internal thread_local global [4 x i8] zeroinitializer, align 4

@"?$RT2@tl3@@3PAUS@@A" = internal thread_local global [4 x i8] zeroinitializer, align 4

@"?$RT1@tl4@@3UR@@A" = internal thread_local global [4 x i8] zeroinitializer, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)


!1073741824 = !{!"/include:__dyn_tls_init"}
!llvm.linker.options = !{!1073741824}
