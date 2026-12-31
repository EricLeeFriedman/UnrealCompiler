target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?done@?A0x74C3D617@@3IA" = internal global i32 0, align 4

define dso_local i32 @"?taken@@YAIXZ"() {
L0:
  %v62 = alloca i32, align 4
  %t0 = load i32, ptr @"?done@?A0x74C3D617@@3IA", align 4
  store i32 %t0, ptr %v62, align 4
  store i32 0, ptr @"?done@?A0x74C3D617@@3IA", align 4
  %t1 = load i32, ptr %v62, align 4
  ret i32 %t1
}

define dso_local i32 @"?written@@YAIXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v64 = alloca i32, align 4
  %t0 = call ptr @"??0U@?A0x74C3D617@@QEAA@H@Z"(ptr %m1, i32 1)
  %t1 = call ptr @"??0T@?A0x74C3D617@@QEAA@AEBUU@?A0x74C3D617@@@Z"(ptr %m0, ptr %m1)
  %t2 = load i32, ptr %m0, align 4
  store i32 %t2, ptr %v64, align 4
  call void @"??1T@?A0x74C3D617@@QEAA@XZ"(ptr %m0)
  call void @"??1U@?A0x74C3D617@@QEAA@XZ"(ptr %m1)
  %t3 = call i32 @"?taken@@YAIXZ"()
  %t4 = load i32, ptr %v64, align 4
  %t5 = add i32 %t3, %t4
  ret i32 %t5
}

define dso_local i32 @"?converted@@YAIXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v66 = alloca i32, align 4
  %t0 = call ptr @"??0U@?A0x74C3D617@@QEAA@H@Z"(ptr %m1, i32 1)
  %t1 = call ptr @"??0T@?A0x74C3D617@@QEAA@AEBUU@?A0x74C3D617@@@Z"(ptr %m0, ptr %m1)
  %t2 = call i32 @"?by_reference@?A0x74C3D617@@YAHAEBUT@?A0x74C3D617@@@Z"(ptr %m0)
  store i32 %t2, ptr %v66, align 4
  call void @"??1T@?A0x74C3D617@@QEAA@XZ"(ptr %m0)
  call void @"??1U@?A0x74C3D617@@QEAA@XZ"(ptr %m1)
  %t3 = call i32 @"?taken@@YAIXZ"()
  %t4 = load i32, ptr %v66, align 4
  %t5 = add i32 %t3, %t4
  ret i32 %t5
}

define dso_local i32 @"?listed@@YAIXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v68 = alloca i32, align 4
  %t0 = call ptr @"??0U@?A0x74C3D617@@QEAA@H@Z"(ptr %m1, i32 1)
  %t1 = call ptr @"??0T@?A0x74C3D617@@QEAA@AEBUU@?A0x74C3D617@@@Z"(ptr %m0, ptr %m1)
  %t2 = load i32, ptr %m0, align 4
  store i32 %t2, ptr %v68, align 4
  call void @"??1T@?A0x74C3D617@@QEAA@XZ"(ptr %m0)
  call void @"??1U@?A0x74C3D617@@QEAA@XZ"(ptr %m1)
  %t3 = call i32 @"?taken@@YAIXZ"()
  %t4 = load i32, ptr %v68, align 4
  %t5 = add i32 %t3, %t4
  ret i32 %t5
}

define dso_local i32 @"?cast@@YAIXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v70 = alloca i32, align 4
  %t0 = call ptr @"??0U@?A0x74C3D617@@QEAA@H@Z"(ptr %m1, i32 1)
  %t1 = call ptr @"??0T@?A0x74C3D617@@QEAA@AEBUU@?A0x74C3D617@@@Z"(ptr %m0, ptr %m1)
  %t2 = load i32, ptr %m0, align 4
  store i32 %t2, ptr %v70, align 4
  call void @"??1T@?A0x74C3D617@@QEAA@XZ"(ptr %m0)
  call void @"??1U@?A0x74C3D617@@QEAA@XZ"(ptr %m1)
  %t3 = call i32 @"?taken@@YAIXZ"()
  %t4 = load i32, ptr %v70, align 4
  %t5 = add i32 %t3, %t4
  ret i32 %t5
}

