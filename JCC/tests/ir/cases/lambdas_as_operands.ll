target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?nothing@@YAXXZ"() {
L0:
  ret void
}

define internal i32 @"lambda.5"(ptr %closure, i32 %a0) {
L0:
  %v46 = alloca i32, align 4
  store i32 %a0, ptr %v46, align 4
  %t0 = load i32, ptr %v46, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define internal i32 @"lambda.6"(ptr %closure, ptr %a0) {
L0:
  %v47 = alloca ptr, align 8
  store ptr %a0, ptr %v47, align 8
  %t0 = load ptr, ptr %v47, align 8
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v49 = alloca i32, align 4
  store i32 %a0, ptr %v49, align 4
  %t0 = load i32, ptr %v49, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v51 = alloca i32, align 4
  store i32 %a0, ptr %v51, align 4
  %t0 = load i32, ptr %v51, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$?UHV<lambda_1>@?1??run@@YAHXZ@@@YAHAEBHV<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %a0, i8 %a1) comdat {
L0:
  %v13 = alloca ptr, align 8
  %v14 = alloca [1 x i8], align 1
  store ptr %a0, ptr %v13, align 8
  store i8 %a1, ptr %v14, align 1
  %t0 = load ptr, ptr %v13, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 @"lambda.5"(ptr %v14, i32 %t1)
  ret i32 %t2
}

$"??$?UHV<lambda_1>@?1??run@@YAHXZ@@@YAHAEBHV<lambda_1>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?U$$BY01HV<lambda_2>@?1??run@@YAHXZ@@@YAHAEAY01$$CBHV<lambda_2>@?1??run@@YAHXZ@@Z"(ptr %a0, i8 %a1) comdat {
L0:
  %v13 = alloca ptr, align 8
  %v14 = alloca [1 x i8], align 1
  store ptr %a0, ptr %v13, align 8
  store i8 %a1, ptr %v14, align 1
  %t0 = load ptr, ptr %v13, align 8
  %t1 = call i32 @"lambda.6"(ptr %v14, ptr %t0)
  ret i32 %t1
}

$"??$?U$$BY01HV<lambda_2>@?1??run@@YAHXZ@@@YAHAEAY01$$CBHV<lambda_2>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"??$?5V<lambda_3>@?1??run@@YAHXZ@V<lambda_4>@?1??1@YAHXZ@@@YA?A_PV<lambda_3>@?1??run@@YAHXZ@V<lambda_4>@?1??1@YAHXZ@@Z"(ptr sret([2 x i8]) align 1 %ret, i8 %a0, i8 %a1) comdat {
L0:
  %m0 = alloca [2 x i8], align 1
  %v19 = alloca [1 x i8], align 1
  %v20 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v19, align 1
  store i8 %a1, ptr %v20, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v20, i64 1, i1 false)
  %t0 = getelementptr inbounds i8, ptr %m0, i64 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 %v19, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %m0, i64 2, i1 false)
  ret void
}

$"??$?5V<lambda_3>@?1??run@@YAHXZ@V<lambda_4>@?1??1@YAHXZ@@@YA?A_PV<lambda_3>@?1??run@@YAHXZ@V<lambda_4>@?1??1@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.8"(ptr %closure, i32 %a0) {
L0:
  %v20 = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  %v23 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v20, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 1
  store ptr %c1, ptr %v19, align 8
  store i32 %a0, ptr %v23, align 4
  %t0 = load ptr, ptr %v20, align 8
  %t1 = load ptr, ptr %v19, align 8
  %t2 = load i32, ptr %v23, align 4
  %t3 = call i32 @"lambda.0"(ptr %t1, i32 %t2)
  %t4 = call i32 @"lambda.1"(ptr %t0, i32 %t3)
  ret i32 %t4
}

