target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?k1@@3HB" = dso_local constant i32 132, align 4

@"?k2@@3HB" = dso_local constant i32 132, align 4

@"?k3@@3HB" = dso_local constant i32 132, align 4

@"?k4@@3HB" = dso_local constant i32 132, align 4

@"?k5@@3HB" = dso_local constant i32 125, align 4

@"?k6@@3HB" = dso_local constant i32 114, align 4

@"?k7@@3HB" = dso_local constant i32 1234, align 4

@"?k8@@3HB" = dso_local constant i32 148593, align 4

@"?k9@@3HB" = dso_local constant i32 147, align 4

@"?k10@@3HB" = dso_local constant i32 143, align 4

@"?k11@@3HB" = dso_local constant i32 252, align 4

@"?k12@@3HB" = dso_local constant i32 143, align 4

@"?k13@@3HB" = dso_local constant i32 153, align 4

@"?k14@@3HB" = dso_local constant i32 135, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?k1@@3HB", align 4
  %t1 = icmp ne i32 %t0, 132
  br i1 %t1, label %L2, label %L1
L1:
  %t2 = call i32 @"?aggregate@@YAHXZ"()
  %t3 = load i32, ptr @"?k1@@3HB", align 4
  %t4 = icmp ne i32 %t2, %t3
  br label %L2
L2:
  %t5 = phi i1 [ true, %L0 ], [ %t4, %L1 ]
  br i1 %t5, label %L3, label %L4
L3:
  ret i32 1
L4:
  %t6 = load i32, ptr @"?k2@@3HB", align 4
  %t7 = icmp ne i32 %t6, 132
  br i1 %t7, label %L6, label %L5
L5:
  %t8 = call i32 @"?members@@YAHXZ"()
  %t9 = load i32, ptr @"?k2@@3HB", align 4
  %t10 = icmp ne i32 %t8, %t9
  br label %L6
L6:
  %t11 = phi i1 [ true, %L4 ], [ %t10, %L5 ]
  br i1 %t11, label %L7, label %L8
L7:
  ret i32 2
L8:
  %t12 = load i32, ptr @"?k3@@3HB", align 4
  %t13 = icmp ne i32 %t12, 132
  br i1 %t13, label %L10, label %L9
L9:
  %t14 = call i32 @"?elements@@YAHXZ"()
  %t15 = load i32, ptr @"?k3@@3HB", align 4
  %t16 = icmp ne i32 %t14, %t15
  br label %L10
L10:
  %t17 = phi i1 [ true, %L8 ], [ %t16, %L9 ]
  br i1 %t17, label %L11, label %L12
L11:
  ret i32 3
L12:
  %t18 = load i32, ptr @"?k4@@3HB", align 4
  %t19 = icmp ne i32 %t18, 132
  br i1 %t19, label %L14, label %L13
L13:
  %t20 = call i32 @"?bases@@YAHXZ"()
  %t21 = load i32, ptr @"?k4@@3HB", align 4
  %t22 = icmp ne i32 %t20, %t21
  br label %L14
L14:
  %t23 = phi i1 [ true, %L12 ], [ %t22, %L13 ]
  br i1 %t23, label %L15, label %L16
L15:
  ret i32 4
L16:
  %t24 = load i32, ptr @"?k5@@3HB", align 4
  %t25 = icmp ne i32 %t24, 125
  br i1 %t25, label %L18, label %L17
L17:
  %t26 = call i32 @"?temporary@@YAHXZ"()
  %t27 = load i32, ptr @"?k5@@3HB", align 4
  %t28 = icmp ne i32 %t26, %t27
  br label %L18
L18:
  %t29 = phi i1 [ true, %L16 ], [ %t28, %L17 ]
  br i1 %t29, label %L19, label %L20
L19:
  ret i32 5
L20:
  %t30 = load i32, ptr @"?k6@@3HB", align 4
  %t31 = icmp ne i32 %t30, 114
  br i1 %t31, label %L22, label %L21
L21:
  %t32 = call i32 @"?designated@@YAHXZ"()
  %t33 = load i32, ptr @"?k6@@3HB", align 4
  %t34 = icmp ne i32 %t32, %t33
  br label %L22