define dso_local i32 @"?conversion@@YAIXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %v72 = alloca i32, align 4
  call void @"??BW@?A0x74C3D617@@QEBA?AUU@?A0x74C3D617@@XZ"(ptr %m1, ptr sret([4 x i8]) align 4 %m0)
  %t0 = load i32, ptr %m0, align 4
  store i32 %t0, ptr %v72, align 4
  call void @"??1U@?A0x74C3D617@@QEAA@XZ"(ptr %m0)
  call void @"??1W@?A0x74C3D617@@QEAA@XZ"(ptr %m1)
  %t1 = call i32 @"?taken@@YAIXZ"()
  %t2 = load i32, ptr %v72, align 4
  %t3 = add i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?referred@@YAIXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v74 = alloca ptr, align 8
  %t0 = call ptr @"??0U@?A0x74C3D617@@QEAA@H@Z"(ptr %m1, i32 1)
  %t1 = call ptr @"??0T@?A0x74C3D617@@QEAA@AEBUU@?A0x74C3D617@@@Z"(ptr %m0, ptr %m1)
  store ptr %m0, ptr %v74, align 8
  call void @"??1U@?A0x74C3D617@@QEAA@XZ"(ptr %m1)
  %t2 = load ptr, ptr %v74, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 8
  call void @"?note@?A0x74C3D617@@YAXI@Z"(i32 %t4)
  call void @"??1T@?A0x74C3D617@@QEAA@XZ"(ptr %m0)
  %t5 = call i32 @"?taken@@YAIXZ"()
  ret i32 %t5
}

define dso_local i32 @"?part_referred@@YAIXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [20 x i8], align 4
  %v76 = alloca ptr, align 8
  %t0 = call ptr @"??0U@?A0x74C3D617@@QEAA@H@Z"(ptr %m0, i32 1)
  call void @"?make@?A0x74C3D617@@YA?AUItems@?A0x74C3D617@@AEBUU@?A0x74C3D617@@@Z"(ptr sret([20 x i8]) align 4 %m1, ptr %m0)
  %t1 = getelementptr inbounds i8, ptr %m1, i64 4
  %t2 = sext i32 2 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  store ptr %t4, ptr %v76, align 8
  call void @"??1U@?A0x74C3D617@@QEAA@XZ"(ptr %m0)
  %t5 = load ptr, ptr %v76, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t6, 8
  call void @"?note@?A0x74C3D617@@YAXI@Z"(i32 %t7)
  call void @"??1Items@?A0x74C3D617@@QEAA@XZ"(ptr %m1)
  %t8 = call i32 @"?taken@@YAIXZ"()
  ret i32 %t8
}

define dso_local i32 @"?member_referred@@YAIXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [20 x i8], align 4
  %v78 = alloca ptr, align 8
  call void @"?note@?A0x74C3D617@@YAXI@Z"(i32 9)
  %t0 = call ptr @"??0U@?A0x74C3D617@@QEAA@H@Z"(ptr %m0, i32 1)
  call void @"?make@?A0x74C3D617@@YA?AUItems@?A0x74C3D617@@AEBUU@?A0x74C3D617@@@Z"(ptr sret([20 x i8]) align 4 %m1, ptr %m0)
  %t1 = getelementptr inbounds i8, ptr %m1, i64 16
  store ptr %t1, ptr %v78, align 8
  call void @"??1U@?A0x74C3D617@@QEAA@XZ"(ptr %m0)
  %t2 = load ptr, ptr %v78, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 8
  call void @"?note@?A0x74C3D617@@YAXI@Z"(i32 %t4)
  call void @"??1Items@?A0x74C3D617@@QEAA@XZ"(ptr %m1)
  %t5 = call i32 @"?taken@@YAIXZ"()
  ret i32 %t5
}

