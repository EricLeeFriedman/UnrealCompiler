target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?less@partial_ordering@std@@2U12@B" = comdat any

@"?less@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\FF", comdat, align 1

$"?equivalent@partial_ordering@std@@2U12@B" = comdat any

@"?equivalent@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?greater@partial_ordering@std@@2U12@B" = comdat any

@"?greater@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\01", comdat, align 1

$"?unordered@partial_ordering@std@@2U12@B" = comdat any

@"?unordered@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\80", comdat, align 1

$"?less@weak_ordering@std@@2U12@B" = comdat any

@"?less@weak_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\FF", comdat, align 1

$"?equivalent@weak_ordering@std@@2U12@B" = comdat any

@"?equivalent@weak_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?greater@weak_ordering@std@@2U12@B" = comdat any

@"?greater@weak_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\01", comdat, align 1

$"?less@strong_ordering@std@@2U12@B" = comdat any

@"?less@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\FF", comdat, align 1

$"?equal@strong_ordering@std@@2U12@B" = comdat any

@"?equal@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?greater@strong_ordering@std@@2U12@B" = comdat any

@"?greater@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\01", comdat, align 1

$"?equivalent@strong_ordering@std@@2U12@B" = comdat any

@"?equivalent@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %v124 = alloca [4 x i8], align 4
  %v125 = alloca [4 x i8], align 4
  %v126 = alloca [12 x i8], align 4
  %v127 = alloca [12 x i8], align 4
  %v128 = alloca [12 x i8], align 4
  %v129 = alloca [12 x i8], align 4
  %v130 = alloca float, align 4
  %v131 = alloca [8 x i8], align 4
  %v132 = alloca [8 x i8], align 4
  %v133 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v124, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v125, i8 0, i64 4, i1 false)
  %t0 = sext i32 2 to i64
  %t1 = getelementptr inbounds i8, ptr %v125, i64 %t0
  %t2 = trunc i32 1 to i8
  store i8 %t2, ptr %t1, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v126, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v126, i8 0, i64 4, i1 false)
  store i32 1, ptr %v126, align 4
  %t3 = getelementptr inbounds i8, ptr %v126, i64 4
  call void @llvm.memset.p0.i64(ptr align 2 %t3, i8 0, i64 6, i1 false)
  %t4 = trunc i32 1 to i16
  store i16 %t4, ptr %t3, align 2
  %t5 = getelementptr inbounds i8, ptr %t3, i64 2
  %t6 = trunc i32 2 to i16
  store i16 %t6, ptr %t5, align 2
  %t7 = getelementptr inbounds i8, ptr %t3, i64 4
  %t8 = trunc i32 3 to i16
  store i16 %t8, ptr %t7, align 2
  %t9 = getelementptr inbounds i8, ptr %v126, i64 10
  call void @llvm.memset.p0.i64(ptr align 1 %t9, i8 0, i64 1, i1 false)
  store i8 97, ptr %t9, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v127, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v127, i8 0, i64 4, i1 false)
  store i32 1, ptr %v127, align 4
  %t10 = getelementptr inbounds i8, ptr %v127, i64 4
  call void @llvm.memset.p0.i64(ptr align 2 %t10, i8 0, i64 6, i1 false)
  %t11 = trunc i32 1 to i16
  store i16 %t11, ptr %t10, align 2
  %t12 = getelementptr inbounds i8, ptr %t10, i64 2
  %t13 = trunc i32 2 to i16
  store i16 %t13, ptr %t12, align 2
  %t14 = getelementptr inbounds i8, ptr %t10, i64 4
  %t15 = trunc i32 4 to i16
  store i16 %t15, ptr %t14, align 2
  %t16 = getelementptr inbounds i8, ptr %v127, i64 10
  call void @llvm.memset.p0.i64(ptr align 1 %t16, i8 0, i64 1, i1 false)
  store i8 65, ptr %t16, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v128, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v128, i8 0, i64 4, i1 false)
  store i32 1, ptr %v128, align 4
  %t17 = getelementptr inbounds i8, ptr %v128, i64 4
  call void @llvm.memset.p0.i64(ptr align 2 %t17, i8 0, i64 6, i1 false)
  %t18 = trunc i32 1 to i16
  store i16 %t18, ptr %t17, align 2
  %t19 = getelementptr inbounds i8, ptr %t17, i64 2
  %t20 = trunc i32 2 to i16
  store i16 %t20, ptr %t19, align 2
  %t21 = getelementptr inbounds i8, ptr %t17, i64 4
  %t22 = trunc i32 3 to i16
  store i16 %t22, ptr %t21, align 2
  %t23 = getelementptr inbounds i8, ptr %v128, i64 10
  call void @llvm.memset.p0.i64(ptr align 1 %t23, i8 0, i64 1, i1 false)
  store i8 65, ptr %t23, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v129, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v129, i8 0, i64 4, i1 false)
  store i32 0, ptr %v129, align 4
  %t24 = getelementptr inbounds i8, ptr %v129, i64 4
  call void @llvm.memset.p0.i64(ptr align 2 %t24, i8 0, i64 6, i1 false)
  %t25 = trunc i32 9 to i16
  store i16 %t25, ptr %t24, align 2
  %t26 = getelementptr inbounds i8, ptr %t24, i64 2
  %t27 = trunc i32 9 to i16
  store i16 %t27, ptr %t26, align 2
  %t28 = getelementptr inbounds i8, ptr %t24, i64 4
  %t29 = trunc i32 9 to i16
  store i16 %t29, ptr %t28, align 2
  %t30 = getelementptr inbounds i8, ptr %v129, i64 10
  call void @llvm.memset.p0.i64(ptr align 1 %t30, i8 0, i64 1, i1 false)
  store i8 122, ptr %t30, align 1
  store float 0x0000000000000000, ptr %v130, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v131, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v131, i8 0, i64 4, i1 false)
  store i32 1, ptr %v131, align 4
  %t31 = getelementptr inbounds i8, ptr %v131, i64 4
  store float 0x3FF0000000000000, ptr %t31, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v132, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v132, i8 0, i64 4, i1 false)
  store i32 1, ptr %v132, align 4
  %t32 = getelementptr inbounds i8, ptr %v132, i64 4
  %t33 = load float, ptr %v130, align 4
  %t34 = load float, ptr %v130, align 4
  %t35 = fdiv float %t33, %t34
  store float %t35, ptr %t32, align 4
  store i32 0, ptr %v133, align 4
  %t36 = call zeroext i1 @"??$less@U?$Large@$03@@U1@@@YA_NAEBU?$Large@$03@@0@Z"(ptr %v124, ptr %v125)
  br i1 %t36, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t37 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t38 = load i32, ptr %v133, align 4
  %t39 = add nsw i32 %t38, %t37
  store i32 %t39, ptr %v133, align 4
  %t40 = call zeroext i1 @"??$less@U?$Large@$03@@U1@@@YA_NAEBU?$Large@$03@@0@Z"(ptr %v125, ptr %v124)
  br i1 %t40, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t41 = phi i32 [ 10, %L4 ], [ 0, %L5 ]
  %t42 = load i32, ptr %v133, align 4
  %t43 = add nsw i32 %t42, %t41
  store i32 %t43, ptr %v133, align 4
  call void @"??__MOuter@@QEBA@AEBU0@@Z"(ptr %v126, ptr sret([1 x i8]) align 1 %m0, ptr %v127)
  %t45 = load i8, ptr %m0, align 1
  %t44 = icmp eq i8 %t45, -1
  br i1 %t44, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t46 = phi i32 [ 100, %L7 ], [ 0, %L8 ]
  %t47 = load i32, ptr %v133, align 4
  %t48 = add nsw i32 %t47, %t46
  store i32 %t48, ptr %v133, align 4
  call void @"??__MOuter@@QEBA@AEBU0@@Z"(ptr %v126, ptr sret([1 x i8]) align 1 %m1, ptr %v128)
  %t49 = load i8, ptr %m1, align 1
  %t50 = call zeroext i1 @"??8std@@YA_NUweak_ordering@0@H@Z"(i8 %t49, i32 0)
  br i1 %t50, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t51 = phi i32 [ 1000, %L10 ], [ 0, %L11 ]
  %t52 = load i32, ptr %v133, align 4
  %t53 = add nsw i32 %t52, %t51
  store i32 %t53, ptr %v133, align 4
  call void @"??__MOuter@@QEBA@AEBU0@@Z"(ptr %v129, ptr sret([1 x i8]) align 1 %m2, ptr %v126)
  %t55 = load i8, ptr %m2, align 1
  %t54 = icmp eq i8 %t55, -1
  br i1 %t54, label %L13, label %L14
