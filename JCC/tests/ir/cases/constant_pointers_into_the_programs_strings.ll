target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?gv@@3UView@@B" = internal constant <{ ptr, [8 x i8] }> <{ ptr @.str.0, [8 x i8] c"\08\00\00\00\00\00\00\00" }>, align 8

@"?gw@@3UView@@B" = internal constant <{ ptr, [8 x i8] }> <{ ptr getelementptr inbounds (i8, ptr @.str.0, i64 6), [8 x i8] c"\01\00\00\00\00\00\00\00" }>, align 8

define dso_local i32 @"?t2@@YAHXZ"() {
L0:
  %v32 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr @.str.1, ptr %v32, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v33, ptr align 8 @.const.0, i64 8, i1 false)
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load ptr, ptr %v32, align 8
  %t2 = ptrtoint ptr %t0 to i64
  %t3 = ptrtoint ptr %t1 to i64
  %t4 = sub i64 %t2, %t3
  %t5 = trunc i64 %t4 to i32
  ret i32 %t5
}

define dso_local i32 @"?t3@@YAHXZ"() {
L0:
  %v35 = alloca ptr, align 8
  %v36 = alloca [16 x i8], align 8
  store ptr @.str.1, ptr %v35, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v36, ptr align 8 @.const.1, i64 16, i1 false)
  %t0 = load ptr, ptr %v36, align 8
  %t1 = load ptr, ptr %v35, align 8
  %t2 = ptrtoint ptr %t0 to i64
  %t3 = ptrtoint ptr %t1 to i64
  %t4 = sub i64 %t2, %t3
  %t5 = trunc i64 %t4 to i32
  %t6 = mul nsw i32 %t5, 10
  %t7 = call ptr @"?end@View@@QEBAPEBDXZ"(ptr %v36)
  %t8 = load ptr, ptr %v35, align 8
  %t9 = call ptr @"?find@@YAPEBDPEBDD@Z"(ptr %t8, i8 61)
  %t10 = ptrtoint ptr %t7 to i64
  %t11 = ptrtoint ptr %t9 to i64
  %t12 = sub i64 %t10, %t11
  %t13 = trunc i64 %t12 to i32
  %t14 = add nsw i32 %t6, %t13
  ret i32 %t14
}

define dso_local i32 @"?t4@@YAHXZ"() {
L0:
  %v38 = alloca ptr, align 8
  %v39 = alloca [16 x i8], align 8
  %v40 = alloca [16 x i8], align 8
  store ptr @.str.1, ptr %v38, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v39, ptr align 8 @.const.2, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v40, ptr align 8 @.const.3, i64 16, i1 false)
  %t0 = load ptr, ptr %v39, align 8
  %t1 = load ptr, ptr %v40, align 8
  %t2 = ptrtoint ptr %t0 to i64
  %t3 = ptrtoint ptr %t1 to i64
  %t4 = sub i64 %t2, %t3
  %t5 = trunc i64 %t4 to i32
  ret i32 %t5
}

define dso_local i32 @"?t5@@YAHXZ"() {
L0:
  %v46 = alloca ptr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v46, ptr align 8 @.const.4, i64 8, i1 false)
  %t0 = load ptr, ptr %v46, align 8
  %t1 = ptrtoint ptr %t0 to i64
  %t2 = ptrtoint ptr @.str.0 to i64
  %t3 = sub i64 %t1, %t2
  %t4 = trunc i64 %t3 to i32
  %t5 = mul nsw i32 %t4, 100
  %t6 = load ptr, ptr @"?ge@@3QEBDEB", align 8
  %t7 = ptrtoint ptr %t6 to i64
  %t8 = ptrtoint ptr @.str.0 to i64
  %t9 = sub i64 %t7, %t8
  %t10 = trunc i64 %t9 to i32
  %t11 = mul nsw i32 %t10, 10
  %t12 = add nsw i32 %t5, %t11
  %t13 = load ptr, ptr @"?gv@@3UView@@B", align 8
  %t14 = ptrtoint ptr %t13 to i64
  %t15 = ptrtoint ptr @.str.0 to i64
  %t16 = sub i64 %t14, %t15
  %t17 = trunc i64 %t16 to i32
  %t18 = add nsw i32 %t12, %t17
  ret i32 %t18
}

