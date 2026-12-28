target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?four@@3HA" = dso_local global i32 4, align 4

define internal void @"global.init.0"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %t0 = load i32, ptr @"?four@@3HA", align 4
  store i32 %t0, ptr %m1, align 4
  store ptr %m1, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 4
  store ptr %t2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t3 = call ptr @"??0Numbers@@QEAA@V?$initializer_list@H@std@@@Z"(ptr @"?a@@3UNumbers@@A", ptr %m2)
  ret void
}

@"?a@@3UNumbers@@A" = dso_local global [8 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %t0 = load i32, ptr @"?four@@3HA", align 4
  store i32 %t0, ptr %m1, align 4
  store ptr %m1, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 4
  store ptr %t2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t3 = call ptr @"??0Numbers@@QEAA@V?$initializer_list@H@std@@@Z"(ptr @"?b@@3UNumbers@@A", ptr %m2)
  ret void
}

@"?b@@3UNumbers@@A" = dso_local global [8 x i8] zeroinitializer, align 4

define internal void @"global.init.2"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %t0 = load i32, ptr @"?four@@3HA", align 4
  store i32 %t0, ptr %m1, align 4
  %t1 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 5, ptr %t1, align 4
  store ptr %m1, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  %t3 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %t3, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t4 = call ptr @"??0Numbers@@QEAA@V?$initializer_list@H@std@@@Z"(ptr @"?c@@3UNumbers@@A", ptr %m2)
  ret void
}

@"?c@@3UNumbers@@A" = dso_local global [8 x i8] zeroinitializer, align 4

define internal void @"global.init.3"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [12 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %t0 = load i32, ptr @"?four@@3HA", align 4
  store i32 %t0, ptr %m1, align 4
  %t1 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 5, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %m1, i64 8
  store i32 0, ptr %t2, align 4
  store ptr %m1, ptr %m0, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = getelementptr inbounds i8, ptr %m1, i64 12
  store ptr %t4, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t5 = call ptr @"??0Numbers@@QEAA@V?$initializer_list@H@std@@@Z"(ptr @"?e@@3UNumbers@@A", ptr %m2)
  ret void
}

