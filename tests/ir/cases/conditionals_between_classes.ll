target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?yes@@3_NA" = dso_local global i8 1, align 1

@"?no@@3_NA" = dso_local global i8 0, align 1

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0Base@@QEAA@H@Z"(ptr @"?base@@3UBase@@A", i32 1)
  ret void
}

@"?base@@3UBase@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  %t0 = call ptr @"??0Base@@QEAA@H@Z"(ptr @"?fixed@@3UBase@@B", i32 2)
  ret void
}

@"?fixed@@3UBase@@B" = internal global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.2"() {
L0:
  %t0 = call ptr @"??0Derived@@QEAA@H@Z"(ptr @"?derived@@3UDerived@@A", i32 3)
  ret void
}

@"?derived@@3UDerived@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.3"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 @"?gives@@3UGives@@A", i8 0, i64 4, i1 false)
  %t0 = call ptr @"??0Base@@QEAA@H@Z"(ptr @"?gives@@3UGives@@A", i32 4)
  ret void
}

@"?gives@@3UGives@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.4"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 @"?to_ref@@3UToRef@@A", i8 0, i64 4, i1 false)
  %t0 = call ptr @"??0Base@@QEAA@H@Z"(ptr @"?to_ref@@3UToRef@@A", i32 5)
  ret void
}

@"?to_ref@@3UToRef@@A" = dso_local global [4 x i8] zeroinitializer, align 4

@"?to_base@@3UToBase@@A" = dso_local global [4 x i8] c"\06\00\00\00", align 4

define internal void @"global.init.5"() {
L0:
  %t0 = call ptr @"??0Made@@QEAA@AEBUBase@@@Z"(ptr @"?made@@3UMade@@A", ptr @"?base@@3UBase@@A")
  ret void
}

@"?made@@3UMade@@A" = dso_local global [4 x i8] zeroinitializer, align 4

@"?bits@@3UBits@@A" = dso_local global [4 x i8] c"\07\00\00\00", align 4

define dso_local i32 @"?never_throws@@YAHH@Z"(i32 %a0) {
L0:
  %v65 = alloca i32, align 4
  store i32 %a0, ptr %v65, align 4
  %t0 = load i32, ptr %v65, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?may_throw@@YAHH@Z"(i32 %a0) {
L0:
  %v67 = alloca i32, align 4
  store i32 %a0, ptr %v67, align 4
  %t0 = load i32, ptr %v67, align 4
  %t1 = add nsw i32 %t0, 2
  ret i32 %t1
}

define internal void @"lambda.0"(ptr %closure, i1 zeroext %a0) {
L0:
  %v71 = alloca ptr, align 8
  %v70 = alloca ptr, align 8
  %v73 = alloca i8, align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v71, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v70, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v73, align 1
  %t1 = load ptr, ptr %v71, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %t1, align 4
  %t4 = load i8, ptr %v73, align 1
  %t5 = trunc i8 %t4 to i1
  %t6 = xor i1 %t5, true
  br i1 %t6, label %L1, label %L2
L1:
  %t7 = load ptr, ptr %v70, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = icmp eq i32 %t8, 0
  br label %L2
L2:
  %t10 = phi i1 [ false, %L0 ], [ %t9, %L1 ]
  br i1 %t10, label %L3, label %L4
L3:
  %t11 = load ptr, ptr %v71, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = load ptr, ptr %v70, align 8
  store i32 %t12, ptr %t13, align 4
  br label %L4
L4:
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %v70 = alloca i32, align 4
  %v71 = alloca i32, align 4
  %v72 = alloca [16 x i8], align 8
  %v74 = alloca i32, align 4
  %v75 = alloca i32, align 4
  %v77 = alloca ptr, align 8
  store i32 0, ptr %v70, align 4
  store i32 0, ptr %v71, align 4
  store ptr %v71, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v70, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v72, ptr align 8 %m0, i64 16, i1 false)
  %t1 = icmp eq i32 21, 21
  call void @"lambda.0"(ptr %v72, i1 zeroext %t1)
  %t2 = load i8, ptr @"?no@@3_NA", align 1
  %t3 = trunc i8 %t2 to i1
  br i1 %t3, label %L1, label %L2