define linkonce_odr dso_local void @"??$?5V<lambda_1>@?1???$?5V<lambda_3>@?1??run@@YAHXZ@V<lambda_4>@?1??1@YAHXZ@@@YA?A_PV<lambda_3>@?1??run@@YAHXZ@V<lambda_4>@?1??2@YAHXZ@@Z@V1?1??2@YAHXZ@@@YA?A_PV<lambda_1>@?1???$?5V<lambda_3>@?1??run@@YAHXZ@V<lambda_4>@?1??1@YAHXZ@@@YA?A_PV<lambda_3>@?1??run@@YAHXZ@V<lambda_4>@?1??2@YAHXZ@@Z@0@Z"(ptr sret([3 x i8]) align 1 %ret, i16 %a0, i8 %a1) comdat {
L0:
  %m0 = alloca [3 x i8], align 1
  %v19 = alloca [2 x i8], align 1
  %v20 = alloca [1 x i8], align 1
  store i16 %a0, ptr %v19, align 1
  store i8 %a1, ptr %v20, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %v20, i64 1, i1 false)
  %t0 = getelementptr inbounds i8, ptr %m0, i64 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t0, ptr align 1 %v19, i64 2, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %ret, ptr align 1 %m0, i64 3, i1 false)
  ret void
}

$"??$?5V<lambda_1>@?1???$?5V<lambda_3>@?1??run@@YAHXZ@V<lambda_4>@?1??1@YAHXZ@@@YA?A_PV<lambda_3>@?1??run@@YAHXZ@V<lambda_4>@?1??2@YAHXZ@@Z@V1?1??2@YAHXZ@@@YA?A_PV<lambda_1>@?1???$?5V<lambda_3>@?1??run@@YAHXZ@V<lambda_4>@?1??1@YAHXZ@@@YA?A_PV<lambda_3>@?1??run@@YAHXZ@V<lambda_4>@?1??2@YAHXZ@@Z@0@Z" = comdat any

define internal i32 @"lambda.10"(ptr %closure, i32 %a0) {
L0:
  %v20 = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  %v23 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v20, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 1
  store ptr %c1, ptr %v19, align 8
  store i32 %a0, ptr %v23, align 4
  %t0 = load ptr, ptr %v20, align 8
  %t1 = load ptr, ptr %v19, align 8
  %t2 = load i32, ptr %v23, align 4
  %t3 = call i32 @"lambda.8"(ptr %t1, i32 %t2)
  %t4 = call i32 @"lambda.0"(ptr %t0, i32 %t3)
  ret i32 %t4
}

define internal i32 @"lambda.11"(ptr %closure, i32 %a0) {
L0:
  %v56 = alloca i32, align 4
  store i32 %a0, ptr %v56, align 4
  %t0 = load i32, ptr %v56, align 4
  ret i32 %t0
}

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %v44 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal void @"lambda.4"(ptr %closure) {
L0:
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [2 x i8], align 1
  %m9 = alloca [2 x i8], align 1
  %m10 = alloca [1 x i8], align 1
  %m11 = alloca [1 x i8], align 1
  %m12 = alloca [2 x i8], align 1
  %m13 = alloca [1 x i8], align 1
  %m14 = alloca [3 x i8], align 1
  %m15 = alloca [1 x i8], align 1
  %m16 = alloca [1 x i8], align 1
  %m17 = alloca [1 x i8], align 1
  %m18 = alloca [1 x i8], align 1
  %m19 = alloca [4 x i8], align 4
  %m20 = alloca [1 x i8], align 1
  %m21 = alloca [8 x i8], align 8
  %m22 = alloca [8 x i8], align 8
  %m23 = alloca [8 x i8], align 8
  %m24 = alloca [8 x i8], align 8
  %m25 = alloca [8 x i8], align 8
  %m26 = alloca [8 x i8], align 8
  %v44 = alloca i32, align 4
  %v45 = alloca [2 x i32], align 4
  %v48 = alloca [1 x i8], align 1
  %v50 = alloca [1 x i8], align 1
  %v53 = alloca ptr, align 8
  %v54 = alloca i8, align 1
  %v55 = alloca [1 x i8], align 1
  %v58 = alloca ptr, align 8
  %v59 = alloca [4 x i8], align 4
  %v60 = alloca [1 x i8], align 1
  %v61 = alloca [1 x i8], align 1
  %v62 = alloca float, align 4
  %v63 = alloca { i32, i32, i32 }, align 4
  store i32 4, ptr %v44, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v45, i8 0, i64 8, i1 false)
  store i32 1, ptr %v45, align 4
  %t0 = getelementptr inbounds i8, ptr %v45, i64 4
  store i32 2, ptr %t0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t1 = load i8, ptr %m0, align 1
  %t2 = call i32 @"??$?UHV<lambda_1>@?1??run@@YAHXZ@@@YAHAEBHV<lambda_1>@?1??run@@YAHXZ@@Z"(ptr %v44, i8 %t1)
  %t3 = icmp ne i32 %t2, 8
  br i1 %t3, label %L2, label %L1