@"?e@@3UNumbers@@A" = dso_local global [8 x i8] zeroinitializer, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [8 x i8], align 4
  %m8 = alloca [16 x i8], align 8
  %m9 = alloca [16 x i8], align 8
  %m10 = alloca [12 x i8], align 4
  %m11 = alloca [16 x i8], align 8
  %m12 = alloca [16 x i8], align 8
  %m13 = alloca [8 x i8], align 4
  %m14 = alloca [16 x i8], align 8
  %v40 = alloca [8 x i8], align 4
  %v41 = alloca [8 x i8], align 4
  %v42 = alloca [8 x i8], align 4
  %v43 = alloca [8 x i8], align 4
  %v44 = alloca ptr, align 8
  %v45 = alloca i8, align 1
  %t0 = load i32, ptr @"?four@@3HA", align 4
  store i32 %t0, ptr %m1, align 4
  store ptr %m1, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 4
  store ptr %t2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t3 = call ptr @"??0Numbers@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %v40, ptr %m2)
  %t4 = load i32, ptr @"?four@@3HA", align 4
  store i32 %t4, ptr %m4, align 4
  store ptr %m4, ptr %m3, align 8
  %t5 = getelementptr inbounds i8, ptr %m3, i64 8
  %t6 = getelementptr inbounds i8, ptr %m4, i64 4
  store ptr %t6, ptr %t5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m5, ptr align 8 %m3, i64 16, i1 false)
  %t7 = call ptr @"??0Numbers@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %v41, ptr %m5)
  %t8 = load i32, ptr @"?four@@3HA", align 4
  store i32 %t8, ptr %m7, align 4
  %t9 = getelementptr inbounds i8, ptr %m7, i64 4
  store i32 5, ptr %t9, align 4
  store ptr %m7, ptr %m6, align 8
  %t10 = getelementptr inbounds i8, ptr %m6, i64 8
  %t11 = getelementptr inbounds i8, ptr %m7, i64 8
  store ptr %t11, ptr %t10, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m8, ptr align 8 %m6, i64 16, i1 false)
  %t12 = call ptr @"??0Numbers@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %v42, ptr %m8)
  %t13 = load i32, ptr @"?four@@3HA", align 4
  store i32 %t13, ptr %m10, align 4
  %t14 = getelementptr inbounds i8, ptr %m10, i64 4
  store i32 5, ptr %t14, align 4
  %t15 = getelementptr inbounds i8, ptr %m10, i64 8
  store i32 0, ptr %t15, align 4
  store ptr %m10, ptr %m9, align 8
  %t16 = getelementptr inbounds i8, ptr %m9, i64 8
  %t17 = getelementptr inbounds i8, ptr %m10, i64 12
  store ptr %t17, ptr %t16, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m11, ptr align 8 %m9, i64 16, i1 false)
  %t18 = call ptr @"??0Numbers@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %v43, ptr %m11)
  %t19 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 8)
  %t20 = load i32, ptr @"?four@@3HA", align 4
  store i32 %t20, ptr %m13, align 4
  %t21 = getelementptr inbounds i8, ptr %m13, i64 4
  store i32 6, ptr %t21, align 4
  store ptr %m13, ptr %m12, align 8
  %t22 = getelementptr inbounds i8, ptr %m12, i64 8
  %t23 = getelementptr inbounds i8, ptr %m13, i64 8
  store ptr %t23, ptr %t22, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m14, ptr align 8 %m12, i64 16, i1 false)
  %t24 = call ptr @"??0Numbers@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %t19, ptr %m14)
  store ptr %t19, ptr %v44, align 8
  %t25 = load ptr, ptr %v44, align 8
  %t26 = call zeroext i1 @"?is@@YA_NAEBUNumbers@@HH@Z"(ptr %t25, i32 46, i32 2)
  %t27 = zext i1 %t26 to i8
  store i8 %t27, ptr %v45, align 1
  %t28 = load ptr, ptr %v44, align 8
  %t29 = icmp ne ptr %t28, null
  br i1 %t29, label %L1, label %L2
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %t28, i64 8)
  br label %L2
L2:
  %t30 = load i8, ptr %v45, align 1
  %t31 = trunc i8 %t30 to i1
  %t32 = xor i1 %t31, true
  br i1 %t32, label %L3, label %L4
L3:
  ret i32 1
L4:
  %t33 = call zeroext i1 @"?is@@YA_NAEBUNumbers@@HH@Z"(ptr @"?a@@3UNumbers@@A", i32 4, i32 1)
  %t34 = xor i1 %t33, true
  br i1 %t34, label %L6, label %L5
L5:
  %t35 = call zeroext i1 @"?is@@YA_NAEBUNumbers@@HH@Z"(ptr @"?b@@3UNumbers@@A", i32 4, i32 1)
  %t36 = xor i1 %t35, true
  br label %L6
L6:
  %t37 = phi i1 [ true, %L4 ], [ %t36, %L5 ]
  br i1 %t37, label %L8, label %L7
L7:
  %t38 = call zeroext i1 @"?is@@YA_NAEBUNumbers@@HH@Z"(ptr @"?c@@3UNumbers@@A", i32 45, i32 2)
  %t39 = xor i1 %t38, true
  br label %L8
L8:
  %t40 = phi i1 [ true, %L6 ], [ %t39, %L7 ]
  br i1 %t40, label %L10, label %L9
L9:
  %t41 = call zeroext i1 @"?is@@YA_NAEBUNumbers@@HH@Z"(ptr @"?e@@3UNumbers@@A", i32 450, i32 3)
  %t42 = xor i1 %t41, true
  br label %L10
L10:
  %t43 = phi i1 [ true, %L8 ], [ %t42, %L9 ]
  br i1 %t43, label %L11, label %L12
