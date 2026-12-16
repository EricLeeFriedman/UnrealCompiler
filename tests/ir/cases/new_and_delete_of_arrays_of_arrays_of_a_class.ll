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
  %t1 = mul i64 %t0, 4
  %t2 = mul i64 %t1, 4
  %t3 = add i64 %t2, 8
  %t4 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t3)
  store i64 %t1, ptr %t4, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t6 = load i64, ptr %m0, align 8
  %t7 = icmp ult i64 %t6, %t1
  br i1 %t7, label %L2, label %L3
L2:
  %t8 = getelementptr inbounds [4 x i8], ptr %t5, i64 %t6
  %t9 = call ptr @"??0X@@QEAA@XZ"(ptr %t8)
  %t10 = add i64 %t6, 1
  store i64 %t10, ptr %m0, align 8
  br label %L1
L3:
  store ptr %t5, ptr %v23, align 8
  %t11 = load i32, ptr @"?g@@3HA", align 4
  store i32 %t11, ptr %v24, align 4
  %t12 = load ptr, ptr %v23, align 8
  %t13 = sext i32 2 to i64
  %t14 = mul i64 %t13, 16
  %t15 = getelementptr inbounds i8, ptr %t12, i64 %t14
  %t16 = sext i32 3 to i64
  %t17 = mul i64 %t16, 4
  %t18 = getelementptr inbounds i8, ptr %t15, i64 %t17
  %t19 = load i32, ptr %t18, align 4
  store i32 %t19, ptr %v25, align 4
  %t20 = load ptr, ptr %v23, align 8
  store ptr %t20, ptr %v26, align 8
  %t21 = load ptr, ptr %v26, align 8
  %t22 = icmp ne ptr %t21, null
  br i1 %t22, label %L4, label %L5
L4:
  %t23 = getelementptr inbounds i8, ptr %t21, i64 -8
  %t24 = load i64, ptr %t23, align 8
  store i64 %t24, ptr %m1, align 8
  br label %L6
L6:
  %t25 = load i64, ptr %m1, align 8
  %t26 = icmp ne i64 %t25, 0
  br i1 %t26, label %L7, label %L8
L7:
  %t27 = sub i64 %t25, 1
  store i64 %t27, ptr %m1, align 8
  %t28 = getelementptr inbounds [4 x i8], ptr %t21, i64 %t27
  call void @"??1X@@QEAA@XZ"(ptr %t28)
  br label %L6
L8:
  %t29 = mul i64 %t24, 4
  %t30 = add i64 %t29, 8
  call void @"??_V@YAXPEAX_K@Z"(ptr %t23, i64 %t30)
  br label %L5
L5:
  store i32 5, ptr %v27, align 4
  %t31 = load i32, ptr %v27, align 4
  %t32 = sext i32 %t31 to i64
  %t33 = mul i64 %t32, 6
  %t34 = mul i64 %t33, 4
  %t35 = add i64 %t34, 8
  %t36 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t35)
  store i64 %t33, ptr %t36, align 8
  %t37 = getelementptr inbounds i8, ptr %t36, i64 8
  store i64 0, ptr %m2, align 8
  br label %L9
L9:
  %t38 = load i64, ptr %m2, align 8
  %t39 = icmp ult i64 %t38, %t33
  br i1 %t39, label %L10, label %L11
L10:
  %t40 = getelementptr inbounds [4 x i8], ptr %t37, i64 %t38
  %t41 = call ptr @"??0X@@QEAA@XZ"(ptr %t40)
  %t42 = add i64 %t38, 1
  store i64 %t42, ptr %m2, align 8
  br label %L9
L11:
  store ptr %t37, ptr %v28, align 8
  %t43 = load i32, ptr @"?g@@3HA", align 4
  store i32 %t43, ptr %v29, align 4
  %t44 = load ptr, ptr %v28, align 8
  %t45 = icmp ne ptr %t44, null
  br i1 %t45, label %L12, label %L13
L12:
  %t46 = getelementptr inbounds i8, ptr %t44, i64 -8
  %t47 = load i64, ptr %t46, align 8
  store i64 %t47, ptr %m3, align 8
  br label %L14
L14:
  %t48 = load i64, ptr %m3, align 8
  %t49 = icmp ne i64 %t48, 0
  br i1 %t49, label %L15, label %L16
L15:
  %t50 = sub i64 %t48, 1
  store i64 %t50, ptr %m3, align 8
  %t51 = getelementptr inbounds [4 x i8], ptr %t44, i64 %t50
  call void @"??1X@@QEAA@XZ"(ptr %t51)
  br label %L14
L16:
  %t52 = mul i64 %t47, 4
  %t53 = add i64 %t52, 8
  call void @"??_V@YAXPEAX_K@Z"(ptr %t46, i64 %t53)
  br label %L13
L13:
  %t54 = load i32, ptr %v27, align 4
  %t55 = sext i32 %t54 to i64
  %t56 = mul i64 %t55, 3
  %t57 = mul i64 %t56, 4
  %t58 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t57)
  store i64 0, ptr %m4, align 8
  br label %L17
L17:
  %t59 = load i64, ptr %m4, align 8
  %t60 = icmp ult i64 %t59, %t56
  br i1 %t60, label %L18, label %L19
L18:
  %t61 = getelementptr inbounds [4 x i8], ptr %t58, i64 %t59
  %t62 = call ptr @"??0Plain@@QEAA@XZ"(ptr %t61)
  %t63 = add i64 %t59, 1
  store i64 %t63, ptr %m4, align 8
  br label %L17
L19:
  store ptr %t58, ptr %v30, align 8
  %t64 = load ptr, ptr %v30, align 8
  %t65 = sext i32 4 to i64
  %t66 = mul i64 %t65, 12
  %t67 = getelementptr inbounds i8, ptr %t64, i64 %t66
  %t68 = sext i32 2 to i64
  %t69 = mul i64 %t68, 4
  %t70 = getelementptr inbounds i8, ptr %t67, i64 %t69
  %t71 = load i32, ptr %t70, align 4
  store i32 %t71, ptr %v31, align 4
  %t72 = load ptr, ptr %v30, align 8
  %t73 = icmp ne ptr %t72, null
  br i1 %t73, label %L20, label %L21
L20:
  call void @"??_V@YAXPEAX@Z"(ptr %t72)
  br label %L21
L21:
  %t74 = load i32, ptr %v24, align 4
  %t75 = mul nsw i32 %t74, 100000
  %t76 = load i32, ptr %v25, align 4
  %t77 = mul nsw i32 %t76, 1000
  %t78 = add nsw i32 %t75, %t77
  %t79 = load i32, ptr %v29, align 4
  %t80 = mul nsw i32 %t79, 10
  %t81 = add nsw i32 %t78, %t80
  %t82 = load i32, ptr @"?g@@3HA", align 4
  %t83 = add nsw i32 %t81, %t82
  %t84 = load i32, ptr %v31, align 4
  %t85 = mul nsw i32 %t84, 1000000
  %t86 = add nsw i32 %t83, %t85
  ret i32 %t86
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

