target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"??H@YAHUA@@J@Z"(i32 %a0, i32 %a1) {
L0:
  %v21 = alloca [4 x i8], align 4
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v21, align 4
  store i32 %a1, ptr %v22, align 4
  ret i32 1
}

define dso_local i32 @"??6@YAHUA@@J@Z"(i32 %a0, i32 %a1) {
L0:
  %v24 = alloca [4 x i8], align 4
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v24, align 4
  store i32 %a1, ptr %v25, align 4
  ret i32 1
}

define dso_local zeroext i1 @"??8@YA_NUA@@J@Z"(i32 %a0, i32 %a1) {
L0:
  %v27 = alloca [4 x i8], align 4
  %v28 = alloca i32, align 4
  store i32 %a0, ptr %v27, align 4
  store i32 %a1, ptr %v28, align 4
  ret i1 true
}

define dso_local ptr @"??Y@YAAEAUA@@AEAU0@J@Z"(ptr %a0, i32 %a1) {
L0:
  %v30 = alloca ptr, align 8
  %v31 = alloca i32, align 4
  store ptr %a0, ptr %v30, align 8
  store i32 %a1, ptr %v31, align 4
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v30, align 8
  ret ptr %t3
}

define dso_local i32 @"??Q@YAHUA@@J@Z"(i32 %a0, i32 %a1) {
L0:
  %v33 = alloca [4 x i8], align 4
  %v34 = alloca i32, align 4
  store i32 %a0, ptr %v33, align 4
  store i32 %a1, ptr %v34, align 4
  ret i32 1
}

define dso_local i32 @"??G@YAHAEBUC@@@Z"(ptr %a0) {
L0:
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  ret i32 1
}

define dso_local i32 @"??HN@@YAHUB@0@J@Z"(i32 %a0, i32 %a1) {
L0:
  %v42 = alloca [4 x i8], align 4
  %v43 = alloca i32, align 4
  store i32 %a0, ptr %v42, align 4
  store i32 %a1, ptr %v43, align 4
  ret i32 1
}

define dso_local i32 @"??D@YAHUB@N@@J@Z"(i32 %a0, i32 %a1) {
L0:
  %v45 = alloca [4 x i8], align 4
  %v46 = alloca i32, align 4
  store i32 %a0, ptr %v45, align 4
  store i32 %a1, ptr %v46, align 4
  ret i32 1
}

define dso_local i32 @"??KOuter@@YAHUA@@H@Z"(i32 %a0, i32 %a1) {
L0:
  %v49 = alloca [4 x i8], align 4
  %v50 = alloca i32, align 4
  store i32 %a0, ptr %v49, align 4
  store i32 %a1, ptr %v50, align 4
  ret i32 3
}

define dso_local i32 @"?near@In@Outer@@YAHUA@@@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v53 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v53, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v53, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  %t1 = call i32 @"??KOuter@@YAHUA@@H@Z"(i32 %t0, i32 1)
  ret i32 %t1
}

define dso_local i32 @"??KIn@Outer@@YAHUA@@J@Z"(i32 %a0, i32 %a1) {
L0:
  %v55 = alloca [4 x i8], align 4
  %v56 = alloca i32, align 4
  store i32 %a0, ptr %v55, align 4
  store i32 %a1, ptr %v56, align 4
  ret i32 4
}

define dso_local i32 @"?after@In@Outer@@YAHUA@@@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v58 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v58, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v58, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  %t1 = call i32 @"??KIn@Outer@@YAHUA@@J@Z"(i32 %t0, i32 1)
  ret i32 %t1
}

