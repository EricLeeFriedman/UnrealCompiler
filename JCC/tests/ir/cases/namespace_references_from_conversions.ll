target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?alive@@3HA" = dso_local global i32 0, align 4

@"?target@@3HA" = dso_local global i32 6, align 4

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0Holds@@QEAA@H@Z"(ptr @"?holds@@3UHolds@@A", i32 3)
  %t1 = call i32 @atexit(ptr @"static.end.0")
  ret void
}

@"?holds@@3UHolds@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  %t0 = call ptr @"??0Point@@QEAA@H@Z"(ptr @"?holds_near@@3UHoldsNear@@A", i32 9)
  %t1 = call i32 @atexit(ptr @"static.end.1")
  ret void
}

@"?holds_near@@3UHoldsNear@@A" = dso_local global [4 x i8] zeroinitializer, align 4

@"?held@@3UNumberHeld@@A" = dso_local global [4 x i8] c"\08\00\00\00", align 4

@"?row@@3URow@@A" = dso_local global [12 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00", align 4

@"?makes@@3UMakesPoint@@A" = dso_local global [1 x i8] zeroinitializer, align 1

define internal void @"global.init.2"() {
L0:
  %t0 = call ptr @"??BHolds@@QEAAAEAUPoint@@XZ"(ptr @"?holds@@3UHolds@@A")
  store ptr %t0, ptr @"?to_part@@3AEBUPoint@@EB", align 8
  ret void
}

@"?to_part@@3AEBUPoint@@EB" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.3"() {
L0:
  %t0 = call ptr @"??BHolds@@QEAAAEAUPoint@@XZ"(ptr @"?holds@@3UHolds@@A")
  store ptr %t0, ptr @"?to_part_too@@3AEAUPoint@@EA", align 8
  ret void
}

@"?to_part_too@@3AEAUPoint@@EA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.4"() {
L0:
  %t0 = call ptr @"??BHoldsNear@@QEAAAEAUNear@@XZ"(ptr @"?holds_near@@3UHoldsNear@@A")
  store ptr %t0, ptr @"?to_base@@3AEBUPoint@@EB", align 8
  ret void
}

@"?to_base@@3AEBUPoint@@EB" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.5"() {
L0:
  call void @"??BMakesPoint@@QEBA?AUPoint@@XZ"(ptr @"?makes@@3UMakesPoint@@A", ptr sret([4 x i8]) align 4 @"?$RT1@made@@3AEBUPoint@@EB")
  store ptr @"?$RT1@made@@3AEBUPoint@@EB", ptr @"?made@@3AEBUPoint@@EB", align 8
  %t0 = call i32 @atexit(ptr @"static.end.2")
  ret void
}

@"?$RT1@made@@3AEBUPoint@@EB" = internal global [4 x i8] zeroinitializer, align 4

@"?made@@3AEBUPoint@@EB" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.6"() {
L0:
  %m0 = alloca [1 x i8], align 1
  call void @"??BMakesPoint@@QEBA?AUPoint@@XZ"(ptr %m0, ptr sret([4 x i8]) align 4 @"?$RT1@made_by_temporary@@3AEBUPoint@@EB")
  store ptr @"?$RT1@made_by_temporary@@3AEBUPoint@@EB", ptr @"?made_by_temporary@@3AEBUPoint@@EB", align 8
  %t0 = call i32 @atexit(ptr @"static.end.3")
  ret void
}

@"?$RT1@made_by_temporary@@3AEBUPoint@@EB" = internal global [4 x i8] zeroinitializer, align 4

@"?made_by_temporary@@3AEBUPoint@@EB" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.7"() {
L0:
  %m0 = alloca [1 x i8], align 1
  call void @"??BMakesBoth@@QEBA?AUBoth@@XZ"(ptr %m0, ptr sret([8 x i8]) align 4 @"?$RT1@part_of_made@@3AEBUPoint@@EB")
  store ptr getelementptr inbounds (i8, ptr @"?$RT1@part_of_made@@3AEBUPoint@@EB", i64 4), ptr @"?part_of_made@@3AEBUPoint@@EB", align 8
  %t0 = call i32 @atexit(ptr @"static.end.4")
  ret void
}

@"?$RT1@part_of_made@@3AEBUPoint@@EB" = internal global [8 x i8] zeroinitializer, align 4