define dso_local i32 @"?passed_on@@YAIXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v80 = alloca ptr, align 8
  %t0 = call ptr @"??0T@?A0x74C3D617@@QEAA@H@Z"(ptr %m0, i32 1)
  %t1 = call ptr @"?passed@?A0x74C3D617@@YA$$QEAUT@?A0x74C3D617@@$$QEAU1?A0x74C3D617@@@Z"(ptr %m0)
  store ptr %t1, ptr %v80, align 8
  call void @"??1T@?A0x74C3D617@@QEAA@XZ"(ptr %m0)
  call void @"?note@?A0x74C3D617@@YAXI@Z"(i32 8)
  %t2 = load ptr, ptr %v80, align 8
  %t3 = call i32 @"?taken@@YAIXZ"()
  ret i32 %t3
}

define dso_local i32 @"?looped@@YAIXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [20 x i8], align 4
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %v82 = alloca i32, align 4
  %t0 = call ptr @"??0U@?A0x74C3D617@@QEAA@H@Z"(ptr %m0, i32 1)
  call void @"?make@?A0x74C3D617@@YA?AUItems@?A0x74C3D617@@AEBUU@?A0x74C3D617@@@Z"(ptr sret([20 x i8]) align 4 %m1, ptr %m0)
  %t1 = getelementptr inbounds i8, ptr %m1, i64 4
  call void @"??1U@?A0x74C3D617@@QEAA@XZ"(ptr %m0)
  store ptr %t1, ptr %m2, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 12
  store ptr %t2, ptr %m3, align 8
  br label %L1
L1:
  %t3 = load ptr, ptr %m2, align 8
  %t4 = load ptr, ptr %m3, align 8
  %t5 = icmp ne ptr %t3, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load ptr, ptr %m2, align 8
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %v82, align 4
  %t8 = load i32, ptr %v82, align 4
  %t9 = add nsw i32 %t8, 8
  call void @"?note@?A0x74C3D617@@YAXI@Z"(i32 %t9)
  br label %L3
L3:
  %t10 = load ptr, ptr %m2, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 4
  store ptr %t11, ptr %m2, align 8
  br label %L1
L4:
  call void @"??1Items@?A0x74C3D617@@QEAA@XZ"(ptr %m1)
  %t12 = call i32 @"?taken@@YAIXZ"()
  ret i32 %t12
}

define dso_local i32 @"?looped_after@@YAIXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [20 x i8], align 4
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %v84 = alloca ptr, align 8
  %t0 = call ptr @"??0U@?A0x74C3D617@@QEAA@H@Z"(ptr %m0, i32 1)
  call void @"?make@?A0x74C3D617@@YA?AUItems@?A0x74C3D617@@AEBUU@?A0x74C3D617@@@Z"(ptr sret([20 x i8]) align 4 %m1, ptr %m0)
  %t1 = call ptr @"?same@?A0x74C3D617@@YAAEBUItems@?A0x74C3D617@@AEBU1?A0x74C3D617@@@Z"(ptr %m1)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  call void @"??1Items@?A0x74C3D617@@QEAA@XZ"(ptr %m1)
  call void @"??1U@?A0x74C3D617@@QEAA@XZ"(ptr %m0)
  store ptr %t2, ptr %m2, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 12
  store ptr %t3, ptr %m3, align 8
  br label %L1
L1:
  %t4 = load ptr, ptr %m2, align 8
  %t5 = load ptr, ptr %m3, align 8
  %t6 = icmp ne ptr %t4, %t5
  br i1 %t6, label %L2, label %L4
L2:
  %t7 = load ptr, ptr %m2, align 8
  store ptr %t7, ptr %v84, align 8
  call void @"?note@?A0x74C3D617@@YAXI@Z"(i32 8)
  %t8 = load ptr, ptr %v84, align 8
  br label %L4
