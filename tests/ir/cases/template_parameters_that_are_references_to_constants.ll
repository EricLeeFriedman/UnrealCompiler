target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?counter@@3HA" = dso_local global i32 3, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %v63 = alloca i32, align 4
  store i32 0, ptr %v63, align 4
  store i32 1, ptr @"?count@?$T@$1?k@?A0x74C3D617@@3HB@@2HA", align 4
  store i32 2, ptr @"?count@?$T@$1?m@?A0x74C3D617@@3HB@@2HA", align 4
  %t0 = load i32, ptr @"?count@?$T@$1?k@?A0x74C3D617@@3HB@@2HA", align 4
  %t1 = icmp eq i32 %t0, 1
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr @"?count@?$T@$1?m@?A0x74C3D617@@3HB@@2HA", align 4
  %t3 = icmp eq i32 %t2, 2
  br label %L2
L2:
  %t4 = phi i1 [ false, %L0 ], [ %t3, %L1 ]
  %t5 = load i32, ptr %v63, align 4
  %t6 = zext i1 %t4 to i32
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr %v63, align 4
  %t8 = call ptr @"?address@?$T@$1?k@?A0x74C3D617@@3HB@@QEAAPEBHXZ"(ptr %m0)
  %t9 = icmp eq ptr %t8, @"?k@@3HB"
  br i1 %t9, label %L3, label %L4
L3:
  %t10 = call ptr @"?address@?$T@$1?m@?A0x74C3D617@@3HB@@QEAAPEBHXZ"(ptr %m1)
  %t11 = icmp eq ptr %t10, @"?m@@3HB"
  br label %L4
L4:
  %t12 = phi i1 [ false, %L2 ], [ %t11, %L3 ]
  br i1 %t12, label %L5, label %L6
L5:
  %t13 = call i32 @"?value@?$T@$1?k@?A0x74C3D617@@3HB@@QEAAHXZ"(ptr %m2)
  %t14 = icmp eq i32 %t13, 7
  br label %L6
L6:
  %t15 = phi i1 [ false, %L4 ], [ %t14, %L5 ]
  %t16 = load i32, ptr %v63, align 4
  %t17 = zext i1 %t15 to i32
  %t18 = add nsw i32 %t16, %t17
  store i32 %t18, ptr %v63, align 4
  %t19 = call i32 @"??$read@$1?k@?A0x74C3D617@@3HB@@YAHXZ"()
  %t20 = icmp eq i32 %t19, 7
  br i1 %t20, label %L7, label %L8
L7:
  %t21 = call i32 @"??$number@$06@@YAHXZ"()
  %t22 = icmp eq i32 %t21, 7
  br label %L8
L8:
  %t23 = phi i1 [ false, %L6 ], [ %t22, %L7 ]
  br i1 %t23, label %L9, label %L10
L9:
  %t24 = call i32 @"??$number@$07@@YAHXZ"()
  %t25 = icmp eq i32 %t24, 8
  br label %L10
L10:
  %t26 = phi i1 [ false, %L8 ], [ %t25, %L9 ]
  br i1 %t26, label %L11, label %L12
L11:
  %t27 = call i32 @"??$typed@J$06@@YAHXZ"()
  %t28 = icmp eq i32 %t27, 7
  br label %L12
L12:
  %t29 = phi i1 [ false, %L10 ], [ %t28, %L11 ]
  br i1 %t29, label %L13, label %L14
L13:
  %t30 = call i32 @"??$any_value@$MH06@@YAHXZ"()
  %t31 = icmp eq i32 %t30, 7
  br label %L14
L14:
  %t32 = phi i1 [ false, %L12 ], [ %t31, %L13 ]
  %t33 = load i32, ptr %v63, align 4
  %t34 = zext i1 %t32 to i32
  %t35 = add nsw i32 %t33, %t34
  store i32 %t35, ptr %v63, align 4
  store i32 5, ptr @"?counter@@3HA", align 4
  %t36 = call i32 @"??$read@$1?local@?1??run@@YAHXZ@4HB@@YAHXZ"()
  %t37 = icmp eq i32 %t36, 9
  br i1 %t37, label %L15, label %L16
L15:
  %t38 = call i32 @"??$any@$1?counter@@3HA@@YAHXZ"()
  %t39 = icmp eq i32 %t38, 5
  br label %L16
L16:
  %t40 = phi i1 [ false, %L14 ], [ %t39, %L15 ]
  br i1 %t40, label %L17, label %L18
L17:
  %t41 = call i32 @"??$any@$1?k@?A0x74C3D617@@3HB@@YAHXZ"()
  %t42 = icmp eq i32 %t41, 7
  br label %L18
