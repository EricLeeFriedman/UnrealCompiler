target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?answers@@3IA" = internal global i32 0, align 4

define dso_local i32 @"?fr@@YAHXZ"() {
L0:
  ret i32 6
}

define dso_local i32 @"?fn@@YAHXZ"() {
L0:
  ret i32 7
}

define dso_local i32 @"?fi@@YAHH@Z"(i32 %a0) {
L0:
  %v80 = alloca i32, align 4
  store i32 %a0, ptr %v80, align 4
  ret i32 1
}

define dso_local i32 @"?fl@@YAJXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?fv@@YAHZZ"(...) {
L0:
  ret i32 1
}

define dso_local i8 @"?fa@@YA?AUA@@U1@@Z"(i8 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v84 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v84, align 1
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

define dso_local void @"?vf@@YAXXZ"() {
L0:
  ret void
}

define dso_local i32 @"?ov@@YAHXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?ov@@YAHH@Z"(i32 %a0) {
L0:
  %v95 = alloca i32, align 4
  store i32 %a0, ptr %v95, align 4
  ret i32 1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"?part0@@YAXXZ"()
  call void @"?part1@@YAXXZ"()
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  ret i32 %t0
}

define internal void @"?part0@@YAXXZ"() {
L0:
  call void @"?told@@YAXH@Z"(i32 4)
  call void @"?told@@YAXH@Z"(i32 4)
  call void @"?told@@YAXH@Z"(i32 8)
  call void @"?told@@YAXH@Z"(i32 3)
  call void @"?told@@YAXH@Z"(i32 1)
  call void @"?told@@YAXH@Z"(i32 4)
  call void @"?told@@YAXH@Z"(i32 1)
  call void @"?told@@YAXH@Z"(i32 3)
  call void @"?told@@YAXH@Z"(i32 16)
  call void @"?told@@YAXH@Z"(i32 48)
  call void @"?told@@YAXH@Z"(i32 16)
  call void @"?told@@YAXH@Z"(i32 48)
  call void @"?told@@YAXH@Z"(i32 64)
  call void @"?told@@YAXH@Z"(i32 0)
  call void @"?told@@YAXH@Z"(i32 0)
  call void @"?told@@YAXH@Z"(i32 128)
  call void @"?told@@YAXH@Z"(i32 0)
  call void @"?told@@YAXH@Z"(i32 528)
  call void @"?told@@YAXH@Z"(i32 64)
  call void @"?told@@YAXH@Z"(i32 528)
  call void @"?told@@YAXH@Z"(i32 64)
  call void @"?told@@YAXH@Z"(i32 0)
  call void @"?told@@YAXH@Z"(i32 128)
  call void @"?told@@YAXH@Z"(i32 528)
  %t0 = call i32 @"??$c1@$1?fr@@YAHXZ@@YAHH@Z"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t0)
  %t1 = call i32 @"??$c1@$1?fn@@YAHXZ@@YAHH@Z"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t1)
  %t2 = call i32 (...) @"??$c1@$MP6AHH@Z1?fi@@YAHH@Z@@YAHZZ"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t2)
  %t3 = call i32 (...) @"??$c1@$MP6AJXZ1?fl@@YAJXZ@@YAHZZ"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t3)
  %t4 = call i32 @"??$c1@$1??$ft@H@@YAHXZ@@YAHH@Z"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t4)
  %t5 = call i32 (...) @"??$c1@$MP6AHH@Z1??$fu@H@@YAHH@Z@@YAHZZ"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t5)
  %t6 = call i32 @"??$c1@$1?s@S@@SAHXZ@@YAHH@Z"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t6)
  %t7 = call i32 (...) @"??$c1@$MP6AHH@_E1?t@S@@SAHH@Z@@YAHZZ"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t7)
  %t8 = call i32 (...) @"??$c1@$MP8A@@EAAHXZ1?f@1@QEAAHXZ@@YAHZZ"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t8)
  %t9 = call i32 (...) @"??$c1@$MP8A@@EAAHX_E1?g@1@QEAAHXZ@@YAHZZ"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t9)
  %t10 = call i32 @"??$c1@$0A@@@YAHH@Z"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t10)
  %t11 = call i32 (...) @"??$c1@$MP8S@@EAAHH@Z1?m@1@QEAAHH@Z@@YAHZZ"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t11)
  %t12 = call i32 (...) @"??$c2@$MP6AHXZ1?fr@@YAHXZ@@YAHZZ"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t12)
  %t13 = call i32 @"??$c2@$1?fn@@YAHXZ@@YAHH@Z"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t13)
  %t14 = call i32 (...) @"??$c2@$MP6AHH@Z1?fi@@YAHH@Z@@YAHZZ"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t14)
  %t15 = call i32 (...) @"??$c2@$MP6AJXZ1?fl@@YAJXZ@@YAHZZ"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t15)
  ret void
}

