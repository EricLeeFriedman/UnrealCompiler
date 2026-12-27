target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?less@strong_ordering@std@@2U12@B" = comdat any

@"?less@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\FF", comdat, align 1

$"?equal@strong_ordering@std@@2U12@B" = comdat any

@"?equal@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?greater@strong_ordering@std@@2U12@B" = comdat any

@"?greater@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\01", comdat, align 1

@"?lg@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [1 x i8], align 1
  %m10 = alloca [1 x i8], align 1
  %v93 = alloca [4 x i8], align 4
  %v94 = alloca [8 x i8], align 4
  %v95 = alloca [8 x i8], align 4
  %v96 = alloca i32, align 4
  %t0 = call ptr @"??0Member@@QEAA@H@Z"(ptr %v93, i32 5)
  %t1 = call ptr @"??0Friend@@QEAA@H@Z"(ptr %v94, i32 5)
  %t2 = call ptr @"??0Derived@@QEAA@H@Z"(ptr %v95, i32 5)
  store i32 0, ptr @"?lg@@3HA", align 4
  %t3 = call ptr @"??0Member@@QEAA@H@Z"(ptr %m0, i32 5)
  %t4 = load i32, ptr %v93, align 4
  %t5 = load i32, ptr %m0, align 4
  %t6 = icmp eq i32 %t4, %t5
  br i1 %t6, label %L3, label %L1
L3:
  store i8 1, ptr %m1, align 1
  br label %L2
  br label %L1
L1:
  store i8 0, ptr %m1, align 1
  br label %L2
  br label %L2
L2:
  %t7 = load i8, ptr %m1, align 1
  %t8 = icmp ne i8 %t7, 0
  %t9 = call ptr @"??0Friend@@QEAA@H@Z"(ptr %m2, i32 5)
  %t10 = load i32, ptr %m2, align 4
  %t11 = load i32, ptr %v94, align 4
  %t12 = icmp eq i32 %t10, %t11
  br i1 %t12, label %L6, label %L4
L6:
  %t13 = getelementptr inbounds i8, ptr %m2, i64 4
  %t14 = getelementptr inbounds i8, ptr %v94, i64 4
  %t15 = load i32, ptr %t13, align 4
  %t16 = load i32, ptr %t14, align 4
  %t17 = icmp eq i32 %t15, %t16
  br i1 %t17, label %L7, label %L4
L7:
  store i8 1, ptr %m3, align 1
  br label %L5
  br label %L4
L4:
  store i8 0, ptr %m3, align 1
  br label %L5
  br label %L5
L5:
  %t18 = load i8, ptr %m3, align 1
  %t19 = icmp eq i8 %t18, 0
  %t20 = zext i1 %t19 to i32
  %t21 = mul nsw i32 %t20, 2
  %t22 = zext i1 %t8 to i32
  %t23 = add nsw i32 %t22, %t21
  call void @"??__MMember@@QEBA?AUstrong_ordering@std@@H@Z"(ptr %v93, ptr sret([1 x i8]) align 1 %m4, i32 9)
  %t25 = load i8, ptr %m4, align 1
  %t24 = icmp eq i8 %t25, -1
  %t26 = zext i1 %t24 to i32
  %t27 = mul nsw i32 %t26, 4
  %t28 = add nsw i32 %t23, %t27
  call void @"??__MFriend@@QEBA?AUstrong_ordering@std@@H@Z"(ptr %v94, ptr sret([1 x i8]) align 1 %m5, i32 11)
  %t30 = load i8, ptr %m5, align 1
  %t29 = icmp eq i8 %t30, -1
  %t31 = zext i1 %t29 to i32
  %t32 = mul nsw i32 %t31, 8
  %t33 = add nsw i32 %t28, %t32
  %t34 = call ptr @"??0Member@@QEAA@H@Z"(ptr %m6, i32 5)
  %t35 = load i32, ptr %v95, align 4
  %t36 = load i32, ptr %m6, align 4
  %t37 = icmp eq i32 %t35, %t36
  br i1 %t37, label %L10, label %L8
L10:
  store i8 1, ptr %m7, align 1
  br label %L9
  br label %L8
L8:
  store i8 0, ptr %m7, align 1
  br label %L9
  br label %L9
