target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?od@@3UOd@@A" = dso_local global [4 x i8] c"\04\00\00\00", align 4

@"?ob@@3UOb@@A" = dso_local global [4 x i8] c"\03\00\00\00", align 4

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0?$Tp@UOd@@@@QEAA@PEAUOd@@@Z"(ptr @"?tp@@3U?$Tp@UOd@@@@A", ptr @"?od@@3UOd@@A")
  ret void
}

@"?tp@@3U?$Tp@UOd@@@@A" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.1"() {
L0:
  %t0 = call ptr @"??0?$Rp@UOb@@@@QEAA@PEAUOb@@@Z"(ptr @"?rp@@3U?$Rp@UOb@@@@A", ptr @"?ob@@3UOb@@A")
  ret void
}

@"?rp@@3U?$Rp@UOb@@@@A" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.2"() {
L0:
  %t0 = call ptr @"??0?$Rp@UOd@@@@QEAA@PEAUOd@@@Z"(ptr @"?rd@@3U?$Rp@UOd@@@@A", ptr @"?od@@3UOd@@A")
  ret void
}

@"?rd@@3U?$Rp@UOd@@@@A" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.3"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0Fx@@QEAA@H@Z"(ptr %m0, i32 3)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call ptr @"??0Gx@@QEAA@UFx@@@Z"(ptr @"?g@@3UGx@@A", i32 %t1)
  ret void
}

@"?g@@3UGx@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.4"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0Fx@@QEAA@H@Z"(ptr %m0, i32 4)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call ptr @"??0Gx@@QEAA@UFx@@@Z"(ptr @"?gc@@3UGx@@B", i32 %t1)
  ret void
}

@"?gc@@3UGx@@B" = internal global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.5"() {
L0:
  %t0 = call ptr @"??0Pt@@QEAA@PEBD@Z"(ptr @"?pt@@3UPt@@A", ptr @.str.0)
  ret void
}

@"?pt@@3UPt@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.6"() {
L0:
  %t0 = call ptr @"??0Nu@@QEAA@H@Z"(ptr @"?nu@@3UNu@@A", i32 5)
  ret void
}

@"?nu@@3UNu@@A" = dso_local global [4 x i8] zeroinitializer, align 4

@"?bo@@3UBo@@A" = dso_local global [1 x i8] zeroinitializer, align 1

@"?t@@3_NA" = dso_local global i8 1, align 1

@"?f@@3_NA" = dso_local global i8 0, align 1

@"?answers@@3IA" = internal global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"?part0@@YAXXZ"()
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  ret i32 %t0
}

define linkonce_odr dso_local ptr @"??0?$Tp@UOd@@@@QEAA@PEAUOd@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v47, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v47, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Tp@UOd@@@@QEAA@PEAUOd@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Rp@UOb@@@@QEAA@PEAUOb@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v56, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v56, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Rp@UOb@@@@QEAA@PEAUOb@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Rp@UOd@@@@QEAA@PEAUOd@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v56, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v56, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Rp@UOd@@@@QEAA@PEAUOd@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Fx@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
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

$"??0Fx@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Gx@@QEAA@UFx@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v19, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v19, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Gx@@QEAA@UFx@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Pt@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v33, align 8
  %t3 = icmp ne ptr %t2, null
  %t4 = zext i1 %t3 to i32
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Pt@@QEAA@PEBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Nu@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v62 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v62, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v62, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Nu@@QEAA@H@Z" = comdat any

define internal void @"?part0@@YAXXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %t0 = load i8, ptr @"?t@@3_NA", align 1
  %t1 = trunc i8 %t0 to i1
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  %t2 = call i32 @"??BGx@@QEBAJXZ"(ptr @"?g@@3UGx@@A")
  br label %L3
L3:
  %t3 = phi i32 [ 7, %L1 ], [ %t2, %L2 ]
  call void @"?told@@YAXH@Z"(i32 %t3)
  %t4 = load i8, ptr @"?f@@3_NA", align 1
  %t5 = trunc i8 %t4 to i1
  br i1 %t5, label %L4, label %L5
L4:
  br label %L6
L5:
  %t6 = call i32 @"??BGx@@QEBAJXZ"(ptr @"?g@@3UGx@@A")
  br label %L6