define internal void @"?part1@@YAXXZ"() {
L0:
  %t0 = call i32 (...) @"??$c2@$MP6AHXZ1??$ft@H@@YAHXZ@@YAHZZ"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t0)
  %t1 = call i32 (...) @"??$c2@$MP6AHH@Z1??$fu@H@@YAHH@Z@@YAHZZ"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t1)
  %t2 = call i32 (...) @"??$c2@$MP6AHXZ1?s@S@@SAHXZ@@YAHZZ"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t2)
  %t3 = call i32 (...) @"??$c2@$MP6AHH@_E1?t@S@@SAHH@Z@@YAHZZ"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t3)
  %t4 = call i32 (...) @"??$c2@$MP8A@@EAAHXZ1?f@1@QEAAHXZ@@YAHZZ"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t4)
  %t5 = call i32 (...) @"??$c2@$MP8A@@EAAHX_E1?g@1@QEAAHXZ@@YAHZZ"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t5)
  %t6 = call i32 @"??$c2@$0A@@@YAHH@Z"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t6)
  %t7 = call i32 (...) @"??$c2@$MP8S@@EAAHH@Z1?m@1@QEAAHH@Z@@YAHZZ"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t7)
  %t8 = call i32 (...) @"??$c3@$MP6AHXZ1?fr@@YAHXZ@@YAHZZ"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t8)
  %t9 = call i32 (...) @"??$c3@$MP6AHX_E1?fn@@YAHXZ@@YAHZZ"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t9)
  %t10 = call i32 (...) @"??$c3@$MP6AHH@Z1?fi@@YAHH@Z@@YAHZZ"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t10)
  %t11 = call i32 (...) @"??$c3@$MP6AJXZ1?fl@@YAJXZ@@YAHZZ"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t11)
  %t12 = call i32 (...) @"??$c3@$MP6AHXZ1??$ft@H@@YAHXZ@@YAHZZ"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t12)
  %t13 = call i32 (...) @"??$c3@$MP6AHH@Z1??$fu@H@@YAHH@Z@@YAHZZ"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t13)
  %t14 = call i32 (...) @"??$c3@$MP6AHXZ1?s@S@@SAHXZ@@YAHZZ"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t14)
  %t15 = call i32 (...) @"??$c3@$MP6AHH@_E1?t@S@@SAHH@Z@@YAHZZ"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t15)
  %t16 = call i32 @"??$c3@$1?f@A@@QEAAHXZ@@YAHH@Z"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t16)
  %t17 = call i32 @"??$c3@$1?g@A@@QEAAHXZ@@YAHH@Z"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t17)
  %t18 = call i32 @"??$c3@$0A@@@YAHH@Z"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t18)
  %t19 = call i32 (...) @"??$c3@$MP8S@@EAAHH@Z1?m@1@QEAAHH@Z@@YAHZZ"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t19)
  %t20 = call i32 (...) @"??$c4@$MP6AHXZ1?fr@@YAHXZ@@YAHZZ"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t20)
  %t21 = call i32 (...) @"??$c4@$MP6AHX_E1?fn@@YAHXZ@@YAHZZ"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t21)
  %t22 = call i32 @"??$c4@$1?fi@@YAHH@Z@@YAHH@Z"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t22)
  %t23 = call i32 (...) @"??$c4@$MP6AJXZ1?fl@@YAJXZ@@YAHZZ"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t23)
  %t24 = call i32 (...) @"??$c4@$MP6AHXZ1??$ft@H@@YAHXZ@@YAHZZ"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t24)
  %t25 = call i32 @"??$c4@$1??$fu@H@@YAHH@Z@@YAHH@Z"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t25)
  %t26 = call i32 (...) @"??$c4@$MP6AHXZ1?s@S@@SAHXZ@@YAHZZ"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t26)
  %t27 = call i32 @"??$c4@$1?t@S@@SAHH@Z@@YAHH@Z"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t27)
  %t28 = call i32 (...) @"??$c4@$MP8A@@EAAHXZ1?f@1@QEAAHXZ@@YAHZZ"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t28)
  %t29 = call i32 (...) @"??$c4@$MP8A@@EAAHX_E1?g@1@QEAAHXZ@@YAHZZ"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t29)
  %t30 = call i32 @"??$c4@$0A@@@YAHH@Z"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t30)
  %t31 = call i32 (...) @"??$c4@$MP8S@@EAAHH@Z1?m@1@QEAAHH@Z@@YAHZZ"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t31)
  %t32 = call i32 @"??$c5@$1?fr@@YAHXZ@@YAHH@Z"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t32)
  %t33 = call i32 @"??$c5@$1?fi@@YAHH@Z@@YAHH@Z"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t33)
  %t34 = call i32 @"??$c5@$1?t@S@@SAHH@Z@@YAHH@Z"(i32 1)
  call void @"?told@@YAXH@Z"(i32 %t34)
  ret void
}