L22:
  %t35 = phi i1 [ true, %L20 ], [ %t34, %L21 ]
  br i1 %t35, label %L23, label %L24
L23:
  ret i32 6
L24:
  %t36 = load i32, ptr @"?k7@@3HB", align 4
  %t37 = icmp ne i32 %t36, 1234
  br i1 %t37, label %L26, label %L25
L25:
  %t38 = call i32 @"?repeated@@YAHXZ"()
  %t39 = load i32, ptr @"?k7@@3HB", align 4
  %t40 = icmp ne i32 %t38, %t39
  br label %L26
L26:
  %t41 = phi i1 [ true, %L24 ], [ %t40, %L25 ]
  br i1 %t41, label %L27, label %L28
L27:
  ret i32 7
L28:
  %t42 = load i32, ptr @"?k8@@3HB", align 4
  %t43 = icmp ne i32 %t42, 148593
  br i1 %t43, label %L30, label %L29
L29:
  %t44 = call i32 @"?owner@@YAHXZ"()
  %t45 = load i32, ptr @"?k8@@3HB", align 4
  %t46 = icmp ne i32 %t44, %t45
  br label %L30
L30:
  %t47 = phi i1 [ true, %L28 ], [ %t46, %L29 ]
  br i1 %t47, label %L31, label %L32
L31:
  ret i32 8
L32:
  %t48 = load i32, ptr @"?k9@@3HB", align 4
  %t49 = icmp ne i32 %t48, 147
  br i1 %t49, label %L34, label %L33
L33:
  %t50 = call i32 @"?around@@YAHXZ"()
  %t51 = load i32, ptr @"?k9@@3HB", align 4
  %t52 = icmp ne i32 %t50, %t51
  br label %L34
L34:
  %t53 = phi i1 [ true, %L32 ], [ %t52, %L33 ]
  br i1 %t53, label %L35, label %L36
L35:
  ret i32 9
L36:
  %t54 = load i32, ptr @"?k10@@3HB", align 4
  %t55 = icmp ne i32 %t54, 143
  br i1 %t55, label %L38, label %L37
L37:
  %t56 = call i32 @"?moved@@YAHXZ"()
  %t57 = load i32, ptr @"?k10@@3HB", align 4
  %t58 = icmp ne i32 %t56, %t57
  br label %L38
L38:
  %t59 = phi i1 [ true, %L36 ], [ %t58, %L37 ]
  br i1 %t59, label %L39, label %L40
L39:
  ret i32 10
L40:
  %t60 = load i32, ptr @"?k11@@3HB", align 4
  %t61 = icmp ne i32 %t60, 252
  br i1 %t61, label %L42, label %L41
L41:
  %t62 = call i32 @"?which@@YAHXZ"()
  %t63 = load i32, ptr @"?k11@@3HB", align 4
  %t64 = icmp ne i32 %t62, %t63
  br label %L42
L42:
  %t65 = phi i1 [ true, %L40 ], [ %t64, %L41 ]
  br i1 %t65, label %L43, label %L44
L43:
  ret i32 11
L44:
  %t66 = load i32, ptr @"?k12@@3HB", align 4
  %t67 = icmp ne i32 %t66, 143
  br i1 %t67, label %L46, label %L45
L45:
  %t68 = call i32 @"?kept@@YAHXZ"()
  %t69 = load i32, ptr @"?k12@@3HB", align 4
  %t70 = icmp ne i32 %t68, %t69
  br label %L46
L46:
  %t71 = phi i1 [ true, %L44 ], [ %t70, %L45 ]
  br i1 %t71, label %L47, label %L48
L47:
  ret i32 12
L48:
  %t72 = load i32, ptr @"?k13@@3HB", align 4
  %t73 = icmp ne i32 %t72, 153
  br i1 %t73, label %L50, label %L49
L49:
  %t74 = call i32 @"?kept_number@@YAHXZ"()
  %t75 = load i32, ptr @"?k13@@3HB", align 4
  %t76 = icmp ne i32 %t74, %t75
  br label %L50
L50:
  %t77 = phi i1 [ true, %L48 ], [ %t76, %L49 ]
  br i1 %t77, label %L51, label %L52