L9:
  %t38 = load i8, ptr %m7, align 1
  %t39 = icmp ne i8 %t38, 0
  %t40 = zext i1 %t39 to i32
  %t41 = mul nsw i32 %t40, 16
  %t42 = add nsw i32 %t33, %t41
  %t43 = call ptr @"??0Member@@QEAA@H@Z"(ptr %m8, i32 4)
  %t44 = load i32, ptr %m8, align 4
  %t45 = load i32, ptr %v95, align 4
  %t46 = icmp eq i32 %t44, %t45
  br i1 %t46, label %L13, label %L11
L13:
  store i8 1, ptr %m9, align 1
  br label %L12
  br label %L11
L11:
  store i8 0, ptr %m9, align 1
  br label %L12
  br label %L12
L12:
  %t47 = load i8, ptr %m9, align 1
  %t48 = icmp ne i8 %t47, 0
  %t49 = zext i1 %t48 to i32
  %t50 = mul nsw i32 %t49, 32
  %t51 = add nsw i32 %t42, %t50
  call void @"??__MMember@@QEBA?AUstrong_ordering@std@@H@Z"(ptr %v95, ptr sret([1 x i8]) align 1 %m10, i32 12)
  %t53 = load i8, ptr %m10, align 1
  %t52 = icmp eq i8 %t53, -1
  %t54 = zext i1 %t52 to i32
  %t55 = mul nsw i32 %t54, 64
  %t56 = add nsw i32 %t51, %t55
  store i32 %t56, ptr %v96, align 4
  %t57 = load i32, ptr %v96, align 4
  %t58 = mul nsw i32 %t57, 7
  %t59 = load i32, ptr @"?lg@@3HA", align 4
  %t60 = add nsw i32 %t58, %t59
  store i32 %t60, ptr %v96, align 4
  %t61 = load i32, ptr %v96, align 4
  %t62 = mul nsw i32 %t61, 7
  %t63 = call i32 @"??$compared@UMember@@@@YAHXZ"()
  %t64 = add nsw i32 %t62, %t63
  store i32 %t64, ptr %v96, align 4
  %t65 = load i32, ptr %v96, align 4
  %t66 = mul nsw i32 %t65, 7
  %t67 = call i32 @"??$compared@UFriend@@@@YAHXZ"()
  %t68 = add nsw i32 %t66, %t67
  store i32 %t68, ptr %v96, align 4
  %t69 = load i32, ptr %v96, align 4
  %t70 = mul nsw i32 %t69, 7
  %t71 = call i32 @"??$compared@U?$InTemplate@H@@@@YAHXZ"()
  %t72 = add nsw i32 %t70, %t71
  store i32 %t72, ptr %v96, align 4
  %t73 = load i32, ptr %v96, align 4
  %t74 = mul nsw i32 %t73, 7
  %t75 = call i32 @"??$compared@UDerivedToo@@@@YAHXZ"()
  %t76 = add nsw i32 %t74, %t75
  store i32 %t76, ptr %v96, align 4
  %t77 = load i32, ptr %v96, align 4
  ret i32 %t77
}

define linkonce_odr dso_local ptr @"??0Member@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v48 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v48, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v48, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr @"?lg@@3HA", align 4
  %t4 = mul nsw i32 %t3, 3
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr @"?lg@@3HA", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Member@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Friend@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v58 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v58, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v58, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v58, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load i32, ptr @"?lg@@3HA", align 4
  %t6 = mul nsw i32 %t5, 3
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr @"?lg@@3HA", align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0Friend@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Derived@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v80 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v80, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v80, align 4
  %t2 = call ptr @"??0Member@@QEAA@H@Z"(ptr %t0, i32 %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  store i32 3, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Derived@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??__MMember@@QEBA?AUstrong_ordering@std@@H@Z"(ptr %this, ptr sret([1 x i8]) align 1 %ret, i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v52 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v52, align 4
  %t0 = load i32, ptr @"?lg@@3HA", align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr @"?lg@@3HA", align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 2
  %t6 = load i32, ptr %v52, align 4
  %t7 = icmp slt i32 %t5, %t6
  %t8 = icmp sgt i32 %t5, %t6
  %t9 = zext i1 %t7 to i8
  %t10 = zext i1 %t8 to i8
  %t11 = sub i8 %t10, %t9
  store i8 %t11, ptr %m0, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %m0, i64 1, i1 false)
  ret void
}

$"??__MMember@@QEBA?AUstrong_ordering@std@@H@Z" = comdat any

