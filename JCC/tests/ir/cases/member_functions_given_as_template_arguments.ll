target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?answers@@3IA" = internal global i32 0, align 4

define dso_local i32 @"?fr@@YAHXZ"() {
L0:
  ret i32 20
}

define dso_local i32 @"?frn@@YAHXZ"() {
L0:
  ret i32 21
}

define dso_local void @"?part0@@YAXXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v136 = alloca ptr, align 8
  %t0 = call i32 (...) @"??$a@$MP8A@@EAAHXZ1?f@1@QEAAHXZ@@YAHZZ"(i32 1)
  %t1 = call i32 @"??$a@$1?g2@D@@QEAAHXZ@@YAHH@Z"(i32 1)
  %t2 = call i32 (...) @"??$a@$MP8A@@EAAHXZ1?f@1@QEAAHXZ@@YAHZZ"(i32 1)
  %t3 = call i32 @"??$a@$1?df@D@@QEAAHXZ@@YAHH@Z"(i32 1)
  call void @"??$show@HHHH@@YAXHHHH@Z"(i32 %t3, i32 %t2, i32 %t1, i32 %t0)
  %t4 = call i32 @"??$b@$1?o@A@@QEAAHXZ@@YAHH@Z"(i32 1)
  %t5 = call i32 @"??$b@$1??_9A@@$BA@AA@@YAHH@Z"(i32 1)
  %t6 = call i32 @"??$b@$1?g@A@@QEAAHXZ@@YAHH@Z"(i32 1)
  %t7 = call i32 @"??$b@$1?f@A@@QEAAHXZ@@YAHH@Z"(i32 1)
  call void @"??$show@HHHH@@YAXHHHH@Z"(i32 %t7, i32 %t6, i32 %t5, i32 %t4)
  %t8 = call i32 @"??$b@$1?f@A@@QEAAHXZ@@YAHH@Z"(i32 1)
  %t9 = call i32 (...) @"??$e@$MP8A@@EAAHXZ1?f@1@QEAAHXZ@@YAHZZ"(i32 1)
  %t10 = call i32 @"??$e@$1?h@A@@QEBAHXZ@@YAHH@Z"(i32 1)
  call void @"??$show@HHH@@YAXHHH@Z"(i32 %t10, i32 %t9, i32 %t8)
  %t11 = call i32 @"??$b@$MP8A@@EAAHH@Z1??$t@H@1@QEAAHH@Z@@YAHJ@Z"(i32 1)
  %t12 = call i32 @"??$n@$1?g@A@@QEAAHXZ@@YAHH@Z"(i32 1)
  %t13 = call i32 (...) @"??$n@$MP8A@@EAAHXZ1?f@1@QEAAHXZ@@YAHZZ"(i32 1)
  call void @"??$show@HHH@@YAXHHH@Z"(i32 %t13, i32 %t12, i32 %t11)
  %t14 = call i32 @"??$q@HUA@@$1?f@1@QEAAHXZ@@YAHH@Z"(i32 1)
  %t15 = call i32 (...) @"??$d@UD@@$MP8A@@EAAHXZ1?f@2@QEAAHXZ@@YAHZZ"(ptr null)
  %t16 = call i32 @"??$d@UA@@$1?f@1@QEAAHXZ@@YAHPEAUA@@@Z"(ptr null)
  call void @"??$show@HHH@@YAXHHH@Z"(i32 %t16, i32 %t15, i32 %t14)
  %t17 = call i32 (...) @"??$sn@$MP6AHXZ1?fr@@YAHXZ@@YAHZZ"(i32 1)
  %t18 = call i32 @"??$sn@$1?frn@@YAHXZ@@YAHH@Z"(i32 1)
  %t19 = call i32 @"??$s@$1?frn@@YAHXZ@@YAHH@Z"(i32 1)
  %t20 = call i32 @"??$s@$1?fr@@YAHXZ@@YAHH@Z"(i32 1)
  %t21 = call i32 @"??$s@$1?st@A@@SAHXZ@@YAHH@Z"(i32 1)
  call void @"??$show@HHHHH@@YAXHHHHH@Z"(i32 %t21, i32 %t20, i32 %t19, i32 %t18, i32 %t17)
  %t22 = call i32 (...) @"??$hv@UD@@@@YAHZZ"(i32 0)
  %t23 = call i32 @"??$hv@UA@@@@YAHPEAU?$Has@UA@@$1?f@1@QEAAHXZ@@@Z"(ptr null)
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  store ptr @"??_7A@@6B@", ptr %m0, align 8
  %t24 = call i32 @"??$w@$MP8A@@EAAHXZ1?f@1@QEAAHXZU1@@@YAHUA@@PEAH@Z"(ptr %m0, ptr null)
  call void @"??$show@HHH@@YAXHHH@Z"(i32 %t24, i32 %t23, i32 %t22)
  %t25 = call i32 @"??$a@$1?f@A@@QEAAHXZ@@YAHH@Z"(i32 1)
  call void @"??$show@H@@YAXH@Z"(i32 %t25)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"?part0@@YAXXZ"()
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$a@$MP8A@@EAAHXZ1?f@1@QEAAHXZ@@YAHZZ"(...) comdat {
L0:
  ret i32 99
}

