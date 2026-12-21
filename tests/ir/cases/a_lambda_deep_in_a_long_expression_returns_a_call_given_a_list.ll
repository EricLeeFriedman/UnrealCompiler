target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v110 = alloca [4 x i8], align 4
  store i32 0, ptr %v110, align 4
  %t0 = call i32 @"?run@S@@QEAAHXZ"(ptr %v110)
  ret i32 %t0
}

define internal void @"lambda.0"(ptr %closure, ptr sret([4 x i8]) align 4 %ret) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v107 = alloca i64, align 8
  %v108 = alloca i32, align 4
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp sgt i32 %t1, 0
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi i32 [ %t4, %L1 ], [ 0, %L2 ]
  %t6 = sext i32 %t5 to i64
  store i64 %t6, ptr %v107, align 8
  %t7 = load i64, ptr %v107, align 8
  %t8 = sext i32 0 to i64
  %t9 = icmp ugt i64 %t7, %t8
  br i1 %t9, label %L4, label %L5
L4:
  %t10 = load ptr, ptr %this.addr, align 8
  %t11 = load i32, ptr %t10, align 4
  store i32 %t11, ptr %v108, align 4
  %t12 = load i64, ptr %v107, align 8
  %t13 = call ptr @"??0Arg@@QEAA@_K@Z"(ptr %m2, i64 %t12)
  %t14 = getelementptr inbounds i8, ptr %m2, i64 4
  %t15 = load i32, ptr %v108, align 4
  %t16 = call i32 @"?From@Text@@SA?AU1@H@Z"(i32 %t15)
  store i32 %t16, ptr %m3, align 4
  %t17 = load i32, ptr %m3, align 4
  %t18 = call ptr @"??0Arg@@QEAA@UText@@@Z"(ptr %t14, i32 %t17)
  store ptr %m2, ptr %m1, align 8
  %t19 = getelementptr inbounds i8, ptr %m1, i64 8
  %t20 = getelementptr inbounds i8, ptr %m2, i64 8
  store ptr %t20, ptr %t19, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m1, i64 16, i1 false)
  %t21 = call ptr @"??0?$Array@UArg@@@@QEAA@V?$initializer_list@UArg@@@std@@@Z"(ptr %m0, ptr %m4)
  %t22 = call i32 @"?Format@Fmt@@SA?AUText@@HAEBU?$Array@UArg@@@@@Z"(i32 1, ptr %m0)
  store i32 %t22, ptr %ret, align 4
  ret void
L5:
  %t23 = call ptr @"?Empty@Text@@SAAEBU1@XZ"()
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %t23, i64 4, i1 false)
  ret void
L6:
  unreachable
}

