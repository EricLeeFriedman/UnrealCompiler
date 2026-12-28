target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v49 = alloca [2 x i8], align 1
  %v50 = alloca [10 x i8], align 1
  %t0 = call i16 @"??$name@UW@@@@YA?A_PXZ"()
  store i16 %t0, ptr %v49, align 1
  call void @"??$name@PEBH@@YA?A_PXZ"(ptr sret([10 x i8]) align 1 %v50)
  %t1 = call i32 @"?size@?$ar@D$01@@QEBAHXZ"(ptr %v49)
  %t2 = mul nsw i32 %t1, 1000
  %t3 = call i32 @"?size@?$ar@D$09@@QEBAHXZ"(ptr %v50)
  %t4 = mul nsw i32 %t3, 100
  %t5 = add nsw i32 %t2, %t4
  %t6 = sext i32 0 to i64
  %t7 = getelementptr inbounds i8, ptr %v49, i64 %t6
  %t8 = load i8, ptr %t7, align 1
  %t9 = sext i8 %t8 to i32
  %t10 = add nsw i32 %t5, %t9
  %t11 = sext i32 8 to i64
  %t12 = getelementptr inbounds i8, ptr %v50, i64 %t11
  %t13 = load i8, ptr %t12, align 1
  %t14 = sext i8 %t13 to i32
  %t15 = add nsw i32 %t10, %t14
  %t16 = call i32 @"??$sized@UW@@@@YAHXZ"()
  %t17 = add nsw i32 %t15, %t16
  ret i32 %t17
}

define linkonce_odr dso_local i16 @"??$name@UW@@@@YA?A_PXZ"() comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [2 x i8], align 1
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %v41 = alloca i32, align 4
  %v42 = alloca [2 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v38, ptr align 8 @.const.0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v39, ptr align 8 @.const.1, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v40, ptr align 8 @.const.2, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v42, i8 0, i64 2, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  store ptr %v42, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 0, ptr %t0, align 4
  %t1 = load ptr, ptr %v40, align 8
  %t2 = load ptr, ptr %v39, align 8
  %t3 = call i32 @"?run@Normalizer@@QEAAHPEBD0@Z"(ptr %m0, ptr %t2, ptr %t1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %v42, i64 2, i1 false)
  %t4 = load i16, ptr %m1, align 1
  ret i16 %t4
}

$"??$name@UW@@@@YA?A_PXZ" = comdat any

define linkonce_odr dso_local void @"??$name@PEBH@@YA?A_PXZ"(ptr sret([10 x i8]) align 1 %ret) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %v41 = alloca i32, align 4
  %v42 = getelementptr inbounds i8, ptr %ret, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v38, ptr align 8 @.const.3, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v39, ptr align 8 @.const.4, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v40, ptr align 8 @.const.5, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v42, i8 0, i64 10, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  store ptr %v42, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 0, ptr %t0, align 4
  %t1 = load ptr, ptr %v40, align 8
  %t2 = load ptr, ptr %v39, align 8
  %t3 = call i32 @"?run@Normalizer@@QEAAHPEBD0@Z"(ptr %m0, ptr %t2, ptr %t1)
  ret void
}

$"??$name@PEBH@@YA?A_PXZ" = comdat any

define linkonce_odr dso_local i32 @"?size@?$ar@D$01@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?size@?$ar@D$01@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?size@?$ar@D$09@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 10
}

$"?size@?$ar@D$09@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$sized@UW@@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 32 to i32
  ret i32 %t0
}

$"??$sized@UW@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?run@Normalizer@@QEAAHPEBD0@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  store ptr %a1, ptr %v33, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load ptr, ptr %v33, align 8
  %t2 = icmp ult ptr %t0, %t1
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load ptr, ptr %v33, align 8
  %t4 = load ptr, ptr %v32, align 8
  %t5 = call i32 @"?starts@@YAHPEBD00H@Z"(ptr %t4, ptr %t3, ptr @.str.2, i32 7)
  %t6 = icmp ne i32 %t5, 0
  br i1 %t6, label %L4, label %L5