$"??$a@$MP8A@@EAAHXZ1?f@1@QEAAHXZ@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$a@$1?g2@D@@QEAAHXZ@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v40 = alloca i32, align 4
  %v43 = alloca [8 x i8], align 8
  store i32 %a0, ptr %v40, align 4
  store ptr @"??_7A@@6B@", ptr %v43, align 8
  store ptr @"??_7D@@6B@", ptr %v43, align 8
  %t0 = call i32 @"?g2@D@@QEAAHXZ"(ptr %v43)
  ret i32 %t0
}

$"??$a@$1?g2@D@@QEAAHXZ@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$a@$1?df@D@@QEAAHXZ@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v40 = alloca i32, align 4
  %v43 = alloca [8 x i8], align 8
  store i32 %a0, ptr %v40, align 4
  store ptr @"??_7A@@6B@", ptr %v43, align 8
  store ptr @"??_7D@@6B@", ptr %v43, align 8
  %t0 = call i32 @"?df@D@@QEAAHXZ"(ptr %v43)
  ret i32 %t0
}

$"??$a@$1?df@D@@QEAAHXZ@@YAHH@Z" = comdat any

define linkonce_odr dso_local void @"??$show@HHHH@@YAXHHHH@Z"(i32 %a0, i32 %a1, i32 %a2, i32 %a3) comdat {
L0:
  %v139 = alloca i32, align 4
  %v140 = alloca i32, align 4
  %v141 = alloca i32, align 4
  %v142 = alloca i32, align 4
  store i32 %a0, ptr %v139, align 4
  store i32 %a1, ptr %v140, align 4
  store i32 %a2, ptr %v141, align 4
  store i32 %a3, ptr %v142, align 4
  %t0 = load i32, ptr %v139, align 4
  call void @"?told@@YAXH@Z"(i32 %t0)
  %t1 = load i32, ptr %v140, align 4
  call void @"?told@@YAXH@Z"(i32 %t1)
  %t2 = load i32, ptr %v141, align 4
  call void @"?told@@YAXH@Z"(i32 %t2)
  %t3 = load i32, ptr %v142, align 4
  call void @"?told@@YAXH@Z"(i32 %t3)
  ret void
}

$"??$show@HHHH@@YAXHHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$b@$1?o@A@@QEAAHXZ@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v48 = alloca i32, align 4
  %v51 = alloca [8 x i8], align 8
  store i32 %a0, ptr %v48, align 4
  store ptr @"??_7A@@6B@", ptr %v51, align 8
  %t0 = call i32 @"?o@A@@QEAAHXZ"(ptr %v51)
  ret i32 %t0
}

$"??$b@$1?o@A@@QEAAHXZ@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$b@$1??_9A@@$BA@AA@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v48 = alloca i32, align 4
  %v51 = alloca [8 x i8], align 8
  store i32 %a0, ptr %v48, align 4
  store ptr @"??_7A@@6B@", ptr %v51, align 8
  %t0 = call i32 @"??_9A@@$BA@AA"(ptr %v51)
  ret i32 %t0
}

$"??$b@$1??_9A@@$BA@AA@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$b@$1?g@A@@QEAAHXZ@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v48 = alloca i32, align 4
  %v51 = alloca [8 x i8], align 8
  store i32 %a0, ptr %v48, align 4
  store ptr @"??_7A@@6B@", ptr %v51, align 8
  %t0 = call i32 @"?g@A@@QEAAHXZ"(ptr %v51)
  ret i32 %t0
}

$"??$b@$1?g@A@@QEAAHXZ@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$b@$1?f@A@@QEAAHXZ@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v48 = alloca i32, align 4
  %v51 = alloca [8 x i8], align 8
  store i32 %a0, ptr %v48, align 4
  store ptr @"??_7A@@6B@", ptr %v51, align 8
  %t0 = call i32 @"?f@A@@QEAAHXZ"(ptr %v51)
  ret i32 %t0
}