L1:
  br label %L3
L2:
  %t4 = call ptr @"??BGives@@QEAA$$QEAUBase@@XZ"(ptr @"?gives@@3UGives@@A")
  br label %L3
L3:
  %t5 = phi ptr [ @"?base@@3UBase@@A", %L1 ], [ %t4, %L2 ]
  %t6 = icmp eq ptr %t5, @"?gives@@3UGives@@A"
  call void @"lambda.0"(ptr %v72, i1 zeroext %t6)
  %t7 = icmp eq i32 2, 2
  call void @"lambda.0"(ptr %v72, i1 zeroext %t7)
  %t8 = load i8, ptr @"?yes@@3_NA", align 1
  %t9 = trunc i8 %t8 to i1
  br i1 %t9, label %L4, label %L5
L4:
  %t10 = call ptr @"??0Base@@QEAA@AEBU0@@Z"(ptr %m1, ptr @"?base@@3UBase@@A")
  br label %L6
L5:
  %t11 = call ptr @"??0Base@@QEAA@AEBU0@@Z"(ptr %m1, ptr @"?fixed@@3UBase@@B")
  br label %L6
L6:
  %t12 = load i32, ptr %m1, align 4
  %t13 = icmp eq i32 %t12, 101
  call void @"lambda.0"(ptr %v72, i1 zeroext %t13)
  %t14 = load i8, ptr @"?no@@3_NA", align 1
  %t15 = trunc i8 %t14 to i1
  br i1 %t15, label %L7, label %L8
L7:
  %t16 = call ptr @"??0Base@@QEAA@AEBU0@@Z"(ptr %m2, ptr @"?base@@3UBase@@A")
  br label %L9
L8:
  %t17 = call ptr @"??0Base@@QEAA@AEBU0@@Z"(ptr %m2, ptr @"?fixed@@3UBase@@B")
  br label %L9
L9:
  %t18 = load i32, ptr %m2, align 4
  %t19 = icmp eq i32 %t18, 102
  call void @"lambda.0"(ptr %v72, i1 zeroext %t19)
  %t20 = icmp eq i32 11, 11
  br i1 %t20, label %L10, label %L11
L10:
  %t21 = load i8, ptr @"?no@@3_NA", align 1
  %t22 = trunc i8 %t21 to i1
  br i1 %t22, label %L12, label %L13
L12:
  br label %L14
L13:
  br label %L14
L14:
  %t23 = phi ptr [ @"?base@@3UBase@@A", %L12 ], [ @"?derived@@3UDerived@@A", %L13 ]
  %t24 = icmp eq ptr %t23, @"?derived@@3UDerived@@A"
  br label %L11
L11:
  %t25 = phi i1 [ false, %L9 ], [ %t24, %L14 ]
  call void @"lambda.0"(ptr %v72, i1 zeroext %t25)
  %t26 = icmp eq i32 11, 11
  br i1 %t26, label %L15, label %L16
L15:
  %t27 = load i8, ptr @"?yes@@3_NA", align 1
  %t28 = trunc i8 %t27 to i1
  br i1 %t28, label %L17, label %L18
L17:
  %t29 = call ptr @"??BToRef@@QEAAAEAUBase@@XZ"(ptr @"?to_ref@@3UToRef@@A")
  br label %L19
L18:
  br label %L19
L19:
  %t30 = phi ptr [ %t29, %L17 ], [ @"?base@@3UBase@@A", %L18 ]
  %t31 = icmp eq ptr %t30, @"?to_ref@@3UToRef@@A"
  br label %L16
L16:
  %t32 = phi i1 [ false, %L11 ], [ %t31, %L19 ]
  call void @"lambda.0"(ptr %v72, i1 zeroext %t32)
  %t33 = icmp eq i32 12, 12
  call void @"lambda.0"(ptr %v72, i1 zeroext %t33)
  %t34 = icmp eq i32 1, 1
  br i1 %t34, label %L20, label %L21