L13:
  br label %L15
L14:
  br label %L15
L15:
  %t56 = phi i32 [ 10000, %L13 ], [ 0, %L14 ]
  %t57 = load i32, ptr %v133, align 4
  %t58 = add nsw i32 %t57, %t56
  store i32 %t58, ptr %v133, align 4
  call void @"??__MFl@@QEBA@AEBU0@@Z"(ptr %v131, ptr sret([1 x i8]) align 1 %m3, ptr %v132)
  %t59 = load i8, ptr %m3, align 1
  %t60 = sub nsw i32 0, 128
  %t61 = sext i8 %t59 to i32
  %t62 = icmp eq i32 %t61, %t60
  br i1 %t62, label %L16, label %L17
L16:
  br label %L18
L17:
  br label %L18
L18:
  %t63 = phi i32 [ 100000, %L16 ], [ 0, %L17 ]
  %t64 = load i32, ptr %v133, align 4
  %t65 = add nsw i32 %t64, %t63
  store i32 %t65, ptr %v133, align 4
  call void @"??__MFl@@QEBA@AEBU0@@Z"(ptr %v131, ptr sret([1 x i8]) align 1 %m4, ptr %v131)
  %t67 = load i8, ptr %m4, align 1
  %t66 = icmp eq i8 %t67, -1
  br i1 %t66, label %L19, label %L20
