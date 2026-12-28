target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v71 = alloca i32, align 4
  store i32 0, ptr %v71, align 4
  %t0 = load float, ptr @"?v@?$S@$ADPMAAAAA@@@2MB", align 4
  %t1 = fcmp oeq float %t0, 0x3FF8000000000000
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = call float @"?twice@?$S@$AMACAAAAA@@@QEAAMXZ"(ptr %m0)
  %t3 = sub nsw i32 0, 5
  %t4 = sitofp i32 %t3 to float
  %t5 = fcmp oeq float %t2, %t4
  br label %L2
L2:
  %t6 = phi i1 [ false, %L0 ], [ %t5, %L1 ]
  br i1 %t6, label %L3, label %L4
L3:
  %t7 = call double @"??$twice@$BEAAEAAAAAAAAAAAA@@@YANXZ"()
  %t8 = sitofp i32 5 to double
  %t9 = fcmp oeq double %t7, %t8
  br label %L4
L4:
  %t10 = phi i1 [ false, %L2 ], [ %t9, %L3 ]
  %t11 = load i32, ptr %v71, align 4
  %t12 = zext i1 %t10 to i32
  %t13 = add nsw i32 %t11, %t12
  store i32 %t13, ptr %v71, align 4
  store i32 1, ptr @"?count@?$Zero@$BA@@@2HA", align 4
  store i32 2, ptr @"?count@?$Zero@$BIAAAAAAAAAAAAAAA@@@2HA", align 4
  %t14 = load i32, ptr @"?count@?$Zero@$BA@@@2HA", align 4
  %t15 = add nsw i32 %t14, 5
  store i32 %t15, ptr @"?count@?$Zero@$BA@@@2HA", align 4
  %t16 = load i32, ptr @"?count@?$Zero@$BA@@@2HA", align 4
  %t17 = icmp eq i32 %t16, 6
  br i1 %t17, label %L5, label %L6
L5:
  %t18 = load i32, ptr @"?count@?$Zero@$BIAAAAAAAAAAAAAAA@@@2HA", align 4
  %t19 = icmp eq i32 %t18, 2
  br label %L6
L6:
  %t20 = phi i1 [ false, %L4 ], [ %t19, %L5 ]
  %t21 = load i32, ptr %v71, align 4
  %t22 = zext i1 %t20 to i32
  %t23 = add nsw i32 %t21, %t22
  store i32 %t23, ptr %v71, align 4
  store i32 1, ptr @"?count@?$Any@$MNBDPPAAAAAAAAAAAAA@@@2HA", align 4
  store i32 2, ptr @"?count@?$Any@$MMADPIAAAAA@@@2HA", align 4
  store i32 3, ptr @"?count@?$Any@$MH00@@2HA", align 4
  store i32 4, ptr @"?count@?$Any@$MH0A@@@2HA", align 4
  store i32 5, ptr @"?count@?$Any@$MNBA@@@2HA", align 4
  %t24 = load i32, ptr @"?count@?$Any@$MNBDPPAAAAAAAAAAAAA@@@2HA", align 4
  %t25 = icmp eq i32 %t24, 1
  br i1 %t25, label %L7, label %L8
L7:
  %t26 = load i32, ptr @"?count@?$Any@$MMADPIAAAAA@@@2HA", align 4
  %t27 = icmp eq i32 %t26, 2
  br label %L8
L8:
  %t28 = phi i1 [ false, %L6 ], [ %t27, %L7 ]
  br i1 %t28, label %L9, label %L10
L9:
  %t29 = load i32, ptr @"?count@?$Any@$MH00@@2HA", align 4
  %t30 = icmp eq i32 %t29, 3
  br label %L10
L10:
  %t31 = phi i1 [ false, %L8 ], [ %t30, %L9 ]
  br i1 %t31, label %L11, label %L12
L11:
  %t32 = load i32, ptr @"?count@?$Any@$MH0A@@@2HA", align 4
  %t33 = icmp eq i32 %t32, 4
  br label %L12
L12:
  %t34 = phi i1 [ false, %L10 ], [ %t33, %L11 ]
  br i1 %t34, label %L13, label %L14
L13:
  %t35 = sext i32 4 to i64
  %t36 = icmp eq i64 4, %t35
  br label %L14