L20:
  %t35 = load i8, ptr @"?yes@@3_NA", align 1
  %t36 = trunc i8 %t35 to i1
  br i1 %t36, label %L22, label %L23
L22:
  call void @"??BToBase@@QEBA?AUBase@@XZ"(ptr @"?to_base@@3UToBase@@A", ptr sret([4 x i8]) align 4 %m3)
  br label %L24
L23:
  %t37 = call ptr @"??0Base@@QEAA@AEBU0@@Z"(ptr %m3, ptr @"?base@@3UBase@@A")
  br label %L24
L24:
  %t38 = load i32, ptr %m3, align 4
  %t39 = icmp eq i32 %t38, 6
  br label %L21
L21:
  %t40 = phi i1 [ false, %L16 ], [ %t39, %L24 ]
  br i1 %t40, label %L25, label %L26
L25:
  %t41 = load i8, ptr @"?no@@3_NA", align 1
  %t42 = trunc i8 %t41 to i1
  br i1 %t42, label %L27, label %L28
L27:
  call void @"??BToBase@@QEBA?AUBase@@XZ"(ptr @"?to_base@@3UToBase@@A", ptr sret([4 x i8]) align 4 %m4)
  br label %L29
L28:
  %t43 = call ptr @"??0Base@@QEAA@AEBU0@@Z"(ptr %m4, ptr @"?base@@3UBase@@A")
  br label %L29
L29:
  %t44 = load i32, ptr %m4, align 4
  %t45 = icmp eq i32 %t44, 101
  br label %L26
L26:
  %t46 = phi i1 [ false, %L21 ], [ %t45, %L29 ]
  call void @"lambda.0"(ptr %v72, i1 zeroext %t46)
  %t47 = icmp eq i32 1, 1
  br i1 %t47, label %L30, label %L31
L30:
  %t48 = load i8, ptr @"?no@@3_NA", align 1
  %t49 = trunc i8 %t48 to i1
  br i1 %t49, label %L32, label %L33
L32:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m5, ptr align 4 @"?made@@3UMade@@A", i64 4, i1 false)
  br label %L34
L33:
  %t50 = call ptr @"??0Made@@QEAA@AEBUBase@@@Z"(ptr %m5, ptr @"?base@@3UBase@@A")
  br label %L34
L34:
  %t51 = load i32, ptr %m5, align 4
  %t52 = icmp eq i32 %t51, 2
  br label %L31
L31:
  %t53 = phi i1 [ false, %L26 ], [ %t52, %L34 ]
  call void @"lambda.0"(ptr %v72, i1 zeroext %t53)
  %t54 = icmp eq i32 1, 1
  br i1 %t54, label %L35, label %L36
L35:
  %t55 = load i8, ptr @"?yes@@3_NA", align 1
  %t56 = trunc i8 %t55 to i1
  br i1 %t56, label %L37, label %L38
L37:
  %t57 = load i8, ptr @"?bits@@3UBits@@A", align 1
  %t58 = trunc i8 %t57 to i5
  %t59 = sext i5 %t58 to i32
  br label %L39
L38:
  br label %L39
L39:
  %t60 = phi i32 [ %t59, %L37 ], [ 8, %L38 ]
  %t61 = icmp eq i32 %t60, 7
  br label %L36
L36:
  %t62 = phi i1 [ false, %L31 ], [ %t61, %L39 ]
  call void @"lambda.0"(ptr %v72, i1 zeroext %t62)
  store i32 0, ptr %v74, align 4
  store i32 0, ptr %v75, align 4
  %t63 = load i8, ptr @"?yes@@3_NA", align 1
  %t64 = trunc i8 %t63 to i1
  br i1 %t64, label %L40, label %L41
L40:
  %t65 = load i32, ptr %v74, align 4
  br label %L42