define dso_local i32 @"?either@@YAHXZ"() {
L0:
  %t0 = or i32 1, 2
  ret i32 %t0
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v98 = alloca ptr, align 8
  %v102 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v98, align 8
  store i32 %a0, ptr %v102, align 4
  %t0 = load i32, ptr %v102, align 4
  %t1 = load ptr, ptr %v98, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t1, i64 4, i1 false)
  %t2 = load i32, ptr %m0, align 4
  %t3 = call i32 @"??H@YAHUA@@J@Z"(i32 %t2, i32 %t0)
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [4 x i8], align 4
  %m10 = alloca [4 x i8], align 4
  %m11 = alloca [4 x i8], align 4
  %m12 = alloca [4 x i8], align 4
  %m13 = alloca [1 x i8], align 1
  %m14 = alloca [1 x i8], align 1
  %v98 = alloca [4 x i8], align 4
  %v99 = alloca [4 x i8], align 4
  %v100 = alloca i32, align 4
  %v101 = alloca [8 x i8], align 8
  %v103 = alloca [8 x i8], align 4
  %v104 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0A@@QEAA@H@Z"(ptr %v98, i32 1)
  call void @llvm.memset.p0.i64(ptr align 4 %v99, i8 0, i64 4, i1 false)
  store i32 1, ptr %v99, align 4
  store i32 0, ptr %v100, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v98, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"??H@YAHUA@@J@Z"(i32 %t1, i32 1)
  %t3 = icmp ne i32 %t2, 1
  br i1 %t3, label %L2, label %L1
L1:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v98, i64 4, i1 false)
  %t4 = load i32, ptr %m1, align 4
  %t5 = call i32 @"??6@YAHUA@@J@Z"(i32 %t4, i32 1)
  %t6 = icmp ne i32 %t5, 1
  br label %L2
L2:
  %t7 = phi i1 [ true, %L0 ], [ %t6, %L1 ]
  br i1 %t7, label %L4, label %L3
L3:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %v98, i64 4, i1 false)
  %t8 = load i32, ptr %m2, align 4
  %t9 = call zeroext i1 @"??8@YA_NUA@@J@Z"(i32 %t8, i32 1)
  %t10 = xor i1 %t9, true
  br label %L4
L4:
  %t11 = phi i1 [ true, %L2 ], [ %t10, %L3 ]
  br i1 %t11, label %L6, label %L5
L5:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m3, ptr align 4 %v98, i64 4, i1 false)
  %t12 = load i32, ptr %m3, align 4
  %t13 = call i32 @"??Q@YAHUA@@J@Z"(i32 %t12, i32 1)
  %t14 = icmp ne i32 %t13, 1
  br label %L6
L6:
  %t15 = phi i1 [ true, %L4 ], [ %t14, %L5 ]
  br i1 %t15, label %L8, label %L7
L7:
  %t16 = call ptr @"??0C@@QEAA@AEBUA@@@Z"(ptr %m4, ptr %v98)
  %t17 = call i32 @"??G@YAHAEBUC@@@Z"(ptr %m4)
  %t18 = icmp ne i32 %t17, 1
  br label %L8
L8:
  %t19 = phi i1 [ true, %L6 ], [ %t18, %L7 ]
  br i1 %t19, label %L9, label %L10
L9:
  %t20 = load i32, ptr %v100, align 4
  %t21 = or i32 %t20, 1
  store i32 %t21, ptr %v100, align 4
  br label %L10
L10:
  %t22 = call ptr @"??Y@YAAEAUA@@AEAU0@J@Z"(ptr %v98, i32 1)
  %t23 = load i32, ptr %v98, align 4
  %t24 = icmp ne i32 %t23, 2
  br i1 %t24, label %L11, label %L12
L11:
  %t25 = load i32, ptr %v100, align 4
  %t26 = or i32 %t25, 2
  store i32 %t26, ptr %v100, align 4
  br label %L12
L12:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m5, ptr align 4 %v99, i64 4, i1 false)
  %t27 = load i32, ptr %m5, align 4
  %t28 = call i32 @"??HN@@YAHUB@0@J@Z"(i32 %t27, i32 1)
  %t29 = icmp ne i32 %t28, 1
  br i1 %t29, label %L14, label %L13