L14:
  %t37 = phi i1 [ false, %L12 ], [ %t36, %L13 ]
  %t38 = load i32, ptr %v71, align 4
  %t39 = zext i1 %t37 to i32
  %t40 = add nsw i32 %t38, %t39
  store i32 %t40, ptr %v71, align 4
  %t41 = load float, ptr @"?v@?$S@$AEBAAAAAA@@@2MB", align 4
  %t42 = sitofp i32 1 to float
  %t43 = fcmp oeq float %t41, %t42
  br i1 %t43, label %L15, label %L16
L15:
  %t44 = icmp eq i32 7, 7
  br label %L16
L16:
  %t45 = phi i1 [ false, %L14 ], [ %t44, %L15 ]
  br i1 %t45, label %L17, label %L18
L17:
  %t46 = load i8, ptr %m1, align 1
  %t47 = call float @"??$given@$AEAGAAAAA@@@YAMU?$S@$AEAGAAAAA@@@@Z"(i8 %t46)
  %t48 = fcmp oeq float %t47, 0x400C000000000000
  br label %L18
L18:
  %t49 = phi i1 [ false, %L16 ], [ %t48, %L17 ]
  br i1 %t49, label %L19, label %L20
L19:
  %t50 = call double @"??$value@N$BEAAIAAAAAAAAAAAA@@@YANXZ"()
  %t51 = sitofp i32 3 to double
  %t52 = fcmp oeq double %t50, %t51
  br label %L20
L20:
  %t53 = phi i1 [ false, %L18 ], [ %t52, %L19 ]
  br i1 %t53, label %L21, label %L22
L21:
  %t54 = call float @"??$value@M$ADOIAAAAA@@@YAMXZ"()
  %t55 = fcmp oeq float %t54, 0x3FD0000000000000
  br label %L22
L22:
  %t56 = phi i1 [ false, %L20 ], [ %t55, %L21 ]
  %t57 = load i32, ptr %v71, align 4
  %t58 = zext i1 %t56 to i32
  %t59 = add nsw i32 %t57, %t58
  store i32 %t59, ptr %v71, align 4
  %t60 = call double @"??$sum@$BDPPIAAAAAAAAAAAA@$BEAAEAAAAAAAAAAAA@$BEAAIAAAAAAAAAAAA@@@YANXZ"()
  %t61 = sitofp i32 7 to double
  %t62 = fcmp oeq double %t60, %t61
  br i1 %t62, label %L23, label %L24
L23:
  %t63 = call double @"??$metres@$2UMetres@@NBEAAEAAAAAAAAAAAA@@@@YANXZ"()
  %t64 = fcmp oeq double %t63, 0x4004000000000000
  br label %L24
L24:
  %t65 = phi i1 [ false, %L22 ], [ %t64, %L23 ]
  %t66 = load i32, ptr %v71, align 4
  %t67 = zext i1 %t65 to i32
  %t68 = add nsw i32 %t66, %t67
  store i32 %t68, ptr %v71, align 4
  %t69 = call i32 @"??$above_one@$ADPMAAAAA@@@YAHXZ"()
  %t70 = icmp eq i32 %t69, 1
  br i1 %t70, label %L25, label %L26
L25:
  %t71 = call i32 @"??$above_one@$ADPAAAAAA@@@YAHXZ"()
  %t72 = icmp eq i32 %t71, 2
  br label %L26
L26:
  %t73 = phi i1 [ false, %L24 ], [ %t72, %L25 ]
  %t74 = load i32, ptr %v71, align 4
  %t75 = zext i1 %t73 to i32
  %t76 = add nsw i32 %t74, %t75
  store i32 %t76, ptr %v71, align 4
  %t77 = load i32, ptr %v71, align 4
  ret i32 %t77
}

define linkonce_odr dso_local float @"?twice@?$S@$AMACAAAAA@@@QEAAMXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sitofp i32 2 to float
  %t1 = fmul float 0xC004000000000000, %t0
  ret float %t1
}

$"?twice@?$S@$AMACAAAAA@@@QEAAMXZ" = comdat any

define linkonce_odr dso_local double @"??$twice@$BEAAEAAAAAAAAAAAA@@@YANXZ"() comdat {
L0:
  %t0 = sitofp i32 2 to double
  %t1 = fmul double 0x4004000000000000, %t0
  ret double %t1
}

$"??$twice@$BEAAEAAAAAAAAAAAA@@@YANXZ" = comdat any

define linkonce_odr dso_local float @"??$given@$AEAGAAAAA@@@YAMU?$S@$AEAGAAAAA@@@@Z"(i8 %a0) comdat {
L0:
  %v48 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v48, align 1
  ret float 0x400C000000000000
}

