target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?cnt@@3HA" = dso_local global i32 0, align 4

@"?v@@3W4V@@A" = dso_local global i8 1, align 1

@"?x@@3W4X@@A" = dso_local global i16 1, align 2

@"?o@@3W4O@@A" = dso_local global i32 1, align 4

@"?u@@3W4U@@A" = dso_local global i32 0, align 4

define internal void @"global.init.0"() {
L0:
  %t0 = load i8, ptr @"?v@@3W4V@@A", align 1
  %t1 = call ptr @"??0K@@QEAA@W4V@@@Z"(ptr @"?k@@3UK@@A", i8 %t0)
  ret void
}

@"?k@@3UK@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  %t0 = load i32, ptr @"?o@@3W4O@@A", align 4
  %t1 = call ptr @"??0K2@@QEAA@W4O@@@Z"(ptr @"?k2@@3UK2@@A", i32 %t0)
  ret void
}

@"?k2@@3UK2@@A" = dso_local global [4 x i8] zeroinitializer, align 4

@"?answers@@3IA" = internal global i32 0, align 4

define dso_local zeroext i1 @"??8@YA_NAEBUK@@0@Z"(ptr %a0, ptr %a1) {
L0:
  %v36 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  store ptr %a1, ptr %v37, align 8
  %t0 = load i32, ptr @"?cnt@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?cnt@@3HA", align 4
  %t2 = load ptr, ptr %v36, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %v37, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = icmp eq i32 %t3, %t5
  ret i1 %t6
}

define dso_local zeroext i1 @"??8@YA_NW4X@@H@Z"(i16 %a0, i32 %a1) {
L0:
  %v39 = alloca i16, align 2
  %v40 = alloca i32, align 4
  store i16 %a0, ptr %v39, align 2
  store i32 %a1, ptr %v40, align 4
  %t0 = load i32, ptr @"?cnt@@3HA", align 4
  %t1 = add nsw i32 %t0, 2
  store i32 %t1, ptr @"?cnt@@3HA", align 4
  ret i1 true
}

define dso_local zeroext i1 @"??8@YA_NAEBUK2@@AEBW4O@@@Z"(ptr %a0, ptr %a1) {
L0:
  %v42 = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  store ptr %a1, ptr %v43, align 8
  %t0 = load i32, ptr @"?cnt@@3HA", align 4
  %t1 = add nsw i32 %t0, 4
  store i32 %t1, ptr @"?cnt@@3HA", align 4
  ret i1 true
}

define dso_local zeroext i1 @"??8@YA_NW4U@@0@Z"(i32 %a0, i32 %a1) {
L0:
  %v45 = alloca i32, align 4
  %v46 = alloca i32, align 4
  store i32 %a0, ptr %v45, align 4
  store i32 %a1, ptr %v46, align 4
  %t0 = load i32, ptr @"?cnt@@3HA", align 4
  %t1 = add nsw i32 %t0, 8
  store i32 %t1, ptr @"?cnt@@3HA", align 4
  ret i1 false
}

define dso_local i32 @"?c@@YAHH@Z"(i32 %a0) {
L0:
  %v48 = alloca i32, align 4
  %v50 = alloca i32, align 4
  store i32 %a0, ptr %v48, align 4
  %t0 = load i32, ptr @"?cnt@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v48, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v50, align 4
  store i32 0, ptr @"?cnt@@3HA", align 4
  %t4 = load i32, ptr %v50, align 4
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"?part0@@YAXXZ"()
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  ret i32 %t0
}

define linkonce_odr dso_local ptr @"??0K@@QEAA@W4V@@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v27, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i8, ptr %v27, align 1
  %t3 = zext i8 %t2 to i32
  %t4 = add nsw i32 %t3, 10
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0K@@QEAA@W4V@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0K2@@QEAA@W4O@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v32, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v32, align 4
  %t3 = add nsw i32 %t2, 10
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0K2@@QEAA@W4O@@@Z" = comdat any