L3:
  %t9 = load ptr, ptr %m2, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  store ptr %t10, ptr %m2, align 8
  br label %L1
L4:
  %t11 = call i32 @"?taken@@YAIXZ"()
  ret i32 %t11
}

define dso_local i32 @"?looped_chosen@@YAI_N@Z"(i1 zeroext %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  store i8 0, ptr %m1, align 1
  %m2 = alloca [20 x i8], align 4
  %m3 = alloca [1 x i8], align 1
  store i8 0, ptr %m3, align 1
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [1 x i8], align 1
  store i8 0, ptr %m5, align 1
  %m6 = alloca [20 x i8], align 4
  %m7 = alloca [1 x i8], align 1
  store i8 0, ptr %m7, align 1
  %m8 = alloca [1 x i8], align 1
  store i8 0, ptr %m8, align 1
  %m9 = alloca [1 x i8], align 1
  store i8 0, ptr %m9, align 1
  %m10 = alloca [1 x i8], align 1
  store i8 0, ptr %m10, align 1
  %m11 = alloca [1 x i8], align 1
  store i8 0, ptr %m11, align 1
  %m12 = alloca [1 x i8], align 1
  store i8 0, ptr %m12, align 1
  %m13 = alloca [1 x i8], align 1
  store i8 0, ptr %m13, align 1
  %m14 = alloca [1 x i8], align 1
  store i8 0, ptr %m14, align 1
  %m15 = alloca [1 x i8], align 1
  store i8 0, ptr %m15, align 1
  %m16 = alloca [8 x i8], align 8
  %m17 = alloca [8 x i8], align 8
  %v85 = alloca i8, align 1
  %v87 = alloca i32, align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v85, align 1
  %t1 = load i8, ptr %v85, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = call ptr @"??0U@?A0x74C3D617@@QEAA@H@Z"(ptr %m0, i32 1)
  store i8 1, ptr %m1, align 1
  call void @"?make@?A0x74C3D617@@YA?AUItems@?A0x74C3D617@@AEBUU@?A0x74C3D617@@@Z"(ptr sret([20 x i8]) align 4 %m2, ptr %m0)
  store i8 1, ptr %m3, align 1
  %t4 = getelementptr inbounds i8, ptr %m2, i64 4
  br label %L3
L2:
  %t5 = call ptr @"??0U@?A0x74C3D617@@QEAA@H@Z"(ptr %m4, i32 2)
  store i8 1, ptr %m5, align 1
  call void @"?make@?A0x74C3D617@@YA?AUItems@?A0x74C3D617@@AEBUU@?A0x74C3D617@@@Z"(ptr sret([20 x i8]) align 4 %m6, ptr %m4)
  store i8 1, ptr %m7, align 1
  %t6 = getelementptr inbounds i8, ptr %m6, i64 4
  br label %L3
L3:
  %t7 = phi ptr [ %t4, %L1 ], [ %t6, %L2 ]
  %t10 = ptrtoint ptr %t7 to i64
  %t11 = ptrtoint ptr %m0 to i64
  %t8 = sub i64 %t10, %t11
  %t9 = icmp ult i64 %t8, 4
  %t13 = load i8, ptr %m1, align 1
  %t12 = icmp ne i8 %t13, 0
  store i8 0, ptr %m1, align 1
  %t14 = and i1 %t12, %t9
  %t15 = xor i1 %t9, true
  %t16 = and i1 %t12, %t15
  %t17 = zext i1 %t14 to i8
  %t18 = zext i1 %t16 to i8
  store i8 %t17, ptr %m8, align 1
  store i8 %t18, ptr %m9, align 1
  %t21 = ptrtoint ptr %t7 to i64
  %t22 = ptrtoint ptr %m2 to i64
  %t19 = sub i64 %t21, %t22
  %t20 = icmp ult i64 %t19, 20
  %t24 = load i8, ptr %m3, align 1
  %t23 = icmp ne i8 %t24, 0
  store i8 0, ptr %m3, align 1
  %t25 = and i1 %t23, %t20
  %t26 = xor i1 %t20, true
  %t27 = and i1 %t23, %t26
  %t28 = zext i1 %t25 to i8
  %t29 = zext i1 %t27 to i8
  store i8 %t28, ptr %m10, align 1
  store i8 %t29, ptr %m11, align 1
  %t32 = ptrtoint ptr %t7 to i64
  %t33 = ptrtoint ptr %m4 to i64
  %t30 = sub i64 %t32, %t33
  %t31 = icmp ult i64 %t30, 4
  %t35 = load i8, ptr %m5, align 1
  %t34 = icmp ne i8 %t35, 0
  store i8 0, ptr %m5, align 1
  %t36 = and i1 %t34, %t31
  %t37 = xor i1 %t31, true
  %t38 = and i1 %t34, %t37
  %t39 = zext i1 %t36 to i8
  %t40 = zext i1 %t38 to i8
  store i8 %t39, ptr %m12, align 1
  store i8 %t40, ptr %m13, align 1
  %t43 = ptrtoint ptr %t7 to i64
  %t44 = ptrtoint ptr %m6 to i64
  %t41 = sub i64 %t43, %t44
  %t42 = icmp ult i64 %t41, 20
  %t46 = load i8, ptr %m7, align 1
  %t45 = icmp ne i8 %t46, 0
  store i8 0, ptr %m7, align 1
  %t47 = and i1 %t45, %t42
  %t48 = xor i1 %t42, true
  %t49 = and i1 %t45, %t48
  %t50 = zext i1 %t47 to i8
  %t51 = zext i1 %t49 to i8
  store i8 %t50, ptr %m14, align 1
  store i8 %t51, ptr %m15, align 1
  %t52 = load i8, ptr %m15, align 1
  %t53 = icmp ne i8 %t52, 0
  br i1 %t53, label %L4, label %L5
L4:
  call void @"??1Items@?A0x74C3D617@@QEAA@XZ"(ptr %m6)
  store i8 0, ptr %m15, align 1
  br label %L5
L5:
  %t54 = load i8, ptr %m13, align 1
  %t55 = icmp ne i8 %t54, 0
  br i1 %t55, label %L6, label %L7
L6:
  call void @"??1U@?A0x74C3D617@@QEAA@XZ"(ptr %m4)
  store i8 0, ptr %m13, align 1
  br label %L7
L7:
  %t56 = load i8, ptr %m11, align 1
  %t57 = icmp ne i8 %t56, 0
  br i1 %t57, label %L8, label %L9
L8:
  call void @"??1Items@?A0x74C3D617@@QEAA@XZ"(ptr %m2)
  store i8 0, ptr %m11, align 1
  br label %L9
L9:
  %t58 = load i8, ptr %m9, align 1
  %t59 = icmp ne i8 %t58, 0
  br i1 %t59, label %L10, label %L11
L10:
  call void @"??1U@?A0x74C3D617@@QEAA@XZ"(ptr %m0)
  store i8 0, ptr %m9, align 1
  br label %L11
L11:
  store ptr %t7, ptr %m16, align 8
  %t60 = getelementptr inbounds i8, ptr %t7, i64 12
  store ptr %t60, ptr %m17, align 8
  br label %L12
L12:
  %t61 = load ptr, ptr %m16, align 8
  %t62 = load ptr, ptr %m17, align 8
  %t63 = icmp ne ptr %t61, %t62
  br i1 %t63, label %L13, label %L15
L13:
  %t64 = load ptr, ptr %m16, align 8
  %t65 = load i32, ptr %t64, align 4
  store i32 %t65, ptr %v87, align 4
  %t66 = load i32, ptr %v87, align 4
  %t67 = add nsw i32 %t66, 8
  call void @"?note@?A0x74C3D617@@YAXI@Z"(i32 %t67)
  br label %L14
L14:
  %t68 = load ptr, ptr %m16, align 8
  %t69 = getelementptr inbounds i8, ptr %t68, i64 4
  store ptr %t69, ptr %m16, align 8
  br label %L12
L15:
  %t70 = load i8, ptr %m14, align 1
  %t71 = icmp ne i8 %t70, 0
  br i1 %t71, label %L16, label %L17
L16:
  call void @"??1Items@?A0x74C3D617@@QEAA@XZ"(ptr %m6)
  store i8 0, ptr %m14, align 1
  br label %L17
L17:
  %t72 = load i8, ptr %m12, align 1
  %t73 = icmp ne i8 %t72, 0
  br i1 %t73, label %L18, label %L19
L18:
  call void @"??1U@?A0x74C3D617@@QEAA@XZ"(ptr %m4)
  store i8 0, ptr %m12, align 1
  br label %L19
L19:
  %t74 = load i8, ptr %m10, align 1
  %t75 = icmp ne i8 %t74, 0
  br i1 %t75, label %L20, label %L21
L20:
  call void @"??1Items@?A0x74C3D617@@QEAA@XZ"(ptr %m2)
  store i8 0, ptr %m10, align 1
  br label %L21
L21:
  %t76 = load i8, ptr %m8, align 1
  %t77 = icmp ne i8 %t76, 0
  br i1 %t77, label %L22, label %L23
L22:
  call void @"??1U@?A0x74C3D617@@QEAA@XZ"(ptr %m0)
  store i8 0, ptr %m8, align 1
  br label %L23
L23:
  %t78 = call i32 @"?taken@@YAIXZ"()
  ret i32 %t78
}