L1:
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %m3, i64 1, i1 false)
  %t4 = load i8, ptr %m2, align 1
  %t5 = call i32 @"??$?U$$BY01HV<lambda_2>@?1??run@@YAHXZ@@@YAHAEAY01$$CBHV<lambda_2>@?1??run@@YAHXZ@@Z"(ptr %v45, i8 %t4)
  %t6 = icmp ne i32 %t5, 2
  br label %L2
L2:
  %t7 = phi i1 [ true, %L0 ], [ %t6, %L1 ]
  br i1 %t7, label %L3, label %L4
L3:
  ret i32 1
L4:
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v48, ptr align 1 %m4, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v50, ptr align 1 %m5, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m6, ptr align 1 %v48, i64 1, i1 false)
  %t8 = load i8, ptr %m6, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m7, ptr align 1 %v50, i64 1, i1 false)
  %t9 = load i8, ptr %m7, align 1
  call void @"??$?5V<lambda_3>@?1??run@@YAHXZ@V<lambda_4>@?1??1@YAHXZ@@@YA?A_PV<lambda_3>@?1??run@@YAHXZ@V<lambda_4>@?1??1@YAHXZ@@Z"(ptr sret([2 x i8]) align 1 %m8, i8 %t8, i8 %t9)
  %t10 = call i32 @"lambda.8"(ptr %m8, i32 2)
  %t11 = icmp ne i32 %t10, 9
  br i1 %t11, label %L6, label %L5
L5:
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m10, ptr align 1 %v48, i64 1, i1 false)
  %t12 = load i8, ptr %m10, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m11, ptr align 1 %v50, i64 1, i1 false)
  %t13 = load i8, ptr %m11, align 1
  call void @"??$?5V<lambda_3>@?1??run@@YAHXZ@V<lambda_4>@?1??1@YAHXZ@@@YA?A_PV<lambda_3>@?1??run@@YAHXZ@V<lambda_4>@?1??1@YAHXZ@@Z"(ptr sret([2 x i8]) align 1 %m12, i8 %t12, i8 %t13)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m9, ptr align 1 %m12, i64 2, i1 false)
  %t14 = load i16, ptr %m9, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m13, ptr align 1 %v48, i64 1, i1 false)
  %t15 = load i8, ptr %m13, align 1
  call void @"??$?5V<lambda_1>@?1???$?5V<lambda_3>@?1??run@@YAHXZ@V<lambda_4>@?1??1@YAHXZ@@@YA?A_PV<lambda_3>@?1??run@@YAHXZ@V<lambda_4>@?1??2@YAHXZ@@Z@V1?1??2@YAHXZ@@@YA?A_PV<lambda_1>@?1???$?5V<lambda_3>@?1??run@@YAHXZ@V<lambda_4>@?1??1@YAHXZ@@@YA?A_PV<lambda_3>@?1??run@@YAHXZ@V<lambda_4>@?1??2@YAHXZ@@Z@0@Z"(ptr sret([3 x i8]) align 1 %m14, i16 %t14, i8 %t15)
  %t16 = call i32 @"lambda.10"(ptr %m14, i32 2)
  %t17 = icmp ne i32 %t16, 10
  br label %L6
L6:
  %t18 = phi i1 [ true, %L4 ], [ %t17, %L5 ]
  br i1 %t18, label %L8, label %L7
L7:
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m15, ptr align 1 %v48, i64 1, i1 false)
  %t19 = load i8, ptr %m15, align 1
  %t20 = call i32 @"??$?SV<lambda_3>@?1??run@@YAHXZ@@@YAHV<lambda_3>@?1??run@@YAHXZ@@Z"(i8 %t19)
  %t21 = icmp ne i32 %t20, 2
  br label %L8
L8:
  %t22 = phi i1 [ true, %L6 ], [ %t21, %L7 ]
  br i1 %t22, label %L10, label %L9