L51:
  ret i32 13
L52:
  %t78 = load i32, ptr @"?k14@@3HB", align 4
  %t79 = icmp ne i32 %t78, 135
  br i1 %t79, label %L54, label %L53
L53:
  %t80 = call i32 @"?not_kept@@YAHXZ"()
  %t81 = load i32, ptr @"?k14@@3HB", align 4
  %t82 = icmp ne i32 %t80, %t81
  br label %L54
L54:
  %t83 = phi i1 [ true, %L52 ], [ %t82, %L53 ]
  br i1 %t83, label %L55, label %L56
L55:
  ret i32 14
L56:
  ret i32 0
}

define linkonce_odr dso_local i32 @"?aggregate@@YAHXZ"() comdat {
L0:
  %v66 = alloca [4 x i8], align 4
  %v67 = alloca [16 x i8], align 8
  store i32 1, ptr %v66, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v67, i8 0, i64 16, i1 false)
  store ptr %v66, ptr %v67, align 8
  %t0 = getelementptr inbounds i8, ptr %v67, i64 8
  store i32 2, ptr %t0, align 4
  call void @"?add@Log@@QEAAXH@Z"(ptr %v66, i32 3)
  call void @"??1End@@QEAA@XZ"(ptr %v67)
  %t1 = load i32, ptr %v66, align 4
  ret i32 %t1
}

$"?aggregate@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?members@@YAHXZ"() comdat {
L0:
  %v69 = alloca [4 x i8], align 4
  %v70 = alloca [24 x i8], align 8
  store i32 1, ptr %v69, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v70, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v70, i8 0, i64 16, i1 false)
  store ptr %v69, ptr %v70, align 8
  %t0 = getelementptr inbounds i8, ptr %v70, i64 8
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v70, i64 16
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v70, i64 16
  %t3 = load i32, ptr %t2, align 4
  call void @"?add@Log@@QEAAXH@Z"(ptr %v69, i32 %t3)
  call void @"??1End@@QEAA@XZ"(ptr %v70)
  %t4 = load i32, ptr %v69, align 4
  ret i32 %t4
}

$"?members@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?elements@@YAHXZ"() comdat {
L0:
  %v72 = alloca [4 x i8], align 4
  %v73 = alloca [2 x [16 x i8]], align 8
  store i32 1, ptr %v72, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v73, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v73, i8 0, i64 16, i1 false)
  store ptr %v72, ptr %v73, align 8
  %t0 = getelementptr inbounds i8, ptr %v73, i64 8
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v73, i64 16
  call void @llvm.memset.p0.i64(ptr align 8 %t1, i8 0, i64 16, i1 false)
  store ptr %v72, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 3, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v73, i64 16
  call void @"??1End@@QEAA@XZ"(ptr %t3)
  call void @"??1End@@QEAA@XZ"(ptr %v73)
  %t4 = load i32, ptr %v72, align 4
  ret i32 %t4
}

$"?elements@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?bases@@YAHXZ"() comdat {
L0:
  %v75 = alloca [4 x i8], align 4
  %v76 = alloca [32 x i8], align 8
  store i32 1, ptr %v75, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v76, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v76, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v76, i8 0, i64 16, i1 false)
  store ptr %v75, ptr %v76, align 8
  %t0 = getelementptr inbounds i8, ptr %v76, i64 8
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v76, i64 16
  call void @llvm.memset.p0.i64(ptr align 8 %t1, i8 0, i64 16, i1 false)
  store ptr %v75, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 3, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v76, i64 16
  call void @"??1End@@QEAA@XZ"(ptr %t3)
  call void @"??1End@@QEAA@XZ"(ptr %v76)
  %t4 = load i32, ptr %v75, align 4
  ret i32 %t4
}

$"?bases@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?temporary@@YAHXZ"() comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %v78 = alloca [4 x i8], align 4
  store i32 1, ptr %v78, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  store ptr %v78, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 2, ptr %t0, align 4
  call void @"??1End@@QEAA@XZ"(ptr %m0)
  call void @"?add@Log@@QEAAXH@Z"(ptr %v78, i32 5)
  %t1 = load i32, ptr %v78, align 4
  ret i32 %t1
}