@"?part_of_made@@3AEBUPoint@@EB" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.8"() {
L0:
  %m0 = alloca [1 x i8], align 1
  call void @"??BMakesPoint@@QEBA?AUPoint@@XZ"(ptr %m0, ptr sret([4 x i8]) align 4 @"?$RT1@moved@@3$$QEAUPoint@@EA")
  store ptr @"?$RT1@moved@@3$$QEAUPoint@@EA", ptr @"?moved@@3$$QEAUPoint@@EA", align 8
  %t0 = call i32 @atexit(ptr @"static.end.5")
  ret void
}

@"?$RT1@moved@@3$$QEAUPoint@@EA" = internal global [4 x i8] zeroinitializer, align 4

@"?moved@@3$$QEAUPoint@@EA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.9"() {
L0:
  %t0 = call ptr @"??0FromHolds@@QEAA@AEBUHolds@@@Z"(ptr @"?$RT1@constructed@@3AEBUFromHolds@@EB", ptr @"?holds@@3UHolds@@A")
  store ptr @"?$RT1@constructed@@3AEBUFromHolds@@EB", ptr @"?constructed@@3AEBUFromHolds@@EB", align 8
  ret void
}

@"?$RT1@constructed@@3AEBUFromHolds@@EB" = internal global [4 x i8] zeroinitializer, align 4

@"?constructed@@3AEBUFromHolds@@EB" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.10"() {
L0:
  %t0 = call ptr @"??0FromHolds@@QEAA@AEBUHolds@@@Z"(ptr @"?$RT1@from_list@@3AEBUFromHolds@@EB", ptr @"?holds@@3UHolds@@A")
  store ptr @"?$RT1@from_list@@3AEBUFromHolds@@EB", ptr @"?from_list@@3AEBUFromHolds@@EB", align 8
  ret void
}

@"?$RT1@from_list@@3AEBUFromHolds@@EB" = internal global [4 x i8] zeroinitializer, align 4

@"?from_list@@3AEBUFromHolds@@EB" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.11"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"??BNumber@@QEBAHXZ"(ptr %m0)
  store i32 %t0, ptr @"?$RT1@number@@3AEBHEB", align 4
  store ptr @"?$RT1@number@@3AEBHEB", ptr @"?number@@3AEBHEB", align 8
  ret void
}

@"?$RT1@number@@3AEBHEB" = internal global [4 x i8] zeroinitializer, align 4

@"?number@@3AEBHEB" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.12"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"??BNumber@@QEBAHXZ"(ptr %m0)
  store i32 %t0, ptr @"?$RT1@longer@@3AEBJEB", align 4
  store ptr @"?$RT1@longer@@3AEBJEB", ptr @"?longer@@3AEBJEB", align 8
  ret void
}

@"?$RT1@longer@@3AEBJEB" = internal global [4 x i8] zeroinitializer, align 4

@"?longer@@3AEBJEB" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.13"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"??BNumber@@QEBAHXZ"(ptr %m0)
  %t1 = sitofp i32 %t0 to double
  store double %t1, ptr @"?$RT1@real@@3AEBNEB", align 8
  store ptr @"?$RT1@real@@3AEBNEB", ptr @"?real@@3AEBNEB", align 8
  ret void
}

@"?$RT1@real@@3AEBNEB" = internal global [8 x i8] zeroinitializer, align 8

@"?real@@3AEBNEB" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.14"() {
L0:
  %t0 = call ptr @"??BNumberHeld@@QEAAAEAHXZ"(ptr @"?held@@3UNumberHeld@@A")
  store ptr %t0, ptr @"?to_number@@3AEBHEB", align 8
  ret void
}

@"?to_number@@3AEBHEB" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.15"() {
L0:
  %t0 = call ptr @"??BNumberHeld@@QEAAAEAHXZ"(ptr @"?held@@3UNumberHeld@@A")
  store ptr %t0, ptr @"?to_number_too@@3AEAHEA", align 8
  ret void
}

@"?to_number_too@@3AEAHEA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.16"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i16 @"??$?BF@Any@@QEBAFXZ"(ptr %m0)
  store i16 %t0, ptr @"?$RT1@any@@3AEBFEB", align 2
  store ptr @"?$RT1@any@@3AEBFEB", ptr @"?any@@3AEBFEB", align 8
  ret void
}