L19:
  br label %L21
L20:
  br label %L21
L21:
  %t68 = phi i32 [ 0, %L19 ], [ 1000000, %L20 ]
  %t69 = load i32, ptr %v133, align 4
  %t70 = add nsw i32 %t69, %t68
  store i32 %t70, ptr %v133, align 4
  %t71 = load i32, ptr %v133, align 4
  ret i32 %t71
}

define linkonce_odr dso_local zeroext i1 @"??$less@U?$Large@$03@@U1@@@YA_NAEBU?$Large@$03@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v119 = alloca ptr, align 8
  %v120 = alloca ptr, align 8
  store ptr %a0, ptr %v119, align 8
  store ptr %a1, ptr %v120, align 8
  %t0 = load ptr, ptr %v119, align 8
  %t1 = load ptr, ptr %v120, align 8
  %t2 = call i8 @"??__M@YA@AEBU?$Large@$03@@0@Z"(ptr %t0, ptr %t1)
  store i8 %t2, ptr %m0, align 1
  %t4 = load i8, ptr %m0, align 1
  %t3 = icmp eq i8 %t4, -1
  ret i1 %t3
}

$"??$less@U?$Large@$03@@U1@@@YA_NAEBU?$Large@$03@@0@Z" = comdat any

define linkonce_odr dso_local void @"??__MOuter@@QEBA@AEBU0@@Z"(ptr %this, ptr sret([1 x i8]) align 1 %ret, ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v109 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v109, align 8
  %t0 = load ptr, ptr %v109, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"??__MInner@@QEBA@AEBU0@@Z"(ptr %t1, ptr sret([1 x i8]) align 1 %m0, ptr %t0)
  %t2 = load i8, ptr %m0, align 1
  %t3 = icmp ne i8 %t2, 0
  store i8 %t2, ptr %m1, align 1
  br i1 %t3, label %L4, label %L5
L5:
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  %t5 = getelementptr inbounds i8, ptr %t0, i64 4
  %t6 = load i16, ptr %t4, align 2
  %t7 = load i16, ptr %t5, align 2
  %t8 = icmp slt i16 %t6, %t7
  br i1 %t8, label %L1, label %L6
L6:
  %t9 = icmp sgt i16 %t6, %t7
  br i1 %t9, label %L2, label %L7
L7:
  %t10 = getelementptr inbounds i8, ptr %t1, i64 6
  %t11 = getelementptr inbounds i8, ptr %t0, i64 6
  %t12 = load i16, ptr %t10, align 2
  %t13 = load i16, ptr %t11, align 2
  %t14 = icmp slt i16 %t12, %t13
  br i1 %t14, label %L1, label %L8
L8:
  %t15 = icmp sgt i16 %t12, %t13
  br i1 %t15, label %L2, label %L9
L9:
  %t16 = getelementptr inbounds i8, ptr %t1, i64 8
  %t17 = getelementptr inbounds i8, ptr %t0, i64 8
  %t18 = load i16, ptr %t16, align 2
  %t19 = load i16, ptr %t17, align 2
  %t20 = icmp slt i16 %t18, %t19
  br i1 %t20, label %L1, label %L10
L10:
  %t21 = icmp sgt i16 %t18, %t19
  br i1 %t21, label %L2, label %L11
L11:
  %t22 = getelementptr inbounds i8, ptr %t1, i64 10
  %t23 = getelementptr inbounds i8, ptr %t0, i64 10
  %t24 = call i8 @"??__M@YA?AUweak_ordering@std@@AEBUCaseless@@0@Z"(ptr %t22, ptr %t23)
  store i8 %t24, ptr %m2, align 1
  %t25 = load i8, ptr %m2, align 1
  %t26 = icmp ne i8 %t25, 0
  store i8 %t25, ptr %m1, align 1
  br i1 %t26, label %L4, label %L12
L12:
  store i8 0, ptr %ret, align 1
  ret void
L1:
  store i8 -1, ptr %ret, align 1
  ret void
L2:
  store i8 1, ptr %ret, align 1
  ret void
L3:
  store i8 -128, ptr %ret, align 1
  ret void
L4:
  %t27 = load i8, ptr %m1, align 1
  store i8 %t27, ptr %ret, align 1
  ret void
}

