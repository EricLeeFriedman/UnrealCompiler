target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v48 = alloca ptr, align 8
  %v49 = alloca [40 x i8], align 8
  %v50 = alloca [40 x i8], align 8
  %v51 = alloca i32, align 4
  %v52 = alloca [8 x i8], align 4
  %v53 = alloca [8 x i8], align 4
  %v54 = alloca [16 x i8], align 4
  %v55 = alloca [16 x i8], align 4
  %v56 = alloca [16 x i8], align 4
  store ptr @.str.0, ptr %v48, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v49, i8 0, i64 40, i1 false)
  call void @llvm.memset.p0.i64(ptr align 2 %v49, i8 0, i64 2, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v49, i64 4
  %t1 = trunc i32 2 to i16
  store i16 %t1, ptr %v49, align 2
  %t2 = getelementptr inbounds i8, ptr %v49, i64 4
  store i32 3, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v49, i64 8
  %t4 = sext i32 2 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  store i32 4, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %v49, i64 20
  store float 0x3FF8000000000000, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %v49, i64 24
  %t9 = zext i1 true to i8
  store i8 %t9, ptr %t8, align 1
  %t10 = load ptr, ptr %v48, align 8
  %t11 = getelementptr inbounds i8, ptr %v49, i64 32
  store ptr %t10, ptr %t11, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v50, ptr align 8 %v49, i64 40, i1 false)
  %t12 = call zeroext i1 @"??8Key@@QEBA_NAEBU0@@Z"(ptr %v49, ptr %v50)
  br i1 %t12, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t13 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  store i32 %t13, ptr %v51, align 4
  %t14 = getelementptr inbounds i8, ptr %v50, i64 8
  %t15 = sext i32 2 to i64
  %t16 = mul i64 %t15, 4
  %t17 = getelementptr inbounds i8, ptr %t14, i64 %t16
  store i32 5, ptr %t17, align 4
  %t18 = call zeroext i1 @"??8Key@@QEBA_NAEBU0@@Z"(ptr %v49, ptr %v50)
  br i1 %t18, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t19 = phi i32 [ 0, %L4 ], [ 2, %L5 ]
  %t20 = load i32, ptr %v51, align 4
  %t21 = add nsw i32 %t20, %t19
  store i32 %t21, ptr %v51, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v50, ptr align 8 %v49, i64 40, i1 false)
  %t22 = trunc i32 9 to i16
  store i16 %t22, ptr %v50, align 2
  %t23 = call zeroext i1 @"??8Key@@QEBA_NAEBU0@@Z"(ptr %v49, ptr %v50)
  %t24 = xor i1 %t23, true
  br i1 %t24, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t25 = phi i32 [ 4, %L7 ], [ 0, %L8 ]
  %t26 = load i32, ptr %v51, align 4
  %t27 = add nsw i32 %t26, %t25
  store i32 %t27, ptr %v51, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v52, i8 0, i64 8, i1 false)
  store i32 1, ptr %v52, align 4
  %t28 = getelementptr inbounds i8, ptr %v52, i64 4
  store i32 2, ptr %t28, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v53, i8 0, i64 8, i1 false)
  store i32 1, ptr %v53, align 4
  %t29 = getelementptr inbounds i8, ptr %v53, i64 4
  store i32 2, ptr %t29, align 4
  %t30 = call zeroext i1 @"??8@YA_NAEBUPair@@0@Z"(ptr %v52, ptr %v53)
  br i1 %t30, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t31 = phi i32 [ 8, %L10 ], [ 0, %L11 ]
  %t32 = load i32, ptr %v51, align 4
  %t33 = add nsw i32 %t32, %t31
  store i32 %t33, ptr %v51, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v54, i8 0, i64 16, i1 false)
  store i32 1, ptr %v54, align 4
  %t34 = getelementptr inbounds i8, ptr %v54, i64 4
  store i32 2, ptr %t34, align 4
  %t35 = getelementptr inbounds i8, ptr %v54, i64 8
  store i32 3, ptr %t35, align 4
  %t36 = getelementptr inbounds i8, ptr %v54, i64 12
  store i32 4, ptr %t36, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v55, i8 0, i64 16, i1 false)
  %t37 = call ptr @"??4Vec4@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v55, ptr %v54)
  call void @llvm.memset.p0.i64(ptr align 4 %v56, i8 0, i64 16, i1 false)
  %t38 = call ptr @"??4Vec4@@QEAAAEAU0@AEBU0@@Z"(ptr %v56, ptr %v55)
  %t39 = getelementptr inbounds i8, ptr %v56, i64 12
  %t40 = load i32, ptr %t39, align 4
  %t41 = mul nsw i32 %t40, 100
  %t42 = load i32, ptr %v51, align 4
  %t43 = add nsw i32 %t42, %t41
  store i32 %t43, ptr %v51, align 4
  %t44 = load i32, ptr %v51, align 4
  ret i32 %t44
}