@"?$RT1@any@@3AEBFEB" = internal global [2 x i8] zeroinitializer, align 2

@"?any@@3AEBFEB" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.17"() {
L0:
  %t0 = call ptr @"??BRow@@QEAAAEAY02HXZ"(ptr @"?row@@3URow@@A")
  store ptr %t0, ptr @"?three@@3AEAY02$$CBHEA", align 8
  ret void
}

@"?three@@3AEAY02$$CBHEA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.18"() {
L0:
  %t0 = call ptr @"??BRow@@QEAAAEAY02HXZ"(ptr @"?row@@3URow@@A")
  store ptr %t0, ptr @"?three_too@@3AEAY02HEA", align 8
  ret void
}

@"?three_too@@3AEAY02HEA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.19"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call ptr @"??BPointer@@QEBAPEAHXZ"(ptr %m0)
  store ptr %t0, ptr @"?$RT1@pointer@@3AEBQEAHEB", align 8
  store ptr @"?$RT1@pointer@@3AEBQEAHEB", ptr @"?pointer@@3AEBQEAHEB", align 8
  ret void
}

@"?$RT1@pointer@@3AEBQEAHEB" = internal global [8 x i8] zeroinitializer, align 8

@"?pointer@@3AEBQEAHEB" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.20"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call ptr @"??BPointer@@QEBAPEAHXZ"(ptr %m0)
  %t1 = icmp ne ptr %t0, null
  %t2 = zext i1 %t1 to i8
  store i8 %t2, ptr @"?$RT1@set@@3AEB_NEB", align 1
  store ptr @"?$RT1@set@@3AEB_NEB", ptr @"?set@@3AEB_NEB", align 8
  ret void
}

@"?$RT1@set@@3AEB_NEB" = internal global [1 x i8] zeroinitializer, align 1

@"?set@@3AEB_NEB" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.21"() {
L0:
  %t0 = call ptr @"??0FromHolds@@QEAA@AEBUHolds@@@Z"(ptr @"?$RT1@constructed@Statics@@2AEBUFromHolds@@EB", ptr @"?holds@@3UHolds@@A")
  store ptr @"?$RT1@constructed@Statics@@2AEBUFromHolds@@EB", ptr @"?constructed@Statics@@2AEBUFromHolds@@EB", align 8
  ret void
}

@"?$RT1@constructed@Statics@@2AEBUFromHolds@@EB" = internal global [4 x i8] zeroinitializer, align 4

@"?constructed@Statics@@2AEBUFromHolds@@EB" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.22"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"??BNumber@@QEBAHXZ"(ptr %m0)
  store i32 %t0, ptr @"?$RT1@number@Statics@@2AEBHEB", align 4
  store ptr @"?$RT1@number@Statics@@2AEBHEB", ptr @"?number@Statics@@2AEBHEB", align 8
  ret void
}

@"?$RT1@number@Statics@@2AEBHEB" = internal global [4 x i8] zeroinitializer, align 4

@"?number@Statics@@2AEBHEB" = dso_local global [8 x i8] zeroinitializer, align 8

define linkonce_odr dso_local void @"??__Eshared@@3AEBUFromHolds@@EB@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0FromHolds@@QEAA@AEBUHolds@@@Z"(ptr @"?$RT1@shared@@3AEBUFromHolds@@EB", ptr @"?holds@@3UHolds@@A")
  store ptr @"?$RT1@shared@@3AEBUFromHolds@@EB", ptr @"?shared@@3AEBUFromHolds@@EB", align 8
  ret void
}

$"?$RT1@shared@@3AEBUFromHolds@@EB" = comdat any

@"?$RT1@shared@@3AEBUFromHolds@@EB" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"??__Eshared@@3AEBUFromHolds@@EB@@YAXXZ" = comdat any

$"?shared@@3AEBUFromHolds@@EB" = comdat any

@"?shared@@3AEBUFromHolds@@EB" = linkonce_odr dso_local global [8 x i8] zeroinitializer, comdat, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v106 = alloca ptr, align 8
  %t0 = load ptr, ptr @"?to_part@@3AEBUPoint@@EB", align 8
  %t1 = icmp ne ptr %t0, @"?holds@@3UHolds@@A"
  br i1 %t1, label %L2, label %L1