define linkonce_odr dso_local void @"??__MFriend@@QEBA?AUstrong_ordering@std@@H@Z"(ptr %this, ptr sret([1 x i8]) align 1 %ret, i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v63 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v63, align 4
  %t0 = load i32, ptr @"?lg@@3HA", align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr @"?lg@@3HA", align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 2
  %t6 = load i32, ptr %v63, align 4
  %t7 = icmp slt i32 %t5, %t6
  %t8 = icmp sgt i32 %t5, %t6
  %t9 = zext i1 %t7 to i8
  %t10 = zext i1 %t8 to i8
  %t11 = sub i8 %t10, %t9
  store i8 %t11, ptr %m0, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %m0, i64 1, i1 false)
  ret void
}

$"??__MFriend@@QEBA?AUstrong_ordering@std@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$compared@UMember@@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [1 x i8], align 1
  %m9 = alloca [1 x i8], align 1
  %m10 = alloca [1 x i8], align 1
  %m11 = alloca [1 x i8], align 1
  %v90 = alloca [4 x i8], align 4
  %v91 = alloca i32, align 4
  %t0 = call ptr @"??0Member@@QEAA@H@Z"(ptr %v90, i32 5)
  store i32 0, ptr @"?lg@@3HA", align 4
  %t1 = call ptr @"??0Member@@QEAA@H@Z"(ptr %m0, i32 5)
  %t2 = load i32, ptr %v90, align 4
  %t3 = load i32, ptr %m0, align 4
  %t4 = icmp eq i32 %t2, %t3
  br i1 %t4, label %L3, label %L1
L3:
  store i8 1, ptr %m1, align 1
  br label %L2
  br label %L1
L1:
  store i8 0, ptr %m1, align 1
  br label %L2
  br label %L2
L2:
  %t5 = load i8, ptr %m1, align 1
  %t6 = icmp ne i8 %t5, 0
  %t7 = call ptr @"??0Member@@QEAA@H@Z"(ptr %m2, i32 5)
  %t8 = load i32, ptr %m2, align 4
  %t9 = load i32, ptr %v90, align 4
  %t10 = icmp eq i32 %t8, %t9
  br i1 %t10, label %L6, label %L4
L6:
  store i8 1, ptr %m3, align 1
  br label %L5
  br label %L4
L4:
  store i8 0, ptr %m3, align 1
  br label %L5
  br label %L5
L5:
  %t11 = load i8, ptr %m3, align 1
  %t12 = icmp ne i8 %t11, 0
  %t13 = zext i1 %t12 to i32
  %t14 = mul nsw i32 %t13, 2
  %t15 = zext i1 %t6 to i32
  %t16 = add nsw i32 %t15, %t14
  %t17 = call ptr @"??0Member@@QEAA@H@Z"(ptr %m4, i32 5)
  %t18 = load i32, ptr %v90, align 4
  %t19 = load i32, ptr %m4, align 4
  %t20 = icmp eq i32 %t18, %t19
  br i1 %t20, label %L9, label %L7
L9:
  store i8 1, ptr %m5, align 1
  br label %L8
  br label %L7
L7:
  store i8 0, ptr %m5, align 1
  br label %L8
  br label %L8
L8:
  %t21 = load i8, ptr %m5, align 1
  %t22 = icmp eq i8 %t21, 0
  %t23 = zext i1 %t22 to i32
  %t24 = mul nsw i32 %t23, 4
  %t25 = add nsw i32 %t16, %t24
  %t26 = call ptr @"??0Member@@QEAA@H@Z"(ptr %m6, i32 4)
  %t27 = load i32, ptr %m6, align 4
  %t28 = load i32, ptr %v90, align 4
  %t29 = icmp eq i32 %t27, %t28
  br i1 %t29, label %L12, label %L10
L12:
  store i8 1, ptr %m7, align 1
  br label %L11
  br label %L10
L10:
  store i8 0, ptr %m7, align 1
  br label %L11
  br label %L11
