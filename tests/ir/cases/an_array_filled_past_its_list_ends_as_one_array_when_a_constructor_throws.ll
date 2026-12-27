target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?made@@3HA" = internal global i32 0, align 4

@"?boom@@3HA" = internal global i32 0, align 4

@"?order@@3_KA" = internal global i64 0, align 8

define dso_local void @"?fixed@@YAXXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [8 x i8], align 8
  %v36 = alloca [5 x [4 x i8]], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v36, i8 0, i64 20, i1 false)
  %t0 = call ptr @"??0Tmp@@QEAA@H@Z"(ptr %m0, i32 4)
  %t1 = call ptr @"??0W@@QEAA@AEBUTmp@@@Z"(ptr %v36, ptr %m0)
  %t2 = getelementptr inbounds i8, ptr %v36, i64 4
  %t3 = call ptr @"??0Tmp@@QEAA@H@Z"(ptr %m1, i32 5)
  %t4 = call ptr @"??0W@@QEAA@AEBUTmp@@@Z"(ptr %t2, ptr %m1)
  %t5 = getelementptr inbounds i8, ptr %v36, i64 8
  %t6 = call ptr @"??0W@@QEAA@XZ"(ptr %t5)
  %t7 = getelementptr inbounds i8, ptr %t5, i64 4
  %t8 = call ptr @"??0W@@QEAA@XZ"(ptr %t7)
  %t9 = getelementptr inbounds i8, ptr %t5, i64 8
  %t10 = call ptr @"??0W@@QEAA@XZ"(ptr %t9)
  call void @"??1Tmp@@QEAA@XZ"(ptr %m1)
  call void @"??1Tmp@@QEAA@XZ"(ptr %m0)
  store i64 5, ptr %m2, align 8
  br label %L1
L1:
  %t11 = load i64, ptr %m2, align 8
  %t12 = icmp ne i64 %t11, 0
  br i1 %t12, label %L2, label %L3
L2:
  %t13 = sub i64 %t11, 1
  store i64 %t13, ptr %m2, align 8
  %t14 = mul i64 %t13, 4
  %t15 = getelementptr inbounds i8, ptr %v36, i64 %t14
  call void @"??1W@@QEAA@XZ"(ptr %t15)
  br label %L1
L3:
  ret void
}

define dso_local void @"?rows@@YAXXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v38 = alloca [3 x [2 x [4 x i8]]], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v38, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v38, i8 0, i64 8, i1 false)
  %t0 = call ptr @"??0Tmp@@QEAA@H@Z"(ptr %m0, i32 6)
  %t1 = call ptr @"??0W@@QEAA@AEBUTmp@@@Z"(ptr %v38, ptr %m0)
  %t2 = getelementptr inbounds i8, ptr %v38, i64 4
  %t3 = call ptr @"??0W@@QEAA@XZ"(ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %v38, i64 8
  %t5 = call ptr @"??0W@@QEAA@XZ"(ptr %t4)
  %t6 = getelementptr inbounds i8, ptr %t4, i64 4
  %t7 = call ptr @"??0W@@QEAA@XZ"(ptr %t6)
  %t8 = getelementptr inbounds i8, ptr %t4, i64 8
  %t9 = call ptr @"??0W@@QEAA@XZ"(ptr %t8)
  %t10 = getelementptr inbounds i8, ptr %t4, i64 12
  %t11 = call ptr @"??0W@@QEAA@XZ"(ptr %t10)
  call void @"??1Tmp@@QEAA@XZ"(ptr %m0)
  %t12 = getelementptr inbounds i8, ptr %v38, i64 16
  %t13 = getelementptr inbounds i8, ptr %t12, i64 4
  call void @"??1W@@QEAA@XZ"(ptr %t13)
  call void @"??1W@@QEAA@XZ"(ptr %t12)
  %t14 = getelementptr inbounds i8, ptr %v38, i64 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 4
  call void @"??1W@@QEAA@XZ"(ptr %t15)
  call void @"??1W@@QEAA@XZ"(ptr %t14)
  %t16 = getelementptr inbounds i8, ptr %v38, i64 4
  call void @"??1W@@QEAA@XZ"(ptr %t16)
  call void @"??1W@@QEAA@XZ"(ptr %v38)
  ret void
}