L1:
  %t2 = load ptr, ptr @"?to_part_too@@3AEAUPoint@@EA", align 8
  %t3 = icmp ne ptr %t2, @"?holds@@3UHolds@@A"
  br label %L2
L2:
  %t4 = phi i1 [ true, %L0 ], [ %t3, %L1 ]
  br i1 %t4, label %L4, label %L3
L3:
  %t5 = load ptr, ptr @"?to_base@@3AEBUPoint@@EB", align 8
  %t6 = icmp ne ptr %t5, @"?holds_near@@3UHoldsNear@@A"
  br label %L4
L4:
  %t7 = phi i1 [ true, %L2 ], [ %t6, %L3 ]
  br i1 %t7, label %L5, label %L6
L5:
  ret i32 1
L6:
  %t8 = load ptr, ptr @"?made@@3AEBUPoint@@EB", align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = icmp ne i32 %t9, 4
  br i1 %t10, label %L8, label %L7
L7:
  %t11 = load ptr, ptr @"?made_by_temporary@@3AEBUPoint@@EB", align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = icmp ne i32 %t12, 4
  br label %L8
L8:
  %t14 = phi i1 [ true, %L6 ], [ %t13, %L7 ]
  br i1 %t14, label %L10, label %L9
L9:
  %t15 = load ptr, ptr @"?part_of_made@@3AEBUPoint@@EB", align 8
  %t16 = load i32, ptr %t15, align 4
  %t17 = icmp ne i32 %t16, 5
  br label %L10
L10:
  %t18 = phi i1 [ true, %L8 ], [ %t17, %L9 ]
  br i1 %t18, label %L12, label %L11
L11:
  %t19 = load ptr, ptr @"?moved@@3$$QEAUPoint@@EA", align 8
  %t20 = load i32, ptr %t19, align 4
  %t21 = icmp ne i32 %t20, 4
  br label %L12
L12:
  %t22 = phi i1 [ true, %L10 ], [ %t21, %L11 ]
  br i1 %t22, label %L13, label %L14
L13:
  ret i32 2
L14:
  %t23 = load ptr, ptr @"?constructed@@3AEBUFromHolds@@EB", align 8
  %t24 = load i32, ptr %t23, align 4
  %t25 = icmp ne i32 %t24, 4
  br i1 %t25, label %L16, label %L15
L15:
  %t26 = load ptr, ptr @"?from_list@@3AEBUFromHolds@@EB", align 8
  %t27 = load i32, ptr %t26, align 4
  %t28 = icmp ne i32 %t27, 4
  br label %L16
L16:
  %t29 = phi i1 [ true, %L14 ], [ %t28, %L15 ]
  br i1 %t29, label %L17, label %L18
L17:
  ret i32 3
L18:
  %t30 = load ptr, ptr @"?number@@3AEBHEB", align 8
  %t31 = load i32, ptr %t30, align 4
  %t32 = icmp ne i32 %t31, 7
  br i1 %t32, label %L20, label %L19
L19:
  %t33 = load ptr, ptr @"?longer@@3AEBJEB", align 8
  %t34 = load i32, ptr %t33, align 4
  %t35 = icmp ne i32 %t34, 7
  br label %L20
L20:
  %t36 = phi i1 [ true, %L18 ], [ %t35, %L19 ]
  br i1 %t36, label %L22, label %L21
L21:
  %t37 = load ptr, ptr @"?real@@3AEBNEB", align 8
  %t38 = load double, ptr %t37, align 8
  %t39 = fcmp une double %t38, 0x401C000000000000
  br label %L22
L22:
  %t40 = phi i1 [ true, %L20 ], [ %t39, %L21 ]
  br i1 %t40, label %L24, label %L23
L23:
  %t41 = load ptr, ptr @"?any@@3AEBFEB", align 8
  %t42 = load i16, ptr %t41, align 2
  %t43 = sext i16 %t42 to i32
  %t44 = icmp ne i32 %t43, 5
  br label %L24
L24:
  %t45 = phi i1 [ true, %L22 ], [ %t44, %L23 ]
  br i1 %t45, label %L25, label %L26
L25:
  ret i32 4
L26:
  %t46 = load ptr, ptr @"?to_number@@3AEBHEB", align 8
  %t47 = icmp ne ptr %t46, @"?held@@3UNumberHeld@@A"
  br i1 %t47, label %L28, label %L27