L11:
  %t30 = load i8, ptr %m7, align 1
  %t31 = icmp ne i8 %t30, 0
  %t32 = zext i1 %t31 to i32
  %t33 = mul nsw i32 %t32, 8
  %t34 = add nsw i32 %t25, %t33
  call void @"??__MMember@@QEBA?AUstrong_ordering@std@@H@Z"(ptr %v90, ptr sret([1 x i8]) align 1 %m8, i32 11)
  %t36 = load i8, ptr %m8, align 1
  %t35 = icmp eq i8 %t36, -1
  %t37 = zext i1 %t35 to i32
  %t38 = mul nsw i32 %t37, 16
  %t39 = add nsw i32 %t34, %t38
  call void @"??__MMember@@QEBA?AUstrong_ordering@std@@H@Z"(ptr %v90, ptr sret([1 x i8]) align 1 %m9, i32 9)
  %t41 = load i8, ptr %m9, align 1
  %t40 = icmp eq i8 %t41, -1
  %t42 = zext i1 %t40 to i32
  %t43 = mul nsw i32 %t42, 32
  %t44 = add nsw i32 %t39, %t43
  call void @"??__MMember@@QEBA?AUstrong_ordering@std@@H@Z"(ptr %v90, ptr sret([1 x i8]) align 1 %m10, i32 11)
  %t46 = load i8, ptr %m10, align 1
  %t45 = icmp eq i8 %t46, -1
  %t47 = zext i1 %t45 to i32
  %t48 = mul nsw i32 %t47, 64
  %t49 = add nsw i32 %t44, %t48
  %t50 = load i32, ptr %v90, align 4
  %t51 = load i32, ptr %v90, align 4
  %t52 = icmp eq i32 %t50, %t51
  br i1 %t52, label %L15, label %L13
L15:
  store i8 1, ptr %m11, align 1
  br label %L14
  br label %L13
L13:
  store i8 0, ptr %m11, align 1
  br label %L14
  br label %L14
L14:
  %t53 = load i8, ptr %m11, align 1
  %t54 = icmp ne i8 %t53, 0
  %t55 = zext i1 %t54 to i32
  %t56 = mul nsw i32 %t55, 128
  %t57 = add nsw i32 %t49, %t56
  store i32 %t57, ptr %v91, align 4
  %t58 = load i32, ptr %v91, align 4
  %t59 = load i32, ptr @"?lg@@3HA", align 4
  %t60 = mul nsw i32 %t59, 256
  %t61 = add nsw i32 %t58, %t60
  ret i32 %t61
}

$"??$compared@UMember@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$compared@UFriend@@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [8 x i8], align 4
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [8 x i8], align 4
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [1 x i8], align 1
  %m9 = alloca [1 x i8], align 1
  %m10 = alloca [1 x i8], align 1
  %m11 = alloca [1 x i8], align 1
  %v90 = alloca [8 x i8], align 4
  %v91 = alloca i32, align 4
  %t0 = call ptr @"??0Friend@@QEAA@H@Z"(ptr %v90, i32 5)
  store i32 0, ptr @"?lg@@3HA", align 4
  %t1 = call ptr @"??0Friend@@QEAA@H@Z"(ptr %m0, i32 5)
  %t2 = load i32, ptr %v90, align 4
  %t3 = load i32, ptr %m0, align 4
  %t4 = icmp eq i32 %t2, %t3
  br i1 %t4, label %L3, label %L1
L3:
  %t5 = getelementptr inbounds i8, ptr %v90, i64 4
  %t6 = getelementptr inbounds i8, ptr %m0, i64 4
  %t7 = load i32, ptr %t5, align 4
  %t8 = load i32, ptr %t6, align 4
  %t9 = icmp eq i32 %t7, %t8
  br i1 %t9, label %L4, label %L1
L4:
  store i8 1, ptr %m1, align 1
  br label %L2
  br label %L1
L1:
  store i8 0, ptr %m1, align 1
  br label %L2
  br label %L2
L2:
  %t10 = load i8, ptr %m1, align 1
  %t11 = icmp ne i8 %t10, 0
  %t12 = call ptr @"??0Friend@@QEAA@H@Z"(ptr %m2, i32 5)
  %t13 = load i32, ptr %m2, align 4
  %t14 = load i32, ptr %v90, align 4
  %t15 = icmp eq i32 %t13, %t14
  br i1 %t15, label %L7, label %L5
L7:
  %t16 = getelementptr inbounds i8, ptr %m2, i64 4
  %t17 = getelementptr inbounds i8, ptr %v90, i64 4
  %t18 = load i32, ptr %t16, align 4
  %t19 = load i32, ptr %t17, align 4
  %t20 = icmp eq i32 %t18, %t19
  br i1 %t20, label %L8, label %L5
L8:
  store i8 1, ptr %m3, align 1
  br label %L6
  br label %L5
L5:
  store i8 0, ptr %m3, align 1
  br label %L6
  br label %L6
L6:
  %t21 = load i8, ptr %m3, align 1
  %t22 = icmp ne i8 %t21, 0
  %t23 = zext i1 %t22 to i32
  %t24 = mul nsw i32 %t23, 2
  %t25 = zext i1 %t11 to i32
  %t26 = add nsw i32 %t25, %t24
  %t27 = call ptr @"??0Friend@@QEAA@H@Z"(ptr %m4, i32 5)
  %t28 = load i32, ptr %v90, align 4
  %t29 = load i32, ptr %m4, align 4
  %t30 = icmp eq i32 %t28, %t29
  br i1 %t30, label %L11, label %L9