L18:
  %t43 = phi i1 [ false, %L16 ], [ %t42, %L17 ]
  %t44 = load i32, ptr %v63, align 4
  %t45 = zext i1 %t43 to i32
  %t46 = add nsw i32 %t44, %t45
  store i32 %t46, ptr %v63, align 4
  %t47 = call double @"??$real@$1?d@Q@@2NB@@YANXZ"()
  %t48 = fcmp oeq double %t47, 0x4004000000000000
  %t49 = load i32, ptr %v63, align 4
  %t50 = zext i1 %t48 to i32
  %t51 = add nsw i32 %t49, %t50
  store i32 %t51, ptr %v63, align 4
  %t52 = call ptr @"?address@?$ByDefault@$1?k@?A0x74C3D617@@3HB@@QEAAPEBHXZ"(ptr %m3)
  %t53 = icmp eq ptr %t52, @"?k@@3HB"
  br i1 %t53, label %L19, label %L20
L19:
  %t54 = call ptr @"??$by_default@$1?m@?A0x74C3D617@@3HB@@YAPEBHXZ"()
  %t55 = icmp eq ptr %t54, @"?m@@3HB"
  br label %L20
L20:
  %t56 = phi i1 [ false, %L18 ], [ %t55, %L19 ]
  br i1 %t56, label %L21, label %L22
L21:
  %t57 = call i32 @"??$fits@$0?0@@YAHJ@Z"(i32 0)
  %t58 = icmp eq i32 %t57, 2
  br label %L22
L22:
  %t59 = phi i1 [ false, %L20 ], [ %t58, %L21 ]
  %t60 = load i32, ptr %v63, align 4
  %t61 = zext i1 %t59 to i32
  %t62 = add nsw i32 %t60, %t61
  store i32 %t62, ptr %v63, align 4
  %t63 = load i32, ptr %v63, align 4
  ret i32 %t63
}

define internal ptr @"?address@?$T@$1?k@?A0x74C3D617@@3HB@@QEAAPEBHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?k@@3HB"
}

define internal ptr @"?address@?$T@$1?m@?A0x74C3D617@@3HB@@QEAAPEBHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?m@@3HB"
}

define internal i32 @"?value@?$T@$1?k@?A0x74C3D617@@3HB@@QEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 7
}

define internal i32 @"??$read@$1?k@?A0x74C3D617@@3HB@@YAHXZ"() {
L0:
  ret i32 7
}

define linkonce_odr dso_local i32 @"??$number@$06@@YAHXZ"() comdat {
L0:
  ret i32 7
}

$"??$number@$06@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$number@$07@@YAHXZ"() comdat {
L0:
  ret i32 8
}

$"??$number@$07@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$typed@J$06@@YAHXZ"() comdat {
L0:
  ret i32 7
}

$"??$typed@J$06@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$any_value@$MH06@@YAHXZ"() comdat {
L0:
  ret i32 7
}

$"??$any_value@$MH06@@YAHXZ" = comdat any

define internal i32 @"??$read@$1?local@?1??run@@YAHXZ@4HB@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"static.64.1", align 4
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$any@$1?counter@@3HA@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?counter@@3HA", align 4
  ret i32 %t0
}

$"??$any@$1?counter@@3HA@@YAHXZ" = comdat any

define internal i32 @"??$any@$1?k@?A0x74C3D617@@3HB@@YAHXZ"() {
L0:
  ret i32 7
}

define linkonce_odr dso_local double @"??$real@$1?d@Q@@2NB@@YANXZ"() comdat {
L0:
  ret double 0x4004000000000000
}

$"??$real@$1?d@Q@@2NB@@YANXZ" = comdat any

define internal ptr @"?address@?$ByDefault@$1?k@?A0x74C3D617@@3HB@@QEAAPEBHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?k@@3HB"
}

define internal ptr @"??$by_default@$1?m@?A0x74C3D617@@3HB@@YAPEBHXZ"() {
L0:
  ret ptr @"?m@@3HB"
}

define linkonce_odr dso_local i32 @"??$fits@$0?0@@YAHJ@Z"(i32 %a0) comdat {
L0:
  %v59 = alloca i32, align 4
  store i32 %a0, ptr %v59, align 4
  ret i32 2
}

$"??$fits@$0?0@@YAHJ@Z" = comdat any

$"?count@?$T@$1?k@?A0x74C3D617@@3HB@@2HA" = comdat any

@"?count@?$T@$1?k@?A0x74C3D617@@3HB@@2HA" = linkonce_odr dso_local global [4 x i8] c"\00\00\00\00", comdat, align 4

$"?count@?$T@$1?m@?A0x74C3D617@@3HB@@2HA" = comdat any

@"?count@?$T@$1?m@?A0x74C3D617@@3HB@@2HA" = linkonce_odr dso_local global [4 x i8] c"\00\00\00\00", comdat, align 4

@"?k@@3HB" = internal constant [4 x i8] c"\07\00\00\00", align 4

@"?m@@3HB" = internal constant [4 x i8] c"\07\00\00\00", align 4

@"static.64.0" = internal global i32 9, align 4

@"static.64.1" = internal global i32 9, align 4

