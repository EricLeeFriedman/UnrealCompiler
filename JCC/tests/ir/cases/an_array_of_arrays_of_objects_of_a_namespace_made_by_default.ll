target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?made_a@@3HA" = dso_local global i32 0, align 4

@"?made_b@@3HA" = dso_local global i32 0, align 4

@"?made_c@@3HA" = dso_local global i32 0, align 4

define internal void @"global.init.0"() {
L0:
  %m0 = alloca [8 x i8], align 8
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t0 = load i64, ptr %m0, align 8
  %t1 = icmp ult i64 %t0, 270
  br i1 %t1, label %L2, label %L3
L2:
  %t2 = getelementptr inbounds [16 x i8], ptr @"?pools@@3PAY1CN@1UPoolA@@A", i64 %t0
  %t3 = call ptr @"??0PoolA@@QEAA@XZ"(ptr %t2)
  %t4 = add i64 %t0, 1
  store i64 %t4, ptr %m0, align 8
  br label %L1
L3:
  %t5 = call i32 @atexit(ptr @"static.end.0")
  ret void
}

@"?pools@@3PAY1CN@1UPoolA@@A" = internal global [4320 x i8] zeroinitializer, align 16

define internal void @"global.init.1"() {
L0:
  %m0 = alloca [8 x i8], align 8
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t0 = load i64, ptr %m0, align 8
  %t1 = icmp ult i64 %t0, 300
  br i1 %t1, label %L2, label %L3
L2:
  %t2 = getelementptr inbounds [16 x i8], ptr @"?wide@@3PAUPoolB@@A", i64 %t0
  %t3 = call ptr @"??0PoolB@@QEAA@XZ"(ptr %t2)
  %t4 = add i64 %t0, 1
  store i64 %t4, ptr %m0, align 8
  br label %L1
L3:
  %t5 = call i32 @atexit(ptr @"static.end.1")
  ret void
}

@"?wide@@3PAUPoolB@@A" = internal global [4800 x i8] zeroinitializer, align 16

define internal void @"global.init.2"() {
L0:
  %m0 = alloca [8 x i8], align 8
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t0 = load i64, ptr %m0, align 8
  %t1 = icmp ult i64 %t0, 6
  br i1 %t1, label %L2, label %L3
L2:
  %t2 = getelementptr inbounds [24 x i8], ptr @"?grid@@3PAY02UPlain@@A", i64 %t0
  %t3 = call ptr @"??0PoolC@@QEAA@XZ"(ptr %t2)
  %t4 = add i64 %t0, 1
  store i64 %t4, ptr %m0, align 8
  br label %L1
L3:
  %t5 = call i32 @atexit(ptr @"static.end.2")
  ret void
}

@"?grid@@3PAY02UPlain@@A" = internal global [144 x i8] zeroinitializer, align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = sext i32 2 to i64
  %t1 = mul i64 %t0, 1440
  %t2 = getelementptr inbounds i8, ptr @"?pools@@3PAY1CN@1UPoolA@@A", i64 %t1
  %t3 = sext i32 44 to i64
  %t4 = mul i64 %t3, 32
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  %t6 = sext i32 1 to i64
  %t7 = mul i64 %t6, 16
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 1000
  %t11 = sext i32 0 to i64
  %t12 = mul i64 %t11, 1440
  %t13 = getelementptr inbounds i8, ptr @"?pools@@3PAY1CN@1UPoolA@@A", i64 %t12
  %t14 = sext i32 1 to i64
  %t15 = mul i64 %t14, 32
  %t16 = getelementptr inbounds i8, ptr %t13, i64 %t15
  %t17 = sext i32 0 to i64
  %t18 = mul i64 %t17, 16
  %t19 = getelementptr inbounds i8, ptr %t16, i64 %t18
  %t20 = load i32, ptr %t19, align 4
  %t21 = add nsw i32 %t10, %t20
  %t22 = sext i32 299 to i64
  %t23 = mul i64 %t22, 16
  %t24 = getelementptr inbounds i8, ptr @"?wide@@3PAUPoolB@@A", i64 %t23
  %t25 = load i32, ptr %t24, align 4
  %t26 = mul nsw i32 %t25, 7
  %t27 = add nsw i32 %t21, %t26
  %t28 = sext i32 1 to i64
  %t29 = mul i64 %t28, 72
  %t30 = getelementptr inbounds i8, ptr @"?grid@@3PAY02UPlain@@A", i64 %t29
  %t31 = sext i32 2 to i64
  %t32 = mul i64 %t31, 24
  %t33 = getelementptr inbounds i8, ptr %t30, i64 %t32
  %t34 = load i32, ptr %t33, align 4
  %t35 = mul nsw i32 %t34, 3
  %t36 = add nsw i32 %t27, %t35
  %t37 = load i32, ptr @"?made_a@@3HA", align 4
  %t38 = add nsw i32 %t36, %t37
  %t39 = load i32, ptr @"?made_c@@3HA", align 4
  %t40 = mul nsw i32 %t39, 100000
  %t41 = add nsw i32 %t38, %t40
  ret i32 %t41
}

