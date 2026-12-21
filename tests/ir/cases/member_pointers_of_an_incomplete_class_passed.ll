target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?gp@@3P8U@@EAAHH@ZEQ1@" = dso_local global { ptr, i32, i32, i32 } { ptr null, i32 0, i32 0, i32 -1 }, align 8

@"?gq@@3PEQU@@HEQ1@" = dso_local global { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, align 4

define dso_local i32 @"?use@@YAHP8U@@EAAHH@ZPEQ1@H@Z"(ptr %a0, ptr %a1) {
L0:
  %v13 = alloca ptr, align 8
  %v14 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  store ptr %a1, ptr %v14, align 8
  %t0 = load ptr, ptr %v13, align 8
  %t1 = load { ptr, i32, i32, i32 }, ptr %t0, align 8
  %t2 = extractvalue { ptr, i32, i32, i32 } %t1, 0
  %t3 = extractvalue { ptr, i32, i32, i32 } { ptr null, i32 0, i32 0, i32 -1 }, 0
  %t4 = icmp eq ptr %t2, %t3
  %t5 = icmp eq ptr %t2, null
  %t6 = extractvalue { ptr, i32, i32, i32 } %t1, 1
  %t7 = extractvalue { ptr, i32, i32, i32 } { ptr null, i32 0, i32 0, i32 -1 }, 1
  %t8 = icmp eq i32 %t6, %t7
  %t9 = extractvalue { ptr, i32, i32, i32 } %t1, 2
  %t10 = extractvalue { ptr, i32, i32, i32 } { ptr null, i32 0, i32 0, i32 -1 }, 2
  %t11 = icmp eq i32 %t9, %t10
  %t12 = and i1 %t8, %t11
  %t13 = extractvalue { ptr, i32, i32, i32 } %t1, 3
  %t14 = extractvalue { ptr, i32, i32, i32 } { ptr null, i32 0, i32 0, i32 -1 }, 3
  %t15 = icmp eq i32 %t13, %t14
  %t16 = and i1 %t12, %t15
  %t17 = or i1 %t5, %t16
  %t18 = and i1 %t4, %t17
  br i1 %t18, label %L1, label %L2
L1:
  %t19 = load ptr, ptr %v14, align 8
  %t20 = load { i32, i32, i32 }, ptr %t19, align 4
  %t21 = extractvalue { i32, i32, i32 } %t20, 0
  %t22 = extractvalue { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, 0
  %t23 = icmp eq i32 %t21, %t22
  %t24 = extractvalue { i32, i32, i32 } %t20, 1
  %t25 = extractvalue { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, 1
  %t26 = icmp eq i32 %t24, %t25
  %t27 = and i1 %t23, %t26
  %t28 = extractvalue { i32, i32, i32 } %t20, 2
  %t29 = extractvalue { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, 2
  %t30 = icmp eq i32 %t28, %t29
  %t31 = and i1 %t27, %t30
  br label %L2
L2:
  %t32 = phi i1 [ false, %L0 ], [ %t31, %L1 ]
  %t33 = zext i1 %t32 to i32
  ret i32 %t33
}

define dso_local void @"?give@@YAP8U@@EAAHH@ZXZ"(ptr sret([24 x i8]) align 8 %ret) {
L0:
  store { ptr, i32, i32, i32 } { ptr null, i32 0, i32 0, i32 -1 }, ptr %ret, align 8
  ret void
}

define dso_local void @"?give_data@@YAPEQU@@HXZ"(ptr sret([12 x i8]) align 4 %ret) {
L0:
  store { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, ptr %ret, align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [24 x i8], align 8
  %m1 = alloca [24 x i8], align 8
  %m2 = alloca [12 x i8], align 4
  %m3 = alloca [24 x i8], align 8
  %m4 = alloca [24 x i8], align 8
  %m5 = alloca [12 x i8], align 4
  %m6 = alloca [12 x i8], align 4
  %v24 = alloca { ptr, i32, i32, i32 }, align 8
  call void @"?give@@YAP8U@@EAAHH@ZXZ"(ptr sret([24 x i8]) align 8 %m0)
  %t0 = load { ptr, i32, i32, i32 }, ptr %m0, align 8
  store { ptr, i32, i32, i32 } %t0, ptr %v24, align 8
  store { ptr, i32, i32, i32 } { ptr null, i32 0, i32 0, i32 -1 }, ptr %m1, align 8
  store { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, ptr %m2, align 4
  %t1 = call i32 @"?use@@YAHP8U@@EAAHH@ZPEQ1@H@Z"(ptr %m1, ptr %m2)
  call void @"?give@@YAP8U@@EAAHH@ZXZ"(ptr sret([24 x i8]) align 8 %m4)
  %t2 = load { ptr, i32, i32, i32 }, ptr %m4, align 8
  store { ptr, i32, i32, i32 } %t2, ptr %m3, align 8
  call void @"?give_data@@YAPEQU@@HXZ"(ptr sret([12 x i8]) align 4 %m6)
  %t3 = load { i32, i32, i32 }, ptr %m6, align 4
  store { i32, i32, i32 } %t3, ptr %m5, align 4
  %t4 = call i32 @"?use@@YAHP8U@@EAAHH@ZPEQ1@H@Z"(ptr %m3, ptr %m5)
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t1, %t5
  %t7 = load { ptr, i32, i32, i32 }, ptr %v24, align 8
  %t8 = extractvalue { ptr, i32, i32, i32 } %t7, 0
  %t9 = extractvalue { ptr, i32, i32, i32 } { ptr null, i32 0, i32 0, i32 -1 }, 0
  %t10 = icmp eq ptr %t8, %t9
  %t11 = icmp eq ptr %t8, null
  %t12 = extractvalue { ptr, i32, i32, i32 } %t7, 1
  %t13 = extractvalue { ptr, i32, i32, i32 } { ptr null, i32 0, i32 0, i32 -1 }, 1
  %t14 = icmp eq i32 %t12, %t13
  %t15 = extractvalue { ptr, i32, i32, i32 } %t7, 2
  %t16 = extractvalue { ptr, i32, i32, i32 } { ptr null, i32 0, i32 0, i32 -1 }, 2
  %t17 = icmp eq i32 %t15, %t16
  %t18 = and i1 %t14, %t17
  %t19 = extractvalue { ptr, i32, i32, i32 } %t7, 3
  %t20 = extractvalue { ptr, i32, i32, i32 } { ptr null, i32 0, i32 0, i32 -1 }, 3
  %t21 = icmp eq i32 %t19, %t20
  %t22 = and i1 %t18, %t21
  %t23 = or i1 %t11, %t22
  %t24 = and i1 %t10, %t23
  %t25 = zext i1 %t24 to i32
  %t26 = mul nsw i32 %t25, 100
  %t27 = add nsw i32 %t6, %t26
  %t28 = load { ptr, i32, i32, i32 }, ptr @"?gp@@3P8U@@EAAHH@ZEQ1@", align 8
  %t29 = extractvalue { ptr, i32, i32, i32 } %t28, 0
  %t30 = extractvalue { ptr, i32, i32, i32 } { ptr null, i32 0, i32 0, i32 -1 }, 0
  %t31 = icmp eq ptr %t29, %t30
  %t32 = icmp eq ptr %t29, null
  %t33 = extractvalue { ptr, i32, i32, i32 } %t28, 1
  %t34 = extractvalue { ptr, i32, i32, i32 } { ptr null, i32 0, i32 0, i32 -1 }, 1
  %t35 = icmp eq i32 %t33, %t34
  %t36 = extractvalue { ptr, i32, i32, i32 } %t28, 2
  %t37 = extractvalue { ptr, i32, i32, i32 } { ptr null, i32 0, i32 0, i32 -1 }, 2
  %t38 = icmp eq i32 %t36, %t37
  %t39 = and i1 %t35, %t38
  %t40 = extractvalue { ptr, i32, i32, i32 } %t28, 3
  %t41 = extractvalue { ptr, i32, i32, i32 } { ptr null, i32 0, i32 0, i32 -1 }, 3
  %t42 = icmp eq i32 %t40, %t41
  %t43 = and i1 %t39, %t42
  %t44 = or i1 %t32, %t43
  %t45 = and i1 %t31, %t44
  %t46 = zext i1 %t45 to i32
  %t47 = mul nsw i32 %t46, 1000
  %t48 = add nsw i32 %t27, %t47
  %t49 = load { i32, i32, i32 }, ptr @"?gq@@3PEQU@@HEQ1@", align 4
  %t50 = extractvalue { i32, i32, i32 } %t49, 0
  %t51 = extractvalue { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, 0
  %t52 = icmp eq i32 %t50, %t51
  %t53 = extractvalue { i32, i32, i32 } %t49, 1
  %t54 = extractvalue { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, 1
  %t55 = icmp eq i32 %t53, %t54
  %t56 = and i1 %t52, %t55
  %t57 = extractvalue { i32, i32, i32 } %t49, 2
  %t58 = extractvalue { i32, i32, i32 } { i32 0, i32 0, i32 -1 }, 2
  %t59 = icmp eq i32 %t57, %t58
  %t60 = and i1 %t56, %t59
  %t61 = zext i1 %t60 to i32
  %t62 = mul nsw i32 %t61, 10000
  %t63 = add nsw i32 %t48, %t62
  ret i32 %t63
}