define linkonce_odr dso_local i32 @"?run@S@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [4 x i8], align 4
  %m10 = alloca [4 x i8], align 4
  %m11 = alloca [4 x i8], align 4
  %m12 = alloca [4 x i8], align 4
  %m13 = alloca [4 x i8], align 4
  %m14 = alloca [4 x i8], align 4
  %m15 = alloca [4 x i8], align 4
  %m16 = alloca [4 x i8], align 4
  %m17 = alloca [4 x i8], align 4
  %m18 = alloca [4 x i8], align 4
  %m19 = alloca [4 x i8], align 4
  %m20 = alloca [4 x i8], align 4
  %m21 = alloca [4 x i8], align 4
  %m22 = alloca [4 x i8], align 4
  %m23 = alloca [4 x i8], align 4
  %m24 = alloca [4 x i8], align 4
  %m25 = alloca [4 x i8], align 4
  %m26 = alloca [4 x i8], align 4
  %m27 = alloca [4 x i8], align 4
  %m28 = alloca [4 x i8], align 4
  %m29 = alloca [4 x i8], align 4
  %m30 = alloca [4 x i8], align 4
  %m31 = alloca [4 x i8], align 4
  %m32 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 0, ptr %m0, align 4
  %t0 = call ptr @"?p@S@@QEAAAEAU1@H@Z"(ptr %m0, i32 1)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 0, ptr %m1, align 4
  %t1 = call ptr @"?p@S@@QEAAAEAU1@H@Z"(ptr %m1, i32 1)
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 4, i1 false)
  store i32 0, ptr %m2, align 4
  %t2 = call ptr @"?p@S@@QEAAAEAU1@H@Z"(ptr %m2, i32 1)
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 4, i1 false)
  store i32 0, ptr %m3, align 4
  %t3 = call ptr @"?p@S@@QEAAAEAU1@H@Z"(ptr %m3, i32 1)
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 4, i1 false)
  store i32 0, ptr %m4, align 4
  %t4 = call ptr @"?p@S@@QEAAAEAU1@H@Z"(ptr %m4, i32 1)
  call void @llvm.memset.p0.i64(ptr align 4 %m5, i8 0, i64 4, i1 false)
  store i32 0, ptr %m5, align 4
  %t5 = call ptr @"?p@S@@QEAAAEAU1@H@Z"(ptr %m5, i32 1)
  call void @llvm.memset.p0.i64(ptr align 4 %m6, i8 0, i64 4, i1 false)
  store i32 0, ptr %m6, align 4
  %t6 = call ptr @"?p@S@@QEAAAEAU1@H@Z"(ptr %m6, i32 1)
  call void @llvm.memset.p0.i64(ptr align 4 %m7, i8 0, i64 4, i1 false)
  store i32 0, ptr %m7, align 4
  %t7 = call ptr @"?p@S@@QEAAAEAU1@H@Z"(ptr %m7, i32 1)
  call void @llvm.memset.p0.i64(ptr align 4 %m8, i8 0, i64 4, i1 false)
  store i32 0, ptr %m8, align 4
  %t8 = call ptr @"?p@S@@QEAAAEAU1@H@Z"(ptr %m8, i32 1)
  call void @llvm.memset.p0.i64(ptr align 4 %m9, i8 0, i64 4, i1 false)
  store i32 0, ptr %m9, align 4
  %t9 = call ptr @"?p@S@@QEAAAEAU1@H@Z"(ptr %m9, i32 1)
  call void @llvm.memset.p0.i64(ptr align 4 %m10, i8 0, i64 4, i1 false)
  store i32 0, ptr %m10, align 4
  %t10 = call ptr @"?p@S@@QEAAAEAU1@H@Z"(ptr %m10, i32 1)
  call void @llvm.memset.p0.i64(ptr align 4 %m11, i8 0, i64 4, i1 false)
  store i32 0, ptr %m11, align 4
  %t11 = call ptr @"?p@S@@QEAAAEAU1@H@Z"(ptr %m11, i32 1)
  call void @llvm.memset.p0.i64(ptr align 4 %m12, i8 0, i64 4, i1 false)
  store i32 0, ptr %m12, align 4
  %t12 = call ptr @"?p@S@@QEAAAEAU1@H@Z"(ptr %m12, i32 1)
  call void @llvm.memset.p0.i64(ptr align 4 %m13, i8 0, i64 4, i1 false)
  store i32 0, ptr %m13, align 4
  %t13 = call ptr @"?p@S@@QEAAAEAU1@H@Z"(ptr %m13, i32 1)
  call void @llvm.memset.p0.i64(ptr align 4 %m14, i8 0, i64 4, i1 false)
  store i32 0, ptr %m14, align 4
  %t14 = call ptr @"?p@S@@QEAAAEAU1@H@Z"(ptr %m14, i32 1)
  call void @llvm.memset.p0.i64(ptr align 4 %m15, i8 0, i64 4, i1 false)
  store i32 0, ptr %m15, align 4
  %t15 = call ptr @"?p@S@@QEAAAEAU1@H@Z"(ptr %m15, i32 1)
  call void @llvm.memset.p0.i64(ptr align 4 %m16, i8 0, i64 4, i1 false)
  store i32 0, ptr %m16, align 4
  %t16 = call ptr @"?p@S@@QEAAAEAU1@H@Z"(ptr %m16, i32 1)
  call void @llvm.memset.p0.i64(ptr align 4 %m17, i8 0, i64 4, i1 false)
  store i32 0, ptr %m17, align 4
  %t17 = call ptr @"?p@S@@QEAAAEAU1@H@Z"(ptr %m17, i32 1)
  call void @llvm.memset.p0.i64(ptr align 4 %m18, i8 0, i64 4, i1 false)
  store i32 0, ptr %m18, align 4
  %t18 = call ptr @"?p@S@@QEAAAEAU1@H@Z"(ptr %m18, i32 1)
  call void @llvm.memset.p0.i64(ptr align 4 %m19, i8 0, i64 4, i1 false)
  store i32 0, ptr %m19, align 4
  %t19 = call ptr @"?p@S@@QEAAAEAU1@H@Z"(ptr %m19, i32 1)
  call void @llvm.memset.p0.i64(ptr align 4 %m20, i8 0, i64 4, i1 false)
  store i32 0, ptr %m20, align 4
  %t20 = call ptr @"?p@S@@QEAAAEAU1@H@Z"(ptr %m20, i32 1)
  call void @llvm.memset.p0.i64(ptr align 4 %m21, i8 0, i64 4, i1 false)
  store i32 0, ptr %m21, align 4
  %t21 = call ptr @"?p@S@@QEAAAEAU1@H@Z"(ptr %m21, i32 1)
  call void @llvm.memset.p0.i64(ptr align 4 %m22, i8 0, i64 4, i1 false)
  store i32 0, ptr %m22, align 4
  %t22 = call ptr @"?p@S@@QEAAAEAU1@H@Z"(ptr %m22, i32 1)
  call void @llvm.memset.p0.i64(ptr align 4 %m23, i8 0, i64 4, i1 false)
  store i32 0, ptr %m23, align 4
  %t23 = call ptr @"?p@S@@QEAAAEAU1@H@Z"(ptr %m23, i32 1)
  call void @llvm.memset.p0.i64(ptr align 4 %m24, i8 0, i64 4, i1 false)
  store i32 0, ptr %m24, align 4
  %t24 = call ptr @"?p@S@@QEAAAEAU1@H@Z"(ptr %m24, i32 1)
  call void @llvm.memset.p0.i64(ptr align 4 %m25, i8 0, i64 4, i1 false)
  store i32 0, ptr %m25, align 4
  %t25 = call ptr @"?p@S@@QEAAAEAU1@H@Z"(ptr %m25, i32 1)
  call void @llvm.memset.p0.i64(ptr align 4 %m26, i8 0, i64 4, i1 false)
  store i32 0, ptr %m26, align 4
  %t26 = call ptr @"?p@S@@QEAAAEAU1@H@Z"(ptr %m26, i32 1)
  call void @llvm.memset.p0.i64(ptr align 4 %m27, i8 0, i64 4, i1 false)
  store i32 0, ptr %m27, align 4
  %t27 = call ptr @"?p@S@@QEAAAEAU1@H@Z"(ptr %m27, i32 1)
  call void @llvm.memset.p0.i64(ptr align 4 %m28, i8 0, i64 4, i1 false)
  store i32 0, ptr %m28, align 4
  %t28 = call ptr @"?p@S@@QEAAAEAU1@H@Z"(ptr %m28, i32 1)
  call void @llvm.memset.p0.i64(ptr align 4 %m29, i8 0, i64 4, i1 false)
  store i32 0, ptr %m29, align 4
  %t29 = call ptr @"?p@S@@QEAAAEAU1@H@Z"(ptr %m29, i32 1)
  call void @llvm.memset.p0.i64(ptr align 4 %m30, i8 0, i64 4, i1 false)
  store i32 0, ptr %m30, align 4
  %t30 = load ptr, ptr %this.addr, align 8
  store ptr %t30, ptr %m32, align 8
  %t31 = call ptr @"??$?0V<lambda_1>@?1??run@S@@QEAAHXZ@@?$Fun@$$A6A?AUText@@XZ@@QEAA@$$QEAV<lambda_1>@?1??run@S@@QEAAHXZ@@Z"(ptr %m31, ptr %m32)
  %t32 = call ptr @"?t@S@@QEAAAEAU1@$$QEAU?$Fun@$$A6A?AUText@@XZ@@@Z"(ptr %m30, ptr %m31)
  %t33 = call ptr @"?p@S@@QEAAAEAU1@H@Z"(ptr %t32, i32 2)
  %t34 = call ptr @"??AS@@QEAAAEAU0@AEAU0@@Z"(ptr %t29, ptr %t33)
  %t35 = call ptr @"??AS@@QEAAAEAU0@AEAU0@@Z"(ptr %t28, ptr %t34)
  %t36 = call ptr @"??AS@@QEAAAEAU0@AEAU0@@Z"(ptr %t27, ptr %t35)
  %t37 = call ptr @"??AS@@QEAAAEAU0@AEAU0@@Z"(ptr %t26, ptr %t36)
  %t38 = call ptr @"??AS@@QEAAAEAU0@AEAU0@@Z"(ptr %t25, ptr %t37)
  %t39 = call ptr @"??AS@@QEAAAEAU0@AEAU0@@Z"(ptr %t24, ptr %t38)
  %t40 = call ptr @"??AS@@QEAAAEAU0@AEAU0@@Z"(ptr %t23, ptr %t39)
  %t41 = call ptr @"??AS@@QEAAAEAU0@AEAU0@@Z"(ptr %t22, ptr %t40)
  %t42 = call ptr @"??AS@@QEAAAEAU0@AEAU0@@Z"(ptr %t21, ptr %t41)
  %t43 = call ptr @"??AS@@QEAAAEAU0@AEAU0@@Z"(ptr %t20, ptr %t42)
  %t44 = call ptr @"??AS@@QEAAAEAU0@AEAU0@@Z"(ptr %t19, ptr %t43)
  %t45 = call ptr @"??AS@@QEAAAEAU0@AEAU0@@Z"(ptr %t18, ptr %t44)
  %t46 = call ptr @"??AS@@QEAAAEAU0@AEAU0@@Z"(ptr %t17, ptr %t45)
  %t47 = call ptr @"??AS@@QEAAAEAU0@AEAU0@@Z"(ptr %t16, ptr %t46)
  %t48 = call ptr @"??AS@@QEAAAEAU0@AEAU0@@Z"(ptr %t15, ptr %t47)
  %t49 = call ptr @"??AS@@QEAAAEAU0@AEAU0@@Z"(ptr %t14, ptr %t48)
  %t50 = call ptr @"??AS@@QEAAAEAU0@AEAU0@@Z"(ptr %t13, ptr %t49)
  %t51 = call ptr @"??AS@@QEAAAEAU0@AEAU0@@Z"(ptr %t12, ptr %t50)
  %t52 = call ptr @"??AS@@QEAAAEAU0@AEAU0@@Z"(ptr %t11, ptr %t51)
  %t53 = call ptr @"??AS@@QEAAAEAU0@AEAU0@@Z"(ptr %t10, ptr %t52)
  %t54 = call ptr @"??AS@@QEAAAEAU0@AEAU0@@Z"(ptr %t9, ptr %t53)
  %t55 = call ptr @"??AS@@QEAAAEAU0@AEAU0@@Z"(ptr %t8, ptr %t54)
  %t56 = call ptr @"??AS@@QEAAAEAU0@AEAU0@@Z"(ptr %t7, ptr %t55)
  %t57 = call ptr @"??AS@@QEAAAEAU0@AEAU0@@Z"(ptr %t6, ptr %t56)
  %t58 = call ptr @"??AS@@QEAAAEAU0@AEAU0@@Z"(ptr %t5, ptr %t57)
  %t59 = call ptr @"??AS@@QEAAAEAU0@AEAU0@@Z"(ptr %t4, ptr %t58)
  %t60 = call ptr @"??AS@@QEAAAEAU0@AEAU0@@Z"(ptr %t3, ptr %t59)
  %t61 = call ptr @"??AS@@QEAAAEAU0@AEAU0@@Z"(ptr %t2, ptr %t60)
  %t62 = call ptr @"??AS@@QEAAAEAU0@AEAU0@@Z"(ptr %t1, ptr %t61)
  %t63 = call ptr @"??AS@@QEAAAEAU0@AEAU0@@Z"(ptr %t0, ptr %t62)
  %t64 = load i32, ptr %t63, align 4
  ret i32 %t64
}