define dso_local i32 @"?t6@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?gw@@3UView@@B", align 8
  %t1 = load ptr, ptr @"?gv@@3UView@@B", align 8
  %t2 = ptrtoint ptr %t0 to i64
  %t3 = ptrtoint ptr %t1 to i64
  %t4 = sub i64 %t2, %t3
  %t5 = trunc i64 %t4 to i32
  ret i32 %t5
}

define dso_local i32 @"?t7@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"static.50.1", align 8
  %t1 = load ptr, ptr @"static.49.0", align 8
  %t2 = ptrtoint ptr %t0 to i64
  %t3 = ptrtoint ptr %t1 to i64
  %t4 = sub i64 %t2, %t3
  %t5 = trunc i64 %t4 to i32
  %t6 = mul nsw i32 %t5, 10
  %t7 = load ptr, ptr @"static.51.2", align 8
  %t8 = load ptr, ptr @"static.49.0", align 8
  %t9 = ptrtoint ptr %t7 to i64
  %t10 = ptrtoint ptr %t8 to i64
  %t11 = sub i64 %t9, %t10
  %t12 = trunc i64 %t11 to i32
  %t13 = add nsw i32 %t6, %t12
  ret i32 %t13
}

define dso_local i32 @"?t8@@YAHXZ"() {
L0:
  %v53 = alloca ptr, align 8
  %v54 = alloca [2 x ptr], align 8
  store ptr @.str.0, ptr %v53, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v54, ptr align 8 @.const.9, i64 16, i1 false)
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 8
  %t2 = getelementptr inbounds i8, ptr %v54, i64 %t1
  %t3 = load ptr, ptr %t2, align 8
  %t4 = sext i32 0 to i64
  %t5 = mul i64 %t4, 8
  %t6 = getelementptr inbounds i8, ptr %v54, i64 %t5
  %t7 = load ptr, ptr %t6, align 8
  %t8 = ptrtoint ptr %t3 to i64
  %t9 = ptrtoint ptr %t7 to i64
  %t10 = sub i64 %t8, %t9
  %t11 = trunc i64 %t10 to i32
  %t12 = mul nsw i32 %t11, 100
  %t13 = sext i32 0 to i64
  %t14 = mul i64 %t13, 8
  %t15 = getelementptr inbounds i8, ptr %v54, i64 %t14
  %t16 = load ptr, ptr %t15, align 8
  %t17 = load ptr, ptr %v53, align 8
  %t18 = ptrtoint ptr %t16 to i64
  %t19 = ptrtoint ptr %t17 to i64
  %t20 = sub i64 %t18, %t19
  %t21 = trunc i64 %t20 to i32
  %t22 = add nsw i32 %t12, %t21
  ret i32 %t22
}

define dso_local i32 @"?t9@@YAHXZ"() {
L0:
  %v61 = alloca ptr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v61, ptr align 8 @.const.10, i64 8, i1 false)
  %t0 = load ptr, ptr %v61, align 8
  %t1 = ptrtoint ptr %t0 to i64
  %t2 = ptrtoint ptr @.str.3 to i64
  %t3 = sub i64 %t1, %t2
  %t4 = trunc i64 %t3 to i32
  %t5 = mul nsw i32 %t4, 100
  %t6 = load ptr, ptr @"?m@M@@2QEBDEB", align 8
  %t7 = ptrtoint ptr %t6 to i64
  %t8 = ptrtoint ptr @.str.3 to i64
  %t9 = sub i64 %t7, %t8
  %t10 = trunc i64 %t9 to i32
  %t11 = mul nsw i32 %t10, 10
  %t12 = add nsw i32 %t5, %t11
  %t13 = load ptr, ptr @"?v@M@@2UView@@B", align 8
  %t14 = ptrtoint ptr %t13 to i64
  %t15 = ptrtoint ptr @.str.3 to i64
  %t16 = sub i64 %t14, %t15
  %t17 = trunc i64 %t16 to i32
  %t18 = add nsw i32 %t12, %t17
  ret i32 %t18
}