L6:
  %t7 = phi i32 [ 7, %L4 ], [ %t6, %L5 ]
  call void @"?told@@YAXH@Z"(i32 %t7)
  %t8 = load i8, ptr @"?f@@3_NA", align 1
  %t9 = trunc i8 %t8 to i1
  br i1 %t9, label %L7, label %L8
L7:
  %t10 = call i32 @"??BGx@@QEBAJXZ"(ptr @"?gc@@3UGx@@B")
  br label %L9
L8:
  br label %L9
L9:
  %t11 = phi i32 [ %t10, %L7 ], [ 7, %L8 ]
  call void @"?told@@YAXH@Z"(i32 %t11)
  %t12 = load i8, ptr @"?t@@3_NA", align 1
  %t13 = trunc i8 %t12 to i1
  br i1 %t13, label %L10, label %L11
L10:
  %t14 = call i32 @"??BGx@@QEBAJXZ"(ptr @"?gc@@3UGx@@B")
  br label %L12
L11:
  br label %L12
L12:
  %t15 = phi i32 [ %t14, %L10 ], [ 8, %L11 ]
  call void @"?told@@YAXH@Z"(i32 %t15)
  %t16 = trunc i64 4 to i32
  call void @"?told@@YAXH@Z"(i32 %t16)
  %t17 = load i8, ptr @"?f@@3_NA", align 1
  %t18 = trunc i8 %t17 to i1
  br i1 %t18, label %L13, label %L14
L13:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 @"?pt@@3UPt@@A", i64 4, i1 false)
  br label %L15
L14:
  %t19 = call ptr @"??0Pt@@QEAA@PEBD@Z"(ptr %m0, ptr @.str.1)
  br label %L15
L15:
  %t20 = load i32, ptr %m0, align 4
  call void @"?told@@YAXH@Z"(i32 %t20)
  %t21 = load i8, ptr @"?f@@3_NA", align 1
  %t22 = trunc i8 %t21 to i1
  br i1 %t22, label %L16, label %L17
L16:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 @"?pt@@3UPt@@A", i64 4, i1 false)
  br label %L18
L17:
  %t23 = call ptr @"??0Pt@@QEAA@$$T@Z"(ptr %m1, ptr null)
  br label %L18
L18:
  %t24 = load i32, ptr %m1, align 4
  call void @"?told@@YAXH@Z"(i32 %t24)
  %t25 = load i8, ptr @"?t@@3_NA", align 1
  %t26 = trunc i8 %t25 to i1
  br i1 %t26, label %L19, label %L20
L19:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 @"?pt@@3UPt@@A", i64 4, i1 false)
  br label %L21
L20:
  %t27 = call ptr @"??0Pt@@QEAA@PEBD@Z"(ptr %m2, ptr @.str.2)
  br label %L21
L21:
  %t28 = load i32, ptr %m2, align 4
  call void @"?told@@YAXH@Z"(i32 %t28)
  %t29 = load i8, ptr @"?f@@3_NA", align 1
  %t30 = trunc i8 %t29 to i1
  br i1 %t30, label %L22, label %L23
L22:
  %t31 = call ptr @"??0Pt@@QEAA@PEBD@Z"(ptr %m3, ptr @.str.3)
  br label %L24
L23:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m3, ptr align 4 @"?pt@@3UPt@@A", i64 4, i1 false)
  br label %L24
L24:
  %t32 = load i32, ptr %m3, align 4
  call void @"?told@@YAXH@Z"(i32 %t32)
  %t33 = load i8, ptr @"?t@@3_NA", align 1
  %t34 = trunc i8 %t33 to i1
  br i1 %t34, label %L25, label %L26
L25:
  %t35 = call ptr @"??B?$Rp@UOb@@@@QEBAPEAUOb@@XZ"(ptr @"?rp@@3U?$Rp@UOb@@@@A")
  br label %L27
L26:
  br label %L27
L27:
  %t36 = phi ptr [ %t35, %L25 ], [ @"?ob@@3UOb@@A", %L26 ]
  %t37 = load i32, ptr %t36, align 4
  call void @"?told@@YAXH@Z"(i32 %t37)
  %t38 = load i8, ptr @"?f@@3_NA", align 1
  %t39 = trunc i8 %t38 to i1
  br i1 %t39, label %L28, label %L29
L28:
  %t40 = call ptr @"??B?$Rp@UOb@@@@QEBAPEAUOb@@XZ"(ptr @"?rp@@3U?$Rp@UOb@@@@A")
  br label %L30
