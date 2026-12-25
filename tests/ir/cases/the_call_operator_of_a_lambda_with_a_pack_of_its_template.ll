target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?out@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v153 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v153, i8 0, i64 4, i1 false)
  store i32 7, ptr %v153, align 4
  %t0 = call i32 @"?reg@RO@@QEAAHXZ"(ptr %v153)
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"?reg@RO@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"??$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P81@EAAXUFun@@HI@Z@Z"(ptr %t0, ptr @"?go@RO@@QEAAXUFun@@HI@Z")
  ret i32 %t1
}

$"?reg@RO@@QEAAHXZ" = comdat any

define linkonce_odr dso_local void @"?go@RO@@QEAAXUFun@@HI@Z"(ptr %this, ptr %a0, i32 %a1, i32 %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v145 = alloca ptr, align 8
  %v146 = alloca i32, align 4
  %v147 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v145, align 8
  store i32 %a1, ptr %v146, align 4
  store i32 %a2, ptr %v147, align 4
  %t0 = load ptr, ptr %v145, align 8
  %t1 = load i32, ptr %v146, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t1, %t3
  %t5 = load i32, ptr %v147, align 4
  %t6 = add nsw i32 %t4, %t5
  call void @"??RFun@@QEAAXH@Z"(ptr %t0, i32 %t6)
  ret void
}

$"?go@RO@@QEAAXUFun@@HI@Z" = comdat any

define linkonce_odr dso_local i32 @"??$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P81@EAAXUFun@@HI@Z@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %v132 = alloca ptr, align 8
  %v134 = alloca ptr, align 8
  store ptr %a0, ptr %v132, align 8
  store ptr %a1, ptr %v134, align 8
  %t0 = load ptr, ptr %v132, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  %t2 = load ptr, ptr %v134, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = call i32 @"??$wrap@$$A6AHJH@ZV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@@ES@@SAH$$QEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@0@SAHPEAURO@@P82@EAAXUFun@@HI@Z@Z@@Z"(ptr %m0)
  ret i32 %t3
}

$"??$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P81@EAAXUFun@@HI@Z@Z" = comdat any

define linkonce_odr dso_local void @"??RFun@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v101 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v101, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %v101, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load ptr, ptr %t4, align 8
  call void %t1(ptr %t5, i32 %t2)
  ret void
}

$"??RFun@@QEAAXH@Z" = comdat any

define internal void @"lambda.1"(ptr %closure, ptr %a0, i32 %a1) {
L0:
  %v138 = alloca ptr, align 8
  %v139 = alloca ptr, align 8
  %v140 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v138, align 8
  store ptr %a0, ptr %v139, align 8
  store i32 %a1, ptr %v140, align 4
  %t0 = load ptr, ptr %v139, align 8
  %t1 = call ptr @"??$mv@AEAUSend@@@@YA$$QEAUSend@@AEAU0@@Z"(ptr %t0)
  %t2 = load ptr, ptr %v138, align 8
  %t3 = load i32, ptr %v140, align 4
  call void @"??$handleAsync@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@USend@@@?$WF@$$A6AHJH@Z@@SAXHAEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@$$QEAUSend@@@Z"(i32 %t3, ptr %t2, ptr %t1)
  ret void
}

define linkonce_odr dso_local i32 @"??$wrap@$$A6AHJH@ZV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@@ES@@SAH$$QEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@0@SAHPEAURO@@P82@EAAXUFun@@HI@Z@Z@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v126 = alloca ptr, align 8
  %v137 = alloca [16 x i8], align 8
  store ptr %a0, ptr %v126, align 8
  %t0 = load ptr, ptr %v126, align 8
  %t1 = call ptr @"??$fw@V<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@@@YA$$QEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P82@EAAXUFun@@HI@Z@Z@AEAV0?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@1@SAH02@Z@@Z"(ptr %t0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t1, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v137, ptr align 8 %m0, i64 16, i1 false)
  %t2 = call ptr @"??0Send@@QEAA@PEAH@Z"(ptr %m1, ptr @"?out@@3HA")
  call void @"lambda.1"(ptr %v137, ptr %m1, i32 5)
  %t3 = load i32, ptr @"?out@@3HA", align 4
  ret i32 %t3
}