L27:
  %t48 = load ptr, ptr @"?to_number_too@@3AEAHEA", align 8
  %t49 = icmp ne ptr %t48, @"?held@@3UNumberHeld@@A"
  br label %L28
L28:
  %t50 = phi i1 [ true, %L26 ], [ %t49, %L27 ]
  br i1 %t50, label %L29, label %L30
L29:
  ret i32 5
L30:
  %t51 = load ptr, ptr @"?three@@3AEAY02$$CBHEA", align 8
  %t52 = icmp ne ptr %t51, @"?row@@3URow@@A"
  br i1 %t52, label %L32, label %L31
L31:
  %t53 = load ptr, ptr @"?three_too@@3AEAY02HEA", align 8
  %t54 = icmp ne ptr %t53, @"?row@@3URow@@A"
  br label %L32
L32:
  %t55 = phi i1 [ true, %L30 ], [ %t54, %L31 ]
  br i1 %t55, label %L34, label %L33
L33:
  %t56 = load ptr, ptr @"?three@@3AEAY02$$CBHEA", align 8
  %t57 = sext i32 1 to i64
  %t58 = mul i64 %t57, 4
  %t59 = getelementptr inbounds i8, ptr %t56, i64 %t58
  %t60 = load i32, ptr %t59, align 4
  %t61 = icmp ne i32 %t60, 2
  br label %L34
L34:
  %t62 = phi i1 [ true, %L32 ], [ %t61, %L33 ]
  br i1 %t62, label %L35, label %L36
L35:
  ret i32 6
L36:
  %t63 = load ptr, ptr @"?pointer@@3AEBQEAHEB", align 8
  %t64 = load ptr, ptr %t63, align 8
  %t65 = icmp ne ptr %t64, @"?target@@3HA"
  br i1 %t65, label %L38, label %L37
L37:
  %t66 = load ptr, ptr @"?set@@3AEB_NEB", align 8
  %t67 = load i8, ptr %t66, align 1
  %t68 = trunc i8 %t67 to i1
  %t69 = xor i1 %t68, true
  br label %L38
L38:
  %t70 = phi i1 [ true, %L36 ], [ %t69, %L37 ]
  br i1 %t70, label %L39, label %L40
L39:
  ret i32 7
L40:
  %t71 = load ptr, ptr @"?constructed@Statics@@2AEBUFromHolds@@EB", align 8
  %t72 = load i32, ptr %t71, align 4
  %t73 = icmp ne i32 %t72, 4
  br i1 %t73, label %L42, label %L41
L41:
  %t74 = load ptr, ptr @"?number@Statics@@2AEBHEB", align 8
  %t75 = load i32, ptr %t74, align 4
  %t76 = icmp ne i32 %t75, 7
  br label %L42
L42:
  %t77 = phi i1 [ true, %L40 ], [ %t76, %L41 ]
  br i1 %t77, label %L44, label %L43
L43:
  %t78 = load ptr, ptr @"?shared@@3AEBUFromHolds@@EB", align 8
  %t79 = load i32, ptr %t78, align 4
  %t80 = icmp ne i32 %t79, 4
  br label %L44
L44:
  %t81 = phi i1 [ true, %L42 ], [ %t80, %L43 ]
  br i1 %t81, label %L46, label %L45
L45:
  %t82 = load ptr, ptr @"??$of_type@UFromHolds@@@@3AEBUFromHolds@@EB", align 8
  %t83 = load i32, ptr %t82, align 4
  %t84 = icmp ne i32 %t83, 4
  br label %L46
L46:
  %t85 = phi i1 [ true, %L44 ], [ %t84, %L45 ]
  br i1 %t85, label %L48, label %L47
L47:
  %t86 = load ptr, ptr @"??$of_type@UPoint@@@@3AEBUPoint@@EB", align 8
  %t87 = icmp ne ptr %t86, @"?holds@@3UHolds@@A"
  br label %L48
L48:
  %t88 = phi i1 [ true, %L46 ], [ %t87, %L47 ]
  br i1 %t88, label %L49, label %L50
L49:
  ret i32 8
L50:
  %t89 = load i32, ptr @"?alive@@3HA", align 4
  %t90 = icmp ne i32 %t89, 6
  br i1 %t90, label %L51, label %L52
L51:
  ret i32 9
