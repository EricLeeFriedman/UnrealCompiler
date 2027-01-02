target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3HA" = dso_local global i32 0, align 4

@"?made@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %v23 = alloca ptr, align 8
  %v24 = alloca i32, align 4
  %v25 = alloca i32, align 4
  %v26 = alloca ptr, align 8
  %v27 = alloca i32, align 4
  %v28 = alloca ptr, align 8
  %v29 = alloca i32, align 4
  %v30 = alloca ptr, align 8
  %v31 = alloca i32, align 4
  %t0 = sext i32 3 to i64
  %t1 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 56)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i64 12, ptr %t1, align 8
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t3 = load i64, ptr %m0, align 8
  %t4 = icmp ult i64 %t3, 12
  br i1 %t4, label %L2, label %L3
L2:
  %t5 = getelementptr inbounds [4 x i8], ptr %t2, i64 %t3
  %t6 = call ptr @"??0X@@QEAA@XZ"(ptr %t5)
  %t7 = add i64 %t3, 1
  store i64 %t7, ptr %m0, align 8
  br label %L1
L3:
  store ptr %t2, ptr %v23, align 8
  %t8 = load i32, ptr @"?g@@3HA", align 4
  store i32 %t8, ptr %v24, align 4
  %t9 = load ptr, ptr %v23, align 8
  %t10 = sext i32 2 to i64
  %t11 = mul i64 %t10, 16
  %t12 = getelementptr inbounds i8, ptr %t9, i64 %t11
  %t13 = sext i32 3 to i64
  %t14 = mul i64 %t13, 4
  %t15 = getelementptr inbounds i8, ptr %t12, i64 %t14
  %t16 = load i32, ptr %t15, align 4
  store i32 %t16, ptr %v25, align 4
  %t17 = load ptr, ptr %v23, align 8
  store ptr %t17, ptr %v26, align 8
  %t18 = load ptr, ptr %v26, align 8
  %t19 = icmp ne ptr %t18, null
  br i1 %t19, label %L4, label %L5
L4:
  %t20 = getelementptr inbounds i8, ptr %t18, i64 -8
  %t21 = load i64, ptr %t20, align 8
  store i64 %t21, ptr %m1, align 8
  br label %L6
L6:
  %t22 = load i64, ptr %m1, align 8
  %t23 = icmp ne i64 %t22, 0
  br i1 %t23, label %L7, label %L8
L7:
  %t24 = sub i64 %t22, 1
  store i64 %t24, ptr %m1, align 8
  %t25 = getelementptr inbounds [4 x i8], ptr %t18, i64 %t24
  call void @"??1X@@QEAA@XZ"(ptr %t25)
  br label %L6
L8:
  %t26 = mul i64 %t21, 4
  %t27 = add i64 %t26, 8
  call void @"??_V@YAXPEAX_K@Z"(ptr %t20, i64 %t27)
  br label %L5
L5:
  store i32 5, ptr %v27, align 4
  %t28 = load i32, ptr %v27, align 4
  %t29 = sext i32 %t28 to i64
  %t30 = mul i64 %t29, 6
  %t31 = mul i64 %t29, 24
  %t32 = add i64 %t31, 8
  %t33 = icmp ugt i64 %t29, 768614336404564650
  %t34 = select i1 %t33, i64 -1, i64 %t32
  %t35 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t34)
  %t36 = getelementptr inbounds i8, ptr %t35, i64 8
  store i64 %t30, ptr %t35, align 8
  store i64 0, ptr %m2, align 8
  br label %L9
L9:
  %t37 = load i64, ptr %m2, align 8
  %t38 = icmp ult i64 %t37, %t30
  br i1 %t38, label %L10, label %L11
L10:
  %t39 = getelementptr inbounds [4 x i8], ptr %t36, i64 %t37
  %t40 = call ptr @"??0X@@QEAA@XZ"(ptr %t39)
  %t41 = add i64 %t37, 1
  store i64 %t41, ptr %m2, align 8
  br label %L9