define dso_local i32 @"?held_in_a_list@@YAIXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v89 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  %t0 = call ptr @"??0U@?A0x74C3D617@@QEAA@H@Z"(ptr %m2, i32 1)
  %t1 = call ptr @"??0T@?A0x74C3D617@@QEAA@AEBUU@?A0x74C3D617@@@Z"(ptr %m1, ptr %m2)
  store ptr %m1, ptr %m0, align 8
  store ptr %m0, ptr %v89, align 8
  call void @"??1U@?A0x74C3D617@@QEAA@XZ"(ptr %m2)
  %t2 = load ptr, ptr %v89, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 8
  call void @"?note@?A0x74C3D617@@YAXI@Z"(i32 %t5)
  call void @"??1Held@?A0x74C3D617@@QEAA@XZ"(ptr %m0)
  call void @"??1T@?A0x74C3D617@@QEAA@XZ"(ptr %m1)
  %t6 = call i32 @"?taken@@YAIXZ"()
  ret i32 %t6
}

define dso_local i32 @"?argument_in_a_list@@YAIXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %v91 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  %t0 = call ptr @"??0T@?A0x74C3D617@@QEAA@H@Z"(ptr %m1, i32 1)
  store ptr %m1, ptr %m0, align 8
  %t1 = call ptr @"??0V@?A0x74C3D617@@QEAA@AEBUHeld@?A0x74C3D617@@@Z"(ptr %v91, ptr %m0)
  call void @"??1Held@?A0x74C3D617@@QEAA@XZ"(ptr %m0)
  call void @"??1T@?A0x74C3D617@@QEAA@XZ"(ptr %m1)
  %t2 = load i32, ptr %v91, align 4
  %t3 = add nsw i32 %t2, 8
  call void @"?note@?A0x74C3D617@@YAXI@Z"(i32 %t3)
  call void @"??1V@?A0x74C3D617@@QEAA@XZ"(ptr %v91)
  %t4 = call i32 @"?taken@@YAIXZ"()
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v93 = alloca i32, align 4
  %v94 = alloca [14 x i32], align 4
  %v95 = alloca i32, align 4
  store i32 17, ptr %v93, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v94, i8 0, i64 56, i1 false)
  %t0 = call i32 @"?written@@YAIXZ"()
  store i32 %t0, ptr %v94, align 4
  %t1 = getelementptr inbounds i8, ptr %v94, i64 4
  %t2 = call i32 @"?converted@@YAIXZ"()
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %v94, i64 8
  %t4 = call i32 @"?listed@@YAIXZ"()
  store i32 %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %v94, i64 12
  %t6 = call i32 @"?cast@@YAIXZ"()
  store i32 %t6, ptr %t5, align 4
  %t7 = getelementptr inbounds i8, ptr %v94, i64 16
  %t8 = call i32 @"?conversion@@YAIXZ"()
  store i32 %t8, ptr %t7, align 4
  %t9 = getelementptr inbounds i8, ptr %v94, i64 20
  %t10 = call i32 @"?referred@@YAIXZ"()
  store i32 %t10, ptr %t9, align 4
  %t11 = getelementptr inbounds i8, ptr %v94, i64 24
  %t12 = call i32 @"?part_referred@@YAIXZ"()
  store i32 %t12, ptr %t11, align 4
  %t13 = getelementptr inbounds i8, ptr %v94, i64 28
  %t14 = call i32 @"?member_referred@@YAIXZ"()
  store i32 %t14, ptr %t13, align 4
  %t15 = getelementptr inbounds i8, ptr %v94, i64 32
  %t16 = call i32 @"?passed_on@@YAIXZ"()
  store i32 %t16, ptr %t15, align 4
  %t17 = getelementptr inbounds i8, ptr %v94, i64 36
  %t18 = call i32 @"?looped@@YAIXZ"()
  store i32 %t18, ptr %t17, align 4
  %t19 = getelementptr inbounds i8, ptr %v94, i64 40
  %t20 = call i32 @"?looped_after@@YAIXZ"()
  store i32 %t20, ptr %t19, align 4
  %t21 = getelementptr inbounds i8, ptr %v94, i64 44
  %t22 = call i32 @"?looped_chosen@@YAI_N@Z"(i1 zeroext true)
  store i32 %t22, ptr %t21, align 4
  %t23 = getelementptr inbounds i8, ptr %v94, i64 48
  %t24 = call i32 @"?held_in_a_list@@YAIXZ"()
  store i32 %t24, ptr %t23, align 4
  %t25 = getelementptr inbounds i8, ptr %v94, i64 52
  %t26 = call i32 @"?argument_in_a_list@@YAIXZ"()
  store i32 %t26, ptr %t25, align 4
  store ptr %v94, ptr %m0, align 8
  %t27 = getelementptr inbounds i8, ptr %v94, i64 56
  store ptr %t27, ptr %m1, align 8
  br label %L1