L11:
  %t31 = getelementptr inbounds i8, ptr %v90, i64 4
  %t32 = getelementptr inbounds i8, ptr %m4, i64 4
  %t33 = load i32, ptr %t31, align 4
  %t34 = load i32, ptr %t32, align 4
  %t35 = icmp eq i32 %t33, %t34
  br i1 %t35, label %L12, label %L9
L12:
  store i8 1, ptr %m5, align 1
  br label %L10
  br label %L9
L9:
  store i8 0, ptr %m5, align 1
  br label %L10
  br label %L10
L10:
  %t36 = load i8, ptr %m5, align 1
  %t37 = icmp eq i8 %t36, 0
  %t38 = zext i1 %t37 to i32
  %t39 = mul nsw i32 %t38, 4
  %t40 = add nsw i32 %t26, %t39
  %t41 = call ptr @"??0Friend@@QEAA@H@Z"(ptr %m6, i32 4)
  %t42 = load i32, ptr %m6, align 4
  %t43 = load i32, ptr %v90, align 4
  %t44 = icmp eq i32 %t42, %t43
  br i1 %t44, label %L15, label %L13
L15:
  %t45 = getelementptr inbounds i8, ptr %m6, i64 4
  %t46 = getelementptr inbounds i8, ptr %v90, i64 4
  %t47 = load i32, ptr %t45, align 4
  %t48 = load i32, ptr %t46, align 4
  %t49 = icmp eq i32 %t47, %t48
  br i1 %t49, label %L16, label %L13
L16:
  store i8 1, ptr %m7, align 1
  br label %L14
  br label %L13
L13:
  store i8 0, ptr %m7, align 1
  br label %L14
  br label %L14
L14:
  %t50 = load i8, ptr %m7, align 1
  %t51 = icmp ne i8 %t50, 0
  %t52 = zext i1 %t51 to i32
  %t53 = mul nsw i32 %t52, 8
  %t54 = add nsw i32 %t40, %t53
  call void @"??__MFriend@@QEBA?AUstrong_ordering@std@@H@Z"(ptr %v90, ptr sret([1 x i8]) align 1 %m8, i32 11)
  %t56 = load i8, ptr %m8, align 1
  %t55 = icmp eq i8 %t56, -1
  %t57 = zext i1 %t55 to i32
  %t58 = mul nsw i32 %t57, 16
  %t59 = add nsw i32 %t54, %t58
  call void @"??__MFriend@@QEBA?AUstrong_ordering@std@@H@Z"(ptr %v90, ptr sret([1 x i8]) align 1 %m9, i32 9)
  %t61 = load i8, ptr %m9, align 1
  %t60 = icmp eq i8 %t61, -1
  %t62 = zext i1 %t60 to i32
  %t63 = mul nsw i32 %t62, 32
  %t64 = add nsw i32 %t59, %t63
  call void @"??__MFriend@@QEBA?AUstrong_ordering@std@@H@Z"(ptr %v90, ptr sret([1 x i8]) align 1 %m10, i32 11)
  %t66 = load i8, ptr %m10, align 1
  %t65 = icmp eq i8 %t66, -1
  %t67 = zext i1 %t65 to i32
  %t68 = mul nsw i32 %t67, 64
  %t69 = add nsw i32 %t64, %t68
  %t70 = load i32, ptr %v90, align 4
  %t71 = load i32, ptr %v90, align 4
  %t72 = icmp eq i32 %t70, %t71
  br i1 %t72, label %L19, label %L17
L19:
  %t73 = getelementptr inbounds i8, ptr %v90, i64 4
  %t74 = getelementptr inbounds i8, ptr %v90, i64 4
  %t75 = load i32, ptr %t73, align 4
  %t76 = load i32, ptr %t74, align 4
  %t77 = icmp eq i32 %t75, %t76
  br i1 %t77, label %L20, label %L17
L20:
  store i8 1, ptr %m11, align 1
  br label %L18
  br label %L17
L17:
  store i8 0, ptr %m11, align 1
  br label %L18
  br label %L18