L11:
  store ptr %t36, ptr %v28, align 8
  %t42 = load i32, ptr @"?g@@3HA", align 4
  store i32 %t42, ptr %v29, align 4
  %t43 = load ptr, ptr %v28, align 8
  %t44 = icmp ne ptr %t43, null
  br i1 %t44, label %L12, label %L13
L12:
  %t45 = getelementptr inbounds i8, ptr %t43, i64 -8
  %t46 = load i64, ptr %t45, align 8
  store i64 %t46, ptr %m3, align 8
  br label %L14
L14:
  %t47 = load i64, ptr %m3, align 8
  %t48 = icmp ne i64 %t47, 0
  br i1 %t48, label %L15, label %L16
L15:
  %t49 = sub i64 %t47, 1
  store i64 %t49, ptr %m3, align 8
  %t50 = getelementptr inbounds [4 x i8], ptr %t43, i64 %t49
  call void @"??1X@@QEAA@XZ"(ptr %t50)
  br label %L14
L16:
  %t51 = mul i64 %t46, 4
  %t52 = add i64 %t51, 8
  call void @"??_V@YAXPEAX_K@Z"(ptr %t45, i64 %t52)
  br label %L13
L13:
  %t53 = load i32, ptr %v27, align 4
  %t54 = sext i32 %t53 to i64
  %t55 = mul i64 %t54, 3
  %t56 = mul i64 %t54, 12
  %t57 = icmp ugt i64 %t54, 1537228672809129301
  %t58 = select i1 %t57, i64 -1, i64 %t56
  %t59 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t58)
  store i64 0, ptr %m4, align 8
  br label %L17
L17:
  %t60 = load i64, ptr %m4, align 8
  %t61 = icmp ult i64 %t60, %t55
  br i1 %t61, label %L18, label %L19
L18:
  %t62 = getelementptr inbounds [4 x i8], ptr %t59, i64 %t60
  %t63 = call ptr @"??0Plain@@QEAA@XZ"(ptr %t62)
  %t64 = add i64 %t60, 1
  store i64 %t64, ptr %m4, align 8
  br label %L17
L19:
  store ptr %t59, ptr %v30, align 8
  %t65 = load ptr, ptr %v30, align 8
  %t66 = sext i32 4 to i64
  %t67 = mul i64 %t66, 12
  %t68 = getelementptr inbounds i8, ptr %t65, i64 %t67
  %t69 = sext i32 2 to i64
  %t70 = mul i64 %t69, 4
  %t71 = getelementptr inbounds i8, ptr %t68, i64 %t70
  %t72 = load i32, ptr %t71, align 4
  store i32 %t72, ptr %v31, align 4
  %t73 = load ptr, ptr %v30, align 8
  %t74 = icmp ne ptr %t73, null
  br i1 %t74, label %L20, label %L21
L20:
  call void @"??_V@YAXPEAX@Z"(ptr %t73)
  br label %L21
L21:
  %t75 = load i32, ptr %v24, align 4
  %t76 = mul nsw i32 %t75, 100000
  %t77 = load i32, ptr %v25, align 4
  %t78 = mul nsw i32 %t77, 1000
  %t79 = add nsw i32 %t76, %t78
  %t80 = load i32, ptr %v29, align 4
  %t81 = mul nsw i32 %t80, 10
  %t82 = add nsw i32 %t79, %t81
  %t83 = load i32, ptr @"?g@@3HA", align 4
  %t84 = add nsw i32 %t82, %t83
  %t85 = load i32, ptr %v31, align 4
  %t86 = mul nsw i32 %t85, 1000000
  %t87 = add nsw i32 %t84, %t86
  ret i32 %t87
}

define linkonce_odr dso_local ptr @"??0X@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr @"?made@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?made@@3HA", align 4
  store i32 %t2, ptr %t1, align 4
  %t4 = load i32, ptr @"?g@@3HA", align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr @"?g@@3HA", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0X@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1X@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?g@@3HA", align 4
  %t1 = add nsw i32 %t0, -1
  store i32 %t1, ptr @"?g@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1X@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Plain@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 7, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Plain@@QEAA@XZ" = comdat any

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

declare dso_local void @"??_V@YAXPEAX_K@Z"(ptr, i64)