L9:
  %t23 = load i8, ptr %m16, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m17, ptr align 1 %v48, i64 1, i1 false)
  %t24 = load i8, ptr %m17, align 1
  %t25 = call i32 @"??$?8V<lambda_3>@?1??run@@YAHXZ@@@YAHV<lambda_3>@?1??run@@YAHXZ@UHolder@@@Z"(i8 %t24, i8 %t23)
  %t26 = icmp ne i32 %t25, 7
  br label %L10
L10:
  %t27 = phi i1 [ true, %L8 ], [ %t26, %L9 ]
  br i1 %t27, label %L11, label %L12
L11:
  ret i32 2
L12:
  store ptr @"lambda.0.invoke", ptr %v53, align 8
  %t28 = icmp eq ptr @"lambda.0.invoke", null
  %t29 = zext i1 %t28 to i8
  store i8 %t29, ptr %v54, align 1
  %t30 = load i8, ptr %v54, align 1
  %t31 = trunc i8 %t30 to i1
  br i1 %t31, label %L14, label %L13
L13:
  %t32 = icmp eq ptr null, @"lambda.0.invoke"
  br label %L14
L14:
  %t33 = phi i1 [ true, %L12 ], [ %t32, %L13 ]
  br i1 %t33, label %L16, label %L15
L15:
  %t34 = icmp ne ptr @"lambda.0.invoke", null
  %t35 = xor i1 %t34, true
  br label %L16
L16:
  %t36 = phi i1 [ true, %L14 ], [ %t35, %L15 ]
  br i1 %t36, label %L18, label %L17
L17:
  %t37 = load ptr, ptr %v53, align 8
  %t38 = icmp ne ptr @"lambda.0.invoke", %t37
  br i1 %t38, label %L19, label %L20
L19:
  %t39 = load ptr, ptr %v53, align 8
  %t40 = icmp eq ptr %t39, null
  br label %L20
L20:
  %t41 = phi i1 [ false, %L17 ], [ %t40, %L19 ]
  br label %L18
L18:
  %t42 = phi i1 [ true, %L16 ], [ %t41, %L20 ]
  br i1 %t42, label %L22, label %L21
L21:
  %t43 = icmp eq ptr @"lambda.1.invoke", @"lambda.0.invoke"
  br i1 %t43, label %L23, label %L24
L23:
  %t44 = load ptr, ptr %v53, align 8
  %t45 = icmp ne ptr %t44, null
  %t46 = xor i1 %t45, true
  br label %L24
L24:
  %t47 = phi i1 [ false, %L21 ], [ %t46, %L23 ]
  br label %L22
L22:
  %t48 = phi i1 [ true, %L18 ], [ %t47, %L24 ]
  br i1 %t48, label %L25, label %L26
L25:
  ret i32 3
L26:
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v55, ptr align 1 %m18, i64 1, i1 false)
  store ptr @"lambda.11.invoke", ptr %v58, align 8
  %t49 = load ptr, ptr %v58, align 8
  %t50 = icmp ne ptr @"lambda.11.invoke", %t49
  br i1 %t50, label %L28, label %L27
L27:
  %t51 = sext i32 1 to i64
  %t52 = icmp ne i64 1, %t51
  br label %L28
L28:
  %t53 = phi i1 [ true, %L26 ], [ %t52, %L27 ]
  br i1 %t53, label %L29, label %L30
L29:
  ret i32 4
L30:
  %t54 = load i32, ptr %v44, align 4
  store i32 %t54, ptr %m19, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v59, ptr align 4 %m19, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v60, ptr align 1 %m20, i64 1, i1 false)
  store ptr null, ptr %m21, align 8
  %t55 = call i32 @"??$asked@AEAV<lambda_6>@?1??run@@YAHXZ@$$T@@YAHAEAV<lambda_6>@?1??run@@YAHXZ@$$QEA$$T@Z"(ptr %v59, ptr %m21)
  %t56 = icmp ne i32 %t55, 0
  br i1 %t56, label %L32, label %L31
L31:
  store ptr null, ptr %m22, align 8
  %t57 = call i32 @"??$asked@AEAV<lambda_5>@?1??run@@YAHXZ@$$T@@YAHAEAV<lambda_5>@?1??run@@YAHXZ@$$QEA$$T@Z"(ptr %v55, ptr %m22)
  %t58 = icmp ne i32 %t57, 0
  br label %L32