L11:
  ret i32 2
L12:
  %t44 = call zeroext i1 @"?is@@YA_NAEBUNumbers@@HH@Z"(ptr %v40, i32 4, i32 1)
  %t45 = xor i1 %t44, true
  br i1 %t45, label %L14, label %L13
L13:
  %t46 = call zeroext i1 @"?is@@YA_NAEBUNumbers@@HH@Z"(ptr %v41, i32 4, i32 1)
  %t47 = xor i1 %t46, true
  br label %L14
L14:
  %t48 = phi i1 [ true, %L12 ], [ %t47, %L13 ]
  br i1 %t48, label %L16, label %L15
L15:
  %t49 = call zeroext i1 @"?is@@YA_NAEBUNumbers@@HH@Z"(ptr %v42, i32 45, i32 2)
  %t50 = xor i1 %t49, true
  br label %L16
L16:
  %t51 = phi i1 [ true, %L14 ], [ %t50, %L15 ]
  br i1 %t51, label %L18, label %L17
L17:
  %t52 = call zeroext i1 @"?is@@YA_NAEBUNumbers@@HH@Z"(ptr %v43, i32 450, i32 3)
  %t53 = xor i1 %t52, true
  br label %L18
L18:
  %t54 = phi i1 [ true, %L16 ], [ %t53, %L17 ]
  br i1 %t54, label %L19, label %L20
L19:
  ret i32 3
L20:
  ret i32 0
}

define linkonce_odr dso_local ptr @"??0Numbers@@QEAA@V?$initializer_list@H@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %v27, align 8
  %t4 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t3)
  store ptr %t4, ptr %v29, align 8
  br label %L1
L1:
  %t5 = load ptr, ptr %v29, align 8
  %t6 = load ptr, ptr %v27, align 8
  %t7 = call ptr @"?end@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t6)
  %t8 = icmp ne ptr %t5, %t7
  br i1 %t8, label %L2, label %L4
L2:
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = mul nsw i32 %t10, 10
  %t12 = load ptr, ptr %v29, align 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t11, %t13
  %t15 = load ptr, ptr %this.addr, align 8
  store i32 %t14, ptr %t15, align 4
  br label %L3
L3:
  %t16 = load ptr, ptr %v29, align 8
  %t17 = mul i64 1, 4
  %t18 = getelementptr inbounds i8, ptr %t16, i64 %t17
  store ptr %t18, ptr %v29, align 8
  br label %L1
L4:
  %t19 = load ptr, ptr %v27, align 8
  %t20 = call i64 @"?size@?$initializer_list@H@std@@QEBA_KXZ"(ptr %t19)
  %t21 = trunc i64 %t20 to i32
  %t22 = load ptr, ptr %this.addr, align 8
  %t23 = getelementptr inbounds i8, ptr %t22, i64 4
  store i32 %t21, ptr %t23, align 4
  %t24 = load ptr, ptr %this.addr, align 8
  ret ptr %t24
}

$"??0Numbers@@QEAA@V?$initializer_list@H@std@@@Z" = comdat any

define internal zeroext i1 @"?is@@YA_NAEBUNumbers@@HH@Z"(ptr %a0, i32 %a1, i32 %a2) {
L0:
  %v35 = alloca ptr, align 8
  %v36 = alloca i32, align 4
  %v37 = alloca i32, align 4
  store ptr %a0, ptr %v35, align 8
  store i32 %a1, ptr %v36, align 4
  store i32 %a2, ptr %v37, align 4
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v36, align 4
  %t3 = icmp eq i32 %t1, %t2
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load ptr, ptr %v35, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = load i32, ptr %v37, align 4
  %t8 = icmp eq i32 %t6, %t7
  br label %L2
L2:
  %t9 = phi i1 [ false, %L0 ], [ %t8, %L1 ]
  ret i1 %t9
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

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  call void @"global.init.3"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