define internal void @"?told@@YAXH@Z"(i32 %a0) {
L0:
  %v172 = alloca i32, align 4
  store i32 %a0, ptr %v172, align 4
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v172, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?answers@@3IA", align 4
  ret void
}

define linkonce_odr dso_local i32 @"??$c1@$1?fr@@YAHXZ@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v134 = alloca i32, align 4
  store i32 %a0, ptr %v134, align 4
  ret i32 1
}

$"??$c1@$1?fr@@YAHXZ@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c1@$1?fn@@YAHXZ@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v134 = alloca i32, align 4
  store i32 %a0, ptr %v134, align 4
  ret i32 1
}

$"??$c1@$1?fn@@YAHXZ@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c1@$MP6AHH@Z1?fi@@YAHH@Z@@YAHZZ"(...) comdat {
L0:
  ret i32 2
}

$"??$c1@$MP6AHH@Z1?fi@@YAHH@Z@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$c1@$MP6AJXZ1?fl@@YAJXZ@@YAHZZ"(...) comdat {
L0:
  ret i32 2
}

$"??$c1@$MP6AJXZ1?fl@@YAJXZ@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$c1@$1??$ft@H@@YAHXZ@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v134 = alloca i32, align 4
  store i32 %a0, ptr %v134, align 4
  ret i32 1
}

$"??$c1@$1??$ft@H@@YAHXZ@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c1@$MP6AHH@Z1??$fu@H@@YAHH@Z@@YAHZZ"(...) comdat {
L0:
  ret i32 2
}

$"??$c1@$MP6AHH@Z1??$fu@H@@YAHH@Z@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$c1@$1?s@S@@SAHXZ@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v134 = alloca i32, align 4
  store i32 %a0, ptr %v134, align 4
  ret i32 1
}

$"??$c1@$1?s@S@@SAHXZ@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c1@$MP6AHH@_E1?t@S@@SAHH@Z@@YAHZZ"(...) comdat {
L0:
  ret i32 2
}

$"??$c1@$MP6AHH@_E1?t@S@@SAHH@Z@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$c1@$MP8A@@EAAHXZ1?f@1@QEAAHXZ@@YAHZZ"(...) comdat {
L0:
  ret i32 2
}

$"??$c1@$MP8A@@EAAHXZ1?f@1@QEAAHXZ@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$c1@$MP8A@@EAAHX_E1?g@1@QEAAHXZ@@YAHZZ"(...) comdat {
L0:
  ret i32 2
}

$"??$c1@$MP8A@@EAAHX_E1?g@1@QEAAHXZ@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$c1@$0A@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v134 = alloca i32, align 4
  store i32 %a0, ptr %v134, align 4
  ret i32 1
}

$"??$c1@$0A@@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c1@$MP8S@@EAAHH@Z1?m@1@QEAAHH@Z@@YAHZZ"(...) comdat {
L0:
  ret i32 2
}

$"??$c1@$MP8S@@EAAHH@Z1?m@1@QEAAHH@Z@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$c2@$MP6AHXZ1?fr@@YAHXZ@@YAHZZ"(...) comdat {
L0:
  ret i32 2
}