define internal void @"static.end.0"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %t0 = getelementptr inbounds i8, ptr @"?pools@@3PAY1CN@1UPoolA@@A", i64 2880
  store i64 45, ptr %m0, align 8
  br label %L1
L1:
  %t1 = load i64, ptr %m0, align 8
  %t2 = icmp ne i64 %t1, 0
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = sub i64 %t1, 1
  store i64 %t3, ptr %m0, align 8
  %t4 = mul i64 %t3, 32
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  %t6 = getelementptr inbounds i8, ptr %t5, i64 16
  call void @"??1PoolA@@QEAA@XZ"(ptr %t6)
  call void @"??1PoolA@@QEAA@XZ"(ptr %t5)
  br label %L1
L3:
  %t7 = getelementptr inbounds i8, ptr @"?pools@@3PAY1CN@1UPoolA@@A", i64 1440
  store i64 45, ptr %m1, align 8
  br label %L4
L4:
  %t8 = load i64, ptr %m1, align 8
  %t9 = icmp ne i64 %t8, 0
  br i1 %t9, label %L5, label %L6
L5:
  %t10 = sub i64 %t8, 1
  store i64 %t10, ptr %m1, align 8
  %t11 = mul i64 %t10, 32
  %t12 = getelementptr inbounds i8, ptr %t7, i64 %t11
  %t13 = getelementptr inbounds i8, ptr %t12, i64 16
  call void @"??1PoolA@@QEAA@XZ"(ptr %t13)
  call void @"??1PoolA@@QEAA@XZ"(ptr %t12)
  br label %L4
L6:
  store i64 45, ptr %m2, align 8
  br label %L7
L7:
  %t14 = load i64, ptr %m2, align 8
  %t15 = icmp ne i64 %t14, 0
  br i1 %t15, label %L8, label %L9
L8:
  %t16 = sub i64 %t14, 1
  store i64 %t16, ptr %m2, align 8
  %t17 = mul i64 %t16, 32
  %t18 = getelementptr inbounds i8, ptr @"?pools@@3PAY1CN@1UPoolA@@A", i64 %t17
  %t19 = getelementptr inbounds i8, ptr %t18, i64 16
  call void @"??1PoolA@@QEAA@XZ"(ptr %t19)
  call void @"??1PoolA@@QEAA@XZ"(ptr %t18)
  br label %L7
L9:
  ret void
}

define internal void @"static.end.1"() {
L0:
  %m0 = alloca [8 x i8], align 8
  store i64 300, ptr %m0, align 8
  br label %L1
L1:
  %t0 = load i64, ptr %m0, align 8
  %t1 = icmp ne i64 %t0, 0
  br i1 %t1, label %L2, label %L3
L2:
  %t2 = sub i64 %t0, 1
  store i64 %t2, ptr %m0, align 8
  %t3 = mul i64 %t2, 16
  %t4 = getelementptr inbounds i8, ptr @"?wide@@3PAUPoolB@@A", i64 %t3
  call void @"??1PoolB@@QEAA@XZ"(ptr %t4)
  br label %L1
L3:
  ret void
}

define internal void @"static.end.2"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?grid@@3PAY02UPlain@@A", i64 72
  %t1 = getelementptr inbounds i8, ptr %t0, i64 48
  call void @"??1PoolC@@QEAA@XZ"(ptr %t1)
  %t2 = getelementptr inbounds i8, ptr %t0, i64 24
  call void @"??1PoolC@@QEAA@XZ"(ptr %t2)
  call void @"??1PoolC@@QEAA@XZ"(ptr %t0)
  %t3 = getelementptr inbounds i8, ptr @"?grid@@3PAY02UPlain@@A", i64 48
  call void @"??1PoolC@@QEAA@XZ"(ptr %t3)
  %t4 = getelementptr inbounds i8, ptr @"?grid@@3PAY02UPlain@@A", i64 24
  call void @"??1PoolC@@QEAA@XZ"(ptr %t4)
  call void @"??1PoolC@@QEAA@XZ"(ptr @"?grid@@3PAY02UPlain@@A")
  ret void
}

define linkonce_odr dso_local ptr @"??0PoolA@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr @"?made_a@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?made_a@@3HA", align 4
  %t4 = load i32, ptr @"?made_a@@3HA", align 4
  store i32 %t4, ptr %t1, align 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 8
  store ptr null, ptr %t5, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0PoolA@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0PoolB@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr @"?made_b@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?made_b@@3HA", align 4
  %t4 = load i32, ptr @"?made_b@@3HA", align 4
  store i32 %t4, ptr %t1, align 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 8
  store ptr null, ptr %t5, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0PoolB@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0PoolC@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr @"?made_c@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?made_c@@3HA", align 4
  %t4 = load i32, ptr @"?made_c@@3HA", align 4
  store i32 %t4, ptr %t1, align 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 8
  store ptr null, ptr %t5, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0PoolC@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1PoolA@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store ptr null, ptr %t1, align 8
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1PoolA@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1PoolB@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store ptr null, ptr %t1, align 8
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1PoolB@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1PoolC@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store ptr null, ptr %t1, align 8
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1PoolC@@QEAA@XZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare dso_local i32 @atexit(ptr)