L1:
  %t28 = load ptr, ptr %m0, align 8
  %t29 = load ptr, ptr %m1, align 8
  %t30 = icmp ne ptr %t28, %t29
  br i1 %t30, label %L2, label %L4
L2:
  %t31 = load ptr, ptr %m0, align 8
  %t32 = load i32, ptr %t31, align 4
  store i32 %t32, ptr %v95, align 4
  %t33 = load i32, ptr %v93, align 4
  %t34 = mul i32 %t33, 31
  %t35 = load i32, ptr %v95, align 4
  %t36 = add i32 %t34, %t35
  store i32 %t36, ptr %v93, align 4
  br label %L3
L3:
  %t37 = load ptr, ptr %m0, align 8
  %t38 = getelementptr inbounds i8, ptr %t37, i64 4
  store ptr %t38, ptr %m0, align 8
  br label %L1
L4:
  %t39 = load i32, ptr %v93, align 4
  %t40 = and i32 %t39, 2147483647
  ret i32 %t40
}

define internal ptr @"??0U@?A0x74C3D617@@QEAA@H@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v18, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v18, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

define internal ptr @"??0T@?A0x74C3D617@@QEAA@AEBUU@?A0x74C3D617@@@Z"(ptr %this, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v24, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

define internal void @"??1T@?A0x74C3D617@@QEAA@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?note@?A0x74C3D617@@YAXI@Z"(i32 2)
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

define internal void @"??1U@?A0x74C3D617@@QEAA@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?note@?A0x74C3D617@@YAXI@Z"(i32 1)
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

define internal i32 @"?by_reference@?A0x74C3D617@@YAHAEBUT@?A0x74C3D617@@@Z"(ptr %a0) {
L0:
  %v57 = alloca ptr, align 8
  store ptr %a0, ptr %v57, align 8
  %t0 = load ptr, ptr %v57, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal void @"??BW@?A0x74C3D617@@QEBA?AUU@?A0x74C3D617@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0U@?A0x74C3D617@@QEAA@H@Z"(ptr %ret, i32 7)
  ret void
}

define internal void @"??1W@?A0x74C3D617@@QEAA@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?note@?A0x74C3D617@@YAXI@Z"(i32 3)
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

define internal void @"?note@?A0x74C3D617@@YAXI@Z"(i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr @"?done@?A0x74C3D617@@3IA", align 4
  %t1 = mul i32 %t0, 16
  %t2 = load i32, ptr %v13, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?done@?A0x74C3D617@@3IA", align 4
  ret void
}

define internal void @"?make@?A0x74C3D617@@YA?AUItems@?A0x74C3D617@@AEBUU@?A0x74C3D617@@@Z"(ptr sret([20 x i8]) align 4 %ret, ptr %a0) {
L0:
  %v53 = alloca ptr, align 8
  store ptr %a0, ptr %v53, align 8
  %t0 = load ptr, ptr %v53, align 8
  %t1 = call ptr @"??0Items@?A0x74C3D617@@QEAA@AEBUU@?A0x74C3D617@@@Z"(ptr %ret, ptr %t0)
  ret void
}

define internal void @"??1Items@?A0x74C3D617@@QEAA@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?note@?A0x74C3D617@@YAXI@Z"(i32 5)
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  call void @"??1T@?A0x74C3D617@@QEAA@XZ"(ptr %t1)
  ret void
}