define internal void @"?part0@@YAXXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %t0 = load i8, ptr @"?v@@3W4V@@A", align 1
  %t1 = load i8, ptr @"?v@@3W4V@@A", align 1
  %t2 = zext i8 %t0 to i32
  %t3 = zext i8 %t1 to i32
  %t4 = icmp ne i32 %t2, %t3
  %t5 = zext i1 %t4 to i32
  %t6 = call i32 @"?c@@YAHH@Z"(i32 %t5)
  call void @"?told@@YAXH@Z"(i32 %t6)
  %t7 = load i8, ptr @"?v@@3W4V@@A", align 1
  %t8 = zext i8 %t7 to i32
  %t9 = zext i8 0 to i32
  %t10 = icmp ne i32 %t8, %t9
  %t11 = zext i1 %t10 to i32
  %t12 = call i32 @"?c@@YAHH@Z"(i32 %t11)
  call void @"?told@@YAXH@Z"(i32 %t12)
  %t13 = load i8, ptr @"?v@@3W4V@@A", align 1
  %t14 = call ptr @"??0K@@QEAA@W4V@@@Z"(ptr %m0, i8 %t13)
  %t15 = call zeroext i1 @"??8@YA_NAEBUK@@0@Z"(ptr @"?k@@3UK@@A", ptr %m0)
  %t16 = xor i1 %t15, true
  %t17 = zext i1 %t16 to i32
  %t18 = call i32 @"?c@@YAHH@Z"(i32 %t17)
  call void @"?told@@YAXH@Z"(i32 %t18)
  %t19 = load i8, ptr @"?v@@3W4V@@A", align 1
  %t20 = call ptr @"??0K@@QEAA@W4V@@@Z"(ptr %m1, i8 %t19)
  %t21 = call zeroext i1 @"??8@YA_NAEBUK@@0@Z"(ptr %m1, ptr @"?k@@3UK@@A")
  %t22 = xor i1 %t21, true
  %t23 = zext i1 %t22 to i32
  %t24 = call i32 @"?c@@YAHH@Z"(i32 %t23)
  call void @"?told@@YAXH@Z"(i32 %t24)
  %t25 = call zeroext i1 @"??8@YA_NAEBUK@@0@Z"(ptr @"?k@@3UK@@A", ptr @"?k@@3UK@@A")
  %t26 = xor i1 %t25, true
  %t27 = zext i1 %t26 to i32
  %t28 = call i32 @"?c@@YAHH@Z"(i32 %t27)
  call void @"?told@@YAXH@Z"(i32 %t28)
  %t29 = load i16, ptr @"?x@@3W4X@@A", align 2
  %t30 = load i16, ptr @"?x@@3W4X@@A", align 2
  %t31 = sext i16 %t29 to i32
  %t32 = sext i16 %t30 to i32
  %t33 = icmp ne i32 %t31, %t32
  %t34 = zext i1 %t33 to i32
  %t35 = call i32 @"?c@@YAHH@Z"(i32 %t34)
  call void @"?told@@YAXH@Z"(i32 %t35)
  %t36 = load i16, ptr @"?x@@3W4X@@A", align 2
  %t37 = call zeroext i1 @"??8@YA_NW4X@@H@Z"(i16 %t36, i32 1)
  %t38 = xor i1 %t37, true
  %t39 = zext i1 %t38 to i32
  %t40 = call i32 @"?c@@YAHH@Z"(i32 %t39)
  call void @"?told@@YAXH@Z"(i32 %t40)
  %t41 = load i16, ptr @"?x@@3W4X@@A", align 2
  %t42 = sext i16 %t41 to i32
  %t43 = sext i16 0 to i32
  %t44 = icmp ne i32 %t42, %t43
  %t45 = zext i1 %t44 to i32
  %t46 = call i32 @"?c@@YAHH@Z"(i32 %t45)
  call void @"?told@@YAXH@Z"(i32 %t46)
  %t47 = load i16, ptr @"?x@@3W4X@@A", align 2
  %t48 = call zeroext i1 @"??8@YA_NW4X@@H@Z"(i16 %t47, i32 1)
  %t49 = xor i1 %t48, true
  %t50 = zext i1 %t49 to i32
  %t51 = call i32 @"?c@@YAHH@Z"(i32 %t50)
  call void @"?told@@YAXH@Z"(i32 %t51)
  %t52 = load i32, ptr @"?o@@3W4O@@A", align 4
  %t53 = load i32, ptr @"?o@@3W4O@@A", align 4
  %t54 = icmp ne i32 %t52, %t53
  %t55 = zext i1 %t54 to i32
  %t56 = call i32 @"?c@@YAHH@Z"(i32 %t55)
  call void @"?told@@YAXH@Z"(i32 %t56)
  %t57 = call zeroext i1 @"??8@YA_NAEBUK2@@AEBW4O@@@Z"(ptr @"?k2@@3UK2@@A", ptr @"?o@@3W4O@@A")
  %t58 = xor i1 %t57, true
  %t59 = zext i1 %t58 to i32
  %t60 = call i32 @"?c@@YAHH@Z"(i32 %t59)
  call void @"?told@@YAXH@Z"(i32 %t60)
  %t61 = call zeroext i1 @"??8@YA_NAEBUK2@@AEBW4O@@@Z"(ptr @"?k2@@3UK2@@A", ptr @"?o@@3W4O@@A")
  %t62 = xor i1 %t61, true
  %t63 = zext i1 %t62 to i32
  %t64 = call i32 @"?c@@YAHH@Z"(i32 %t63)
  call void @"?told@@YAXH@Z"(i32 %t64)
  %t65 = call i32 @"??BK2@@QEBA?AW4O@@XZ"(ptr @"?k2@@3UK2@@A")
  store i32 %t65, ptr %m2, align 4
  %t66 = call zeroext i1 @"??8@YA_NAEBUK2@@AEBW4O@@@Z"(ptr @"?k2@@3UK2@@A", ptr %m2)
  %t67 = xor i1 %t66, true
  %t68 = zext i1 %t67 to i32
  %t69 = call i32 @"?c@@YAHH@Z"(i32 %t68)
  call void @"?told@@YAXH@Z"(i32 %t69)
  %t70 = load i32, ptr @"?u@@3W4U@@A", align 4
  %t71 = load i32, ptr @"?u@@3W4U@@A", align 4
  %t72 = call zeroext i1 @"??8@YA_NW4U@@0@Z"(i32 %t71, i32 %t70)
  %t73 = xor i1 %t72, true
  %t74 = zext i1 %t73 to i32
  %t75 = call i32 @"?c@@YAHH@Z"(i32 %t74)
  call void @"?told@@YAXH@Z"(i32 %t75)
  %t76 = load i32, ptr @"?u@@3W4U@@A", align 4
  %t77 = icmp ne i32 %t76, 1
  %t78 = zext i1 %t77 to i32
  %t79 = call i32 @"?c@@YAHH@Z"(i32 %t78)
  call void @"?told@@YAXH@Z"(i32 %t79)
  %t80 = load i32, ptr @"?u@@3W4U@@A", align 4
  %t81 = load i16, ptr @"?x@@3W4X@@A", align 2
  %t82 = call zeroext i1 @"??8@YA_NW4X@@H@Z"(i16 %t81, i32 %t80)
  %t83 = xor i1 %t82, true
  %t84 = zext i1 %t83 to i32
  %t85 = call i32 @"?c@@YAHH@Z"(i32 %t84)
  call void @"?told@@YAXH@Z"(i32 %t85)
  %t86 = load i8, ptr @"?v@@3W4V@@A", align 1
  %t87 = load i8, ptr @"?v@@3W4V@@A", align 1
  %t88 = call i32 @"??$ne@W4V@@W41@@@YAHW4V@@0@Z"(i8 %t87, i8 %t86)
  call void @"?told@@YAXH@Z"(i32 %t88)
  %t89 = load i16, ptr @"?x@@3W4X@@A", align 2
  %t90 = load i16, ptr @"?x@@3W4X@@A", align 2
  %t91 = call i32 @"??$ne@W4X@@W41@@@YAHW4X@@0@Z"(i16 %t90, i16 %t89)
  call void @"?told@@YAXH@Z"(i32 %t91)
  %t92 = load i16, ptr @"?x@@3W4X@@A", align 2
  %t93 = call i32 @"??$ne@W4X@@H@@YAHW4X@@H@Z"(i16 %t92, i32 1)
  call void @"?told@@YAXH@Z"(i32 %t93)
  %t94 = load i32, ptr @"?o@@3W4O@@A", align 4
  %t95 = load i32, ptr @"?o@@3W4O@@A", align 4
  %t96 = call i32 @"??$ne@W4O@@W41@@@YAHW4O@@0@Z"(i32 %t95, i32 %t94)
  call void @"?told@@YAXH@Z"(i32 %t96)
  %t97 = load i32, ptr @"?o@@3W4O@@A", align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m3, ptr align 4 @"?k2@@3UK2@@A", i64 4, i1 false)
  %t98 = load i32, ptr %m3, align 4
  %t99 = call i32 @"??$ne@UK2@@W4O@@@@YAHUK2@@W4O@@@Z"(i32 %t98, i32 %t97)
  call void @"?told@@YAXH@Z"(i32 %t99)
  %t100 = load i32, ptr @"?u@@3W4U@@A", align 4
  %t101 = load i32, ptr @"?u@@3W4U@@A", align 4
  %t102 = call i32 @"??$ne@W4U@@W41@@@YAHW4U@@0@Z"(i32 %t101, i32 %t100)
  call void @"?told@@YAXH@Z"(i32 %t102)
  %t103 = load i32, ptr @"?u@@3W4U@@A", align 4
  %t104 = call i32 @"??$ne@W4U@@H@@YAHW4U@@H@Z"(i32 %t103, i32 1)
  call void @"?told@@YAXH@Z"(i32 %t104)
  %t105 = load i16, ptr @"?x@@3W4X@@A", align 2
  %t106 = load i32, ptr @"?u@@3W4U@@A", align 4
  %t107 = call i32 @"??$ne@W4U@@W4X@@@@YAHW4U@@W4X@@@Z"(i32 %t106, i16 %t105)
  call void @"?told@@YAXH@Z"(i32 %t107)
  ret void
}

