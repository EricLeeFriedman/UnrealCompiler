target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v41 = alloca ptr, align 8
  %v42 = alloca i32, align 4
  %v43 = alloca [32 x i8], align 8
  %v44 = alloca ptr, align 8
  %t0 = call ptr @"??$make@UThing@@@@YAPEAUThing@@XZ"()
  store ptr %t0, ptr %v41, align 8
  %t1 = load ptr, ptr %v41, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = load ptr, ptr %v41, align 8
  %t5 = icmp eq ptr %t3, %t4
  br i1 %t5, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t6 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t7 = load ptr, ptr %v41, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 16
  %t9 = load i64, ptr %t8, align 8
  %t10 = trunc i64 %t9 to i32
  %t11 = mul nsw i32 %t10, 10
  %t12 = add nsw i32 %t6, %t11
  %t13 = load ptr, ptr %v41, align 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = mul nsw i32 %t14, 100
  %t16 = add nsw i32 %t12, %t15
  store i32 %t16, ptr %v42, align 4
  %t17 = load ptr, ptr %v41, align 8
  %t18 = icmp ne ptr %t17, null
  br i1 %t18, label %L4, label %L5
L4:
  call void @"??3@YAXPEAX_K@Z"(ptr %t17, i64 24)
  br label %L5
L5:
  %t19 = call ptr @"??0Outer@@QEAA@XZ"(ptr %v43)
  %t20 = getelementptr inbounds i8, ptr %v43, i64 16
  %t21 = getelementptr inbounds i8, ptr %t20, i64 8
  %t22 = load ptr, ptr %t21, align 8
  %t23 = getelementptr inbounds i8, ptr %v43, i64 16
  %t24 = icmp eq ptr %t22, %t23
  br i1 %t24, label %L6, label %L7
L6:
  br label %L8
L7:
  br label %L8
L8:
  %t25 = phi i32 [ 1000, %L6 ], [ 0, %L7 ]
  %t26 = getelementptr inbounds i8, ptr %v43, i64 16
  %t27 = getelementptr inbounds i8, ptr %t26, i64 4
  %t28 = load i32, ptr %t27, align 4
  %t29 = mul nsw i32 %t28, 10000
  %t30 = add nsw i32 %t25, %t29
  %t31 = load i32, ptr %v42, align 4
  %t32 = add nsw i32 %t31, %t30
  store i32 %t32, ptr %v42, align 4
  %t33 = call ptr @"??$make@UInner@@@@YAPEAUInner@@XZ"()
  store ptr %t33, ptr %v44, align 8
  %t34 = load ptr, ptr %v44, align 8
  %t35 = getelementptr inbounds i8, ptr %t34, i64 8
  %t36 = load ptr, ptr %t35, align 8
  %t37 = load ptr, ptr %v44, align 8
  %t38 = icmp eq ptr %t36, %t37
  br i1 %t38, label %L9, label %L10
L9:
  br label %L11
L10:
  br label %L11
L11:
  %t39 = phi i32 [ 100000, %L9 ], [ 0, %L10 ]
  %t40 = load i32, ptr %v42, align 4
  %t41 = add nsw i32 %t40, %t39
  store i32 %t41, ptr %v42, align 4
  %t42 = load ptr, ptr %v44, align 8
  %t43 = icmp ne ptr %t42, null
  br i1 %t43, label %L12, label %L13
L12:
  call void @"??3@YAXPEAX_K@Z"(ptr %t42, i64 16)
  br label %L13
L13:
  %t44 = load i32, ptr %v42, align 4
  ret i32 %t44
}

define linkonce_odr dso_local ptr @"??$make@UThing@@@@YAPEAUThing@@XZ"() comdat {
L0:
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 24)
  call void @llvm.memset.p0.i64(ptr align 8 %t0, i8 0, i64 24, i1 false)
  store i32 4, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = call ptr @"??0?$Reg@UThing@@@@QEAA@PEAUThing@@@Z"(ptr %t1, ptr %t0)
  %t3 = getelementptr inbounds i8, ptr %t0, i64 16
  %t4 = sext i32 7 to i64
  store i64 %t4, ptr %t3, align 8
  ret ptr %t0
}

$"??$make@UThing@@@@YAPEAUThing@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Outer@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 12, i1 false)
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 2, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 3, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 16
  store i32 3, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t4, align 4
  %t7 = mul nsw i32 %t6, 2
  store i32 %t7, ptr %t5, align 4
  %t8 = getelementptr inbounds i8, ptr %t4, i64 8
  %t9 = call ptr @"??0?$Reg@UInner@@@@QEAA@PEAUInner@@@Z"(ptr %t8, ptr %t4)
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0Outer@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$make@UInner@@@@YAPEAUInner@@XZ"() comdat {
L0:
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 16)
  call void @llvm.memset.p0.i64(ptr align 8 %t0, i8 0, i64 16, i1 false)
  store i32 3, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t0, align 4
  %t3 = mul nsw i32 %t2, 2
  store i32 %t3, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 8
  %t5 = call ptr @"??0?$Reg@UInner@@@@QEAA@PEAUInner@@@Z"(ptr %t4, ptr %t0)
  ret ptr %t0
}

$"??$make@UInner@@@@YAPEAUInner@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Reg@UThing@@@@QEAA@PEAUThing@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v16, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Reg@UThing@@@@QEAA@PEAUThing@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Reg@UInner@@@@QEAA@PEAUInner@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v16, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Reg@UInner@@@@QEAA@PEAUInner@@@Z" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