$"??$wrap@$$A6AHJH@ZV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@@ES@@SAH$$QEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@0@SAHPEAURO@@P82@EAAXUFun@@HI@Z@Z@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$fw@V<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@@@YA$$QEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P82@EAAXUFun@@HI@Z@Z@AEAV0?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@1@SAH02@Z@@Z"(ptr %a0) comdat {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  ret ptr %t0
}

$"??$fw@V<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@@@YA$$QEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P82@EAAXUFun@@HI@Z@Z@AEAV0?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@1@SAH02@Z@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$mv@AEAUSend@@@@YA$$QEAUSend@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  ret ptr %t0
}

$"??$mv@AEAUSend@@@@YA$$QEAUSend@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local void @"??$handleAsync@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@USend@@@?$WF@$$A6AHJH@Z@@SAXHAEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@$$QEAUSend@@@Z"(i32 %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v116 = alloca i32, align 4
  %v117 = alloca ptr, align 8
  %v118 = alloca ptr, align 8
  store i32 %a0, ptr %v116, align 4
  store ptr %a1, ptr %v117, align 8
  store ptr %a2, ptr %v118, align 8
  %t0 = load i32, ptr %v116, align 4
  %t1 = load ptr, ptr %v118, align 8
  %t2 = call ptr @"??$fw@USend@@@@YA$$QEAUSend@@AEAU0@@Z"(ptr %t1)
  %t3 = load ptr, ptr %v117, align 8
  %t4 = call ptr @"??$fw@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@@@YAAEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P82@EAAXUFun@@HI@Z@Z@AEAV0?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@1@SAH02@Z@@Z"(ptr %t3)
  call void @"??$applyAsync@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@USend@@@?$H@$$A6AX$$QEAUFun@@$$QEAH$$QEAI@ZJH@@SAXAEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@$$QEAUSend@@H@Z"(ptr %t4, ptr %t2, i32 %t0)
  ret void
}

$"??$handleAsync@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@USend@@@?$WF@$$A6AHJH@Z@@SAXHAEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@$$QEAUSend@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Send@@QEAA@PEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v85 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v85, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v85, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Send@@QEAA@PEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$fw@USend@@@@YA$$QEAUSend@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  ret ptr %t0
}

$"??$fw@USend@@@@YA$$QEAUSend@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$fw@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@@@YAAEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P82@EAAXUFun@@HI@Z@Z@AEAV0?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@1@SAH02@Z@@Z"(ptr %a0) comdat {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  ret ptr %t0
}

$"??$fw@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@@@YAAEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P82@EAAXUFun@@HI@Z@Z@AEAV0?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@1@SAH02@Z@@Z" = comdat any

define internal void @"lambda.3"(ptr %closure, ptr %a0, ptr %a1, ptr %a2) {
L0:
  %m0 = alloca [16 x i8], align 8
  %v132 = alloca ptr, align 8
  %v134 = alloca ptr, align 8
  %v155 = alloca ptr, align 8
  %v156 = alloca ptr, align 8
  %v157 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v132, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v134, align 8
  store ptr %a0, ptr %v155, align 8
  store ptr %a1, ptr %v156, align 8
  store ptr %a2, ptr %v157, align 8
  %t0 = load ptr, ptr %v132, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %v134, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = load ptr, ptr %v157, align 8
  %t5 = call ptr @"??$fw@I@@YA$$QEAIAEAI@Z"(ptr %t4)
  %t6 = load i32, ptr %t5, align 4
  %t7 = load ptr, ptr %v156, align 8
  %t8 = call ptr @"??$fw@H@@YA$$QEAHAEAH@Z"(ptr %t7)
  %t9 = load i32, ptr %t8, align 4
  %t10 = load ptr, ptr %v155, align 8
  %t11 = call ptr @"??$fw@UFun@@@@YA$$QEAUFun@@AEAU0@@Z"(ptr %t10)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %t11, i64 16, i1 false)
  call void %t3(ptr %t1, ptr %m0, i32 %t9, i32 %t6)
  ret void
}