$"??__MOuter@@QEBA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8std@@YA_NUweak_ordering@0@H@Z"(i8 %a0, i32 %a1) comdat {
L0:
  %v39 = alloca [1 x i8], align 1
  %v40 = alloca i32, align 4
  store i8 %a0, ptr %v39, align 1
  store i32 %a1, ptr %v40, align 4
  %t0 = load i8, ptr %v39, align 1
  %t1 = sext i8 %t0 to i32
  %t2 = icmp eq i32 %t1, 0
  ret i1 %t2
}

$"??8std@@YA_NUweak_ordering@0@H@Z" = comdat any

define linkonce_odr dso_local void @"??__MFl@@QEBA@AEBU0@@Z"(ptr %this, ptr sret([1 x i8]) align 1 %ret, ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v115 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v115, align 8
  %t0 = load ptr, ptr %v115, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"??__MInner@@QEBA@AEBU0@@Z"(ptr %t1, ptr sret([1 x i8]) align 1 %m0, ptr %t0)
  %t2 = load i8, ptr %m0, align 1
  %t3 = icmp ne i8 %t2, 0
  store i8 %t2, ptr %m1, align 1
  br i1 %t3, label %L4, label %L5
L5:
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  %t5 = getelementptr inbounds i8, ptr %t0, i64 4
  %t6 = load float, ptr %t4, align 4
  %t7 = load float, ptr %t5, align 4
  %t8 = fcmp olt float %t6, %t7
  br i1 %t8, label %L1, label %L6
L6:
  %t9 = fcmp ogt float %t6, %t7
  br i1 %t9, label %L2, label %L8
L8:
  %t10 = fcmp oeq float %t6, %t7
  br i1 %t10, label %L7, label %L3
L7:
  store i8 0, ptr %ret, align 1
  ret void
L1:
  store i8 -1, ptr %ret, align 1
  ret void
L2:
  store i8 1, ptr %ret, align 1
  ret void
L3:
  store i8 -128, ptr %ret, align 1
  ret void
L4:
  %t11 = load i8, ptr %m1, align 1
  store i8 %t11, ptr %ret, align 1
  ret void
}

$"??__MFl@@QEBA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local i8 @"??__M@YA@AEBU?$Large@$03@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v96 = alloca ptr, align 8
  %v97 = alloca ptr, align 8
  store ptr %a0, ptr %v96, align 8
  store ptr %a1, ptr %v97, align 8
  %t0 = load ptr, ptr %v97, align 8
  %t1 = load ptr, ptr %v96, align 8
  %t2 = call i8 @"??__M@YA?AUstrong_ordering@std@@AEBU?$Arr@E$03@@0@Z"(ptr %t1, ptr %t0)
  store i8 %t2, ptr %m0, align 1
  %t3 = load i8, ptr %m0, align 1
  %t4 = icmp ne i8 %t3, 0
  store i8 %t3, ptr %m1, align 1
  br i1 %t4, label %L4, label %L5
L5:
  ret i8 0
L1:
  ret i8 -1
L2:
  ret i8 1
L3:
  ret i8 -128
L4:
  %t5 = load i8, ptr %m1, align 1
  ret i8 %t5
}

$"??__M@YA@AEBU?$Large@$03@@0@Z" = comdat any

define linkonce_odr dso_local void @"??__MInner@@QEBA@AEBU0@@Z"(ptr %this, ptr sret([1 x i8]) align 1 %ret, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v102 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v102, align 8
  %t0 = load ptr, ptr %v102, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %t0, align 4
  %t4 = icmp slt i32 %t2, %t3
  br i1 %t4, label %L1, label %L4
L4:
  %t5 = icmp sgt i32 %t2, %t3
  br i1 %t5, label %L2, label %L5
L5:
  store i8 0, ptr %ret, align 1
  ret void
L1:
  store i8 -1, ptr %ret, align 1
  ret void
L2:
  store i8 1, ptr %ret, align 1
  ret void
L3:
  store i8 -128, ptr %ret, align 1
  ret void
}