L29:
  br label %L30
L30:
  %t41 = phi ptr [ %t40, %L28 ], [ @"?ob@@3UOb@@A", %L29 ]
  %t42 = load i32, ptr %t41, align 4
  call void @"?told@@YAXH@Z"(i32 %t42)
  %t43 = load i8, ptr @"?f@@3_NA", align 1
  %t44 = trunc i8 %t43 to i1
  br i1 %t44, label %L31, label %L32
L31:
  br label %L33
L32:
  %t45 = call ptr @"??B?$Rp@UOd@@@@QEBAPEAUOd@@XZ"(ptr @"?rd@@3U?$Rp@UOd@@@@A")
  br label %L33
L33:
  %t46 = phi ptr [ @"?ob@@3UOb@@A", %L31 ], [ %t45, %L32 ]
  %t47 = load i32, ptr %t46, align 4
  call void @"?told@@YAXH@Z"(i32 %t47)
  %t48 = load i8, ptr @"?f@@3_NA", align 1
  %t49 = trunc i8 %t48 to i1
  br i1 %t49, label %L34, label %L35
L34:
  %t50 = call ptr @"??B?$Rp@UOd@@@@QEBAPEAUOd@@XZ"(ptr @"?rd@@3U?$Rp@UOd@@@@A")
  br label %L36
L35:
  br label %L36
L36:
  %t51 = phi ptr [ %t50, %L34 ], [ @"?ob@@3UOb@@A", %L35 ]
  %t52 = load i32, ptr %t51, align 4
  call void @"?told@@YAXH@Z"(i32 %t52)
  %t53 = load i8, ptr @"?f@@3_NA", align 1
  %t54 = trunc i8 %t53 to i1
  br i1 %t54, label %L37, label %L38
L37:
  br label %L39
L38:
  %t55 = call ptr @"??B?$Rp@UOd@@@@QEBAPEAUOd@@XZ"(ptr @"?rd@@3U?$Rp@UOd@@@@A")
  br label %L39
L39:
  %t56 = phi ptr [ @"?od@@3UOd@@A", %L37 ], [ %t55, %L38 ]
  %t57 = load i32, ptr %t56, align 4
  call void @"?told@@YAXH@Z"(i32 %t57)
  %t58 = load i8, ptr @"?f@@3_NA", align 1
  %t59 = trunc i8 %t58 to i1
  br i1 %t59, label %L40, label %L41
L40:
  %t60 = call ptr @"??B?$Rp@UOd@@@@QEBAPEAUOd@@XZ"(ptr @"?rd@@3U?$Rp@UOd@@@@A")
  br label %L42
L41:
  br label %L42
L42:
  %t61 = phi ptr [ %t60, %L40 ], [ null, %L41 ]
  %t62 = icmp eq ptr %t61, null
  %t63 = zext i1 %t62 to i32
  call void @"?told@@YAXH@Z"(i32 %t63)
  %t64 = load i8, ptr @"?t@@3_NA", align 1
  %t65 = trunc i8 %t64 to i1
  br i1 %t65, label %L43, label %L44
L43:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m4, ptr align 4 @"?nu@@3UNu@@A", i64 4, i1 false)
  br label %L45
L44:
  %t66 = call ptr @"??0Nu@@QEAA@H@Z"(ptr %m4, i32 3)
  br label %L45
L45:
  %t67 = load i32, ptr %m4, align 4
  call void @"?told@@YAXH@Z"(i32 %t67)
  %t68 = load i8, ptr @"?f@@3_NA", align 1
  %t69 = trunc i8 %t68 to i1
  br i1 %t69, label %L46, label %L47
L46:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m5, ptr align 4 @"?nu@@3UNu@@A", i64 4, i1 false)
  br label %L48
L47:
  %t70 = call ptr @"??0Nu@@QEAA@H@Z"(ptr %m5, i32 3)
  br label %L48
L48:
  %t71 = load i32, ptr %m5, align 4
  call void @"?told@@YAXH@Z"(i32 %t71)
  %t72 = load i8, ptr @"?t@@3_NA", align 1
  %t73 = trunc i8 %t72 to i1
  br i1 %t73, label %L49, label %L50
L49:
  %t74 = call zeroext i1 @"??BBo@@QEBA_NXZ"(ptr @"?bo@@3UBo@@A")
  br label %L51