define linkonce_odr dso_local void @"??$applyAsync@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@USend@@@?$H@$$A6AX$$QEAUFun@@$$QEAH$$QEAI@ZJH@@SAXAEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@$$QEAUSend@@H@Z"(ptr %a0, ptr %a1, i32 %a2) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %v50 = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  %v52 = alloca i32, align 4
  %v55 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v50, align 8
  store ptr %a1, ptr %v51, align 8
  store i32 %a2, ptr %v52, align 4
  %t0 = load ptr, ptr %v51, align 8
  %t1 = call ptr @"??$mv@AEAUSend@@@@YA$$QEAUSend@@AEAU0@@Z"(ptr %t0)
  %t2 = call ptr @"??0Send@@QEAA@$$QEAU0@@Z"(ptr %v55, ptr %t1)
  %t3 = load ptr, ptr %v50, align 8
  %t4 = call ptr @"??$fw@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@@@YAAEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P82@EAAXUFun@@HI@Z@Z@AEAV0?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@1@SAH02@Z@@Z"(ptr %t3)
  %t5 = load i32, ptr %v52, align 4
  store i32 %t5, ptr %m0, align 4
  %t6 = call ptr @"??$mv@AEAV<lambda_1>@?1???$applyAsync@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@USend@@@?$H@$$A6AX$$QEAUFun@@$$QEAH$$QEAI@ZJH@@SAXAEAV1?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P84@EAAXUFun@@HI@Z@Z@$$QEAUSend@@H@Z@@@YA$$QEAV<lambda_1>@?1???$applyAsync@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@USend@@@?$H@$$A6AX$$QEAUFun@@$$QEAH$$QEAI@ZJH@@SAXAEAV0?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@$$QEAUSend@@H@Z@AEAV0?1???$applyAsync@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@USend@@@1@SAX34H@Z@@Z"(ptr %v55)
  %t7 = call ptr @"??0Send@@QEAA@$$QEAU0@@Z"(ptr %m2, ptr %t6)
  %t8 = call ptr @"??$?0V<lambda_1>@?1???$applyAsync@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@USend@@@?$H@$$A6AX$$QEAUFun@@$$QEAH$$QEAI@ZJH@@SAXAEAV0?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@$$QEAUSend@@H@Z@@Fun@@QEAA@V<lambda_1>@?1???$applyAsync@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@USend@@@?$H@$$A6AX$$QEAUFun@@$$QEAH$$QEAI@ZJH@@SAXAEAV1?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P84@EAAXU0@HI@Z@Z@$$QEAUSend@@H@Z@@Z"(ptr %m1, ptr %m2)
  call void @"lambda.3"(ptr %t4, ptr %m1, ptr %v52, ptr %m0)
  ret void
}

$"??$applyAsync@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@USend@@@?$H@$$A6AX$$QEAUFun@@$$QEAH$$QEAI@ZJH@@SAXAEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@$$QEAUSend@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Send@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v87 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v87, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v87, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = load ptr, ptr %v87, align 8
  store ptr null, ptr %t4, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Send@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$fw@I@@YA$$QEAIAEAI@Z"(ptr %a0) comdat {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  ret ptr %t0
}

$"??$fw@I@@YA$$QEAIAEAI@Z" = comdat any

define linkonce_odr dso_local ptr @"??$fw@H@@YA$$QEAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  ret ptr %t0
}

$"??$fw@H@@YA$$QEAHAEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$fw@UFun@@@@YA$$QEAUFun@@AEAU0@@Z"(ptr %a0) comdat {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  ret ptr %t0
}