L32:
  %t59 = phi i1 [ true, %L30 ], [ %t58, %L31 ]
  br i1 %t59, label %L34, label %L33
L33:
  %t60 = call i32 @"??$asked@AEAHAEAV<lambda_7>@?1??run@@YAHXZ@@@YAHAEAHAEAV<lambda_7>@?1??run@@YAHXZ@@Z"(ptr %v44, ptr %v60)
  %t61 = icmp ne i32 %t60, 0
  br label %L34
L34:
  %t62 = phi i1 [ true, %L32 ], [ %t61, %L33 ]
  br i1 %t62, label %L36, label %L35
L35:
  %t63 = call i32 @"??$asked@A6AXXZAEAH@@YAHA6AXXZAEAH@Z"(ptr @"?nothing@@YAXXZ", ptr %v44)
  %t64 = icmp ne i32 %t63, 0
  br label %L36
L36:
  %t65 = phi i1 [ true, %L34 ], [ %t64, %L35 ]
  br i1 %t65, label %L38, label %L37
L37:
  store ptr null, ptr %m23, align 8
  %t66 = call i32 @"??$asked@AEAV<lambda_7>@?1??run@@YAHXZ@$$T@@YAHAEAV<lambda_7>@?1??run@@YAHXZ@$$QEA$$T@Z"(ptr %v60, ptr %m23)
  %t67 = icmp ne i32 %t66, 1
  br label %L38
L38:
  %t68 = phi i1 [ true, %L36 ], [ %t67, %L37 ]
  br i1 %t68, label %L40, label %L39
L39:
  %t69 = call i32 @"??$asked@AEAV<lambda_7>@?1??run@@YAHXZ@A6AXXZ@@YAHAEAV<lambda_7>@?1??run@@YAHXZ@A6AXXZ@Z"(ptr %v60, ptr @"?nothing@@YAXXZ")
  %t70 = icmp ne i32 %t69, 3
  br label %L40
L40:
  %t71 = phi i1 [ true, %L38 ], [ %t70, %L39 ]
  br i1 %t71, label %L41, label %L42
L41:
  ret i32 5
L42:
  %t72 = sitofp i32 0 to float
  store float %t72, ptr %v62, align 4
  store { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, ptr %v63, align 4
  %t73 = call i32 @"lambda.0"(ptr %v48, i32 1)
  %t74 = icmp ne i32 %t73, 2
  br i1 %t74, label %L44, label %L43
L43:
  %t75 = icmp ne i32 5, 5
  br label %L44
L44:
  %t76 = phi i1 [ true, %L42 ], [ %t75, %L43 ]
  br i1 %t76, label %L46, label %L45
L45:
  store ptr %v62, ptr %m24, align 8
  %t77 = call i32 @"??$asked@AEAY01HPEAM@@YAHAEAY01H$$QEAPEAM@Z"(ptr %v45, ptr %m24)
  %t78 = icmp ne i32 %t77, 0
  br label %L46
L46:
  %t79 = phi i1 [ true, %L44 ], [ %t78, %L45 ]
  br i1 %t79, label %L48, label %L47
L47:
  store ptr null, ptr %m25, align 8
  %t80 = call i32 @"??$asked@$$TAEAPEQS@@H@@YAH$$QEA$$TAEAPEQS@@H@Z"(ptr %m25, ptr %v63)
  %t81 = icmp ne i32 %t80, 1
  br label %L48
L48:
  %t82 = phi i1 [ true, %L46 ], [ %t81, %L47 ]
  br i1 %t82, label %L50, label %L49
L49:
  store ptr null, ptr %m26, align 8
  %t83 = call i32 @"??$asked@AEAPEQS@@H$$T@@YAHAEAPEQS@@H$$QEA$$T@Z"(ptr %v63, ptr %m26)
  %t84 = icmp ne i32 %t83, 1
  br label %L50
L50:
  %t85 = phi i1 [ true, %L48 ], [ %t84, %L49 ]
  br i1 %t85, label %L51, label %L52
L51:
  ret i32 6
L52:
  ret i32 0
}