$"?temporary@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?designated@@YAHXZ"() comdat {
L0:
  %v80 = alloca [4 x i8], align 4
  %v81 = alloca [16 x i8], align 8
  store i32 1, ptr %v80, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v81, i8 0, i64 16, i1 false)
  store ptr %v80, ptr %v81, align 8
  %t0 = getelementptr inbounds i8, ptr %v81, i64 8
  store i32 4, ptr %t0, align 4
  call void @"?add@Log@@QEAAXH@Z"(ptr %v80, i32 1)
  call void @"??1End@@QEAA@XZ"(ptr %v81)
  %t1 = load i32, ptr %v80, align 4
  ret i32 %t1
}

$"?designated@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?repeated@@YAHXZ"() comdat {
L0:
  %v83 = alloca [4 x i8], align 4
  %v84 = alloca i32, align 4
  %v85 = alloca [16 x i8], align 8
  store i32 1, ptr %v83, align 4
  store i32 2, ptr %v84, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v84, align 4
  %t1 = icmp slt i32 %t0, 5
  br i1 %t1, label %L2, label %L4
L2:
  call void @llvm.memset.p0.i64(ptr align 8 %v85, i8 0, i64 16, i1 false)
  store ptr %v83, ptr %v85, align 8
  %t2 = getelementptr inbounds i8, ptr %v85, i64 8
  %t3 = load i32, ptr %v84, align 4
  store i32 %t3, ptr %t2, align 4
  call void @"??1End@@QEAA@XZ"(ptr %v85)
  br label %L3
L3:
  %t4 = load i32, ptr %v84, align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr %v84, align 4
  br label %L1
L4:
  %t6 = load i32, ptr %v83, align 4
  ret i32 %t6
}

$"?repeated@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?owner@@YAHXZ"() comdat {
L0:
  %v87 = alloca [4 x i8], align 4
  %v88 = alloca [16 x i8], align 8
  store i32 1, ptr %v87, align 4
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 24)
  %t1 = call ptr @"??0Made@@QEAA@PEAULog@@H@Z"(ptr %t0, ptr %v87, i32 3)
  %t2 = call ptr @"??0?$Owner@UMade@@@@QEAA@PEAUMade@@@Z"(ptr %v88, ptr %t0)
  %t3 = call ptr @"??C?$Owner@UMade@@@@QEBAPEAUMade@@XZ"(ptr %v88)
  %t4 = getelementptr inbounds i8, ptr %t3, i64 16
  %t5 = load i32, ptr %t4, align 4
  call void @"?add@Log@@QEAAXH@Z"(ptr %v87, i32 %t5)
  %t6 = call ptr @"??C?$Owner@UMade@@@@QEBAPEAUMade@@XZ"(ptr %v88)
  %t7 = call i32 @"?twice@Made@@QEBAHXZ"(ptr %t6)
  call void @"?add@Log@@QEAAXH@Z"(ptr %v87, i32 %t7)
  %t8 = call ptr @"??C?$Owner@UMade@@@@QEBAPEAUMade@@XZ"(ptr %v88)
  %t9 = getelementptr inbounds i8, ptr %t8, i64 16
  store i32 5, ptr %t9, align 4
  %t10 = call ptr @"??C?$Owner@UMade@@@@QEBAPEAUMade@@XZ"(ptr %v88)
  %t11 = getelementptr inbounds i8, ptr %t10, i64 16
  %t12 = load i32, ptr %t11, align 4
  call void @"?add@Log@@QEAAXH@Z"(ptr %v87, i32 %t12)
  %t13 = getelementptr inbounds i8, ptr %v88, i64 8
  %t14 = load i32, ptr %t13, align 4
  call void @"?add@Log@@QEAAXH@Z"(ptr %v87, i32 %t14)
  call void @"??1?$Owner@UMade@@@@QEAA@XZ"(ptr %v88)
  %t15 = load i32, ptr %v87, align 4
  ret i32 %t15
}