L13:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m6, ptr align 4 %v99, i64 4, i1 false)
  %t30 = load i32, ptr %m6, align 4
  %t31 = call i32 @"??D@YAHUB@N@@J@Z"(i32 %t30, i32 1)
  %t32 = icmp ne i32 %t31, 1
  br label %L14
L14:
  %t33 = phi i1 [ true, %L12 ], [ %t32, %L13 ]
  br i1 %t33, label %L15, label %L16
L15:
  %t34 = load i32, ptr %v100, align 4
  %t35 = or i32 %t34, 4
  store i32 %t35, ptr %v100, align 4
  br label %L16
L16:
  store ptr %v98, ptr %m7, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v101, ptr align 8 %m7, i64 8, i1 false)
  %t36 = call i32 @"lambda.1"(ptr %v101, i32 1)
  %t37 = icmp ne i32 %t36, 1
  br i1 %t37, label %L17, label %L18
L17:
  %t38 = load i32, ptr %v100, align 4
  %t39 = or i32 %t38, 8
  store i32 %t39, ptr %v100, align 4
  br label %L18
L18:
  %t40 = call ptr @"??0A@@QEAA@H@Z"(ptr %v103, i32 1)
  %t41 = getelementptr inbounds i8, ptr %v103, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m8, ptr align 4 %v103, i64 4, i1 false)
  %t42 = load i32, ptr %m8, align 4
  %t43 = call i32 @"??H@YAHUA@@J@Z"(i32 %t42, i32 1)
  store i32 %t43, ptr %t41, align 4
  %t44 = call i32 @"?f@K@@QEAAHXZ"(ptr %v103)
  %t45 = icmp ne i32 %t44, 1
  br i1 %t45, label %L20, label %L19
L19:
  %t46 = getelementptr inbounds i8, ptr %v103, i64 4
  %t47 = load i32, ptr %t46, align 4
  %t48 = icmp ne i32 %t47, 1
  br label %L20
L20:
  %t49 = phi i1 [ true, %L18 ], [ %t48, %L19 ]
  br i1 %t49, label %L21, label %L22
L21:
  %t50 = load i32, ptr %v100, align 4
  %t51 = or i32 %t50, 16
  store i32 %t51, ptr %v100, align 4
  br label %L22
L22:
  call void @llvm.memset.p0.i64(ptr align 4 %v104, i8 0, i64 4, i1 false)
  store i32 1, ptr %v104, align 4
  %t52 = call i32 @"?f@M@@QEAAHXZ"(ptr %v104)
  %t53 = icmp ne i32 %t52, 2
  br i1 %t53, label %L23, label %L24
L23:
  %t54 = load i32, ptr %v100, align 4
  %t55 = or i32 %t54, 32
  store i32 %t55, ptr %v100, align 4
  br label %L24
L24:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m9, ptr align 4 %v98, i64 4, i1 false)
  %t56 = load i32, ptr %m9, align 4
  %t57 = call i32 @"??$late@UA@@@@YAHUA@@@Z"(i32 %t56)
  %t58 = icmp ne i32 %t57, 2
  br i1 %t58, label %L26, label %L25
L25:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m10, ptr align 4 %v99, i64 4, i1 false)
  %t59 = load i32, ptr %m10, align 4
  %t60 = call i32 @"??$late@UB@N@@@@YAHUB@N@@@Z"(i32 %t59)
  %t61 = icmp ne i32 %t60, 2
  br label %L26
L26:
  %t62 = phi i1 [ true, %L24 ], [ %t61, %L25 ]
  br i1 %t62, label %L27, label %L28
L27:
  %t63 = load i32, ptr %v100, align 4
  %t64 = or i32 %t63, 64
  store i32 %t64, ptr %v100, align 4
  br label %L28
L28:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m11, ptr align 4 %v98, i64 4, i1 false)
  %t65 = load i32, ptr %m11, align 4
  %t66 = call i32 @"?near@In@Outer@@YAHUA@@@Z"(i32 %t65)
  %t67 = icmp ne i32 %t66, 3
  br i1 %t67, label %L30, label %L29