define dso_local void @"?listed@@YAXH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %v39 = alloca i32, align 4
  %v41 = alloca ptr, align 8
  store i32 %a0, ptr %v39, align 4
  %t0 = load i32, ptr %v39, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = add i64 %t2, 8
  %t4 = icmp ugt i64 %t1, 4611686018427387901
  %t5 = select i1 %t4, i64 -1, i64 %t3
  %t6 = icmp ult i64 %t1, 2
  %t7 = select i1 %t6, i64 -1, i64 %t5
  %t8 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t7)
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  store i64 %t1, ptr %t8, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t9, i8 0, i64 8, i1 false)
  %t10 = call ptr @"??0Tmp@@QEAA@H@Z"(ptr %m0, i32 4)
  %t11 = call ptr @"??0W@@QEAA@AEBUTmp@@@Z"(ptr %t9, ptr %m0)
  %t12 = getelementptr inbounds i8, ptr %t9, i64 4
  %t13 = call ptr @"??0Tmp@@QEAA@H@Z"(ptr %m1, i32 5)
  %t14 = call ptr @"??0W@@QEAA@AEBUTmp@@@Z"(ptr %t12, ptr %m1)
  store i64 2, ptr %m2, align 8
  br label %L1
L1:
  %t15 = load i64, ptr %m2, align 8
  %t16 = icmp ult i64 %t15, %t1
  br i1 %t16, label %L2, label %L3
L2:
  %t17 = getelementptr inbounds [4 x i8], ptr %t9, i64 %t15
  call void @llvm.memset.p0.i64(ptr align 1 %t17, i8 0, i64 4, i1 false)
  %t18 = call ptr @"??0W@@QEAA@XZ"(ptr %t17)
  %t19 = add i64 %t15, 1
  store i64 %t19, ptr %m2, align 8
  br label %L1
L3:
  store ptr %t9, ptr %v41, align 8
  call void @"??1Tmp@@QEAA@XZ"(ptr %m1)
  call void @"??1Tmp@@QEAA@XZ"(ptr %m0)
  %t20 = load ptr, ptr %v41, align 8
  %t21 = icmp ne ptr %t20, null
  br i1 %t21, label %L4, label %L5
L4:
  %t22 = getelementptr inbounds i8, ptr %t20, i64 -8
  %t23 = load i64, ptr %t22, align 8
  store i64 %t23, ptr %m3, align 8
  br label %L6
L6:
  %t24 = load i64, ptr %m3, align 8
  %t25 = icmp ne i64 %t24, 0
  br i1 %t25, label %L7, label %L8
L7:
  %t26 = sub i64 %t24, 1
  store i64 %t26, ptr %m3, align 8
  %t27 = getelementptr inbounds [4 x i8], ptr %t20, i64 %t26
  call void @"??1W@@QEAA@XZ"(ptr %t27)
  br label %L6
L8:
  %t28 = mul i64 %t23, 4
  %t29 = add i64 %t28, 8
  call void @"??_V@YAXPEAX_K@Z"(ptr %t22, i64 %t29)
  br label %L5
L5:
  ret void
}

define dso_local void @"?defaulted@@YAXH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %v42 = alloca i32, align 4
  %v44 = alloca ptr, align 8
  store i32 %a0, ptr %v42, align 4
  %t0 = load i32, ptr %v42, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = add i64 %t2, 8
  %t4 = icmp ugt i64 %t1, 4611686018427387901
  %t5 = select i1 %t4, i64 -1, i64 %t3
  %t6 = icmp ult i64 %t1, 1
  %t7 = select i1 %t6, i64 -1, i64 %t5
  %t8 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t7)
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  store i64 %t1, ptr %t8, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t9, i8 0, i64 4, i1 false)
  %t10 = call ptr @"??0Tmp@@QEAA@H@Z"(ptr %m0, i32 7)
  %t11 = load i32, ptr %m0, align 4
  %t12 = call ptr @"??0D@@QEAA@H@Z"(ptr %t9, i32 %t11)
  store i64 1, ptr %m1, align 8
  br label %L1