L41:
  %t66 = load i32, ptr %v75, align 4
  br label %L42
L42:
  %t67 = phi i32 [ %t65, %L40 ], [ %t66, %L41 ]
  %t68 = sext i32 %t67 to i64
  %t69 = getelementptr inbounds i8, ptr @"?derived@@3UDerived@@A", i64 %t68
  %t70 = load i32, ptr %t69, align 4
  %t71 = icmp eq i32 %t70, 3
  br i1 %t71, label %L43, label %L44
L43:
  %t72 = icmp eq i32 1, 1
  br label %L44
L44:
  %t73 = phi i1 [ false, %L42 ], [ %t72, %L43 ]
  call void @"lambda.0"(ptr %v72, i1 zeroext %t73)
  %t74 = load i8, ptr @"?yes@@3_NA", align 1
  %t75 = trunc i8 %t74 to i1
  br i1 %t75, label %L45, label %L46
L45:
  br label %L47
L46:
  br label %L47
L47:
  %t76 = phi ptr [ @"?never_throws@@YAHH@Z", %L45 ], [ @"?may_throw@@YAHH@Z", %L46 ]
  store ptr %t76, ptr %v77, align 8
  %t77 = load ptr, ptr %v77, align 8
  %t78 = icmp eq ptr %t77, @"?never_throws@@YAHH@Z"
  br i1 %t78, label %L48, label %L49
L48:
  %t79 = load i8, ptr @"?no@@3_NA", align 1
  %t80 = trunc i8 %t79 to i1
  br i1 %t80, label %L50, label %L51
L50:
  br label %L52
L51:
  br label %L52
L52:
  %t81 = phi ptr [ @"?never_throws@@YAHH@Z", %L50 ], [ @"?may_throw@@YAHH@Z", %L51 ]
  %t82 = call i32 %t81(i32 1)
  %t83 = icmp eq i32 %t82, 3
  br label %L49
L49:
  %t84 = phi i1 [ false, %L47 ], [ %t83, %L52 ]
  br i1 %t84, label %L53, label %L54
L53:
  %t85 = icmp eq i32 11, 11
  br label %L54
L54:
  %t86 = phi i1 [ false, %L49 ], [ %t85, %L53 ]
  call void @"lambda.0"(ptr %v72, i1 zeroext %t86)
  %t87 = icmp eq i32 1, 1
  br i1 %t87, label %L55, label %L56
L55:
  %t88 = load i8, ptr @"?yes@@3_NA", align 1
  %t89 = trunc i8 %t88 to i1
  br i1 %t89, label %L57, label %L58
L57:
  br label %L59
L58:
  br label %L59
L59:
  %t90 = phi ptr [ null, %L57 ], [ null, %L58 ]
  %t91 = icmp eq ptr %t90, null
  br label %L56
L56:
  %t92 = phi i1 [ false, %L54 ], [ %t91, %L59 ]
  call void @"lambda.0"(ptr %v72, i1 zeroext %t92)
  %t93 = load i32, ptr %v70, align 4
  ret i32 %t93
}

define linkonce_odr dso_local ptr @"??0Base@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v23, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Base@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Derived@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v31, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v31, align 4
  %t2 = call ptr @"??0Base@@QEAA@H@Z"(ptr %t0, i32 %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Derived@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Made@@QEAA@AEBUBase@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v49 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v49, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v49, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 2
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Made@@QEAA@AEBUBase@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??BGives@@QEAA$$QEAUBase@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BGives@@QEAA$$QEAUBase@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Base@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v25, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 100
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Base@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??BToRef@@QEAAAEAUBase@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BToRef@@QEAAAEAUBase@@XZ" = comdat any

define linkonce_odr dso_local void @"??BToBase@@QEBA?AUBase@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call ptr @"??0Base@@QEAA@H@Z"(ptr %ret, i32 %t1)
  ret void
}

$"??BToBase@@QEBA?AUBase@@XZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  call void @"global.init.3"()
  call void @"global.init.4"()
  call void @"global.init.5"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