L52:
  %t91 = call ptr @"??BRow@@QEAAAEAY02HXZ"(ptr @"?row@@3URow@@A")
  store ptr %t91, ptr %v106, align 8
  %t92 = load atomic i32, ptr @"static.107.0.guard" unordered, align 4
  %t93 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t94 = load i32, ptr %t93, align 4
  %t95 = icmp sgt i32 %t92, %t94
  br i1 %t95, label %L53, label %L55, !prof !{!"branch_weights", i32 1, i32 2000}
L53:
  call void @_Init_thread_header(ptr @"static.107.0.guard")
  %t96 = load atomic i32, ptr @"static.107.0.guard" unordered, align 4
  %t97 = icmp eq i32 %t96, -1
  br i1 %t97, label %L54, label %L55
L54:
  %v107 = getelementptr inbounds i8, ptr @"static.107.0", i64 0
  %t98 = call ptr @"??BRow@@QEAAAEAY02HXZ"(ptr @"?row@@3URow@@A")
  store ptr %t98, ptr %v107, align 8
  call void @_Init_thread_footer(ptr @"static.107.0.guard")
  br label %L55
L55:
  %t99 = load ptr, ptr %v106, align 8
  %t100 = icmp ne ptr %t99, @"?row@@3URow@@A"
  br i1 %t100, label %L57, label %L56
L56:
  %t101 = load ptr, ptr @"static.107.0", align 8
  %t102 = icmp ne ptr %t101, @"?row@@3URow@@A"
  br label %L57
L57:
  %t103 = phi i1 [ true, %L55 ], [ %t102, %L56 ]
  br i1 %t103, label %L58, label %L59
L58:
  ret i32 10
L59:
  ret i32 0
}

define internal void @"static.end.0"() {
L0:
  call void @"??1Point@@QEAA@XZ"(ptr @"?holds@@3UHolds@@A")
  ret void
}

define internal void @"static.end.1"() {
L0:
  call void @"??1Point@@QEAA@XZ"(ptr @"?holds_near@@3UHoldsNear@@A")
  ret void
}

define internal void @"static.end.2"() {
L0:
  call void @"??1Point@@QEAA@XZ"(ptr @"?$RT1@made@@3AEBUPoint@@EB")
  ret void
}

define internal void @"static.end.3"() {
L0:
  call void @"??1Point@@QEAA@XZ"(ptr @"?$RT1@made_by_temporary@@3AEBUPoint@@EB")
  ret void
}

define internal void @"static.end.4"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?$RT1@part_of_made@@3AEBUPoint@@EB", i64 4
  call void @"??1Point@@QEAA@XZ"(ptr %t0)
  ret void
}

define internal void @"static.end.5"() {
L0:
  call void @"??1Point@@QEAA@XZ"(ptr @"?$RT1@moved@@3$$QEAUPoint@@EA")
  ret void
}

define linkonce_odr dso_local ptr @"??0Holds@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v26, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v26, align 4
  %t3 = call ptr @"??0Point@@QEAA@H@Z"(ptr %t1, i32 %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Holds@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Point@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr @"?alive@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?alive@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Point@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??BHolds@@QEAAAEAUPoint@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BHolds@@QEAAAEAUPoint@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BHoldsNear@@QEAAAEAUNear@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BHoldsNear@@QEAAAEAUNear@@XZ" = comdat any

define linkonce_odr dso_local void @"??BMakesPoint@@QEBA?AUPoint@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0Point@@QEAA@H@Z"(ptr %ret, i32 4)
  ret void
}

$"??BMakesPoint@@QEBA?AUPoint@@XZ" = comdat any

define linkonce_odr dso_local void @"??BMakesBoth@@QEBA?AUBoth@@XZ"(ptr %this, ptr sret([8 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = getelementptr inbounds i8, ptr %ret, i64 4
  store i32 1, ptr %ret, align 4
  %t1 = call ptr @"??0Point@@QEAA@H@Z"(ptr %t0, i32 5)
  %t2 = getelementptr inbounds i8, ptr %ret, i64 4
  ret void
}

$"??BMakesBoth@@QEBA?AUBoth@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0FromHolds@@QEAA@AEBUHolds@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v48, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v48, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0FromHolds@@QEAA@AEBUHolds@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??BNumber@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 7
}

$"??BNumber@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??BNumberHeld@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BNumberHeld@@QEAAAEAHXZ" = comdat any

define linkonce_odr dso_local i16 @"??$?BF@Any@@QEBAFXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = trunc i32 5 to i16
  ret i16 %t0
}

