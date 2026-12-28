target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?answers@@3IA" = internal global i32 0, align 4

define dso_local i32 @"?siz@St@@SAHXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"?part0@@YAXXZ"()
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  ret i32 %t0
}

define internal void @"?part0@@YAXXZ"() {
L0:
  %m0 = alloca [20 x i8], align 4
  %m1 = alloca [20 x i8], align 4
  %t0 = call i32 (...) @"??$a1@UN1@@@@YAHZZ"(i32 0)
  call void @"?told@@YAXH@Z"(i32 %t0)
  %t1 = call i32 (...) @"??$a1@UD1@@@@YAHZZ"(i32 0)
  call void @"?told@@YAXH@Z"(i32 %t1)
  %t2 = call i32 @"??$a1@UMx@@H@@YAHH@Z"(i32 0)
  call void @"?told@@YAXH@Z"(i32 %t2)
  %t3 = call i32 (...) @"??$a1@UMy@@@@YAHZZ"(i32 0)
  call void @"?told@@YAXH@Z"(i32 %t3)
  %t4 = call i32 (...) @"??$a1@UF1@@@@YAHZZ"(i32 0)
  call void @"?told@@YAXH@Z"(i32 %t4)
  %t5 = call i32 (...) @"??$a1@UF2@@@@YAHZZ"(i32 0)
  call void @"?told@@YAXH@Z"(i32 %t5)
  %t6 = call i32 (...) @"??$a2@UN1@@@@YAHZZ"(i32 0)
  call void @"?told@@YAXH@Z"(i32 %t6)
  %t7 = call i32 (...) @"??$a2@UMx@@@@YAHZZ"(i32 0)
  call void @"?told@@YAXH@Z"(i32 %t7)
  %t8 = call i32 @"??$a2@UMy@@H@@YAHH@Z"(i32 0)
  call void @"?told@@YAXH@Z"(i32 %t8)
  %t9 = call i32 (...) @"??$a3@UN1@@@@YAHZZ"(i32 0)
  call void @"?told@@YAXH@Z"(i32 %t9)
  %t10 = call i32 (...) @"??$a3@UMx@@@@YAHZZ"(i32 0)
  call void @"?told@@YAXH@Z"(i32 %t10)
  %t11 = call i32 @"??$a3@UF1@@H@@YAHH@Z"(i32 0)
  call void @"?told@@YAXH@Z"(i32 %t11)
  %t12 = call i32 @"??$a3@UF2@@$$CBH@@YAHH@Z"(i32 0)
  call void @"?told@@YAXH@Z"(i32 %t12)
  %t13 = call i32 @"??$a4@UN1@@P81@EAAHXZ@@YAHH@Z"(i32 0)
  call void @"?told@@YAXH@Z"(i32 %t13)
  %t14 = call i32 (...) @"??$a4@UMx@@@@YAHZZ"(i32 0)
  call void @"?told@@YAXH@Z"(i32 %t14)
  %t15 = call i32 @"??$a4@UF1@@PEQ1@H@@YAHH@Z"(i32 0)
  call void @"?told@@YAXH@Z"(i32 %t15)
  %t16 = call i32 @"??$a5@UN1@@H@@YAHH@Z"(i32 0)
  call void @"?told@@YAXH@Z"(i32 %t16)
  %t17 = call i32 @"??$a5@UD1@@H@@YAHH@Z"(i32 0)
  call void @"?told@@YAXH@Z"(i32 %t17)
  %t18 = call i32 @"??$a5@UMy@@H@@YAHH@Z"(i32 0)
  call void @"?told@@YAXH@Z"(i32 %t18)
  %t19 = call i32 (...) @"??$a6@UN1@@@@YAHZZ"(i32 0)
  call void @"?told@@YAXH@Z"(i32 %t19)
  %t20 = call i32 @"??$a6@UMx@@@@YAHH@Z"(i32 0)
  call void @"?told@@YAXH@Z"(i32 %t20)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 20, i1 false)
  %t21 = call i32 @"?t3@N1@@QEAAHXZ"(ptr %m0)
  call void @"?told@@YAXH@Z"(i32 %t21)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 20, i1 false)
  %t22 = call i32 @"??$u5@UN1@@@D1@@QEAAHXZ"(ptr %m1)
  call void @"?told@@YAXH@Z"(i32 %t22)
  %t23 = call i32 (...) @"??$in@UN1@@@N1@@SAHZZ"(i32 0)
  call void @"?told@@YAXH@Z"(i32 %t23)
  %t24 = call i32 @"??$in@UMx@@H@N1@@SAHH@Z"(i32 0)
  call void @"?told@@YAXH@Z"(i32 %t24)
  %t25 = trunc i64 4 to i32
  call void @"?told@@YAXH@Z"(i32 %t25)
  %t26 = trunc i64 4 to i32
  call void @"?told@@YAXH@Z"(i32 %t26)
  %t27 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t27)
  %t28 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t28)
  %t29 = zext i1 true to i32
  call void @"?told@@YAXH@Z"(i32 %t29)
  %t30 = zext i1 true to i32
  call void @"?told@@YAXH@Z"(i32 %t30)
  %t31 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t31)
  %t32 = zext i1 true to i32
  call void @"?told@@YAXH@Z"(i32 %t32)
  %t33 = zext i1 true to i32
  call void @"?told@@YAXH@Z"(i32 %t33)
  %t34 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t34)
  %t35 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t35)
  %t36 = zext i1 true to i32
  call void @"?told@@YAXH@Z"(i32 %t36)
  ret void
}