define internal ptr @"??0T@?A0x74C3D617@@QEAA@H@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v26, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v26, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

define internal ptr @"?passed@?A0x74C3D617@@YA$$QEAUT@?A0x74C3D617@@$$QEAU1?A0x74C3D617@@@Z"(ptr %a0) {
L0:
  %v59 = alloca ptr, align 8
  store ptr %a0, ptr %v59, align 8
  %t0 = load ptr, ptr %v59, align 8
  ret ptr %t0
}

define internal ptr @"?same@?A0x74C3D617@@YAAEBUItems@?A0x74C3D617@@AEBU1?A0x74C3D617@@@Z"(ptr %a0) {
L0:
  %v55 = alloca ptr, align 8
  store ptr %a0, ptr %v55, align 8
  %t0 = load ptr, ptr %v55, align 8
  ret ptr %t0
}

define internal void @"??1Held@?A0x74C3D617@@QEAA@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?note@?A0x74C3D617@@YAXI@Z"(i32 6)
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

define internal ptr @"??0V@?A0x74C3D617@@QEAA@AEBUHeld@?A0x74C3D617@@@Z"(ptr %this, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v50, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v50, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

define internal void @"??1V@?A0x74C3D617@@QEAA@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?note@?A0x74C3D617@@YAXI@Z"(i32 7)
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

define internal ptr @"??0Items@?A0x74C3D617@@QEAA@AEBUU@?A0x74C3D617@@@Z"(ptr %this, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v40, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t4, i8 0, i64 12, i1 false)
  store i32 1, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  store i32 2, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %t4, i64 8
  store i32 3, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %t1, i64 16
  %t8 = call ptr @"??0T@?A0x74C3D617@@QEAA@H@Z"(ptr %t7, i32 4)
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