$"??$?BF@Any@@QEBAFXZ" = comdat any

define linkonce_odr dso_local ptr @"??BRow@@QEAAAEAY02HXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??BRow@@QEAAAEAY02HXZ" = comdat any

define linkonce_odr dso_local ptr @"??BPointer@@QEBAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?target@@3HA"
}

$"??BPointer@@QEBAPEAHXZ" = comdat any

define linkonce_odr dso_local void @"??1Point@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?alive@@3HA", align 4
  %t1 = add nsw i32 %t0, -1
  store i32 %t1, ptr @"?alive@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Point@@QEAA@XZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  call void @"global.init.3"()
  call void @"global.init.4"()
  call void @"global.init.5"()
  call void @"global.init.6"()
  call void @"global.init.7"()
  call void @"global.init.8"()
  call void @"global.init.9"()
  call void @"global.init.10"()
  call void @"global.init.11"()
  call void @"global.init.12"()
  call void @"global.init.13"()
  call void @"global.init.14"()
  call void @"global.init.15"()
  call void @"global.init.16"()
  call void @"global.init.17"()
  call void @"global.init.18"()
  call void @"global.init.19"()
  call void @"global.init.20"()
  call void @"global.init.21"()
  call void @"global.init.22"()
  ret void
}

@llvm.global_ctors = appending global [4 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__Eshared@@3AEBUFromHolds@@EB@@YAXXZ", ptr @"?shared@@3AEBUFromHolds@@EB" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?$of_type@UFromHolds@@@@3AEBUFromHolds@@EB@@YAXXZ", ptr @"??$of_type@UFromHolds@@@@3AEBUFromHolds@@EB" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?$of_type@UPoint@@@@3AEBUPoint@@EB@@YAXXZ", ptr @"??$of_type@UPoint@@@@3AEBUPoint@@EB" }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@llvm.used = appending global [3 x ptr] [ptr @"?shared@@3AEBUFromHolds@@EB", ptr @"??$of_type@UFromHolds@@@@3AEBUFromHolds@@EB", ptr @"??$of_type@UPoint@@@@3AEBUPoint@@EB"], section "llvm.metadata"

declare dso_local i32 @atexit(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

define linkonce_odr dso_local void @"??__E?$of_type@UFromHolds@@@@3AEBUFromHolds@@EB@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0FromHolds@@QEAA@AEBUHolds@@@Z"(ptr @"?$RT1@?$of_type@UFromHolds@@@@3AEBUFromHolds@@EB", ptr @"?holds@@3UHolds@@A")
  store ptr @"?$RT1@?$of_type@UFromHolds@@@@3AEBUFromHolds@@EB", ptr @"??$of_type@UFromHolds@@@@3AEBUFromHolds@@EB", align 8
  ret void
}

$"?$RT1@?$of_type@UFromHolds@@@@3AEBUFromHolds@@EB" = comdat any

@"?$RT1@?$of_type@UFromHolds@@@@3AEBUFromHolds@@EB" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"??__E?$of_type@UFromHolds@@@@3AEBUFromHolds@@EB@@YAXXZ" = comdat any

$"??$of_type@UFromHolds@@@@3AEBUFromHolds@@EB" = comdat any

@"??$of_type@UFromHolds@@@@3AEBUFromHolds@@EB" = linkonce_odr dso_local global [8 x i8] zeroinitializer, comdat, align 8

define linkonce_odr dso_local void @"??__E?$of_type@UPoint@@@@3AEBUPoint@@EB@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??BHolds@@QEAAAEAUPoint@@XZ"(ptr @"?holds@@3UHolds@@A")
  store ptr %t0, ptr @"??$of_type@UPoint@@@@3AEBUPoint@@EB", align 8
  ret void
}

$"??__E?$of_type@UPoint@@@@3AEBUPoint@@EB@@YAXXZ" = comdat any

$"??$of_type@UPoint@@@@3AEBUPoint@@EB" = comdat any

@"??$of_type@UPoint@@@@3AEBUPoint@@EB" = linkonce_odr dso_local global [8 x i8] zeroinitializer, comdat, align 8

@"static.107.0" = internal global ptr null, align 8

@"static.107.0.guard" = internal global i32 0, align 4