$"??__MInner@@QEBA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local i8 @"??__M@YA?AUweak_ordering@std@@AEBUCaseless@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v86 = alloca ptr, align 8
  %v87 = alloca ptr, align 8
  %v89 = alloca i8, align 1
  %v90 = alloca i8, align 1
  store ptr %a0, ptr %v86, align 8
  store ptr %a1, ptr %v87, align 8
  %t0 = load ptr, ptr %v86, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = or i32 %t2, 32
  %t4 = trunc i32 %t3 to i8
  store i8 %t4, ptr %v89, align 1
  %t5 = load ptr, ptr %v87, align 8
  %t6 = load i8, ptr %t5, align 1
  %t7 = sext i8 %t6 to i32
  %t8 = or i32 %t7, 32
  %t9 = trunc i32 %t8 to i8
  store i8 %t9, ptr %v90, align 1
  %t10 = load i8, ptr %v89, align 1
  %t11 = load i8, ptr %v90, align 1
  %t12 = sext i8 %t10 to i32
  %t13 = sext i8 %t11 to i32
  %t14 = icmp slt i32 %t12, %t13
  br i1 %t14, label %L1, label %L2
L1:
  br label %L3
L2:
  %t15 = load i8, ptr %v89, align 1
  %t16 = load i8, ptr %v90, align 1
  %t17 = sext i8 %t15 to i32
  %t18 = sext i8 %t16 to i32
  %t19 = icmp sgt i32 %t17, %t18
  br i1 %t19, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t20 = phi ptr [ @"?greater@weak_ordering@std@@2U12@B", %L4 ], [ @"?equivalent@weak_ordering@std@@2U12@B", %L5 ]
  br label %L3
L3:
  %t21 = phi ptr [ @"?less@weak_ordering@std@@2U12@B", %L1 ], [ %t20, %L6 ]
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t21, i64 1, i1 false)
  %t22 = load i8, ptr %m0, align 1
  ret i8 %t22
}

$"??__M@YA?AUweak_ordering@std@@AEBUCaseless@@0@Z" = comdat any

define linkonce_odr dso_local i8 @"??__M@YA?AUstrong_ordering@std@@AEBU?$Arr@E$03@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v79 = alloca ptr, align 8
  %v80 = alloca ptr, align 8
  %v82 = alloca i32, align 4
  store ptr %a0, ptr %v79, align 8
  store ptr %a1, ptr %v80, align 8
  store i32 0, ptr %v82, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v82, align 4
  %t1 = icmp slt i32 %t0, 4
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load ptr, ptr %v79, align 8
  %t3 = load i32, ptr %v82, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  %t6 = load i8, ptr %t5, align 1
  %t7 = load ptr, ptr %v80, align 8
  %t8 = load i32, ptr %v82, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = getelementptr inbounds i8, ptr %t7, i64 %t9
  %t11 = load i8, ptr %t10, align 1
  %t12 = zext i8 %t6 to i32
  %t13 = zext i8 %t11 to i32
  %t14 = icmp slt i32 %t12, %t13
  br i1 %t14, label %L5, label %L6
L5:
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 @"?less@strong_ordering@std@@2U12@B", i64 1, i1 false)
  %t15 = load i8, ptr %m0, align 1
  ret i8 %t15
L6:
  %t16 = load ptr, ptr %v79, align 8
  %t17 = load i32, ptr %v82, align 4
  %t18 = sext i32 %t17 to i64
  %t19 = getelementptr inbounds i8, ptr %t16, i64 %t18
  %t20 = load i8, ptr %t19, align 1
  %t21 = load ptr, ptr %v80, align 8
  %t22 = load i32, ptr %v82, align 4
  %t23 = sext i32 %t22 to i64
  %t24 = getelementptr inbounds i8, ptr %t21, i64 %t23
  %t25 = load i8, ptr %t24, align 1
  %t26 = zext i8 %t20 to i32
  %t27 = zext i8 %t25 to i32
  %t28 = icmp sgt i32 %t26, %t27
  br i1 %t28, label %L7, label %L8
L7:
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 @"?greater@strong_ordering@std@@2U12@B", i64 1, i1 false)
  %t29 = load i8, ptr %m1, align 1
  ret i8 %t29
L8:
  br label %L3
L3:
  %t30 = load i32, ptr %v82, align 4
  %t31 = add nsw i32 %t30, 1
  store i32 %t31, ptr %v82, align 4
  br label %L1
L4:
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 @"?equal@strong_ordering@std@@2U12@B", i64 1, i1 false)
  %t32 = load i8, ptr %m2, align 1
  ret i8 %t32
}

$"??__M@YA?AUstrong_ordering@std@@AEBU?$Arr@E$03@@0@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