$"??$c2@$MP6AHXZ1?fr@@YAHXZ@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$c2@$1?fn@@YAHXZ@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v141 = alloca i32, align 4
  store i32 %a0, ptr %v141, align 4
  ret i32 1
}

$"??$c2@$1?fn@@YAHXZ@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c2@$MP6AHH@Z1?fi@@YAHH@Z@@YAHZZ"(...) comdat {
L0:
  ret i32 2
}

$"??$c2@$MP6AHH@Z1?fi@@YAHH@Z@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$c2@$MP6AJXZ1?fl@@YAJXZ@@YAHZZ"(...) comdat {
L0:
  ret i32 2
}

$"??$c2@$MP6AJXZ1?fl@@YAJXZ@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$c2@$MP6AHXZ1??$ft@H@@YAHXZ@@YAHZZ"(...) comdat {
L0:
  ret i32 2
}

$"??$c2@$MP6AHXZ1??$ft@H@@YAHXZ@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$c2@$MP6AHH@Z1??$fu@H@@YAHH@Z@@YAHZZ"(...) comdat {
L0:
  ret i32 2
}

$"??$c2@$MP6AHH@Z1??$fu@H@@YAHH@Z@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$c2@$MP6AHXZ1?s@S@@SAHXZ@@YAHZZ"(...) comdat {
L0:
  ret i32 2
}

$"??$c2@$MP6AHXZ1?s@S@@SAHXZ@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$c2@$MP6AHH@_E1?t@S@@SAHH@Z@@YAHZZ"(...) comdat {
L0:
  ret i32 2
}

$"??$c2@$MP6AHH@_E1?t@S@@SAHH@Z@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$c2@$MP8A@@EAAHXZ1?f@1@QEAAHXZ@@YAHZZ"(...) comdat {
L0:
  ret i32 2
}

$"??$c2@$MP8A@@EAAHXZ1?f@1@QEAAHXZ@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$c2@$MP8A@@EAAHX_E1?g@1@QEAAHXZ@@YAHZZ"(...) comdat {
L0:
  ret i32 2
}

$"??$c2@$MP8A@@EAAHX_E1?g@1@QEAAHXZ@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$c2@$0A@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v141 = alloca i32, align 4
  store i32 %a0, ptr %v141, align 4
  ret i32 1
}

$"??$c2@$0A@@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c2@$MP8S@@EAAHH@Z1?m@1@QEAAHH@Z@@YAHZZ"(...) comdat {
L0:
  ret i32 2
}

$"??$c2@$MP8S@@EAAHH@Z1?m@1@QEAAHH@Z@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$c3@$MP6AHXZ1?fr@@YAHXZ@@YAHZZ"(...) comdat {
L0:
  ret i32 2
}

$"??$c3@$MP6AHXZ1?fr@@YAHXZ@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$c3@$MP6AHX_E1?fn@@YAHXZ@@YAHZZ"(...) comdat {
L0:
  ret i32 2
}

$"??$c3@$MP6AHX_E1?fn@@YAHXZ@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$c3@$MP6AHH@Z1?fi@@YAHH@Z@@YAHZZ"(...) comdat {
L0:
  ret i32 2
}

$"??$c3@$MP6AHH@Z1?fi@@YAHH@Z@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$c3@$MP6AJXZ1?fl@@YAJXZ@@YAHZZ"(...) comdat {
L0:
  ret i32 2
}

$"??$c3@$MP6AJXZ1?fl@@YAJXZ@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$c3@$MP6AHXZ1??$ft@H@@YAHXZ@@YAHZZ"(...) comdat {
L0:
  ret i32 2
}

$"??$c3@$MP6AHXZ1??$ft@H@@YAHXZ@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$c3@$MP6AHH@Z1??$fu@H@@YAHH@Z@@YAHZZ"(...) comdat {
L0:
  ret i32 2
}

$"??$c3@$MP6AHH@Z1??$fu@H@@YAHH@Z@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$c3@$MP6AHXZ1?s@S@@SAHXZ@@YAHZZ"(...) comdat {
L0:
  ret i32 2
}

$"??$c3@$MP6AHXZ1?s@S@@SAHXZ@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$c3@$MP6AHH@_E1?t@S@@SAHH@Z@@YAHZZ"(...) comdat {
L0:
  ret i32 2
}