L18:
  %t78 = load i8, ptr %m11, align 1
  %t79 = icmp ne i8 %t78, 0
  %t80 = zext i1 %t79 to i32
  %t81 = mul nsw i32 %t80, 128
  %t82 = add nsw i32 %t69, %t81
  store i32 %t82, ptr %v91, align 4
  %t83 = load i32, ptr %v91, align 4
  %t84 = load i32, ptr @"?lg@@3HA", align 4
  %t85 = mul nsw i32 %t84, 256
  %t86 = add nsw i32 %t83, %t85
  ret i32 %t86
}

$"??$compared@UFriend@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$compared@U?$InTemplate@H@@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [1 x i8], align 1
  %m9 = alloca [1 x i8], align 1
  %m10 = alloca [1 x i8], align 1
  %m11 = alloca [1 x i8], align 1
  %v90 = alloca [4 x i8], align 4
  %v91 = alloca i32, align 4
  %t0 = call ptr @"??0?$InTemplate@H@@QEAA@H@Z"(ptr %v90, i32 5)
  store i32 0, ptr @"?lg@@3HA", align 4
  %t1 = call ptr @"??0?$InTemplate@H@@QEAA@H@Z"(ptr %m0, i32 5)
  %t2 = load i32, ptr %v90, align 4
  %t3 = load i32, ptr %m0, align 4
  %t4 = icmp eq i32 %t2, %t3
  br i1 %t4, label %L3, label %L1
L3:
  store i8 1, ptr %m1, align 1
  br label %L2
  br label %L1
L1:
  store i8 0, ptr %m1, align 1
  br label %L2
  br label %L2
L2:
  %t5 = load i8, ptr %m1, align 1
  %t6 = icmp ne i8 %t5, 0
  %t7 = call ptr @"??0?$InTemplate@H@@QEAA@H@Z"(ptr %m2, i32 5)
  %t8 = load i32, ptr %m2, align 4
  %t9 = load i32, ptr %v90, align 4
  %t10 = icmp eq i32 %t8, %t9
  br i1 %t10, label %L6, label %L4
L6:
  store i8 1, ptr %m3, align 1
  br label %L5
  br label %L4
L4:
  store i8 0, ptr %m3, align 1
  br label %L5
  br label %L5
L5:
  %t11 = load i8, ptr %m3, align 1
  %t12 = icmp ne i8 %t11, 0
  %t13 = zext i1 %t12 to i32
  %t14 = mul nsw i32 %t13, 2
  %t15 = zext i1 %t6 to i32
  %t16 = add nsw i32 %t15, %t14
  %t17 = call ptr @"??0?$InTemplate@H@@QEAA@H@Z"(ptr %m4, i32 5)
  %t18 = load i32, ptr %v90, align 4
  %t19 = load i32, ptr %m4, align 4
  %t20 = icmp eq i32 %t18, %t19
  br i1 %t20, label %L9, label %L7
L9:
  store i8 1, ptr %m5, align 1
  br label %L8
  br label %L7
L7:
  store i8 0, ptr %m5, align 1
  br label %L8
  br label %L8
L8:
  %t21 = load i8, ptr %m5, align 1
  %t22 = icmp eq i8 %t21, 0
  %t23 = zext i1 %t22 to i32
  %t24 = mul nsw i32 %t23, 4
  %t25 = add nsw i32 %t16, %t24
  %t26 = call ptr @"??0?$InTemplate@H@@QEAA@H@Z"(ptr %m6, i32 4)
  %t27 = load i32, ptr %m6, align 4
  %t28 = load i32, ptr %v90, align 4
  %t29 = icmp eq i32 %t27, %t28
  br i1 %t29, label %L12, label %L10
L12:
  store i8 1, ptr %m7, align 1
  br label %L11
  br label %L10
L10:
  store i8 0, ptr %m7, align 1
  br label %L11
  br label %L11