$"??$b@$1?f@A@@QEAAHXZ@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$e@$MP8A@@EAAHXZ1?f@1@QEAAHXZ@@YAHZZ"(...) comdat {
L0:
  ret i32 2
}

$"??$e@$MP8A@@EAAHXZ1?f@1@QEAAHXZ@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$e@$1?h@A@@QEBAHXZ@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v69 = alloca i32, align 4
  store i32 %a0, ptr %v69, align 4
  ret i32 1
}

$"??$e@$1?h@A@@QEBAHXZ@@YAHH@Z" = comdat any

define linkonce_odr dso_local void @"??$show@HHH@@YAXHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v139 = alloca i32, align 4
  %v140 = alloca i32, align 4
  %v141 = alloca i32, align 4
  store i32 %a0, ptr %v139, align 4
  store i32 %a1, ptr %v140, align 4
  store i32 %a2, ptr %v141, align 4
  %t0 = load i32, ptr %v139, align 4
  call void @"?told@@YAXH@Z"(i32 %t0)
  %t1 = load i32, ptr %v140, align 4
  call void @"?told@@YAXH@Z"(i32 %t1)
  %t2 = load i32, ptr %v141, align 4
  call void @"?told@@YAXH@Z"(i32 %t2)
  ret void
}

$"??$show@HHH@@YAXHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$b@$MP8A@@EAAHH@Z1??$t@H@1@QEAAHH@Z@@YAHJ@Z"(i32 %a0) comdat {
L0:
  %v56 = alloca i32, align 4
  store i32 %a0, ptr %v56, align 4
  ret i32 97
}

$"??$b@$MP8A@@EAAHH@Z1??$t@H@1@QEAAHH@Z@@YAHJ@Z" = comdat any

define linkonce_odr dso_local i32 @"??$n@$1?g@A@@QEAAHXZ@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v76 = alloca i32, align 4
  store i32 %a0, ptr %v76, align 4
  ret i32 1
}

$"??$n@$1?g@A@@QEAAHXZ@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$n@$MP8A@@EAAHXZ1?f@1@QEAAHXZ@@YAHZZ"(...) comdat {
L0:
  ret i32 2
}

$"??$n@$MP8A@@EAAHXZ1?f@1@QEAAHXZ@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$q@HUA@@$1?f@1@QEAAHXZ@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v94 = alloca i32, align 4
  store i32 %a0, ptr %v94, align 4
  ret i32 1
}

$"??$q@HUA@@$1?f@1@QEAAHXZ@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$d@UD@@$MP8A@@EAAHXZ1?f@2@QEAAHXZ@@YAHZZ"(...) comdat {
L0:
  ret i32 2
}

$"??$d@UD@@$MP8A@@EAAHXZ1?f@2@QEAAHXZ@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$d@UA@@$1?f@1@QEAAHXZ@@YAHPEAUA@@@Z"(ptr %a0) comdat {
L0:
  %v84 = alloca ptr, align 8
  store ptr %a0, ptr %v84, align 8
  ret i32 1
}

$"??$d@UA@@$1?f@1@QEAAHXZ@@YAHPEAUA@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sn@$MP6AHXZ1?fr@@YAHXZ@@YAHZZ"(...) comdat {
L0:
  ret i32 2
}

$"??$sn@$MP6AHXZ1?fr@@YAHXZ@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$sn@$1?frn@@YAHXZ@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v105 = alloca i32, align 4
  store i32 %a0, ptr %v105, align 4
  ret i32 1
}

$"??$sn@$1?frn@@YAHXZ@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$s@$1?frn@@YAHXZ@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v98 = alloca i32, align 4
  store i32 %a0, ptr %v98, align 4
  %t0 = call i32 @"?frn@@YAHXZ"()
  ret i32 %t0
}

$"??$s@$1?frn@@YAHXZ@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$s@$1?fr@@YAHXZ@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v98 = alloca i32, align 4
  store i32 %a0, ptr %v98, align 4
  %t0 = call i32 @"?fr@@YAHXZ"()
  ret i32 %t0
}

$"??$s@$1?fr@@YAHXZ@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$s@$1?st@A@@SAHXZ@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v98 = alloca i32, align 4
  store i32 %a0, ptr %v98, align 4
  %t0 = call i32 @"?st@A@@SAHXZ"()
  ret i32 %t0
}

$"??$s@$1?st@A@@SAHXZ@@YAHH@Z" = comdat any