L50:
  br label %L51
L51:
  %t75 = phi i1 [ %t74, %L49 ], [ false, %L50 ]
  %t76 = zext i1 %t75 to i32
  call void @"?told@@YAXH@Z"(i32 %t76)
  %t77 = load i8, ptr @"?f@@3_NA", align 1
  %t78 = trunc i8 %t77 to i1
  br i1 %t78, label %L52, label %L53
L52:
  %t79 = call zeroext i1 @"??BBo@@QEBA_NXZ"(ptr @"?bo@@3UBo@@A")
  %t80 = zext i1 %t79 to i32
  br label %L54
L53:
  br label %L54
L54:
  %t81 = phi i32 [ %t80, %L52 ], [ 3, %L53 ]
  call void @"?told@@YAXH@Z"(i32 %t81)
  %t82 = trunc i64 4 to i32
  call void @"?told@@YAXH@Z"(i32 %t82)
  %t83 = load i8, ptr @"?t@@3_NA", align 1
  %t84 = trunc i8 %t83 to i1
  br i1 %t84, label %L55, label %L56
L55:
  br label %L57
L56:
  %t85 = call ptr @"??B?$Tp@UOd@@@@QEBAPEAUOd@@XZ"(ptr @"?tp@@3U?$Tp@UOd@@@@A")
  br label %L57
L57:
  %t86 = phi ptr [ @"?ob@@3UOb@@A", %L55 ], [ %t85, %L56 ]
  %t87 = load i32, ptr %t86, align 4
  call void @"?told@@YAXH@Z"(i32 %t87)
  %t88 = load i8, ptr @"?f@@3_NA", align 1
  %t89 = trunc i8 %t88 to i1
  br i1 %t89, label %L58, label %L59
L58:
  br label %L60
L59:
  %t90 = call ptr @"??B?$Tp@UOd@@@@QEBAPEAUOd@@XZ"(ptr @"?tp@@3U?$Tp@UOd@@@@A")
  br label %L60
L60:
  %t91 = phi ptr [ @"?ob@@3UOb@@A", %L58 ], [ %t90, %L59 ]
  %t92 = load i32, ptr %t91, align 4
  call void @"?told@@YAXH@Z"(i32 %t92)
  %t93 = load i8, ptr @"?t@@3_NA", align 1
  %t94 = trunc i8 %t93 to i1
  br i1 %t94, label %L61, label %L62
L61:
  %t95 = call ptr @"??B?$Rp@UOb@@@@QEBAPEAUOb@@XZ"(ptr @"?rp@@3U?$Rp@UOb@@@@A")
  br label %L63
L62:
  br label %L63
L63:
  %t96 = phi ptr [ %t95, %L61 ], [ null, %L62 ]
  %t97 = icmp ne ptr %t96, null
  %t98 = zext i1 %t97 to i32
  call void @"?told@@YAXH@Z"(i32 %t98)
  ret void
}

define linkonce_odr dso_local i32 @"??BGx@@QEBAJXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 77
}

$"??BGx@@QEBAJXZ" = comdat any

define internal void @"?told@@YAXH@Z"(i32 %a0) {
L0:
  %v81 = alloca i32, align 4
  store i32 %a0, ptr %v81, align 4
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v81, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?answers@@3IA", align 4
  ret void
}

define linkonce_odr dso_local ptr @"??0Pt@@QEAA@$$T@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 9, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Pt@@QEAA@$$T@Z" = comdat any

define linkonce_odr dso_local ptr @"??B?$Rp@UOb@@@@QEBAPEAUOb@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??B?$Rp@UOb@@@@QEBAPEAUOb@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??B?$Rp@UOd@@@@QEBAPEAUOd@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??B?$Rp@UOd@@@@QEBAPEAUOd@@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??BBo@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 true
}

$"??BBo@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local ptr @"??B?$Tp@UOd@@@@QEBAPEAUOd@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??B?$Tp@UOd@@@@QEBAPEAUOd@@XZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  call void @"global.init.3"()
  call void @"global.init.4"()
  call void @"global.init.5"()
  call void @"global.init.6"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [2 x i8] c"a\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"b\00", align 1

@.str.2 = private unnamed_addr constant [1 x i8] c"\00", align 1

@.str.3 = private unnamed_addr constant [2 x i8] c"b\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