$"?run@S@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?p@S@@QEAAAEAU1@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v101 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v101, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?p@S@@QEAAAEAU1@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Arg@@QEAA@_K@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v64 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v64, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i64, ptr %v64, align 8
  %t3 = trunc i64 %t2 to i32
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Arg@@QEAA@_K@Z" = comdat any

define linkonce_odr dso_local i32 @"?From@Text@@SA?AU1@H@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v58 = alloca i32, align 4
  store i32 %a0, ptr %v58, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v58, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = load i32, ptr %m0, align 4
  ret i32 %t1
}

$"?From@Text@@SA?AU1@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Arg@@QEAA@UText@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v66 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v66, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v66, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Arg@@QEAA@UText@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Array@UArg@@@@QEAA@V?$initializer_list@UArg@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v73 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v73, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v73, align 8
  %t3 = call i64 @"?size@?$initializer_list@UArg@@@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Array@UArg@@@@QEAA@V?$initializer_list@UArg@@@std@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?Format@Fmt@@SA?AUText@@HAEBU?$Array@UArg@@@@@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v86 = alloca i32, align 4
  %v87 = alloca ptr, align 8
  store i32 %a0, ptr %v86, align 4
  store ptr %a1, ptr %v87, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v86, align 4
  %t1 = load ptr, ptr %v87, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  store i32 %t3, ptr %m0, align 4
  %t4 = load i32, ptr %m0, align 4
  ret i32 %t4
}