define internal ptr @"lambda.0"(ptr %closure, ptr %a0) {
L0:
  %v65 = alloca ptr, align 8
  store ptr %a0, ptr %v65, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %v65, align 8
  %t1 = load i16, ptr %t0, align 2
  %t2 = zext i16 %t1 to i32
  %t3 = zext i16 61 to i32
  %t4 = icmp ne i32 %t2, %t3
  br i1 %t4, label %L2, label %L3
L2:
  %t5 = load ptr, ptr %v65, align 8
  %t6 = mul i64 1, 2
  %t7 = getelementptr inbounds i8, ptr %t5, i64 %t6
  store ptr %t7, ptr %v65, align 8
  br label %L1
L3:
  %t8 = load ptr, ptr %v65, align 8
  ret ptr %t8
}

define dso_local i32 @"?t10@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v63 = alloca ptr, align 8
  %v64 = alloca ptr, align 8
  store ptr @.str.4, ptr %v63, align 8
  %t0 = load ptr, ptr %v63, align 8
  %t1 = call ptr @"lambda.0"(ptr %m0, ptr %t0)
  store ptr %t1, ptr %v64, align 8
  %t2 = load ptr, ptr %v64, align 8
  %t3 = load ptr, ptr %v63, align 8
  %t4 = ptrtoint ptr %t2 to i64
  %t5 = ptrtoint ptr %t3 to i64
  %t6 = sub i64 %t4, %t5
  %t7 = sdiv exact i64 %t6, 2
  %t8 = trunc i64 %t7 to i32
  ret i32 %t8
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$t1@H@@YAHXZ"()
  %t1 = icmp eq i32 %t0, 6
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = call i32 @"?t2@@YAHXZ"()
  %t3 = icmp eq i32 %t2, 5
  br label %L2
L2:
  %t4 = phi i1 [ false, %L0 ], [ %t3, %L1 ]
  br i1 %t4, label %L3, label %L4
L3:
  %t5 = call i32 @"?t3@@YAHXZ"()
  %t6 = icmp eq i32 %t5, 2
  br label %L4
L4:
  %t7 = phi i1 [ false, %L2 ], [ %t6, %L3 ]
  br i1 %t7, label %L5, label %L6
L5:
  %t8 = call i32 @"?t4@@YAHXZ"()
  %t9 = icmp eq i32 %t8, 5
  br label %L6
L6:
  %t10 = phi i1 [ false, %L4 ], [ %t9, %L5 ]
  br i1 %t10, label %L7, label %L8
L7:
  %t11 = call i32 @"?t5@@YAHXZ"()
  %t12 = icmp eq i32 %t11, 660
  br label %L8
L8:
  %t13 = phi i1 [ false, %L6 ], [ %t12, %L7 ]
  br i1 %t13, label %L9, label %L10
L9:
  %t14 = call i32 @"?t6@@YAHXZ"()
  %t15 = icmp eq i32 %t14, 6
  br label %L10
L10:
  %t16 = phi i1 [ false, %L8 ], [ %t15, %L9 ]
  br i1 %t16, label %L11, label %L12
L11:
  %t17 = call i32 @"?t7@@YAHXZ"()
  %t18 = icmp eq i32 %t17, 60
  br label %L12
L12:
  %t19 = phi i1 [ false, %L10 ], [ %t18, %L11 ]
  br i1 %t19, label %L13, label %L14
L13:
  %t20 = call i32 @"?t8@@YAHXZ"()
  %t21 = icmp eq i32 %t20, 102
  br label %L14
L14:
  %t22 = phi i1 [ false, %L12 ], [ %t21, %L13 ]
  br i1 %t22, label %L15, label %L16
L15:
  %t23 = call i32 @"?t9@@YAHXZ"()
  %t24 = icmp eq i32 %t23, 760
  br label %L16
L16:
  %t25 = phi i1 [ false, %L14 ], [ %t24, %L15 ]
  br i1 %t25, label %L17, label %L18
L17:
  %t26 = call i32 @"?t10@@YAHXZ"()
  %t27 = icmp eq i32 %t26, 4
  br label %L18
L18:
  %t28 = phi i1 [ false, %L16 ], [ %t27, %L17 ]
  br i1 %t28, label %L19, label %L20
L19:
  br label %L21
L20:
  br label %L21
L21:
  %t29 = phi i32 [ 7, %L19 ], [ 0, %L20 ]
  ret i32 %t29
}

define linkonce_odr dso_local ptr @"?end@View@@QEBAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  ret ptr %t6
}