L1:
  %t13 = load i64, ptr %m1, align 8
  %t14 = icmp ult i64 %t13, %t1
  br i1 %t14, label %L2, label %L3
L2:
  %t15 = getelementptr inbounds [4 x i8], ptr %t9, i64 %t13
  call void @llvm.memset.p0.i64(ptr align 1 %t15, i8 0, i64 4, i1 false)
  %t16 = call ptr @"??0D@@QEAA@H@Z"(ptr %t15, i32 3)
  %t17 = add i64 %t13, 1
  store i64 %t17, ptr %m1, align 8
  br label %L1
L3:
  store ptr %t9, ptr %v44, align 8
  call void @"??1Tmp@@QEAA@XZ"(ptr %m0)
  %t18 = load ptr, ptr %v44, align 8
  %t19 = icmp ne ptr %t18, null
  br i1 %t19, label %L4, label %L5
L4:
  %t20 = getelementptr inbounds i8, ptr %t18, i64 -8
  %t21 = load i64, ptr %t20, align 8
  store i64 %t21, ptr %m2, align 8
  br label %L6
L6:
  %t22 = load i64, ptr %m2, align 8
  %t23 = icmp ne i64 %t22, 0
  br i1 %t23, label %L7, label %L8
L7:
  %t24 = sub i64 %t22, 1
  store i64 %t24, ptr %m2, align 8
  %t25 = getelementptr inbounds [4 x i8], ptr %t18, i64 %t24
  call void @"??1D@@QEAA@XZ"(ptr %t25)
  br label %L6
L8:
  %t26 = mul i64 %t21, 4
  %t27 = add i64 %t26, 8
  call void @"??_V@YAXPEAX_K@Z"(ptr %t20, i64 %t27)
  br label %L5
L5:
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %v46 = alloca i64, align 8
  %v47 = alloca i32, align 4
  %v48 = alloca i32, align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr %v46, align 8
  store i32 1, ptr @"?boom@@3HA", align 4
  br label %L1
L1:
  %t1 = load i32, ptr @"?boom@@3HA", align 4
  %t2 = icmp slt i32 %t1, 8
  br i1 %t2, label %L2, label %L4
L2:
  store i32 0, ptr %v47, align 4
  br label %L5
L5:
  %t3 = load i32, ptr %v47, align 4
  %t4 = icmp slt i32 %t3, 4
  br i1 %t4, label %L6, label %L8
L6:
  store i32 0, ptr @"?made@@3HA", align 4
  %t5 = sext i32 0 to i64
  store i64 %t5, ptr @"?order@@3_KA", align 8
  %t6 = load i32, ptr %v47, align 4
  %t7 = icmp eq i32 %t6, 0
  br i1 %t7, label %L11, label %L12
L11:
  invoke void @"?fixed@@YAXXZ"()
          to label %L20 unwind label %L9
L20:
  br label %L12
L12:
  %t8 = load i32, ptr %v47, align 4
  %t9 = icmp eq i32 %t8, 1
  br i1 %t9, label %L13, label %L14
L13:
  invoke void @"?rows@@YAXXZ"()
          to label %L21 unwind label %L9
L21:
  br label %L14
L14:
  %t10 = load i32, ptr %v47, align 4
  %t11 = icmp eq i32 %t10, 2
  br i1 %t11, label %L15, label %L16
L15:
  invoke void @"?listed@@YAXH@Z"(i32 5)
          to label %L22 unwind label %L9
L22:
  br label %L16
L16:
  %t12 = load i32, ptr %v47, align 4
  %t13 = icmp eq i32 %t12, 3
  br i1 %t13, label %L17, label %L18
L17:
  invoke void @"?defaulted@@YAXH@Z"(i32 5)
          to label %L23 unwind label %L9
L23:
  br label %L18
L18:
  br label %L10
L9:
  %cs9 = catchswitch within none [label %L19] unwind to caller
L19:
  %cp19 = catchpad within %cs9 [ptr @"??_R0H@8", i32 0, ptr null]
  %t14 = load i64, ptr @"?order@@3_KA", align 8
  %t15 = sext i32 100000 to i64
  %t16 = add i64 %t14, %t15
  store i64 %t16, ptr @"?order@@3_KA", align 8
  catchret from %cp19 to label %L10