L11:
  %t30 = load i8, ptr %m7, align 1
  %t31 = icmp ne i8 %t30, 0
  %t32 = zext i1 %t31 to i32
  %t33 = mul nsw i32 %t32, 8
  %t34 = add nsw i32 %t25, %t33
  call void @"??__M?$InTemplate@H@@QEBA?AUstrong_ordering@std@@H@Z"(ptr %v90, ptr sret([1 x i8]) align 1 %m8, i32 11)
  %t36 = load i8, ptr %m8, align 1
  %t35 = icmp eq i8 %t36, -1
  %t37 = zext i1 %t35 to i32
  %t38 = mul nsw i32 %t37, 16
  %t39 = add nsw i32 %t34, %t38
  call void @"??__M?$InTemplate@H@@QEBA?AUstrong_ordering@std@@H@Z"(ptr %v90, ptr sret([1 x i8]) align 1 %m9, i32 9)
  %t41 = load i8, ptr %m9, align 1
  %t40 = icmp eq i8 %t41, -1
  %t42 = zext i1 %t40 to i32
  %t43 = mul nsw i32 %t42, 32
  %t44 = add nsw i32 %t39, %t43
  call void @"??__M?$InTemplate@H@@QEBA?AUstrong_ordering@std@@H@Z"(ptr %v90, ptr sret([1 x i8]) align 1 %m10, i32 11)
  %t46 = load i8, ptr %m10, align 1
  %t45 = icmp eq i8 %t46, -1
  %t47 = zext i1 %t45 to i32
  %t48 = mul nsw i32 %t47, 64
  %t49 = add nsw i32 %t44, %t48
  %t50 = load i32, ptr %v90, align 4
  %t51 = load i32, ptr %v90, align 4
  %t52 = icmp eq i32 %t50, %t51
  br i1 %t52, label %L15, label %L13
L15:
  store i8 1, ptr %m11, align 1
  br label %L14
  br label %L13
L13:
  store i8 0, ptr %m11, align 1
  br label %L14
  br label %L14
L14:
  %t53 = load i8, ptr %m11, align 1
  %t54 = icmp ne i8 %t53, 0
  %t55 = zext i1 %t54 to i32
  %t56 = mul nsw i32 %t55, 128
  %t57 = add nsw i32 %t49, %t56
  store i32 %t57, ptr %v91, align 4
  %t58 = load i32, ptr %v91, align 4
  %t59 = load i32, ptr @"?lg@@3HA", align 4
  %t60 = mul nsw i32 %t59, 256
  %t61 = add nsw i32 %t58, %t60
  ret i32 %t61
}

$"??$compared@U?$InTemplate@H@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$compared@UDerivedToo@@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [1 x i8], align 1
  %m9 = alloca [1 x i8], align 1
  %m10 = alloca [1 x i8], align 1
  %m11 = alloca [1 x i8], align 1
  %v90 = alloca [8 x i8], align 4
  %v91 = alloca i32, align 4
  %t0 = call ptr @"??0DerivedToo@@QEAA@H@Z"(ptr %v90, i32 5)
  store i32 0, ptr @"?lg@@3HA", align 4
  %t1 = call ptr @"??0?$InTemplate@H@@QEAA@H@Z"(ptr %m0, i32 5)
  %t2 = load i32, ptr %v90, align 4
  %t3 = load i32, ptr %m0, align 4
  %t4 = icmp eq i32 %t2, %t3
  br i1 %t4, label %L3, label %L1
L3:
  store i8 1, ptr %m1, align 1
  br label %L2
  br label %L1
L1:
  store i8 0, ptr %m1, align 1
  br label %L2
  br label %L2
L2:
  %t5 = load i8, ptr %m1, align 1
  %t6 = icmp ne i8 %t5, 0
  %t7 = call ptr @"??0?$InTemplate@H@@QEAA@H@Z"(ptr %m2, i32 5)
  %t8 = load i32, ptr %m2, align 4
  %t9 = load i32, ptr %v90, align 4
  %t10 = icmp eq i32 %t8, %t9
  br i1 %t10, label %L6, label %L4
L6:
  store i8 1, ptr %m3, align 1
  br label %L5
  br label %L4
L4:
  store i8 0, ptr %m3, align 1
  br label %L5
  br label %L5
L5:
  %t11 = load i8, ptr %m3, align 1
  %t12 = icmp ne i8 %t11, 0
  %t13 = zext i1 %t12 to i32
  %t14 = mul nsw i32 %t13, 2
  %t15 = zext i1 %t6 to i32
  %t16 = add nsw i32 %t15, %t14
  %t17 = call ptr @"??0?$InTemplate@H@@QEAA@H@Z"(ptr %m4, i32 5)
  %t18 = load i32, ptr %v90, align 4
  %t19 = load i32, ptr %m4, align 4
  %t20 = icmp eq i32 %t18, %t19
  br i1 %t20, label %L9, label %L7
L9:
  store i8 1, ptr %m5, align 1
  br label %L8
  br label %L7
L7:
  store i8 0, ptr %m5, align 1
  br label %L8
  br label %L8