$"??$fw@UFun@@@@YA$$QEAUFun@@AEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$mv@AEAV<lambda_1>@?1???$applyAsync@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@USend@@@?$H@$$A6AX$$QEAUFun@@$$QEAH$$QEAI@ZJH@@SAXAEAV1?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P84@EAAXUFun@@HI@Z@Z@$$QEAUSend@@H@Z@@@YA$$QEAV<lambda_1>@?1???$applyAsync@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@USend@@@?$H@$$A6AX$$QEAUFun@@$$QEAH$$QEAI@ZJH@@SAXAEAV0?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@$$QEAUSend@@H@Z@AEAV0?1???$applyAsync@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@USend@@@1@SAX34H@Z@@Z"(ptr %a0) comdat {
L0:
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  ret ptr %t0
}

$"??$mv@AEAV<lambda_1>@?1???$applyAsync@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@USend@@@?$H@$$A6AX$$QEAUFun@@$$QEAH$$QEAI@ZJH@@SAXAEAV1?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P84@EAAXUFun@@HI@Z@Z@$$QEAUSend@@H@Z@@@YA$$QEAV<lambda_1>@?1???$applyAsync@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@USend@@@?$H@$$A6AX$$QEAUFun@@$$QEAH$$QEAI@ZJH@@SAXAEAV0?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@$$QEAUSend@@H@Z@AEAV0?1???$applyAsync@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@USend@@@1@SAX34H@Z@@Z" = comdat any

define internal void @"lambda.5"(ptr %closure, i32 %a0) {
L0:
  %v56 = alloca ptr, align 8
  %v57 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v56, align 8
  store i32 %a0, ptr %v57, align 4
  %t0 = load ptr, ptr %v56, align 8
  %t1 = load i32, ptr %v57, align 4
  %t2 = add nsw i32 %t1, 1
  call void @"??RSend@@QEAAXH@Z"(ptr %t0, i32 %t2)
  ret void
}

define internal void @"lambda.4"(ptr %closure, ptr %a0, i32 %a1) {
L0:
  %v104 = alloca ptr, align 8
  %v105 = alloca i32, align 4
  store ptr %a0, ptr %v104, align 8
  store i32 %a1, ptr %v105, align 4
  %t0 = load ptr, ptr %v104, align 8
  %t1 = load i32, ptr %v105, align 4
  call void @"lambda.5"(ptr %t0, i32 %t1)
  ret void
}

define linkonce_odr dso_local ptr @"??$?0V<lambda_1>@?1???$applyAsync@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@USend@@@?$H@$$A6AX$$QEAUFun@@$$QEAH$$QEAI@ZJH@@SAXAEAV0?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@$$QEAUSend@@H@Z@@Fun@@QEAA@V<lambda_1>@?1???$applyAsync@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@USend@@@?$H@$$A6AX$$QEAUFun@@$$QEAH$$QEAI@ZJH@@SAXAEAV1?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P84@EAAXU0@HI@Z@Z@$$QEAUSend@@H@Z@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v98 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v98, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load atomic i32, ptr @"?$TSS0@?1???$?0V<lambda_1>@?1???$applyAsync@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@USend@@@?$H@$$A6AX$$QEAUFun@@$$QEAH$$QEAI@ZJH@@SAXAEAV0?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@$$QEAUSend@@H@Z@@Fun@@QEAA@V<lambda_1>@?1???$applyAsync@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@USend@@@?$H@$$A6AX$$QEAUFun@@$$QEAH$$QEAI@ZJH@@SAXAEAV2?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P85@EAAXU1@HI@Z@Z@$$QEAUSend@@H@Z@@Z@4HA" unordered, align 4
  %t3 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp sgt i32 %t2, %t4
  br i1 %t5, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???$?0V<lambda_1>@?1???$applyAsync@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@USend@@@?$H@$$A6AX$$QEAUFun@@$$QEAH$$QEAI@ZJH@@SAXAEAV0?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@$$QEAUSend@@H@Z@@Fun@@QEAA@V<lambda_1>@?1???$applyAsync@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@USend@@@?$H@$$A6AX$$QEAUFun@@$$QEAH$$QEAI@ZJH@@SAXAEAV2?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P85@EAAXU1@HI@Z@Z@$$QEAUSend@@H@Z@@Z@4HA")
  %t6 = load atomic i32, ptr @"?$TSS0@?1???$?0V<lambda_1>@?1???$applyAsync@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@USend@@@?$H@$$A6AX$$QEAUFun@@$$QEAH$$QEAI@ZJH@@SAXAEAV0?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@$$QEAUSend@@H@Z@@Fun@@QEAA@V<lambda_1>@?1???$applyAsync@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@USend@@@?$H@$$A6AX$$QEAUFun@@$$QEAH$$QEAI@ZJH@@SAXAEAV2?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P85@EAAXU1@HI@Z@Z@$$QEAUSend@@H@Z@@Z@4HA" unordered, align 4
  %t7 = icmp eq i32 %t6, -1
  br i1 %t7, label %L2, label %L3
