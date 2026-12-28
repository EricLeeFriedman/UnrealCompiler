target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?answers@@3IA" = internal global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"?part0@@YAXXZ"()
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  ret i32 %t0
}

define internal void @"?part0@@YAXXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$a1@_N@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t0)
  %t1 = call i32 @"??$a1@H@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t1)
  %t2 = call i32 @"??$a1@U?$W@H@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t2)
  %t3 = call i32 @"??$a1@U?$W@H@@@@YAHH@Z"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t3)
  %t4 = call i32 @"??$a2@D@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t4)
  %t5 = call i32 @"??$a2@N@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t5)
  %t6 = call i32 @"??$a3@_N@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t6)
  %t7 = call i32 @"??$a3@H@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t7)
  %t8 = call i32 @"??$a3@N@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t8)
  %t9 = call i32 @"??$a4@HH@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t9)
  %t10 = call i32 @"??$a4@HD@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t10)
  %t11 = call i32 @"??$a4@_N_N@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t11)
  %t12 = call i32 @"??$a5@H@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t12)
  %t13 = call i32 @"??$a5@NN@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t13)
  %t14 = call i32 @"??$a5@_N_N@@YAHH@Z"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t14)
  %t15 = call i32 @"??$a5@_NH@@YAHH@Z"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t15)
  %t16 = call i32 @"??$a5@$$V@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t16)
  %t17 = call i32 @"??$b1@_N@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t17)
  %t18 = call i32 @"??$b1@H@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t18)
  %t19 = call i32 @"??$b2@_N@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t19)
  %t20 = call i32 @"??$b3@N@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t20)
  %t21 = call i32 @"??$b3@D@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t21)
  %t22 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t22)
  %t23 = zext i1 true to i32
  call void @"?told@@YAXH@Z"(i32 %t23)
  %t24 = call i32 @"??$f@H@?$M@H@@QEAAHXZ"(ptr %m0)
  call void @"?told@@YAXH@Z"(i32 %t24)
  %t25 = call i32 @"??$f@_N@?$M@H@@QEAAHXZ"(ptr %m1)
  call void @"?told@@YAXH@Z"(i32 %t25)
  call void @"?told@@YAXH@Z"(i32 1)
  call void @"?told@@YAXH@Z"(i32 0)
  %t26 = zext i1 true to i32
  call void @"?told@@YAXH@Z"(i32 %t26)
  %t27 = zext i1 true to i32
  call void @"?told@@YAXH@Z"(i32 %t27)
  %t28 = zext i1 true to i32
  call void @"?told@@YAXH@Z"(i32 %t28)
  %t29 = zext i1 true to i32
  call void @"?told@@YAXH@Z"(i32 %t29)
  %t30 = zext i1 true to i32
  call void @"?told@@YAXH@Z"(i32 %t30)
  %t31 = zext i1 true to i32
  call void @"?told@@YAXH@Z"(i32 %t31)
  %t32 = zext i1 true to i32
  call void @"?told@@YAXH@Z"(i32 %t32)
  %t33 = zext i1 true to i32
  call void @"?told@@YAXH@Z"(i32 %t33)
  ret void
}

define linkonce_odr dso_local i32 @"??$a1@_N@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$a1@_N@@YAHXZ" = comdat any

define internal void @"?told@@YAXH@Z"(i32 %a0) {
L0:
  %v132 = alloca i32, align 4
  store i32 %a0, ptr %v132, align 4
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v132, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?answers@@3IA", align 4
  ret void
}

define linkonce_odr dso_local i32 @"??$a1@H@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$a1@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$a1@U?$W@H@@@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$a1@U?$W@H@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$a1@U?$W@H@@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v41 = alloca i32, align 4
  store i32 %a0, ptr %v41, align 4
  ret i32 3
}

$"??$a1@U?$W@H@@@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$a2@D@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$a2@D@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$a2@N@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$a2@N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$a3@_N@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$a3@_N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$a3@H@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$a3@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$a3@N@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$a3@N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$a4@HH@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$a4@HH@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$a4@HD@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$a4@HD@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$a4@_N_N@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$a4@_N_N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$a5@H@@YAHXZ"() comdat {
L0:
  ret i32 0
}

$"??$a5@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$a5@NN@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$a5@NN@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$a5@_N_N@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v81 = alloca i32, align 4
  store i32 %a0, ptr %v81, align 4
  ret i32 2
}

$"??$a5@_N_N@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$a5@_NH@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v85 = alloca i32, align 4
  store i32 %a0, ptr %v85, align 4
  ret i32 3
}

$"??$a5@_NH@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$a5@$$V@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$a5@$$V@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$b1@_N@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$b1@_N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$b1@H@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$b1@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$b2@_N@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$b2@_N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$b3@N@@YAHXZ"() comdat {
L0:
  ret i32 3
}

$"??$b3@N@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$b3@D@@YAHXZ"() comdat {
L0:
  ret i32 4
}

$"??$b3@D@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@H@?$M@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"??$f@H@?$M@H@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@_N@?$M@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 0
}

$"??$f@_N@?$M@H@@QEAAHXZ" = comdat any