define linkonce_odr dso_local i32 @"??$?SV<lambda_3>@?1??run@@YAHXZ@@@YAHV<lambda_3>@?1??run@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v25 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v25, align 1
  %t0 = call i32 @"lambda.0"(ptr %v25, i32 1)
  ret i32 %t0
}

$"??$?SV<lambda_3>@?1??run@@YAHXZ@@@YAHV<lambda_3>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?8V<lambda_3>@?1??run@@YAHXZ@@@YAHV<lambda_3>@?1??run@@YAHXZ@UHolder@@@Z"(i8 %a0, i8 %a1) comdat {
L0:
  %v33 = alloca [1 x i8], align 1
  %v34 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v33, align 1
  store i8 %a1, ptr %v34, align 1
  ret i32 7
}

$"??$?8V<lambda_3>@?1??run@@YAHXZ@@@YAHV<lambda_3>@?1??run@@YAHXZ@UHolder@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$asked@AEAV<lambda_6>@?1??run@@YAHXZ@$$T@@YAHAEAV<lambda_6>@?1??run@@YAHXZ@$$QEA$$T@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  store ptr %a1, ptr %v40, align 8
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"??$asked@AEAV<lambda_6>@?1??run@@YAHXZ@$$T@@YAHAEAV<lambda_6>@?1??run@@YAHXZ@$$QEA$$T@Z" = comdat any

define linkonce_odr dso_local i32 @"??$asked@AEAV<lambda_5>@?1??run@@YAHXZ@$$T@@YAHAEAV<lambda_5>@?1??run@@YAHXZ@$$QEA$$T@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  store ptr %a1, ptr %v40, align 8
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"??$asked@AEAV<lambda_5>@?1??run@@YAHXZ@$$T@@YAHAEAV<lambda_5>@?1??run@@YAHXZ@$$QEA$$T@Z" = comdat any

define linkonce_odr dso_local i32 @"??$asked@AEAHAEAV<lambda_7>@?1??run@@YAHXZ@@@YAHAEAHAEAV<lambda_7>@?1??run@@YAHXZ@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  store ptr %a1, ptr %v40, align 8
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"??$asked@AEAHAEAV<lambda_7>@?1??run@@YAHXZ@@@YAHAEAHAEAV<lambda_7>@?1??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$asked@A6AXXZAEAH@@YAHA6AXXZAEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  store ptr %a1, ptr %v40, align 8
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"??$asked@A6AXXZAEAH@@YAHA6AXXZAEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$asked@AEAV<lambda_7>@?1??run@@YAHXZ@$$T@@YAHAEAV<lambda_7>@?1??run@@YAHXZ@$$QEA$$T@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  store ptr %a1, ptr %v40, align 8
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"??$asked@AEAV<lambda_7>@?1??run@@YAHXZ@$$T@@YAHAEAV<lambda_7>@?1??run@@YAHXZ@$$QEA$$T@Z" = comdat any

define linkonce_odr dso_local i32 @"??$asked@AEAV<lambda_7>@?1??run@@YAHXZ@A6AXXZ@@YAHAEAV<lambda_7>@?1??run@@YAHXZ@A6AXXZ@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  store ptr %a1, ptr %v40, align 8
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"??$asked@AEAV<lambda_7>@?1??run@@YAHXZ@A6AXXZ@@YAHAEAV<lambda_7>@?1??run@@YAHXZ@A6AXXZ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$asked@AEAY01HPEAM@@YAHAEAY01H$$QEAPEAM@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  store ptr %a1, ptr %v40, align 8
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"??$asked@AEAY01HPEAM@@YAHAEAY01H$$QEAPEAM@Z" = comdat any

define linkonce_odr dso_local i32 @"??$asked@$$TAEAPEQS@@H@@YAH$$QEA$$TAEAPEQS@@H@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  store ptr %a1, ptr %v40, align 8
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"??$asked@$$TAEAPEQS@@H@@YAH$$QEA$$TAEAPEQS@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$asked@AEAPEQS@@H$$T@@YAHAEAPEQS@@H$$QEA$$T@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  store ptr %a1, ptr %v40, align 8
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"??$asked@AEAPEQS@@H$$T@@YAHAEAPEQS@@H$$QEA$$T@Z" = comdat any

define internal i32 @"lambda.0.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.0"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.1.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.1"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.11.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.11"(ptr null, i32 %a0)
  ret i32 %r
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