L2:
  %v103 = getelementptr inbounds i8, ptr @"?keep@?1???$?0V<lambda_1>@?1???$applyAsync@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@USend@@@?$H@$$A6AX$$QEAUFun@@$$QEAH$$QEAI@ZJH@@SAXAEAV0?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@$$QEAUSend@@H@Z@@Fun@@QEAA@V<lambda_1>@?1???$applyAsync@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@USend@@@?$H@$$A6AX$$QEAUFun@@$$QEAH$$QEAI@ZJH@@SAXAEAV2?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P85@EAAXU1@HI@Z@Z@$$QEAUSend@@H@Z@@Z@4V2?1???$applyAsync@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@USend@@@3@SAX34H@Z@A", i64 0
  %t8 = load ptr, ptr %v98, align 8
  %t9 = call ptr @"??$mv@AEAV<lambda_1>@?1???$applyAsync@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@USend@@@?$H@$$A6AX$$QEAUFun@@$$QEAH$$QEAI@ZJH@@SAXAEAV1?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P84@EAAXUFun@@HI@Z@Z@$$QEAUSend@@H@Z@@@YA$$QEAV<lambda_1>@?1???$applyAsync@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@USend@@@?$H@$$A6AX$$QEAUFun@@$$QEAH$$QEAI@ZJH@@SAXAEAV0?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@$$QEAUSend@@H@Z@AEAV0?1???$applyAsync@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@USend@@@1@SAX34H@Z@@Z"(ptr %t8)
  %t10 = call ptr @"??0Send@@QEAA@$$QEAU0@@Z"(ptr %v103, ptr %t9)
  %t11 = call i32 @atexit(ptr @"static.end.0")
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???$?0V<lambda_1>@?1???$applyAsync@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@USend@@@?$H@$$A6AX$$QEAUFun@@$$QEAH$$QEAI@ZJH@@SAXAEAV0?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@$$QEAUSend@@H@Z@@Fun@@QEAA@V<lambda_1>@?1???$applyAsync@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@USend@@@?$H@$$A6AX$$QEAUFun@@$$QEAH$$QEAI@ZJH@@SAXAEAV2?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P85@EAAXU1@HI@Z@Z@$$QEAUSend@@H@Z@@Z@4HA")
  br label %L3
L3:
  %t12 = load ptr, ptr %this.addr, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 8
  store ptr @"?keep@?1???$?0V<lambda_1>@?1???$applyAsync@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@USend@@@?$H@$$A6AX$$QEAUFun@@$$QEAH$$QEAI@ZJH@@SAXAEAV0?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@$$QEAUSend@@H@Z@@Fun@@QEAA@V<lambda_1>@?1???$applyAsync@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@USend@@@?$H@$$A6AX$$QEAUFun@@$$QEAH$$QEAI@ZJH@@SAXAEAV2?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P85@EAAXU1@HI@Z@Z@$$QEAUSend@@H@Z@@Z@4V2?1???$applyAsync@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@USend@@@3@SAX34H@Z@A", ptr %t13, align 8
  %t14 = load ptr, ptr %this.addr, align 8
  store ptr @"lambda.4.invoke", ptr %t14, align 8
  %t15 = load ptr, ptr %this.addr, align 8
  ret ptr %t15
}