L4:
  %t7 = load ptr, ptr %v32, align 8
  %t8 = sext i32 7 to i64
  %t9 = getelementptr inbounds i8, ptr %t7, i64 %t8
  store ptr %t9, ptr %v32, align 8
  br label %L5
L5:
  %t10 = load ptr, ptr %v32, align 8
  %t11 = load i8, ptr %t10, align 1
  %t12 = sext i8 %t11 to i32
  %t13 = sext i8 32 to i32
  %t14 = icmp ne i32 %t12, %t13
  br i1 %t14, label %L6, label %L7
L6:
  %t15 = load ptr, ptr %this.addr, align 8
  %t16 = load ptr, ptr %v32, align 8
  %t17 = load i8, ptr %t16, align 1
  call void @"?put@Normalizer@@QEAAXD@Z"(ptr %t15, i8 %t17)
  br label %L7
L7:
  %t18 = load ptr, ptr %v32, align 8
  %t19 = getelementptr inbounds i8, ptr %t18, i64 1
  store ptr %t19, ptr %v32, align 8
  br label %L1
L3:
  %t20 = load ptr, ptr %this.addr, align 8
  %t21 = getelementptr inbounds i8, ptr %t20, i64 8
  %t22 = load i32, ptr %t21, align 4
  ret i32 %t22
}

$"?run@Normalizer@@QEAAHPEBD0@Z" = comdat any

define linkonce_odr dso_local i32 @"?starts@@YAHPEBD00H@Z"(ptr %a0, ptr %a1, ptr %a2, i32 %a3) comdat {
L0:
  %v21 = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  %v24 = alloca i32, align 4
  store ptr %a0, ptr %v21, align 8
  store ptr %a1, ptr %v22, align 8
  store ptr %a2, ptr %v23, align 8
  store i32 %a3, ptr %v24, align 4
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load ptr, ptr %v21, align 8
  %t2 = ptrtoint ptr %t0 to i64
  %t3 = ptrtoint ptr %t1 to i64
  %t4 = sub i64 %t2, %t3
  %t5 = load i32, ptr %v24, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = icmp sge i64 %t4, %t6
  br i1 %t7, label %L1, label %L2
L1:
  %t8 = load i32, ptr %v24, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = load ptr, ptr %v23, align 8
  %t11 = load ptr, ptr %v21, align 8
  %t12 = call i32 @memcmp(ptr %t11, ptr %t10, i64 %t9)
  %t13 = icmp eq i32 %t12, 0
  br label %L2
L2:
  %t14 = phi i1 [ false, %L0 ], [ %t13, %L1 ]
  %t15 = zext i1 %t14 to i32
  ret i32 %t15
}

$"?starts@@YAHPEBD00H@Z" = comdat any

define linkonce_odr dso_local void @"?put@Normalizer@@QEAAXD@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v30, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load i8, ptr %v30, align 1
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %t4, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 1
  store ptr %t6, ptr %t4, align 8
  store i8 %t3, ptr %t5, align 1
  br label %L2
L2:
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t9, 1
  store i32 %t10, ptr %t8, align 4
  ret void
}

$"?put@Normalizer@@QEAAXD@Z" = comdat any

declare i32 @memcmp(ptr, ptr, i64)

@.str.0 = private unnamed_addr constant [32 x i8] c"auto __cdecl name(void) [T = W]\00", align 1

@.str.1 = private unnamed_addr constant [42 x i8] c"auto __cdecl name(void) [T = const int *]\00", align 1

@.str.2 = private unnamed_addr constant [8 x i8] c"struct \00", align 1

@.const.0 = private unnamed_addr constant <{ ptr }> <{ ptr @.str.0 }>, align 8

@.const.1 = private unnamed_addr constant <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @.str.0, i64 29) }>, align 8

@.const.2 = private unnamed_addr constant <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @.str.0, i64 30) }>, align 8

@.const.3 = private unnamed_addr constant <{ ptr }> <{ ptr @.str.1 }>, align 8

@.const.4 = private unnamed_addr constant <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @.str.1, i64 29) }>, align 8

@.const.5 = private unnamed_addr constant <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @.str.1, i64 40) }>, align 8

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