$"??$c3@$MP6AHH@_E1?t@S@@SAHH@Z@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$c3@$1?f@A@@QEAAHXZ@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v148 = alloca i32, align 4
  store i32 %a0, ptr %v148, align 4
  ret i32 1
}

$"??$c3@$1?f@A@@QEAAHXZ@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c3@$1?g@A@@QEAAHXZ@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v148 = alloca i32, align 4
  store i32 %a0, ptr %v148, align 4
  ret i32 1
}

$"??$c3@$1?g@A@@QEAAHXZ@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c3@$0A@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v148 = alloca i32, align 4
  store i32 %a0, ptr %v148, align 4
  ret i32 1
}

$"??$c3@$0A@@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c3@$MP8S@@EAAHH@Z1?m@1@QEAAHH@Z@@YAHZZ"(...) comdat {
L0:
  ret i32 2
}

$"??$c3@$MP8S@@EAAHH@Z1?m@1@QEAAHH@Z@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$c4@$MP6AHXZ1?fr@@YAHXZ@@YAHZZ"(...) comdat {
L0:
  ret i32 2
}

$"??$c4@$MP6AHXZ1?fr@@YAHXZ@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$c4@$MP6AHX_E1?fn@@YAHXZ@@YAHZZ"(...) comdat {
L0:
  ret i32 2
}

$"??$c4@$MP6AHX_E1?fn@@YAHXZ@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$c4@$1?fi@@YAHH@Z@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v156 = alloca i32, align 4
  store i32 %a0, ptr %v156, align 4
  ret i32 1
}

$"??$c4@$1?fi@@YAHH@Z@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c4@$MP6AJXZ1?fl@@YAJXZ@@YAHZZ"(...) comdat {
L0:
  ret i32 2
}

$"??$c4@$MP6AJXZ1?fl@@YAJXZ@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$c4@$MP6AHXZ1??$ft@H@@YAHXZ@@YAHZZ"(...) comdat {
L0:
  ret i32 2
}

$"??$c4@$MP6AHXZ1??$ft@H@@YAHXZ@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$c4@$1??$fu@H@@YAHH@Z@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v156 = alloca i32, align 4
  store i32 %a0, ptr %v156, align 4
  ret i32 1
}

$"??$c4@$1??$fu@H@@YAHH@Z@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c4@$MP6AHXZ1?s@S@@SAHXZ@@YAHZZ"(...) comdat {
L0:
  ret i32 2
}

$"??$c4@$MP6AHXZ1?s@S@@SAHXZ@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$c4@$1?t@S@@SAHH@Z@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v156 = alloca i32, align 4
  store i32 %a0, ptr %v156, align 4
  ret i32 1
}

$"??$c4@$1?t@S@@SAHH@Z@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c4@$MP8A@@EAAHXZ1?f@1@QEAAHXZ@@YAHZZ"(...) comdat {
L0:
  ret i32 2
}

$"??$c4@$MP8A@@EAAHXZ1?f@1@QEAAHXZ@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$c4@$MP8A@@EAAHX_E1?g@1@QEAAHXZ@@YAHZZ"(...) comdat {
L0:
  ret i32 2
}

$"??$c4@$MP8A@@EAAHX_E1?g@1@QEAAHXZ@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$c4@$0A@@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v156 = alloca i32, align 4
  store i32 %a0, ptr %v156, align 4
  ret i32 1
}

$"??$c4@$0A@@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c4@$MP8S@@EAAHH@Z1?m@1@QEAAHH@Z@@YAHZZ"(...) comdat {
L0:
  ret i32 2
}

$"??$c4@$MP8S@@EAAHH@Z1?m@1@QEAAHH@Z@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$c5@$1?fr@@YAHXZ@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v163 = alloca i32, align 4
  store i32 %a0, ptr %v163, align 4
  ret i32 1
}

$"??$c5@$1?fr@@YAHXZ@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c5@$1?fi@@YAHH@Z@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v168 = alloca i32, align 4
  store i32 %a0, ptr %v168, align 4
  ret i32 2
}

$"??$c5@$1?fi@@YAHH@Z@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c5@$1?t@S@@SAHH@Z@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v168 = alloca i32, align 4
  store i32 %a0, ptr %v168, align 4
  ret i32 2
}

$"??$c5@$1?t@S@@SAHH@Z@@YAHH@Z" = comdat any