$"??$?0V<lambda_1>@?1???$applyAsync@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@USend@@@?$H@$$A6AX$$QEAUFun@@$$QEAH$$QEAI@ZJH@@SAXAEAV0?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@$$QEAUSend@@H@Z@@Fun@@QEAA@V<lambda_1>@?1???$applyAsync@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@USend@@@?$H@$$A6AX$$QEAUFun@@$$QEAH$$QEAI@ZJH@@SAXAEAV1?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P84@EAAXU0@HI@Z@Z@$$QEAUSend@@H@Z@@Z" = comdat any

define linkonce_odr dso_local void @"??RSend@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v89 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v89, align 4
  %t0 = load i32, ptr %v89, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %t1, align 8
  store i32 %t0, ptr %t2, align 4
  ret void
}

$"??RSend@@QEAAXH@Z" = comdat any

define internal void @"static.end.0"() {
L0:
  ret void
}

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare dso_local i32 @atexit(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

$"?keep@?1???$?0V<lambda_1>@?1???$applyAsync@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@USend@@@?$H@$$A6AX$$QEAUFun@@$$QEAH$$QEAI@ZJH@@SAXAEAV0?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@$$QEAUSend@@H@Z@@Fun@@QEAA@V<lambda_1>@?1???$applyAsync@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@USend@@@?$H@$$A6AX$$QEAUFun@@$$QEAH$$QEAI@ZJH@@SAXAEAV2?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P85@EAAXU1@HI@Z@Z@$$QEAUSend@@H@Z@@Z@4V2?1???$applyAsync@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@USend@@@3@SAX34H@Z@A" = comdat any

@"?keep@?1???$?0V<lambda_1>@?1???$applyAsync@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@USend@@@?$H@$$A6AX$$QEAUFun@@$$QEAH$$QEAI@ZJH@@SAXAEAV0?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@$$QEAUSend@@H@Z@@Fun@@QEAA@V<lambda_1>@?1???$applyAsync@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@USend@@@?$H@$$A6AX$$QEAUFun@@$$QEAH$$QEAI@ZJH@@SAXAEAV2?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P85@EAAXU1@HI@Z@Z@$$QEAUSend@@H@Z@@Z@4V2?1???$applyAsync@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@USend@@@3@SAX34H@Z@A" = linkonce_odr dso_local global [8 x i8] zeroinitializer, comdat, align 8

$"?$TSS0@?1???$?0V<lambda_1>@?1???$applyAsync@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@USend@@@?$H@$$A6AX$$QEAUFun@@$$QEAH$$QEAI@ZJH@@SAXAEAV0?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@$$QEAUSend@@H@Z@@Fun@@QEAA@V<lambda_1>@?1???$applyAsync@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@USend@@@?$H@$$A6AX$$QEAUFun@@$$QEAH$$QEAI@ZJH@@SAXAEAV2?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P85@EAAXU1@HI@Z@Z@$$QEAUSend@@H@Z@@Z@4HA" = comdat any

@"?$TSS0@?1???$?0V<lambda_1>@?1???$applyAsync@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@USend@@@?$H@$$A6AX$$QEAUFun@@$$QEAH$$QEAI@ZJH@@SAXAEAV0?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@$$QEAUSend@@H@Z@@Fun@@QEAA@V<lambda_1>@?1???$applyAsync@AEAV<lambda_1>@?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P83@EAAXUFun@@HI@Z@Z@USend@@@?$H@$$A6AX$$QEAUFun@@$$QEAH$$QEAI@ZJH@@SAXAEAV2?1???$wrap@$$A6AHJH@ZURO@@UFun@@HI@ES@@SAHPEAURO@@P85@EAAXU1@HI@Z@Z@$$QEAUSend@@H@Z@@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

define internal void @"lambda.4.invoke"(ptr %a0, i32 %a1) {
L0:
  call void @"lambda.4"(ptr null, ptr %a0, i32 %a1)
  ret void
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