L29:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m12, ptr align 4 %v98, i64 4, i1 false)
  %t68 = load i32, ptr %m12, align 4
  %t69 = call i32 @"?after@In@Outer@@YAHUA@@@Z"(i32 %t68)
  %t70 = icmp ne i32 %t69, 4
  br label %L30
L30:
  %t71 = phi i1 [ true, %L28 ], [ %t70, %L29 ]
  br i1 %t71, label %L31, label %L32
L31:
  %t72 = load i32, ptr %v100, align 4
  %t73 = or i32 %t72, 128
  store i32 %t73, ptr %v100, align 4
  br label %L32
L32:
  %t74 = call i32 @"?f@Whole@@QEAAHXZ"(ptr %m13)
  %t75 = icmp ne i32 %t74, 9
  br i1 %t75, label %L34, label %L33
L33:
  %t76 = load i8, ptr %m14, align 1
  %t77 = call i32 @"??G@YAHUWhole@@H@Z"(i8 %t76, i32 1)
  %t78 = icmp ne i32 %t77, 4
  br label %L34
L34:
  %t79 = phi i1 [ true, %L32 ], [ %t78, %L33 ]
  br i1 %t79, label %L35, label %L36
L35:
  %t80 = load i32, ptr %v100, align 4
  %t81 = or i32 %t80, 512
  store i32 %t81, ptr %v100, align 4
  br label %L36
L36:
  %t82 = call i32 @"?either@@YAHXZ"()
  %t83 = icmp ne i32 %t82, 3
  br i1 %t83, label %L37, label %L38
L37:
  %t84 = load i32, ptr %v100, align 4
  %t85 = or i32 %t84, 256
  store i32 %t85, ptr %v100, align 4
  br label %L38
L38:
  %t86 = load i32, ptr %v100, align 4
  ret i32 %t86
}

define dso_local i32 @"??H@YAHUA@@H@Z"(i32 %a0, i32 %a1) {
L0:
  %v105 = alloca [4 x i8], align 4
  %v106 = alloca i32, align 4
  store i32 %a0, ptr %v105, align 4
  store i32 %a1, ptr %v106, align 4
  ret i32 2
}

define dso_local i32 @"??6@YAHUA@@H@Z"(i32 %a0, i32 %a1) {
L0:
  %v108 = alloca [4 x i8], align 4
  %v109 = alloca i32, align 4
  store i32 %a0, ptr %v108, align 4
  store i32 %a1, ptr %v109, align 4
  ret i32 2
}

define dso_local zeroext i1 @"??8@YA_NUA@@H@Z"(i32 %a0, i32 %a1) {
L0:
  %v111 = alloca [4 x i8], align 4
  %v112 = alloca i32, align 4
  store i32 %a0, ptr %v111, align 4
  store i32 %a1, ptr %v112, align 4
  ret i1 false
}

define dso_local ptr @"??Y@YAAEAUA@@AEAU0@H@Z"(ptr %a0, i32 %a1) {
L0:
  %v114 = alloca ptr, align 8
  %v115 = alloca i32, align 4
  store ptr %a0, ptr %v114, align 8
  store i32 %a1, ptr %v115, align 4
  %t0 = load ptr, ptr %v114, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 2
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v114, align 8
  ret ptr %t3
}

define dso_local i32 @"??Q@YAHUA@@H@Z"(i32 %a0, i32 %a1) {
L0:
  %v117 = alloca [4 x i8], align 4
  %v118 = alloca i32, align 4
  store i32 %a0, ptr %v117, align 4
  store i32 %a1, ptr %v118, align 4
  ret i32 2
}

define dso_local i32 @"??G@YAHAEBUA@@@Z"(ptr %a0) {
L0:
  %v120 = alloca ptr, align 8
  store ptr %a0, ptr %v120, align 8
  ret i32 2
}

