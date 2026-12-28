target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v43 = alloca ptr, align 8
  %v44 = alloca i32, align 4
  %v45 = alloca [12 x i8], align 4
  %t0 = call ptr @"??$make@UMy@@$$V@@YAPEAUMy@@XZ"()
  store ptr %t0, ptr %v43, align 8
  %t1 = load ptr, ptr %v43, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v43, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 1000
  %t7 = add nsw i32 %t2, %t6
  %t8 = load ptr, ptr %v43, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = mul nsw i32 %t10, 100000
  %t12 = add nsw i32 %t7, %t11
  store i32 %t12, ptr %v44, align 4
  %t13 = load ptr, ptr %v43, align 8
  %t14 = icmp ne ptr %t13, null
  br i1 %t14, label %L1, label %L2
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %t13, i64 12)
  br label %L2
L2:
  %t15 = call ptr @"??0Reg@?$Test@UMy@@@@QEAA@PEBDP8My@@EAAXXZH@Z"(ptr %v45, ptr @.str.0, ptr @"?go@My@@QEAAXXZ", i32 100)
  %t16 = getelementptr inbounds i8, ptr %v45, i64 4
  %t17 = trunc i64 8 to i32
  store i32 %t17, ptr %t16, align 4
  %t18 = getelementptr inbounds i8, ptr %v45, i64 8
  %t19 = call ptr @"??0Hold@@QEAA@P6AXXZJ@Z"(ptr %t18, ptr @"?sgo@My@@SAXXZ", i32 3)
  %t20 = load i32, ptr %v44, align 4
  %t21 = load i32, ptr %v45, align 4
  %t22 = mul nsw i32 %t21, 1000000
  %t23 = add nsw i32 %t20, %t22
  ret i32 %t23
}

define linkonce_odr dso_local ptr @"??$make@UMy@@$$V@@YAPEAUMy@@XZ"() comdat {
L0:
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 12)
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 12, i1 false)
  %t1 = call ptr @"??0Reg@?$Test@UMy@@@@QEAA@PEBDP8My@@EAAXXZH@Z"(ptr %t0, ptr @.str.0, ptr @"?go@My@@QEAAXXZ", i32 100)
  %t2 = getelementptr inbounds i8, ptr %t0, i64 4
  %t3 = trunc i64 8 to i32
  store i32 %t3, ptr %t2, align 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 8
  %t5 = call ptr @"??0Hold@@QEAA@P6AXXZJ@Z"(ptr %t4, ptr @"?sgo@My@@SAXXZ", i32 3)
  ret ptr %t0
}

$"??$make@UMy@@$$V@@YAPEAUMy@@XZ" = comdat any

define linkonce_odr dso_local void @"?go@My@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?go@My@@QEAAXXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Reg@?$Test@UMy@@@@QEAA@PEBDP8My@@EAAXXZH@Z"(ptr %this, ptr %a0, ptr %a1, i32 %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  %v22 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  store ptr %a1, ptr %v21, align 8
  store i32 %a2, ptr %v22, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v22, align 4
  %t3 = load ptr, ptr %v21, align 8
  %t4 = icmp ne ptr %t3, null
  br i1 %t4, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t6 = add nsw i32 %t2, %t5
  %t7 = load ptr, ptr %v20, align 8
  %t8 = sext i32 0 to i64
  %t9 = getelementptr inbounds i8, ptr %t7, i64 %t8
  %t10 = load i8, ptr %t9, align 1
  %t11 = sext i8 %t10 to i32
  %t12 = sext i8 103 to i32
  %t13 = icmp eq i32 %t11, %t12
  br i1 %t13, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t14 = phi i32 [ 10, %L4 ], [ 0, %L5 ]
  %t15 = add nsw i32 %t6, %t14
  store i32 %t15, ptr %t1, align 4
  %t16 = load ptr, ptr %this.addr, align 8
  ret ptr %t16
}

$"??0Reg@?$Test@UMy@@@@QEAA@PEBDP8My@@EAAXXZH@Z" = comdat any

define linkonce_odr dso_local void @"?sgo@My@@SAXXZ"() comdat {
L0:
  ret void
}

$"?sgo@My@@SAXXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Hold@@QEAA@P6AXXZJ@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  %v33 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v32, align 8
  store i32 %a1, ptr %v33, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v32, align 8
  %t3 = icmp ne ptr %t2, null
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load i32, ptr %v33, align 4
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi i32 [ %t4, %L1 ], [ 0, %L2 ]
  store i32 %t5, ptr %t1, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Hold@@QEAA@P6AXXZJ@Z" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

@.str.0 = private unnamed_addr constant [3 x i8] c"go\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