$"??$given@$AEAGAAAAA@@@YAMU?$S@$AEAGAAAAA@@@@Z" = comdat any

define linkonce_odr dso_local double @"??$value@N$BEAAIAAAAAAAAAAAA@@@YANXZ"() comdat {
L0:
  ret double 0x4008000000000000
}

$"??$value@N$BEAAIAAAAAAAAAAAA@@@YANXZ" = comdat any

define linkonce_odr dso_local float @"??$value@M$ADOIAAAAA@@@YAMXZ"() comdat {
L0:
  ret float 0x3FD0000000000000
}

$"??$value@M$ADOIAAAAA@@@YAMXZ" = comdat any

define linkonce_odr dso_local double @"??$sum@$BDPPIAAAAAAAAAAAA@$BEAAEAAAAAAAAAAAA@$BEAAIAAAAAAAAAAAA@@@YANXZ"() comdat {
L0:
  %t0 = fadd double 0x4008000000000000, 0x0000000000000000
  %t1 = fadd double 0x4004000000000000, %t0
  %t2 = fadd double 0x3FF8000000000000, %t1
  ret double %t2
}

$"??$sum@$BDPPIAAAAAAAAAAAA@$BEAAEAAAAAAAAAAAA@$BEAAIAAAAAAAAAAAA@@@YANXZ" = comdat any

define linkonce_odr dso_local double @"??$metres@$2UMetres@@NBEAAEAAAAAAAAAAAA@@@@YANXZ"() comdat {
L0:
  %t0 = load double, ptr @"??__N2UMetres@@NBEAAEAAAAAAAAAAAA@@@", align 8
  ret double %t0
}

$"??$metres@$2UMetres@@NBEAAEAAAAAAAAAAAA@@@@YANXZ" = comdat any

define linkonce_odr dso_local i32 @"??$above_one@$ADPMAAAAA@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$above_one@$ADPMAAAAA@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$above_one@$ADPAAAAAA@@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$above_one@$ADPAAAAAA@@@YAHXZ" = comdat any

$"?v@?$S@$ADPMAAAAA@@@2MB" = comdat any

@"?v@?$S@$ADPMAAAAA@@@2MB" = linkonce_odr dso_local constant [4 x i8] c"\00\00\C0?", comdat, align 4

$"?count@?$Zero@$BA@@@2HA" = comdat any

@"?count@?$Zero@$BA@@@2HA" = linkonce_odr dso_local global [4 x i8] c"\00\00\00\00", comdat, align 4

$"?count@?$Zero@$BIAAAAAAAAAAAAAAA@@@2HA" = comdat any

@"?count@?$Zero@$BIAAAAAAAAAAAAAAA@@@2HA" = linkonce_odr dso_local global [4 x i8] c"\00\00\00\00", comdat, align 4

$"?count@?$Any@$MNBDPPAAAAAAAAAAAAA@@@2HA" = comdat any

@"?count@?$Any@$MNBDPPAAAAAAAAAAAAA@@@2HA" = linkonce_odr dso_local global [4 x i8] c"\00\00\00\00", comdat, align 4

$"?count@?$Any@$MMADPIAAAAA@@@2HA" = comdat any

@"?count@?$Any@$MMADPIAAAAA@@@2HA" = linkonce_odr dso_local global [4 x i8] c"\00\00\00\00", comdat, align 4

$"?count@?$Any@$MH00@@2HA" = comdat any

@"?count@?$Any@$MH00@@2HA" = linkonce_odr dso_local global [4 x i8] c"\00\00\00\00", comdat, align 4

$"?count@?$Any@$MH0A@@@2HA" = comdat any

@"?count@?$Any@$MH0A@@@2HA" = linkonce_odr dso_local global [4 x i8] c"\00\00\00\00", comdat, align 4

$"?count@?$Any@$MNBA@@@2HA" = comdat any

@"?count@?$Any@$MNBA@@@2HA" = linkonce_odr dso_local global [4 x i8] c"\00\00\00\00", comdat, align 4

$"??__N2UMetres@@NBEAAEAAAAAAAAAAAA@@@" = comdat any

@"??__N2UMetres@@NBEAAEAAAAAAAAAAAA@@@" = linkonce_odr dso_local constant [8 x i8] c"\00\00\00\00\00\00\04@", comdat, align 8

$"?v@?$S@$AEBAAAAAA@@@2MB" = comdat any

@"?v@?$S@$AEBAAAAAA@@@2MB" = linkonce_odr dso_local constant float 0x3FF0000000000000, comdat, align 4