$"?owner@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?around@@YAHXZ"() comdat {
L0:
  %v90 = alloca [4 x i8], align 4
  %v91 = alloca [16 x i8], align 8
  store i32 1, ptr %v90, align 4
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 24)
  %t1 = call ptr @"??0Made@@QEAA@PEAULog@@H@Z"(ptr %t0, ptr %v90, i32 3)
  %t2 = call ptr @"??0?$Around@UMade@@@@QEAA@PEAUMade@@@Z"(ptr %v91, ptr %t0)
  %t3 = call ptr @"??C?$Around@UMade@@@@QEBAAEBU?$Owner@UMade@@@@XZ"(ptr %v91)
  %t4 = call ptr @"??C?$Owner@UMade@@@@QEBAPEAUMade@@XZ"(ptr %t3)
  %t5 = getelementptr inbounds i8, ptr %t4, i64 16
  %t6 = load i32, ptr %t5, align 4
  call void @"?add@Log@@QEAAXH@Z"(ptr %v90, i32 %t6)
  %t7 = call ptr @"??C?$Around@UMade@@@@QEBAAEBU?$Owner@UMade@@@@XZ"(ptr %v91)
  %t8 = call ptr @"??C?$Owner@UMade@@@@QEBAPEAUMade@@XZ"(ptr %t7)
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  store i32 7, ptr %t9, align 4
  call void @"??1?$Owner@UMade@@@@QEAA@XZ"(ptr %v91)
  %t10 = load i32, ptr %v90, align 4
  ret i32 %t10
}

$"?around@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?moved@@YAHXZ"() comdat {
L0:
  %v93 = alloca [4 x i8], align 4
  %v94 = alloca [16 x i8], align 8
  %v95 = alloca [16 x i8], align 8
  store i32 1, ptr %v93, align 4
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 24)
  %t1 = call ptr @"??0Made@@QEAA@PEAULog@@H@Z"(ptr %t0, ptr %v93, i32 3)
  %t2 = call ptr @"??0?$Owner@UMade@@@@QEAA@PEAUMade@@@Z"(ptr %v94, ptr %t0)
  %t3 = call ptr @"??0?$Owner@UMade@@@@QEAA@$$QEAU0@@Z"(ptr %v95, ptr %v94)
  %t4 = call ptr @"??C?$Owner@UMade@@@@QEBAPEAUMade@@XZ"(ptr %v95)
  %t5 = getelementptr inbounds i8, ptr %t4, i64 16
  %t6 = load i32, ptr %t5, align 4
  call void @"?add@Log@@QEAAXH@Z"(ptr %v93, i32 %t6)
  call void @"??1?$Owner@UMade@@@@QEAA@XZ"(ptr %v95)
  call void @"??1?$Owner@UMade@@@@QEAA@XZ"(ptr %v94)
  %t7 = load i32, ptr %v93, align 4
  ret i32 %t7
}

$"?moved@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?which@@YAHXZ"() comdat {
L0:
  %v97 = alloca [8 x i8], align 4
  %v98 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v97, i8 0, i64 8, i1 false)
  store i32 1, ptr %v97, align 4
  %t0 = getelementptr inbounds i8, ptr %v97, i64 4
  store i32 2, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v98, i8 0, i64 8, i1 false)
  store i32 5, ptr %v98, align 4
  %t1 = getelementptr inbounds i8, ptr %v98, i64 4
  store i32 6, ptr %t1, align 4
  %t2 = call ptr @"??CTwo@@QEAAPEAU0@XZ"(ptr %v97)
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 100
  %t5 = call ptr @"??CTwo@@QEBAPEBU0@XZ"(ptr %v98)
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t4, %t7
  %t9 = call ptr @"??CTwo@@QEAAPEAU0@XZ"(ptr %v97)
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t8, %t11
  ret i32 %t12
}

$"?which@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?kept@@YAHXZ"() comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %v100 = alloca [4 x i8], align 4
  %v101 = alloca ptr, align 8
  store i32 1, ptr %v100, align 4
  %t0 = call ptr @"??0Made@@QEAA@PEAULog@@H@Z"(ptr %m0, ptr %v100, i32 3)
  store ptr %m0, ptr %v101, align 8
  %t1 = load ptr, ptr %v101, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  call void @"?add@Log@@QEAAXH@Z"(ptr %v100, i32 %t4)
  call void @"??1End@@QEAA@XZ"(ptr %m0)
  %t5 = load i32, ptr %v100, align 4
  ret i32 %t5
}