$"?end@View@@QEBAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?find@@YAPEBDPEBDD@Z"(ptr %a0, i8 %a1) comdat {
L0:
  %v19 = alloca ptr, align 8
  %v20 = alloca i8, align 1
  store ptr %a0, ptr %v19, align 8
  store i8 %a1, ptr %v20, align 1
  br label %L1
L1:
  %t0 = load ptr, ptr %v19, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = load i8, ptr %v20, align 1
  %t3 = sext i8 %t1 to i32
  %t4 = sext i8 %t2 to i32
  %t5 = icmp ne i32 %t3, %t4
  br i1 %t5, label %L2, label %L3
L2:
  %t6 = load ptr, ptr %v19, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 1
  store ptr %t7, ptr %v19, align 8
  br label %L1
L3:
  %t8 = load ptr, ptr %v19, align 8
  ret ptr %t8
}

$"?find@@YAPEBDPEBDD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$t1@H@@YAHXZ"() comdat {
L0:
  %v28 = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v28, ptr align 8 @.const.13, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v29, ptr align 8 @.const.14, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v30, ptr align 8 @.const.15, i64 8, i1 false)
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load ptr, ptr %v29, align 8
  %t2 = ptrtoint ptr %t0 to i64
  %t3 = ptrtoint ptr %t1 to i64
  %t4 = sub i64 %t2, %t3
  %t5 = trunc i64 %t4 to i32
  ret i32 %t5
}

$"??$t1@H@@YAHXZ" = comdat any

@.str.0 = private unnamed_addr constant [9 x i8] c"global=1\00", align 1

@.str.1 = private unnamed_addr constant [8 x i8] c"hello=x\00", align 1

@.str.2 = private unnamed_addr constant [9 x i8] c"static=1\00", align 1

@.str.3 = private unnamed_addr constant [9 x i8] c"member=2\00", align 1

@.str.4 = private unnamed_addr constant [7 x i16] [i16 119, i16 105, i16 100, i16 101, i16 61, i16 49, i16 0], align 2

@.str.5 = private unnamed_addr constant [31 x i8] c"int __cdecl t1(void) [T = int]\00", align 1

@.const.0 = private unnamed_addr constant <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @.str.1, i64 5) }>, align 8

@.const.1 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @.str.1, [8 x i8] c"\07\00\00\00\00\00\00\00" }>, align 8

@.const.2 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr getelementptr inbounds (i8, ptr @.str.1, i64 5), [8 x i8] c"\02\00\00\00\00\00\00\00" }>, align 8

@.const.3 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @.str.1, [8 x i8] c"\03\00\00\00\00\00\00\00" }>, align 8

@.const.4 = private unnamed_addr constant <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @.str.0, i64 6) }>, align 8

@"?ge@@3QEBDEB" = internal constant <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @.str.0, i64 6) }>, align 8

@"static.49.0" = internal constant <{ ptr }> <{ ptr @.str.2 }>, align 8

@"static.50.1" = internal constant <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @.str.2, i64 6) }>, align 8

@"static.51.2" = internal constant <{ ptr, [8 x i8] }> <{ ptr @.str.2, [8 x i8] c"\01\00\00\00\00\00\00\00" }>, align 8

@.const.9 = private unnamed_addr constant <{ ptr, ptr }> <{ ptr getelementptr inbounds (i8, ptr @.str.0, i64 2), ptr getelementptr inbounds (i8, ptr @.str.0, i64 3) }>, align 8

@.const.10 = private unnamed_addr constant <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @.str.3, i64 7) }>, align 8

$"?m@M@@2QEBDEB" = comdat any

@"?m@M@@2QEBDEB" = linkonce_odr dso_local constant <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @.str.3, i64 6) }>, comdat, align 8

$"?v@M@@2UView@@B" = comdat any

@"?v@M@@2UView@@B" = linkonce_odr dso_local constant <{ ptr, [8 x i8] }> <{ ptr @.str.3, [8 x i8] c"\03\00\00\00\00\00\00\00" }>, comdat, align 8

@.const.13 = private unnamed_addr constant <{ ptr }> <{ ptr @.str.5 }>, align 8

@.const.14 = private unnamed_addr constant <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @.str.5, i64 24) }>, align 8

@.const.15 = private unnamed_addr constant <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @.str.5, i64 30) }>, align 8

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

