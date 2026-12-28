target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr @"?l@@3UL@@A")
  %t1 = load i32, ptr %t0, align 4
  %t2 = sext i32 1 to i64
  %t3 = mul i64 %t2, 24
  %t4 = getelementptr inbounds i8, ptr @"?ls@@3PAUL@@A", i64 %t3
  %t5 = call i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %t4)
  %t6 = trunc i64 %t5 to i32
  %t7 = add nsw i32 %t1, %t6
  store i32 %t7, ptr @"?early@@3HA", align 4
  ret void
}

@"?early@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?l@@3UL@@A" = dso_local global <{ ptr, ptr, [8 x i8] }> <{ ptr @"?$RT1@l@@3UL@@A", ptr getelementptr (i8, ptr @"?$RT1@l@@3UL@@A", i64 12), [8 x i8] c"\01\00\00\00\00\00\00\00" }>, align 8

@"?ls@@3PAUL@@A" = dso_local global <{ ptr, ptr, [8 x i8], ptr, ptr, [8 x i8] }> <{ ptr @"?$RT1@ls@@3PAUL@@A", ptr getelementptr (i8, ptr @"?$RT1@ls@@3PAUL@@A", i64 4), [8 x i8] c"\02\00\00\00\00\00\00\00", ptr @"?$RT2@ls@@3PAUL@@A", ptr getelementptr (i8, ptr @"?$RT2@ls@@3PAUL@@A", i64 8), [8 x i8] c"\04\00\00\00\00\00\00\00" }>, align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %v35 = alloca i32, align 4
  %v36 = alloca i32, align 4
  %v37 = alloca i32, align 4
  %t0 = load i32, ptr @"?early@@3HA", align 4
  store i32 %t0, ptr %v35, align 4
  %t1 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr @"?l@@3UL@@A")
  store ptr %t1, ptr %m0, align 8
  %t2 = call ptr @"?end@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr @"?l@@3UL@@A")
  store ptr %t2, ptr %m1, align 8
  br label %L1
L1:
  %t3 = load ptr, ptr %m0, align 8
  %t4 = load ptr, ptr %m1, align 8
  %t5 = icmp ne ptr %t3, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load ptr, ptr %m0, align 8
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %v36, align 4
  %t8 = load i32, ptr %v35, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = load i32, ptr %v36, align 4
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v35, align 4
  br label %L3
L3:
  %t12 = load ptr, ptr %m0, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 4
  store ptr %t13, ptr %m0, align 8
  br label %L1
L4:
  %t14 = sext i32 1 to i64
  %t15 = mul i64 %t14, 24
  %t16 = getelementptr inbounds i8, ptr @"?ls@@3PAUL@@A", i64 %t15
  %t17 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t16)
  store ptr %t17, ptr %m2, align 8
  %t18 = call ptr @"?end@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t16)
  store ptr %t18, ptr %m3, align 8
  br label %L5
L5:
  %t19 = load ptr, ptr %m2, align 8
  %t20 = load ptr, ptr %m3, align 8
  %t21 = icmp ne ptr %t19, %t20
  br i1 %t21, label %L6, label %L8
L6:
  %t22 = load ptr, ptr %m2, align 8
  %t23 = load i32, ptr %t22, align 4
  store i32 %t23, ptr %v37, align 4
  %t24 = load i32, ptr %v35, align 4
  %t25 = mul nsw i32 %t24, 10
  %t26 = load i32, ptr %v37, align 4
  %t27 = add nsw i32 %t25, %t26
  store i32 %t27, ptr %v35, align 4
  br label %L7
L7:
  %t28 = load ptr, ptr %m2, align 8
  %t29 = getelementptr inbounds i8, ptr %t28, i64 4
  store ptr %t29, ptr %m2, align 8
  br label %L5
L8:
  %t30 = load i32, ptr %v35, align 4
  ret i32 %t30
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

define linkonce_odr dso_local i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = ptrtoint ptr %t2 to i64
  %t6 = ptrtoint ptr %t4 to i64
  %t7 = sub i64 %t5, %t6
  %t8 = sdiv exact i64 %t7, 4
  ret i64 %t8
}

$"?size@?$initializer_list@H@std@@QEBA_KXZ" = comdat any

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

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@"?$RT1@l@@3UL@@A" = internal global [12 x i8] c"\04\00\00\00\05\00\00\00\06\00\00\00", align 4

@"?$RT1@ls@@3PAUL@@A" = internal global [4 x i8] c"\01\00\00\00", align 4

@"?$RT2@ls@@3PAUL@@A" = internal global [8 x i8] c"\03\00\00\00\07\00\00\00", align 4