define linkonce_odr dso_local zeroext i1 @"??8Key@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call zeroext i1 @"??8Base@@QEBA_NAEBU0@@Z"(ptr %t1, ptr %t0)
  br i1 %t2, label %L2, label %L1
L2:
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 4
  %t5 = call zeroext i1 @"??8Name@@QEBA_NAEBU0@@Z"(ptr %t3, ptr %t4)
  br i1 %t5, label %L3, label %L1
L3:
  %t6 = getelementptr inbounds i8, ptr %t1, i64 8
  %t7 = getelementptr inbounds i8, ptr %t0, i64 8
  %t8 = load i32, ptr %t6, align 4
  %t9 = load i32, ptr %t7, align 4
  %t10 = icmp eq i32 %t8, %t9
  br i1 %t10, label %L4, label %L1
L4:
  %t11 = getelementptr inbounds i8, ptr %t6, i64 4
  %t12 = getelementptr inbounds i8, ptr %t7, i64 4
  %t13 = load i32, ptr %t11, align 4
  %t14 = load i32, ptr %t12, align 4
  %t15 = icmp eq i32 %t13, %t14
  br i1 %t15, label %L5, label %L1
L5:
  %t16 = getelementptr inbounds i8, ptr %t6, i64 8
  %t17 = getelementptr inbounds i8, ptr %t7, i64 8
  %t18 = load i32, ptr %t16, align 4
  %t19 = load i32, ptr %t17, align 4
  %t20 = icmp eq i32 %t18, %t19
  br i1 %t20, label %L6, label %L1
L6:
  %t21 = getelementptr inbounds i8, ptr %t1, i64 20
  %t22 = getelementptr inbounds i8, ptr %t0, i64 20
  %t23 = load float, ptr %t21, align 4
  %t24 = load float, ptr %t22, align 4
  %t25 = fcmp oeq float %t23, %t24
  br i1 %t25, label %L7, label %L1
L7:
  %t26 = getelementptr inbounds i8, ptr %t1, i64 24
  %t27 = getelementptr inbounds i8, ptr %t0, i64 24
  %t28 = load i8, ptr %t26, align 1
  %t29 = trunc i8 %t28 to i1
  %t30 = load i8, ptr %t27, align 1
  %t31 = trunc i8 %t30 to i1
  %t32 = icmp eq i1 %t29, %t31
  br i1 %t32, label %L8, label %L1
L8:
  %t33 = getelementptr inbounds i8, ptr %t1, i64 32
  %t34 = getelementptr inbounds i8, ptr %t0, i64 32
  %t35 = load ptr, ptr %t33, align 8
  %t36 = load ptr, ptr %t34, align 8
  %t37 = icmp eq ptr %t35, %t36
  br i1 %t37, label %L9, label %L1
L9:
  ret i1 true
L1:
  ret i1 false
}

$"??8Key@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8@YA_NAEBUPair@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v34 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  store ptr %a1, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load ptr, ptr %v34, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %t0, align 4
  %t4 = icmp eq i32 %t2, %t3
  br i1 %t4, label %L2, label %L1
L2:
  %t5 = getelementptr inbounds i8, ptr %t1, i64 4
  %t6 = getelementptr inbounds i8, ptr %t0, i64 4
  %t7 = load i32, ptr %t5, align 4
  %t8 = load i32, ptr %t6, align 4
  %t9 = icmp eq i32 %t7, %t8
  br i1 %t9, label %L3, label %L1
L3:
  ret i1 true
L1:
  ret i1 false
}

$"??8@YA_NAEBUPair@@0@Z" = comdat any

define linkonce_odr dso_local ptr @"??4Vec4@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %t0, i64 16, i1 false)
  ret ptr %t1
}

$"??4Vec4@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4Vec4@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %v45, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %t0, i64 16, i1 false)
  ret ptr %t1
}

$"??4Vec4@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8Base@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %v19, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i16, ptr %t1, align 2
  %t3 = load i16, ptr %t0, align 2
  %t4 = icmp eq i16 %t2, %t3
  br i1 %t4, label %L2, label %L1
L2:
  ret i1 true
L1:
  ret i1 false
}

$"??8Base@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8Name@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v14, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t1, %t3
  ret i1 %t4
}

$"??8Name@@QEBA_NAEBU0@@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"t\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