$"?Format@Fmt@@SA?AUText@@HAEBU?$Array@UArg@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?Empty@Text@@SAAEBU1@XZ"() comdat {
L0:
  ret ptr @"?t@?1??Empty@Text@@SAAEBU2@XZ@4U2@A"
}

$"?Empty@Text@@SAAEBU1@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0V<lambda_1>@?1??run@S@@QEAAHXZ@@?$Fun@$$A6A?AUText@@XZ@@QEAA@$$QEAV<lambda_1>@?1??run@S@@QEAAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v47, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v47, align 8
  call void @"lambda.0"(ptr %t2, ptr sret([4 x i8]) align 4 %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0V<lambda_1>@?1??run@S@@QEAAHXZ@@?$Fun@$$A6A?AUText@@XZ@@QEAA@$$QEAV<lambda_1>@?1??run@S@@QEAAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"?t@S@@QEAAAEAU1@$$QEAU?$Fun@$$A6A?AUText@@XZ@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v99 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v99, align 8
  %t0 = load ptr, ptr %v99, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"?t@S@@QEAAAEAU1@$$QEAU?$Fun@$$A6A?AUText@@XZ@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??AS@@QEAAAEAU0@AEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v103 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v103, align 8
  %t0 = load ptr, ptr %v103, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??AS@@QEAAAEAU0@AEAU0@@Z" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@UArg@@@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = ptrtoint ptr %t2 to i64
  %t6 = ptrtoint ptr %t4 to i64
  %t7 = sub i64 %t5, %t6
  %t8 = sdiv exact i64 %t7, 4
  ret i64 %t8
}

$"?size@?$initializer_list@UArg@@@std@@QEBA_KXZ" = comdat any

$"?t@?1??Empty@Text@@SAAEBU2@XZ@4U2@A" = comdat any

@"?t@?1??Empty@Text@@SAAEBU2@XZ@4U2@A" = linkonce_odr dso_local global [4 x i8] c"\00\00\00\00", comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