define internal void @"?told@@YAXH@Z"(i32 %a0) {
L0:
  %v65 = alloca i32, align 4
  store i32 %a0, ptr %v65, align 4
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v65, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?answers@@3IA", align 4
  ret void
}

define linkonce_odr dso_local i32 @"??BK2@@QEBA?AW4O@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 0
}

$"??BK2@@QEBA?AW4O@@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$ne@W4V@@W41@@@YAHW4V@@0@Z"(i8 %a0, i8 %a1) comdat {
L0:
  %v59 = alloca i8, align 1
  %v60 = alloca i8, align 1
  %v63 = alloca i32, align 4
  store i8 %a0, ptr %v59, align 1
  store i8 %a1, ptr %v60, align 1
  store i32 0, ptr @"?cnt@@3HA", align 4
  %t0 = load i8, ptr %v59, align 1
  %t1 = load i8, ptr %v60, align 1
  %t2 = zext i8 %t0 to i32
  %t3 = zext i8 %t1 to i32
  %t4 = icmp ne i32 %t2, %t3
  %t5 = zext i1 %t4 to i32
  store i32 %t5, ptr %v63, align 4
  %t6 = load i32, ptr @"?cnt@@3HA", align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = load i32, ptr %v63, align 4
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

$"??$ne@W4V@@W41@@@YAHW4V@@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ne@W4X@@W41@@@YAHW4X@@0@Z"(i16 %a0, i16 %a1) comdat {
L0:
  %v59 = alloca i16, align 2
  %v60 = alloca i16, align 2
  %v63 = alloca i32, align 4
  store i16 %a0, ptr %v59, align 2
  store i16 %a1, ptr %v60, align 2
  store i32 0, ptr @"?cnt@@3HA", align 4
  %t0 = load i16, ptr %v59, align 2
  %t1 = load i16, ptr %v60, align 2
  %t2 = sext i16 %t0 to i32
  %t3 = sext i16 %t1 to i32
  %t4 = icmp ne i32 %t2, %t3
  %t5 = zext i1 %t4 to i32
  store i32 %t5, ptr %v63, align 4
  %t6 = load i32, ptr @"?cnt@@3HA", align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = load i32, ptr %v63, align 4
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

$"??$ne@W4X@@W41@@@YAHW4X@@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ne@W4X@@H@@YAHW4X@@H@Z"(i16 %a0, i32 %a1) comdat {
L0:
  %v59 = alloca i16, align 2
  %v60 = alloca i32, align 4
  %v63 = alloca i32, align 4
  store i16 %a0, ptr %v59, align 2
  store i32 %a1, ptr %v60, align 4
  store i32 0, ptr @"?cnt@@3HA", align 4
  %t0 = load i32, ptr %v60, align 4
  %t1 = load i16, ptr %v59, align 2
  %t2 = call zeroext i1 @"??8@YA_NW4X@@H@Z"(i16 %t1, i32 %t0)
  %t3 = xor i1 %t2, true
  %t4 = zext i1 %t3 to i32
  store i32 %t4, ptr %v63, align 4
  %t5 = load i32, ptr @"?cnt@@3HA", align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = load i32, ptr %v63, align 4
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

$"??$ne@W4X@@H@@YAHW4X@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ne@W4O@@W41@@@YAHW4O@@0@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v59 = alloca i32, align 4
  %v60 = alloca i32, align 4
  %v63 = alloca i32, align 4
  store i32 %a0, ptr %v59, align 4
  store i32 %a1, ptr %v60, align 4
  store i32 0, ptr @"?cnt@@3HA", align 4
  %t0 = load i32, ptr %v59, align 4
  %t1 = load i32, ptr %v60, align 4
  %t2 = icmp ne i32 %t0, %t1
  %t3 = zext i1 %t2 to i32
  store i32 %t3, ptr %v63, align 4
  %t4 = load i32, ptr @"?cnt@@3HA", align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = load i32, ptr %v63, align 4
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

$"??$ne@W4O@@W41@@@YAHW4O@@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ne@UK2@@W4O@@@@YAHUK2@@W4O@@@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v59 = alloca [4 x i8], align 4
  %v60 = alloca i32, align 4
  %v63 = alloca i32, align 4
  store i32 %a0, ptr %v59, align 4
  store i32 %a1, ptr %v60, align 4
  store i32 0, ptr @"?cnt@@3HA", align 4
  %t0 = call zeroext i1 @"??8@YA_NAEBUK2@@AEBW4O@@@Z"(ptr %v59, ptr %v60)
  %t1 = xor i1 %t0, true
  %t2 = zext i1 %t1 to i32
  store i32 %t2, ptr %v63, align 4
  %t3 = load i32, ptr @"?cnt@@3HA", align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = load i32, ptr %v63, align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

$"??$ne@UK2@@W4O@@@@YAHUK2@@W4O@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ne@W4U@@W41@@@YAHW4U@@0@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v59 = alloca i32, align 4
  %v60 = alloca i32, align 4
  %v63 = alloca i32, align 4
  store i32 %a0, ptr %v59, align 4
  store i32 %a1, ptr %v60, align 4
  store i32 0, ptr @"?cnt@@3HA", align 4
  %t0 = load i32, ptr %v60, align 4
  %t1 = load i32, ptr %v59, align 4
  %t2 = call zeroext i1 @"??8@YA_NW4U@@0@Z"(i32 %t1, i32 %t0)
  %t3 = xor i1 %t2, true
  %t4 = zext i1 %t3 to i32
  store i32 %t4, ptr %v63, align 4
  %t5 = load i32, ptr @"?cnt@@3HA", align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = load i32, ptr %v63, align 4
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

$"??$ne@W4U@@W41@@@YAHW4U@@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ne@W4U@@H@@YAHW4U@@H@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v59 = alloca i32, align 4
  %v60 = alloca i32, align 4
  %v63 = alloca i32, align 4
  store i32 %a0, ptr %v59, align 4
  store i32 %a1, ptr %v60, align 4
  store i32 0, ptr @"?cnt@@3HA", align 4
  %t0 = load i32, ptr %v59, align 4
  %t1 = load i32, ptr %v60, align 4
  %t2 = icmp ne i32 %t0, %t1
  %t3 = zext i1 %t2 to i32
  store i32 %t3, ptr %v63, align 4
  %t4 = load i32, ptr @"?cnt@@3HA", align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = load i32, ptr %v63, align 4
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

$"??$ne@W4U@@H@@YAHW4U@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ne@W4U@@W4X@@@@YAHW4U@@W4X@@@Z"(i32 %a0, i16 %a1) comdat {
L0:
  %v59 = alloca i32, align 4
  %v60 = alloca i16, align 2
  %v63 = alloca i32, align 4
  store i32 %a0, ptr %v59, align 4
  store i16 %a1, ptr %v60, align 2
  store i32 0, ptr @"?cnt@@3HA", align 4
  %t0 = load i32, ptr %v59, align 4
  %t1 = load i16, ptr %v60, align 2
  %t2 = call zeroext i1 @"??8@YA_NW4X@@H@Z"(i16 %t1, i32 %t0)
  %t3 = xor i1 %t2, true
  %t4 = zext i1 %t3 to i32
  store i32 %t4, ptr %v63, align 4
  %t5 = load i32, ptr @"?cnt@@3HA", align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = load i32, ptr %v63, align 4
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

$"??$ne@W4U@@W4X@@@@YAHW4U@@W4X@@@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