L8:
  %t21 = load i8, ptr %m5, align 1
  %t22 = icmp eq i8 %t21, 0
  %t23 = zext i1 %t22 to i32
  %t24 = mul nsw i32 %t23, 4
  %t25 = add nsw i32 %t16, %t24
  %t26 = call ptr @"??0?$InTemplate@H@@QEAA@H@Z"(ptr %m6, i32 4)
  %t27 = load i32, ptr %m6, align 4
  %t28 = load i32, ptr %v90, align 4
  %t29 = icmp eq i32 %t27, %t28
  br i1 %t29, label %L12, label %L10
L12:
  store i8 1, ptr %m7, align 1
  br label %L11
  br label %L10
L10:
  store i8 0, ptr %m7, align 1
  br label %L11
  br label %L11
L11:
  %t30 = load i8, ptr %m7, align 1
  %t31 = icmp ne i8 %t30, 0
  %t32 = zext i1 %t31 to i32
  %t33 = mul nsw i32 %t32, 8
  %t34 = add nsw i32 %t25, %t33
  call void @"??__M?$InTemplate@H@@QEBA?AUstrong_ordering@std@@H@Z"(ptr %v90, ptr sret([1 x i8]) align 1 %m8, i32 11)
  %t36 = load i8, ptr %m8, align 1
  %t35 = icmp eq i8 %t36, -1
  %t37 = zext i1 %t35 to i32
  %t38 = mul nsw i32 %t37, 16
  %t39 = add nsw i32 %t34, %t38
  call void @"??__M?$InTemplate@H@@QEBA?AUstrong_ordering@std@@H@Z"(ptr %v90, ptr sret([1 x i8]) align 1 %m9, i32 9)
  %t41 = load i8, ptr %m9, align 1
  %t40 = icmp eq i8 %t41, -1
  %t42 = zext i1 %t40 to i32
  %t43 = mul nsw i32 %t42, 32
  %t44 = add nsw i32 %t39, %t43
  call void @"??__M?$InTemplate@H@@QEBA?AUstrong_ordering@std@@H@Z"(ptr %v90, ptr sret([1 x i8]) align 1 %m10, i32 11)
  %t46 = load i8, ptr %m10, align 1
  %t45 = icmp eq i8 %t46, -1
  %t47 = zext i1 %t45 to i32
  %t48 = mul nsw i32 %t47, 64
  %t49 = add nsw i32 %t44, %t48
  %t50 = load i32, ptr %v90, align 4
  %t51 = load i32, ptr %v90, align 4
  %t52 = icmp eq i32 %t50, %t51
  br i1 %t52, label %L15, label %L13
L15:
  store i8 1, ptr %m11, align 1
  br label %L14
  br label %L13
L13:
  store i8 0, ptr %m11, align 1
  br label %L14
  br label %L14
L14:
  %t53 = load i8, ptr %m11, align 1
  %t54 = icmp ne i8 %t53, 0
  %t55 = zext i1 %t54 to i32
  %t56 = mul nsw i32 %t55, 128
  %t57 = add nsw i32 %t49, %t56
  store i32 %t57, ptr %v91, align 4
  %t58 = load i32, ptr %v91, align 4
  %t59 = load i32, ptr @"?lg@@3HA", align 4
  %t60 = mul nsw i32 %t59, 256
  %t61 = add nsw i32 %t58, %t60
  ret i32 %t61
}

$"??$compared@UDerivedToo@@@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$InTemplate@H@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v70 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v70, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v70, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr @"?lg@@3HA", align 4
  %t4 = mul nsw i32 %t3, 3
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr @"?lg@@3HA", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$InTemplate@H@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??__M?$InTemplate@H@@QEBA?AUstrong_ordering@std@@H@Z"(ptr %this, ptr sret([1 x i8]) align 1 %ret, i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v75 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v75, align 4
  %t0 = load i32, ptr @"?lg@@3HA", align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr @"?lg@@3HA", align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 2
  %t6 = load i32, ptr %v75, align 4
  %t7 = icmp slt i32 %t5, %t6
  %t8 = icmp sgt i32 %t5, %t6
  %t9 = zext i1 %t7 to i8
  %t10 = zext i1 %t8 to i8
  %t11 = sub i8 %t10, %t9
  store i8 %t11, ptr %m0, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %m0, i64 1, i1 false)
  ret void
}

$"??__M?$InTemplate@H@@QEBA?AUstrong_ordering@std@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0DerivedToo@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v85 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v85, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v85, align 4
  %t2 = call ptr @"??0?$InTemplate@H@@QEAA@H@Z"(ptr %t0, i32 %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  store i32 3, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0DerivedToo@@QEAA@H@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