define linkonce_odr dso_local void @"??$show@HHHHH@@YAXHHHHH@Z"(i32 %a0, i32 %a1, i32 %a2, i32 %a3, i32 %a4) comdat {
L0:
  %v139 = alloca i32, align 4
  %v140 = alloca i32, align 4
  %v141 = alloca i32, align 4
  %v142 = alloca i32, align 4
  %v143 = alloca i32, align 4
  store i32 %a0, ptr %v139, align 4
  store i32 %a1, ptr %v140, align 4
  store i32 %a2, ptr %v141, align 4
  store i32 %a3, ptr %v142, align 4
  store i32 %a4, ptr %v143, align 4
  %t0 = load i32, ptr %v139, align 4
  call void @"?told@@YAXH@Z"(i32 %t0)
  %t1 = load i32, ptr %v140, align 4
  call void @"?told@@YAXH@Z"(i32 %t1)
  %t2 = load i32, ptr %v141, align 4
  call void @"?told@@YAXH@Z"(i32 %t2)
  %t3 = load i32, ptr %v142, align 4
  call void @"?told@@YAXH@Z"(i32 %t3)
  %t4 = load i32, ptr %v143, align 4
  call void @"?told@@YAXH@Z"(i32 %t4)
  ret void
}

$"??$show@HHHHH@@YAXHHHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$hv@UD@@@@YAHZZ"(...) comdat {
L0:
  ret i32 2
}

$"??$hv@UD@@@@YAHZZ" = comdat any

define linkonce_odr dso_local i32 @"??$hv@UA@@@@YAHPEAU?$Has@UA@@$1?f@1@QEAAHXZ@@@Z"(ptr %a0) comdat {
L0:
  %v129 = alloca ptr, align 8
  store ptr %a0, ptr %v129, align 8
  ret i32 1
}

$"??$hv@UA@@@@YAHPEAU?$Has@UA@@$1?f@1@QEAAHXZ@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$w@$MP8A@@EAAHXZ1?f@1@QEAAHXZU1@@@YAHUA@@PEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v115 = alloca ptr, align 8
  %v116 = alloca ptr, align 8
  store ptr %a0, ptr %v115, align 8
  store ptr %a1, ptr %v116, align 8
  ret i32 1
}

$"??$w@$MP8A@@EAAHXZ1?f@1@QEAAHXZU1@@@YAHUA@@PEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$a@$1?f@A@@QEAAHXZ@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v40 = alloca i32, align 4
  %v43 = alloca [8 x i8], align 8
  store i32 %a0, ptr %v40, align 4
  store ptr @"??_7A@@6B@", ptr %v43, align 8
  store ptr @"??_7D@@6B@", ptr %v43, align 8
  %t0 = call i32 @"?f@A@@QEAAHXZ"(ptr %v43)
  ret i32 %t0
}

$"??$a@$1?f@A@@QEAAHXZ@@YAHH@Z" = comdat any

define linkonce_odr dso_local void @"??$show@H@@YAXH@Z"(i32 %a0) comdat {
L0:
  %v139 = alloca i32, align 4
  store i32 %a0, ptr %v139, align 4
  %t0 = load i32, ptr %v139, align 4
  call void @"?told@@YAXH@Z"(i32 %t0)
  ret void
}

$"??$show@H@@YAXH@Z" = comdat any

define linkonce_odr dso_local i32 @"?g2@D@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 10
}

$"?g2@D@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?df@D@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 9
}

$"?df@D@@QEAAHXZ" = comdat any

define internal void @"?told@@YAXH@Z"(i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v12, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?answers@@3IA", align 4
  ret void
}

define linkonce_odr dso_local i32 @"?o@A@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 4
}

$"?o@A@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@A@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?g@A@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@A@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?f@A@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?st@A@@SAHXZ"() comdat {
L0:
  ret i32 6
}

$"?st@A@@SAHXZ" = comdat any

@"??_7A@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?v@A@@UEAAHXZ"], comdat, align 8

$"??_7A@@6B@" = comdat any

@"??_7D@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?v@A@@UEAAHXZ"], comdat, align 8

$"??_7D@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?v@A@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 7
}

$"?v@A@@UEAAHXZ" = comdat any

$"??_9A@@$BA@AA" = comdat any

define linkonce_odr dso_local void @"??_9A@@$BA@AA"(ptr %this, ...) "thunk" comdat {
L0:
  %table = load ptr, ptr %this, align 8
  %place = getelementptr inbounds ptr, ptr %table, i64 0
  %function = load ptr, ptr %place, align 8
  musttail call void (ptr, ...) %function(ptr %this, ...)
  ret void
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