define dso_local i32 @"??HN@@YAHUB@0@H@Z"(i32 %a0, i32 %a1) {
L0:
  %v123 = alloca [4 x i8], align 4
  %v124 = alloca i32, align 4
  store i32 %a0, ptr %v123, align 4
  store i32 %a1, ptr %v124, align 4
  ret i32 2
}

define dso_local i32 @"??DN@@YAHUB@0@H@Z"(i32 %a0, i32 %a1) {
L0:
  %v126 = alloca [4 x i8], align 4
  %v127 = alloca i32, align 4
  store i32 %a0, ptr %v126, align 4
  store i32 %a1, ptr %v127, align 4
  ret i32 2
}

define dso_local i32 @"??U@YA?AW4E@@W40@0@Z"(i32 %a0, i32 %a1) {
L0:
  %v129 = alloca i32, align 4
  %v130 = alloca i32, align 4
  store i32 %a0, ptr %v129, align 4
  store i32 %a1, ptr %v130, align 4
  ret i32 1
}

define dso_local i32 @"?later@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0A@@QEAA@H@Z"(ptr %m0, i32 1)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"??H@YAHUA@@H@Z"(i32 %t1, i32 1)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 1, ptr %m1, align 4
  %t3 = load i32, ptr %m1, align 4
  %t4 = call i32 @"??DN@@YAHUB@0@H@Z"(i32 %t3, i32 1)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define linkonce_odr dso_local ptr @"??0A@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v14, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0A@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@AEBUA@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v19, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0C@@QEAA@AEBUA@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@K@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t0, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"??H@YAHUA@@J@Z"(i32 %t1, i32 1)
  ret i32 %t2
}

$"?f@K@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@M@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t0, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"??H@YAHUM@@H@Z"(i32 %t1, i32 1)
  ret i32 %t2
}

$"?f@M@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$late@UA@@@@YAHUA@@@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v61 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v61, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v61, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  %t1 = call i32 @"??H@YAHUA@@H@Z"(i32 %t0, i32 1)
  ret i32 %t1
}

$"??$late@UA@@@@YAHUA@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$late@UB@N@@@@YAHUB@N@@@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v61 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v61, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v61, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  %t1 = call i32 @"??HN@@YAHUB@0@H@Z"(i32 %t0, i32 1)
  ret i32 %t1
}

$"??$late@UB@N@@@@YAHUB@N@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@Whole@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 3, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  %t1 = call i32 @"??H@YAHUPart@Whole@@H@Z"(i32 %t0, i32 1)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 3, ptr %m1, align 4
  %t2 = load i32, ptr %m1, align 4
  %t3 = call i32 @"?twice@@YAHUPart@Whole@@@Z"(i32 %t2)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"?f@Whole@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??G@YAHUWhole@@H@Z"(i8 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v82 = alloca [1 x i8], align 1
  %v83 = alloca i32, align 4
  store i8 %a0, ptr %v82, align 1
  store i32 %a1, ptr %v83, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 4, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  %t1 = call i32 @"??H@YAHUPart@Whole@@H@Z"(i32 %t0, i32 1)
  ret i32 %t1
}

$"??G@YAHUWhole@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??H@YAHUM@@H@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v76 = alloca [4 x i8], align 4
  %v77 = alloca i32, align 4
  store i32 %a0, ptr %v76, align 4
  store i32 %a1, ptr %v77, align 4
  ret i32 2
}

$"??H@YAHUM@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??H@YAHUPart@Whole@@H@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v88 = alloca [4 x i8], align 4
  %v89 = alloca i32, align 4
  store i32 %a0, ptr %v88, align 4
  store i32 %a1, ptr %v89, align 4
  %t0 = load i32, ptr %v88, align 4
  ret i32 %t0
}

$"??H@YAHUPart@Whole@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?twice@@YAHUPart@Whole@@@Z"(i32 %a0) comdat {
L0:
  %v91 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v91, align 4
  %t0 = load i32, ptr %v91, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

$"?twice@@YAHUPart@Whole@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