define linkonce_odr dso_local i32 @"??$a1@UN1@@@@YAHZZ"(...) comdat {
L0:
  ret i32 0
}

$"??$a1@UN1@@@@YAHZZ" = comdat any

define internal void @"?told@@YAXH@Z"(i32 %a0) {
L0:
  %v145 = alloca i32, align 4
  store i32 %a0, ptr %v145, align 4
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v145, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?answers@@3IA", align 4
  ret void
}

define linkonce_odr dso_local i32 @"??$a1@UD1@@@@YAHZZ"(...) comdat {
L0:
  ret i32 0
}

$"??$a1@UD1@@@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$a1@UMx@@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v73 = alloca i32, align 4
  store i32 %a0, ptr %v73, align 4
  ret i32 1
}

$"??$a1@UMx@@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$a1@UMy@@@@YAHZZ"(...) comdat {
L0:
  ret i32 0
}

$"??$a1@UMy@@@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$a1@UF1@@@@YAHZZ"(...) comdat {
L0:
  ret i32 0
}

$"??$a1@UF1@@@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$a1@UF2@@@@YAHZZ"(...) comdat {
L0:
  ret i32 0
}

$"??$a1@UF2@@@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$a2@UN1@@@@YAHZZ"(...) comdat {
L0:
  ret i32 0
}

$"??$a2@UN1@@@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$a2@UMx@@@@YAHZZ"(...) comdat {
L0:
  ret i32 0
}

$"??$a2@UMx@@@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$a2@UMy@@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v81 = alloca i32, align 4
  store i32 %a0, ptr %v81, align 4
  ret i32 1
}

$"??$a2@UMy@@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$a3@UN1@@@@YAHZZ"(...) comdat {
L0:
  ret i32 0
}

$"??$a3@UN1@@@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$a3@UMx@@@@YAHZZ"(...) comdat {
L0:
  ret i32 0
}

$"??$a3@UMx@@@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$a3@UF1@@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v89 = alloca i32, align 4
  store i32 %a0, ptr %v89, align 4
  ret i32 1
}

$"??$a3@UF1@@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$a3@UF2@@$$CBH@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v89 = alloca i32, align 4
  store i32 %a0, ptr %v89, align 4
  ret i32 1
}

$"??$a3@UF2@@$$CBH@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$a4@UN1@@P81@EAAHXZ@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v97 = alloca i32, align 4
  store i32 %a0, ptr %v97, align 4
  ret i32 1
}

$"??$a4@UN1@@P81@EAAHXZ@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$a4@UMx@@@@YAHZZ"(...) comdat {
L0:
  ret i32 0
}

$"??$a4@UMx@@@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$a4@UF1@@PEQ1@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v97 = alloca i32, align 4
  store i32 %a0, ptr %v97, align 4
  ret i32 1
}

$"??$a4@UF1@@PEQ1@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$a5@UN1@@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v105 = alloca i32, align 4
  store i32 %a0, ptr %v105, align 4
  ret i32 1
}

$"??$a5@UN1@@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$a5@UD1@@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v105 = alloca i32, align 4
  store i32 %a0, ptr %v105, align 4
  ret i32 1
}

$"??$a5@UD1@@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$a5@UMy@@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v105 = alloca i32, align 4
  store i32 %a0, ptr %v105, align 4
  ret i32 1
}

$"??$a5@UMy@@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$a6@UN1@@@@YAHZZ"(...) comdat {
L0:
  ret i32 0
}

$"??$a6@UN1@@@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$a6@UMx@@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v112 = alloca i32, align 4
  store i32 %a0, ptr %v112, align 4
  ret i32 1
}

$"??$a6@UMx@@@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?t3@N1@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"?t3@N1@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$u5@UN1@@@D1@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??$u5@UN1@@@D1@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$in@UN1@@@N1@@SAHZZ"(...) comdat {
L0:
  ret i32 0
}

$"??$in@UN1@@@N1@@SAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$in@UMx@@H@N1@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v28 = alloca i32, align 4
  store i32 %a0, ptr %v28, align 4
  ret i32 1
}

$"??$in@UMx@@H@N1@@SAHH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