L10:
  %t17 = load i64, ptr %v46, align 8
  %t18 = sext i32 1000003 to i64
  %t19 = mul i64 %t17, %t18
  %t20 = load i64, ptr @"?order@@3_KA", align 8
  %t21 = add i64 %t19, %t20
  store i64 %t21, ptr %v46, align 8
  br label %L7
L7:
  %t22 = load i32, ptr %v47, align 4
  %t23 = add nsw i32 %t22, 1
  store i32 %t23, ptr %v47, align 4
  br label %L5
L8:
  br label %L3
L3:
  %t24 = load i32, ptr @"?boom@@3HA", align 4
  %t25 = add nsw i32 %t24, 1
  store i32 %t25, ptr @"?boom@@3HA", align 4
  br label %L1
L4:
  %t26 = load i64, ptr %v46, align 8
  %t27 = load i64, ptr %v46, align 8
  %t28 = sext i32 32 to i64
  %t29 = lshr i64 %t27, %t28
  %t30 = xor i64 %t26, %t29
  %t31 = trunc i64 %t30 to i32
  ret i32 %t31
}

define linkonce_odr dso_local ptr @"??0Tmp@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v19, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v19, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Tmp@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0W@@QEAA@AEBUTmp@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v26, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr @"?made@@3HA", align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr @"?made@@3HA", align 4
  %t6 = load i32, ptr @"?made@@3HA", align 4
  %t7 = load i32, ptr @"?boom@@3HA", align 4
  %t8 = icmp eq i32 %t6, %t7
  br i1 %t8, label %L1, label %L2
L1:
  store i32 1, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L2:
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0W@@QEAA@AEBUTmp@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0W@@QEAA@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load i32, ptr @"?made@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?made@@3HA", align 4
  %t4 = load i32, ptr @"?made@@3HA", align 4
  %t5 = load i32, ptr @"?boom@@3HA", align 4
  %t6 = icmp eq i32 %t4, %t5
  br i1 %t6, label %L1, label %L2
L1:
  store i32 1, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L2:
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0W@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Tmp@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 1)
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Tmp@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1W@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  call void @"?note@@YAXH@Z"(i32 %t1)
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1W@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0D@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v32 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v32, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v32, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr @"?made@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?made@@3HA", align 4
  %t5 = load i32, ptr @"?made@@3HA", align 4
  %t6 = load i32, ptr @"?boom@@3HA", align 4
  %t7 = icmp eq i32 %t5, %t6
  br i1 %t7, label %L1, label %L2
L1:
  store i32 1, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L2:
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0D@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1D@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  call void @"?note@@YAXH@Z"(i32 %t1)
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1D@@QEAA@XZ" = comdat any

define internal void @"?note@@YAXH@Z"(i32 %a0) {
L0:
  %v14 = alloca i32, align 4
  store i32 %a0, ptr %v14, align 4
  %t0 = load i64, ptr @"?order@@3_KA", align 8
  %t1 = sext i32 11 to i64
  %t2 = mul i64 %t0, %t1
  %t3 = load i32, ptr %v14, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = add i64 %t2, %t4
  store i64 %t5, ptr @"?order@@3_KA", align 8
  ret void
}

declare i32 @__CxxFrameHandler3(...)

declare void @_CxxThrowException(ptr, ptr)

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX_K@Z"(ptr, i64)

@"??_7type_info@@6B@" = external constant ptr

$"??_R0H@8" = comdat any

@"??_R0H@8" = linkonce_odr global { ptr, ptr, [3 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [3 x i8] c".H\00" }, comdat

@__ImageBase = external dso_local constant i8

$"_CT??_R0H@84" = comdat any

@"_CT??_R0H@84" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0H@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 4, i32 0 }, section ".xdata", comdat

$"_CTA1H" = comdat any

@"_CTA1H" = linkonce_odr unnamed_addr constant { i32, [1 x i32] } { i32 1, [1 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0H@84" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI1H" = comdat any

@"_TI1H" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA1H" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