$"?kept@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?kept_number@@YAHXZ"() comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %v103 = alloca [4 x i8], align 4
  %v104 = alloca ptr, align 8
  store i32 1, ptr %v103, align 4
  %t0 = call ptr @"??0Made@@QEAA@PEAULog@@H@Z"(ptr %m0, ptr %v103, i32 3)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 16
  store ptr %t1, ptr %v104, align 8
  %t2 = load ptr, ptr %v104, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  call void @"?add@Log@@QEAAXH@Z"(ptr %v103, i32 %t4)
  call void @"??1End@@QEAA@XZ"(ptr %m0)
  %t5 = load i32, ptr %v103, align 4
  ret i32 %t5
}

$"?kept_number@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?not_kept@@YAHXZ"() comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %v106 = alloca [4 x i8], align 4
  %v107 = alloca i32, align 4
  store i32 1, ptr %v106, align 4
  %t0 = call ptr @"??0Made@@QEAA@PEAULog@@H@Z"(ptr %m0, ptr %v106, i32 3)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 16
  %t2 = load i32, ptr %t1, align 4
  store i32 %t2, ptr %v107, align 4
  call void @"??1End@@QEAA@XZ"(ptr %m0)
  %t3 = load i32, ptr %v107, align 4
  %t4 = add nsw i32 %t3, 1
  call void @"?add@Log@@QEAAXH@Z"(ptr %v106, i32 %t4)
  %t5 = load i32, ptr %v106, align 4
  ret i32 %t5
}

$"?not_kept@@YAHXZ" = comdat any

define linkonce_odr dso_local void @"?add@Log@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load i32, ptr %v14, align 4
  %t4 = add nsw i32 %t2, %t3
  %t5 = load ptr, ptr %this.addr, align 8
  store i32 %t4, ptr %t5, align 4
  ret void
}

$"?add@Log@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local void @"??1End@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i32, ptr %t3, align 4
  call void @"?add@Log@@QEAAXH@Z"(ptr %t1, i32 %t4)
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1End@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Made@@QEAA@PEAULog@@H@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  %v36 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v35, align 8
  store i32 %a1, ptr %v36, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %t1, i8 0, i64 16, i1 false)
  %t2 = load ptr, ptr %v35, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i32, ptr %v36, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 16
  %t6 = load i32, ptr %v36, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %t5, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0Made@@QEAA@PEAULog@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Owner@UMade@@@@QEAA@PEAUMade@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v45, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 9, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Owner@UMade@@@@QEAA@PEAUMade@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??C?$Owner@UMade@@@@QEBAPEAUMade@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??C?$Owner@UMade@@@@QEBAPEAUMade@@XZ" = comdat any

define linkonce_odr dso_local i32 @"?twice@Made@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 2
  ret i32 %t3
}

$"?twice@Made@@QEBAHXZ" = comdat any

define linkonce_odr dso_local void @"??1?$Owner@UMade@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L2, label %L3
L2:
  call void @"??1End@@QEAA@XZ"(ptr %t1)
  call void @"??3@YAXPEAX_K@Z"(ptr %t1, i64 24)
  br label %L3
L3:
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$Owner@UMade@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Around@UMade@@@@QEAA@PEAUMade@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v56, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v56, align 8
  %t3 = call ptr @"??0?$Owner@UMade@@@@QEAA@PEAUMade@@@Z"(ptr %t1, ptr %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Around@UMade@@@@QEAA@PEAUMade@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??C?$Around@UMade@@@@QEBAAEBU?$Owner@UMade@@@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??C?$Around@UMade@@@@QEBAAEBU?$Owner@UMade@@@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Owner@UMade@@@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v47, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v47, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 9, ptr %t4, align 4
  %t5 = load ptr, ptr %v47, align 8
  store ptr null, ptr %t5, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$Owner@UMade@@@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??CTwo@@QEAAPEAU0@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??CTwo@@QEAAPEAU0@XZ" = comdat any

define linkonce_odr dso_local ptr @"??CTwo@@QEBAPEBU0@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??CTwo@@QEBAPEBU0@XZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

