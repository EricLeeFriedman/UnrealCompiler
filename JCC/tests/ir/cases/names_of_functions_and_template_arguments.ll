target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?gi@autos@@3HA" = dso_local global i32 0, align 4

@"?ga@autos@@3PAHA" = dso_local global [4 x i32] zeroinitializer, align 16

@"?v@autos@@3PEAHEA" = dso_local global <{ ptr }> <{ ptr @"??$v1@$1?gi@autos@@3HA$1?12@3HA@autos@@3HA" }>, align 8

@"?g@before_deduced@@3HA" = dso_local global i32 0, align 4

@"?gf@written_parameters@@3P6AXQEAHPEIAD@ZEA" = dso_local global ptr null, align 8

@"?l1@written_parameters@@3V<lambda_1>@0?A0x74C3D617@1@A" = internal global [1 x i8] zeroinitializer, align 1

@"?vf@written_parameters@@3P6AXQEAHPEIAD@ZEA" = dso_local global ptr null, align 8

@"?vfa@written_parameters@@3PAP6AXQEAHPEIAD@ZA" = dso_local global [2 x ptr] zeroinitializer, align 16

define dso_local void @"?f1@nulls@@YAXU?$Na@$0?0@1@U?$Np@$MH00$0?0@1@@Z"(i32 %a0, i8 %a1) {
L0:
  %v55 = alloca [4 x i8], align 4
  %v56 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v55, align 4
  store i8 %a1, ptr %v56, align 1
  ret void
}

define dso_local void @"?t1@nulls@@YAXU?$Tv@PEQS@nulls@@H$0?0@1@@Z"(i32 %a0) {
L0:
  %v58 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v58, align 4
  ret void
}

define dso_local void @"?f2@nulls@@YAXU?$Na@$0?0@1@U?$Np@$MH00$0?0@1@@Z"(i32 %a0, i8 %a1) {
L0:
  %v63 = alloca [4 x i8], align 4
  %v64 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v63, align 4
  store i8 %a1, ptr %v64, align 1
  ret void
}

define dso_local void @"?t2@nulls@@YAXU?$Tv@PEQM@nulls@@H$0?0@1@@Z"(i32 %a0) {
L0:
  %v66 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v66, align 4
  ret void
}

define dso_local void @"?f3@nulls@@YAXU?$Na@$FA@?0@1@U?$Np@$MH00$FA@?0@1@@Z"(i32 %a0, i8 %a1) {
L0:
  %v71 = alloca [4 x i8], align 4
  %v72 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v71, align 4
  store i8 %a1, ptr %v72, align 1
  ret void
}

define dso_local void @"?t3@nulls@@YAXU?$Tv@PEQV@nulls@@H$FA@?0@1@@Z"(i32 %a0) {
L0:
  %v74 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v74, align 4
  ret void
}

define dso_local void @"?f4@nulls@@YAXU?$Na@$GA@A@?0@1@U?$Np@$MH00$GA@A@?0@1@@Z"(i32 %a0, i8 %a1) {
L0:
  %v79 = alloca [4 x i8], align 4
  %v80 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v79, align 4
  store i8 %a1, ptr %v80, align 1
  ret void
}

define dso_local void @"?t4@nulls@@YAXU?$Tv@PEQU@nulls@@H$GA@A@?0@1@@Z"(i32 %a0) {
L0:
  %v82 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v82, align 4
  ret void
}

define dso_local void @"?f5@nulls@@YAXU?$Na@$0A@@1@U?$Np@$MH00$0A@@1@@Z"(i32 %a0, i8 %a1) {
L0:
  %v87 = alloca [4 x i8], align 4
  %v88 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v87, align 4
  store i8 %a1, ptr %v88, align 1
  ret void
}

define dso_local void @"?t5@nulls@@YAXU?$Tv@PEQV1@nulls@@H$0A@@1@@Z"(i32 %a0) {
L0:
  %v90 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v90, align 4
  ret void
}

define dso_local void @"?f6@nulls@@YAXU?$Na@$0A@@1@U?$Np@$MH00$0A@@1@@Z"(i32 %a0, i8 %a1) {
L0:
  %v96 = alloca [4 x i8], align 4
  %v98 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v96, align 4
  store i8 %a1, ptr %v98, align 1
  ret void
}

define dso_local void @"?t6@nulls@@YAXU?$Tv@P8S@nulls@@EAAHH@Z$0A@@1@@Z"(i32 %a0) {
L0:
  %v101 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v101, align 4
  ret void
}

define dso_local void @"?f7@nulls@@YAXU?$Na@$HA@@1@U?$Np@$MH00$HA@@1@@Z"(i32 %a0, i8 %a1) {
L0:
  %v110 = alloca [4 x i8], align 4
  %v112 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v110, align 4
  store i8 %a1, ptr %v112, align 1
  ret void
}

define dso_local void @"?t7@nulls@@YAXU?$Tv@P8M@nulls@@EAAHH@Z$HA@@1@@Z"(i32 %a0) {
L0:
  %v115 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v115, align 4
  ret void
}

define dso_local void @"?f8@nulls@@YAXU?$Na@$IA@A@@1@U?$Np@$MH00$IA@A@@1@@Z"(i32 %a0, i8 %a1) {
L0:
  %v124 = alloca [4 x i8], align 4
  %v126 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v124, align 4
  store i8 %a1, ptr %v126, align 1
  ret void
}

define dso_local void @"?t8@nulls@@YAXU?$Tv@P8V@nulls@@EAAHH@Z$IA@A@@1@@Z"(i32 %a0) {
L0:
  %v129 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v129, align 4
  ret void
}

define dso_local void @"?f9@nulls@@YAXU?$Na@$JA@A@?0@1@U?$Np@$MH00$JA@A@?0@1@@Z"(i32 %a0, i8 %a1) {
L0:
  %v138 = alloca [4 x i8], align 4
  %v140 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v138, align 4
  store i8 %a1, ptr %v140, align 1
  ret void
}

define dso_local void @"?t9@nulls@@YAXU?$Tv@P8U@nulls@@EAAHH@Z$JA@A@?0@1@@Z"(i32 %a0) {
L0:
  %v143 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v143, align 4
  ret void
}

define dso_local void @"?f10@nulls@@YAXU?$Na@$0A@@1@U?$Np@$MH00$0A@@1@@Z"(i32 %a0, i8 %a1) {
L0:
  %v151 = alloca [4 x i8], align 4
  %v152 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v151, align 4
  store i8 %a1, ptr %v152, align 1
  ret void
}

define dso_local void @"?t10@nulls@@YAXU?$Tv@P8V1@nulls@@EAAHXZ$0A@@1@@Z"(i32 %a0) {
L0:
  %v154 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v154, align 4
  ret void
}

define dso_local void @"?f11@nulls@@YAXU?$Na@$MPEAX0A@@1@U?$Np@$MH00$MPEAX0A@@1@@Z"(i32 %a0, i8 %a1) {
L0:
  %v159 = alloca [4 x i8], align 4
  %v160 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v159, align 4
  store i8 %a1, ptr %v160, align 1
  ret void
}

define dso_local void @"?t11@nulls@@YAXU?$Tv@PEAX$0A@@1@@Z"(i32 %a0) {
L0:
  %v162 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v162, align 4
  ret void
}

define dso_local void @"?f12@nulls@@YAXU?$Na@$MP6AHXZ0A@@1@U?$Np@$MH00$MP6AHXZ0A@@1@@Z"(i32 %a0, i8 %a1) {
L0:
  %v167 = alloca [4 x i8], align 4
  %v168 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v167, align 4
  store i8 %a1, ptr %v168, align 1
  ret void
}

define dso_local void @"?t12@nulls@@YAXU?$Tv@P6AHXZ$0A@@1@@Z"(i32 %a0) {
L0:
  %v170 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v170, align 4
  ret void
}

define dso_local void @"?f13@nulls@@YAXU?$Na@$M$$T0A@@1@U?$Np@$MH00$M$$T0A@@1@@Z"(i32 %a0, i8 %a1) {
L0:
  %v175 = alloca [4 x i8], align 4
  %v176 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v175, align 4
  store i8 %a1, ptr %v176, align 1
  ret void
}

define dso_local void @"?t13@nulls@@YAXU?$Tv@$$T$0A@@1@@Z"(i32 %a0) {
L0:
  %v178 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v178, align 4
  ret void
}

define dso_local void @"?f14@nulls@@YAXU?$Na@$HA@@1@U?$Np@$MH00$HA@@1@@Z"(i32 %a0, i8 %a1) {
L0:
  %v183 = alloca [4 x i8], align 4
  %v184 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v183, align 4
  store i8 %a1, ptr %v184, align 1
  ret void
}

define dso_local void @"?t14@nulls@@YAXU?$Tv@Q8M@nulls@@EAAXXZ$HA@@1@@Z"(i32 %a0) {
L0:
  %v186 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v186, align 4
  ret void
}

define dso_local void @"?a1@autos@@YAXU?$Ap@$1?gi@autos@@3HA@1@@Z"(i8 %a0) {
L0:
  %v264 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v264, align 1
  ret void
}

define dso_local void @"?a2@autos@@YAXU?$Ap@$1?gf@autos@@YAHH@Z@1@@Z"(i8 %a0) {
L0:
  %v266 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v266, align 1
  ret void
}

define dso_local void @"?a3@autos@@YAXU?$Ap@$0A@@1@@Z"(i8 %a0) {
L0:
  %v268 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v268, align 1
  ret void
}

define dso_local void @"?a4@autos@@YAXU?$Ar@$1?gi@autos@@3HA@1@U?$Ar@$1?gf@autos@@YAHH@Z@1@@Z"(i8 %a0, i8 %a1) {
L0:
  %v270 = alloca [1 x i8], align 1
  %v271 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v270, align 1
  store i8 %a1, ptr %v271, align 1
  ret void
}

define dso_local void @"?a5@autos@@YAXU?$Ca@$MH02@1@U?$Ca@$MPEAH1?gi@autos@@3HA@1@U?$Ca@$MPEQS@autos@@H0A@@1@@Z"(i8 %a0, i8 %a1, i8 %a2) {
L0:
  %v273 = alloca [1 x i8], align 1
  %v274 = alloca [1 x i8], align 1
  %v275 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v273, align 1
  store i8 %a1, ptr %v274, align 1
  store i8 %a2, ptr %v275, align 1
  ret void
}

define dso_local void @"?a7@autos@@YAXU?$Am@$0A@@1@@Z"(i8 %a0) {
L0:
  %v277 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v277, align 1
  ret void
}

define dso_local void @"?a8@autos@@YAXU?$Co@$MH02$MI03@1@U?$Co@$S@1@@Z"(i8 %a0, i8 %a1) {
L0:
  %v279 = alloca [1 x i8], align 1
  %v280 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v279, align 1
  store i8 %a1, ptr %v280, align 1
  ret void
}

define dso_local void @"?a9@autos@@YAXU?$Af@$1?gf@autos@@YAHH@Z@1@@Z"(i8 %a0) {
L0:
  %v282 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v282, align 1
  ret void
}

define dso_local void @"?b1@autos@@YAXU?$Dx@$MH02$03@1@@Z"(i8 %a0) {
L0:
  %v289 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v289, align 1
  ret void
}

define dso_local void @"?b2@autos@@YAXU?$Tp@H$1?gi@autos@@3HA@1@U?$Tp@H$0A@@1@@Z"(i8 %a0, i8 %a1) {
L0:
  %v296 = alloca [1 x i8], align 1
  %v297 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v296, align 1
  store i8 %a1, ptr %v297, align 1
  ret void
}

define dso_local void @"?c1@autos@@YAXU?$Ap@$MPEAHC1?ga@autos@@3PAHA00@@1@U?$Ar@$MAEAHC1?ga@autos@@3PAHA00@@1@@Z"(i8 %a0, i8 %a1) {
L0:
  %v302 = alloca [1 x i8], align 1
  %v303 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v302, align 1
  store i8 %a1, ptr %v303, align 1
  ret void
}

define dso_local void @"?c2@autos@@YAXU?$Ap@$1?ga@autos@@3PAHA@1@U?$Ar@$1?ga@autos@@3PAHA@1@U?$Ca@$MPEAH1?ga@autos@@3PAHA@1@@Z"(i8 %a0, i8 %a1, i8 %a2) {
L0:
  %v307 = alloca [1 x i8], align 1
  %v308 = alloca [1 x i8], align 1
  %v309 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v307, align 1
  store i8 %a1, ptr %v308, align 1
  store i8 %a2, ptr %v309, align 1
  ret void
}

define dso_local void @"?a1@virtual_bases@@YAXU?$Na@$MPEQVb@virtual_bases@@HFBA@A@@1@@Z"(i32 %a0) {
L0:
  %v374 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v374, align 4
  ret void
}

define dso_local void @"?a2@virtual_bases@@YAXU?$Na@$MP8Vb@virtual_bases@@EAAHH@ZI?vf@12@QEAAHH@ZA@A@@1@@Z"(i32 %a0) {
L0:
  %v376 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v376, align 4
  ret void
}

define dso_local void @"?a3@virtual_bases@@YAXU?$Sv@$FBA@A@@1@@Z"(i8 %a0) {
L0:
  %v380 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v380, align 1
  ret void
}

define dso_local void @"?a4@virtual_bases@@YAXU?$Sw@$I?vf@Vb@virtual_bases@@QEAAHH@ZA@A@@1@@Z"(i8 %a0) {
L0:
  %v383 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v383, align 1
  ret void
}

define dso_local void @"?a5@virtual_bases@@YAXU?$Na@$MP8Vb@virtual_bases@@EAAXXZI??_912@$BA@AAA@A@@1@@Z"(i32 %a0) {
L0:
  %v393 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v393, align 4
  ret void
}

define dso_local void @"?a6@virtual_bases@@YAXU?$Na@$MPEQM2@virtual_bases@@H0CA@@1@U?$Na@$MP8M2@virtual_bases@@EAAHH@ZH?mf@12@QEAAHH@ZA@@1@U?$Na@$MP8M2@virtual_bases@@EAAHXZH??_912@$B7AAA@@1@U?$Na@$MPEQV2@virtual_bases@@H07@1@U?$Na@$MP8V2@virtual_bases@@EAAHXZ1??_912@$BA@AA@1@@Z"(i32 %a0, i32 %a1, i32 %a2, i32 %a3, i32 %a4) {
L0:
  %v395 = alloca [4 x i8], align 4
  %v396 = alloca [4 x i8], align 4
  %v397 = alloca [4 x i8], align 4
  %v398 = alloca [4 x i8], align 4
  %v399 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v395, align 4
  store i32 %a1, ptr %v396, align 4
  store i32 %a2, ptr %v397, align 4
  store i32 %a3, ptr %v398, align 4
  store i32 %a4, ptr %v399, align 4
  ret void
}

define dso_local void @"?a7@virtual_bases@@YAXU?$Na@$MPEQV1@virtual_bases@@H07@1@U?$Na@$MP8V1@virtual_bases@@EAAHH@Z1??_912@$BA@AA@1@@Z"(i32 %a0, i32 %a1) {
L0:
  %v401 = alloca [4 x i8], align 4
  %v402 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v401, align 4
  store i32 %a1, ptr %v402, align 4
  ret void
}

define dso_local ptr @"?run@virtual_bases@@YAPEBHAEAUW@1@@Z"(ptr %a0) {
L0:
  %v412 = alloca ptr, align 8
  store ptr %a0, ptr %v412, align 8
  %t0 = load ptr, ptr %v412, align 8
  %t1 = call ptr @"??BW@virtual_bases@@QEAAPEBHXZ"(ptr %t0)
  ret ptr %t1
}

define dso_local ptr @"?run2@virtual_bases@@YAAEAHAEAUW@1@@Z"(ptr %a0) {
L0:
  %v414 = alloca ptr, align 8
  store ptr %a0, ptr %v414, align 8
  %t0 = load ptr, ptr %v414, align 8
  %t1 = call ptr @"??BW@virtual_bases@@QEAAAEAHXZ"(ptr %t0)
  ret ptr %t1
}

define dso_local void @"?main9@two_packs@@YAXXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [1 x i8], align 1
  %m9 = alloca [1 x i8], align 1
  %m10 = alloca [1 x i8], align 1
  %m11 = alloca [1 x i8], align 1
  %m12 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  call void @"??$a@$MH00$MH01$$ZHD@two_packs@@YAXU?$P1@HD@0@@Z"(i8 %t0)
  %t1 = load i8, ptr %m1, align 1
  call void @"??$a@$S$$ZH@two_packs@@YAXU?$P1@H@0@@Z"(i8 %t1)
  %t2 = load i8, ptr %m2, align 1
  call void @"??$a@$MH00$$Z$$V@two_packs@@YAXU?$P1@$$V@0@@Z"(i8 %t2)
  %t3 = load i8, ptr %m3, align 1
  call void @"??$a@$S$$Z$$V@two_packs@@YAXU?$P1@$$V@0@@Z"(i8 %t3)
  %t4 = load i8, ptr %m4, align 1
  call void @"??$b@H$$ZD@two_packs@@YAXU?$P1@D@0@@Z"(i8 %t4)
  %t5 = load i8, ptr %m5, align 1
  call void @"??$b@$$V$$ZD@two_packs@@YAXU?$P1@D@0@@Z"(i8 %t5)
  %t6 = load i8, ptr %m6, align 1
  call void @"??$b@H$$Z$$V@two_packs@@YAXU?$P1@$$V@0@@Z"(i8 %t6)
  %t7 = load i8, ptr %m7, align 1
  call void @"??$b@$$V$$Z$$V@two_packs@@YAXU?$P1@$$V@0@@Z"(i8 %t7)
  %t8 = load i8, ptr %m8, align 1
  call void @"??$c@HJD$$Z$S$$ZHF@two_packs@@YAXU?$P1@HF@0@H@Z"(i8 %t8, i32 1)
  call void @"??$d@H$$ZHH@two_packs@@YAXHH@Z"(i32 1, i32 2)
  call void @"??$d@$$V$$ZH@two_packs@@YAXH@Z"(i32 1)
  call void @"??$d@$$V$$Z$$V@two_packs@@YAXXZ"()
  call void @"??$d@H$$Z$$V@two_packs@@YAXXZ"()
  call void @"??$e@HH$$V@two_packs@@YAXH@Z"(i32 1)
  call void @"??$e@HHD@two_packs@@YAXHD@Z"(i32 1, i8 97)
  %t9 = load i8, ptr %m9, align 1
  call void @"??$f@UQ@two_packs@@$$ZH@two_packs@@YAXU?$P1@H@0@@Z"(i8 %t9)
  %t10 = load i8, ptr %m10, align 1
  call void @"??$f@$$V$$ZH@two_packs@@YAXU?$P1@H@0@@Z"(i8 %t10)
  %t11 = load i8, ptr %m11, align 1
  call void @"??$f@UQ@two_packs@@$$Z$$V@two_packs@@YAXU?$P1@$$V@0@@Z"(i8 %t11)
  call void @"??$g@H$$ZH@two_packs@@YAXH@Z"(i32 1)
  %t12 = load i8, ptr %m12, align 1
  call void @"??$h@HHD@two_packs@@YAXU?$P1@D@0@@Z"(i8 %t12)
  call void @"??$i@HH@two_packs@@YAXHH@Z"(i32 1, i32 2)
  call void @"??$i@$$V@two_packs@@YAXXZ"()
  ret void
}

define dso_local void @"?r@two_packs@@YAXXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v498 = alloca [1 x i8], align 1
  call void @"??$m@H@?$O@H@two_packs@@QEAAXH@Z"(ptr %v498, i32 1)
  call void @"??$m@$$V@?$O@H@two_packs@@QEAAXXZ"(ptr %v498)
  call void @"??$m@H@?$O@$$V@two_packs@@QEAAXH@Z"(ptr %m0, i32 1)
  call void @"??$s@H@?$I@D@?$O@H@two_packs@@SAXH@Z"(i32 1)
  call void @"??$n@HH@?$O@H@two_packs@@QEAAXHH@Z"(ptr %v498, i32 1, i32 2)
  ret void
}

define dso_local i32 @"?d1@before_deduced@@YAHAEAUS@1@@Z"(ptr %a0) {
L0:
  %v509 = alloca ptr, align 8
  store ptr %a0, ptr %v509, align 8
  %t0 = load ptr, ptr %v509, align 8
  %t1 = call i32 @"??$a1@$MPEQS@before_deduced@@H0A@$MPEQ12@H03U12@@before_deduced@@YAHAEAUS@0@@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?d2@before_deduced@@YAHAEAUS@1@@Z"(ptr %a0) {
L0:
  %v511 = alloca ptr, align 8
  store ptr %a0, ptr %v511, align 8
  %t0 = load ptr, ptr %v511, align 8
  %t1 = call i32 @"??$a1@$MPEQS@before_deduced@@H0A@U12@@before_deduced@@YAHAEAUS@0@@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?d3@before_deduced@@YAHAEAUS@1@@Z"(ptr %a0) {
L0:
  %v518 = alloca ptr, align 8
  store ptr %a0, ptr %v518, align 8
  %t0 = load ptr, ptr %v518, align 8
  %t1 = call i32 @"??$a2@$MPEQS@before_deduced@@H0A@$MPEQ12@H03U12@@before_deduced@@YAHAEAUS@0@@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?d4@before_deduced@@YAHAEAUS@1@@Z"(ptr %a0) {
L0:
  %v524 = alloca ptr, align 8
  store ptr %a0, ptr %v524, align 8
  %t0 = load ptr, ptr %v524, align 8
  %t1 = call i32 @"??$a3@$MPEQS@before_deduced@@H0A@$MPEQ12@H03@before_deduced@@YAHAEAUS@0@@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?d5@before_deduced@@YAHAEAUS@1@@Z"(ptr %a0) {
L0:
  %v533 = alloca ptr, align 8
  store ptr %a0, ptr %v533, align 8
  %t0 = load ptr, ptr %v533, align 8
  %t1 = call i32 @"??$a4@$MPEAH1?g@before_deduced@@3HAUS@2@@before_deduced@@YAHAEAUS@0@@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?d6@before_deduced@@YAHAEAUS@1@@Z"(ptr %a0) {
L0:
  %v535 = alloca ptr, align 8
  store ptr %a0, ptr %v535, align 8
  %t0 = load ptr, ptr %v535, align 8
  %t1 = call i32 @"??$a4@$MP6AHXZ1?f@before_deduced@@YAHXZUS@2@@before_deduced@@YAHAEAUS@0@@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?d7@before_deduced@@YAHAEAUS@1@@Z"(ptr %a0) {
L0:
  %v537 = alloca ptr, align 8
  store ptr %a0, ptr %v537, align 8
  %t0 = load ptr, ptr %v537, align 8
  %t1 = call i32 @"??$a4@$MP6AHXZ1?f@before_deduced@@YAHXZ$MH00$MPEAH1?g@2@3HAUS@2@@before_deduced@@YAHAEAUS@0@@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?d8@before_deduced@@YAHAEAUS@1@@Z"(ptr %a0) {
L0:
  %v539 = alloca ptr, align 8
  store ptr %a0, ptr %v539, align 8
  %t0 = load ptr, ptr %v539, align 8
  %t1 = call i32 @"??$a4@$M$$T0A@$MH00$MH01US@before_deduced@@@before_deduced@@YAHAEAUS@0@@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?e1@before_deduced@@YAHAEAUS@1@@Z"(ptr %a0) {
L0:
  %v546 = alloca ptr, align 8
  store ptr %a0, ptr %v546, align 8
  %t0 = load ptr, ptr %v546, align 8
  %t1 = call i32 @"??$a5@$0A@US@before_deduced@@@before_deduced@@YAHAEAUS@0@@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?e2@before_deduced@@YAHAEAUS@1@@Z"(ptr %a0) {
L0:
  %v553 = alloca ptr, align 8
  store ptr %a0, ptr %v553, align 8
  %t0 = load ptr, ptr %v553, align 8
  %t1 = call i32 @"??$a6@$MPEQS@before_deduced@@H0A@$MPEQ12@H03U12@@before_deduced@@YA?A_PAEAUS@0@@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?e3@before_deduced@@YAHAEAUS@1@@Z"(ptr %a0) {
L0:
  %v565 = alloca ptr, align 8
  store ptr %a0, ptr %v565, align 8
  %t0 = load ptr, ptr %v565, align 8
  %t1 = call i32 @"??$a7@UQ@before_deduced@@U12@US@2@@before_deduced@@YAHAEAUS@0@@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?e4@before_deduced@@YAHAEAUS@1@@Z"(ptr %a0) {
L0:
  %v575 = alloca ptr, align 8
  store ptr %a0, ptr %v575, align 8
  %t0 = load ptr, ptr %v575, align 8
  %t1 = call i32 @"??$a8@$2UL@before_deduced@@H00@$2U12@H01@US@2@@before_deduced@@YAHAEAUS@0@@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?e5@before_deduced@@YAHAEAUS@1@@Z"(ptr %a0) {
L0:
  %v577 = alloca ptr, align 8
  store ptr %a0, ptr %v577, align 8
  %t0 = load ptr, ptr %v577, align 8
  %t1 = call i32 @"??$a8@$2UL@before_deduced@@H00@$2U12@H01@US@2@@before_deduced@@YAHAEAUS@0@@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?h@before_deduced@@YAHD@Z"(i8 %a0) {
L0:
  %v579 = alloca i8, align 1
  store i8 %a0, ptr %v579, align 1
  ret i32 1
}

define dso_local i32 @"?h@before_deduced@@YAHH@Z"(i32 %a0) {
L0:
  %v581 = alloca i32, align 4
  store i32 %a0, ptr %v581, align 4
  ret i32 2
}

define dso_local i32 @"?e6@before_deduced@@YAHAEAUS@1@@Z"(ptr %a0) {
L0:
  %v589 = alloca ptr, align 8
  store ptr %a0, ptr %v589, align 8
  %t0 = load ptr, ptr %v589, align 8
  %t1 = call i32 @"??$a9@$1?h@before_deduced@@YAHH@Z$1?12@YAHH@ZUS@2@@before_deduced@@YAHAEAUS@0@@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?e8@before_deduced@@YAHAEAUS@1@@Z"(ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %v601 = alloca ptr, align 8
  store ptr %a0, ptr %v601, align 8
  %t0 = load ptr, ptr %v601, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t0, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 4
  %t2 = call i32 @"??$b1@$2UL@before_deduced@@H00@$2U12@H01@US@2@@before_deduced@@YAHUS@0@@Z"(i64 %t1)
  %t3 = load ptr, ptr %v601, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %t3, i64 8, i1 false)
  %t4 = load i64, ptr %m1, align 4
  %t5 = call i32 @"??$b1@$2UL@before_deduced@@H00@$2U12@H01@US@2@@before_deduced@@YAHUS@0@@Z"(i64 %t4)
  %t6 = add nsw i32 %t2, %t5
  %t7 = load ptr, ptr %v601, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %t7, i64 8, i1 false)
  %t8 = load i64, ptr %m2, align 4
  %t9 = call i32 @"??$b1@$SUS@before_deduced@@@before_deduced@@YAHUS@0@@Z"(i64 %t8)
  %t10 = add nsw i32 %t6, %t9
  ret i32 %t10
}

define dso_local i32 @"?e9@before_deduced@@YAHAEAUS@1@@Z"(ptr %a0) {
L0:
  %v606 = alloca ptr, align 8
  store ptr %a0, ptr %v606, align 8
  %t0 = call i32 @"??$b2@$2UL@before_deduced@@H00@$2U12@H01@@before_deduced@@YAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?f2@before_deduced@@YAHAEAUS@1@@Z"(ptr %a0) {
L0:
  %v608 = alloca ptr, align 8
  store ptr %a0, ptr %v608, align 8
  %t0 = load ptr, ptr %v608, align 8
  %t1 = call i32 @"??$a10@$2UL@before_deduced@@H01@US@2@@before_deduced@@YAHAEAUS@0@@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?f3@before_deduced@@YAHAEAUS@1@@Z"(ptr %a0) {
L0:
  %v610 = alloca ptr, align 8
  store ptr %a0, ptr %v610, align 8
  %t0 = load ptr, ptr %v610, align 8
  %t1 = call i32 @"??$a10@$MNBDPPIAAAAAAAAAAAA@US@before_deduced@@@before_deduced@@YAHAEAUS@0@@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local void @"?u1@written_parameters@@YAXP6AXQEAHPEIAD@Z@Z"(ptr %a0) {
L0:
  %v634 = alloca ptr, align 8
  store ptr %a0, ptr %v634, align 8
  %t0 = load ptr, ptr %v634, align 8
  call void @"??$tk2@P6AXPEAHPEAD@Z@written_parameters@@YAXP6AXPEAHPEAD@Z@Z"(ptr %t0)
  %t1 = load ptr, ptr %v634, align 8
  call void @"??$tk2@P6AXPEAHPEAD@Z@written_parameters@@YAXP6AXPEAHPEAD@Z@Z"(ptr %t1)
  ret void
}

define dso_local void @"?k1@written_parameters@@YAXU?$X@P6AXPEAHPEAD@Z@1@@Z"(i8 %a0) {
L0:
  %v648 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v648, align 1
  ret void
}

define dso_local void @"?k2@written_parameters@@YAXP6AXPEAHPEAD@Z@Z"(ptr %a0) {
L0:
  %v650 = alloca ptr, align 8
  store ptr %a0, ptr %v650, align 8
  ret void
}

define dso_local void @"?k3@written_parameters@@YAXP6AXQEAHPEIAD@Z@Z"(ptr %a0) {
L0:
  %v652 = alloca ptr, align 8
  store ptr %a0, ptr %v652, align 8
  ret void
}

define dso_local void @"?k4@written_parameters@@YAXPEAP6AXQEAHPEIAD@ZAEAP6AX01@ZPEQS@1@P6AX01@Z@Z"(ptr %a0, ptr %a1, i32 %a2) {
L0:
  %v654 = alloca ptr, align 8
  %v655 = alloca ptr, align 8
  %v656 = alloca i32, align 4
  store ptr %a0, ptr %v654, align 8
  store ptr %a1, ptr %v655, align 8
  store i32 %a2, ptr %v656, align 4
  ret void
}

define dso_local void @"?k5@written_parameters@@YAXP8S@1@EAAXQEAH@Z@Z"(ptr %a0) {
L0:
  %v659 = alloca ptr, align 8
  store ptr %a0, ptr %v659, align 8
  ret void
}

define dso_local void @"?k7@written_parameters@@YAXAEAP6AXPEAHPEAD@Z@Z"(ptr %a0) {
L0:
  %v669 = alloca ptr, align 8
  store ptr %a0, ptr %v669, align 8
  ret void
}

define dso_local void @"?k8@written_parameters@@YAXP6AHQEAH@Z@Z"(ptr %a0) {
L0:
  %v671 = alloca ptr, align 8
  store ptr %a0, ptr %v671, align 8
  ret void
}

define dso_local void @"?k9@written_parameters@@YAXP6AXQEAHPEIAD@Z@Z"(ptr %a0) {
L0:
  %v673 = alloca ptr, align 8
  store ptr %a0, ptr %v673, align 8
  ret void
}

define dso_local void @"?k11@written_parameters@@YAXP6AXQEAHPEIAD@Z@Z"(ptr %a0) {
L0:
  %v676 = alloca ptr, align 8
  store ptr %a0, ptr %v676, align 8
  ret void
}

define dso_local void @"?u2@written_parameters@@YAXXZ"() {
L0:
  call void @"??$t1@H@written_parameters@@YAXPEAHP6AXQEAHPEIAD@Z@Z"(ptr null, ptr null)
  ret void
}

define dso_local void @"?u3@written_parameters@@YAXXZ"() {
L0:
  call void @"??$t2@PEAH@written_parameters@@YAXP6AXQEAH@Z@Z"(ptr null)
  ret void
}

define dso_local void @"?u4@written_parameters@@YAXXZ"() {
L0:
  call void @"??$t3@H@written_parameters@@YAXP6AXQEAH@ZH@Z"(ptr null, i32 0)
  ret void
}

define dso_local void @"?k12@written_parameters@@YAXP6AXP6AXQEAHPEIAD@Z@Z@Z"(ptr %a0) {
L0:
  %v698 = alloca ptr, align 8
  store ptr %a0, ptr %v698, align 8
  ret void
}

define dso_local void @"?k13@written_parameters@@YAXP6AXQ6AXQEAHPEIAD@Z@Z@Z"(ptr %a0) {
L0:
  %v701 = alloca ptr, align 8
  store ptr %a0, ptr %v701, align 8
  ret void
}

define dso_local void @"?k14@written_parameters@@YAXQ6AXQEAH@Z@Z"(ptr %a0) {
L0:
  %v704 = alloca ptr, align 8
  store ptr %a0, ptr %v704, align 8
  ret void
}

define dso_local void @"?k15@written_parameters@@YAXHP6AXQEAH@Z11@Z"(i32 %a0, ptr %a1, ptr %a2, ptr %a3) {
L0:
  %v706 = alloca i32, align 4
  %v708 = alloca ptr, align 8
  %v710 = alloca ptr, align 8
  %v712 = alloca ptr, align 8
  store i32 %a0, ptr %v706, align 4
  store ptr %a1, ptr %v708, align 8
  store ptr %a2, ptr %v710, align 8
  store ptr %a3, ptr %v712, align 8
  ret void
}

define dso_local ptr @"?k16@written_parameters@@YAP6AXQEAHPEIAD@ZXZ"() {
L0:
  ret ptr null
}

define dso_local ptr @"?u5@written_parameters@@YAP6AXQEAHPEIAD@ZUY@1@@Z"(i8 %a0) {
L0:
  %v718 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v718, align 1
  %t0 = call ptr @"??BY@written_parameters@@QEAAP6AXQEAHPEIAD@ZXZ"(ptr %v718)
  ret ptr %t0
}

define dso_local void @"?u6@written_parameters@@YAXXZ"() {
L0:
  call void @"??$t4@P6AXPEAHPEAD@ZP6AX01@Z@written_parameters@@YAXP6AXPEAHPEAD@Z2@Z"(ptr null, ptr null)
  ret void
}

define dso_local void @"?u7@written_parameters@@YAXXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  call void @"??$q@P6AXPEAHPEAD@Z@?$Z@P6AXPEAHPEAD@Z@written_parameters@@QEAAXP6AXPEAHPEAD@Z22@Z"(ptr %m0, ptr null, ptr null, ptr null)
  ret void
}

define dso_local void @"?k17@written_parameters@@YAXP6AXHQEBHP6AXQEAH@Z@Z@Z"(ptr %a0) {
L0:
  %v740 = alloca ptr, align 8
  store ptr %a0, ptr %v740, align 8
  ret void
}

define dso_local void @"?u8@written_parameters@@YAXXZ"() {
L0:
  store ptr null, ptr @"??$vt@P6AXPEAHPEAD@Z@written_parameters@@3P6AXPEAHPEAD@ZEA", align 8
  ret void
}

define dso_local void @"?k18@written_parameters@@YAXQ6AXQEAHPEIAD@Z@Z"(ptr %a0) {
L0:
  %v750 = alloca ptr, align 8
  store ptr %a0, ptr %v750, align 8
  ret void
}

define dso_local void @"?k20@written_parameters@@YAXAEAY02P6AXQEAHPEIAD@Z@Z"(ptr %a0) {
L0:
  %v752 = alloca ptr, align 8
  store ptr %a0, ptr %v752, align 8
  ret void
}

define dso_local void @"?k21@written_parameters@@YAXP6AXQEAHPEIAD@Z@Z"(ptr %a0) {
L0:
  %v755 = alloca ptr, align 8
  store ptr %a0, ptr %v755, align 8
  ret void
}

define dso_local void @"?k22@written_parameters@@YAXPEDS6AXQEAHPEIAD@Z@Z"(ptr %a0) {
L0:
  %v757 = alloca ptr, align 8
  store ptr %a0, ptr %v757, align 8
  ret void
}

define dso_local void @"?r1@conversions@@YAXAEAUW@1@@Z"(ptr %a0) {
L0:
  %v765 = alloca ptr, align 8
  store ptr %a0, ptr %v765, align 8
  %t0 = load ptr, ptr %v765, align 8
  %t1 = call ptr @"??BW@conversions@@QEAAPEBHXZ"(ptr %t0)
  ret void
}

define dso_local void @"?r2@conversions@@YAXAEAUW@1@@Z"(ptr %a0) {
L0:
  %v767 = alloca ptr, align 8
  store ptr %a0, ptr %v767, align 8
  %t0 = load ptr, ptr %v767, align 8
  %t1 = call ptr @"??BW@conversions@@QEAAPEBHXZ"(ptr %t0)
  ret void
}

define dso_local void @"?r3@conversions@@YAXAEAUW@1@@Z"(ptr %a0) {
L0:
  %v769 = alloca ptr, align 8
  store ptr %a0, ptr %v769, align 8
  %t0 = load ptr, ptr %v769, align 8
  %t1 = call ptr @"??BW@conversions@@QEAAPEBHXZ"(ptr %t0)
  ret void
}

define dso_local void @"?r4@conversions@@YAXAEAUX@1@@Z"(ptr %a0) {
L0:
  %v776 = alloca ptr, align 8
  store ptr %a0, ptr %v776, align 8
  %t0 = load ptr, ptr %v776, align 8
  %t1 = call ptr @"??BX@conversions@@QEAAPEBHXZ"(ptr %t0)
  ret void
}

define dso_local void @"?r5@conversions@@YAXAEAUX@1@@Z"(ptr %a0) {
L0:
  %v778 = alloca ptr, align 8
  store ptr %a0, ptr %v778, align 8
  %t0 = load ptr, ptr %v778, align 8
  %t1 = call ptr @"??BX@conversions@@QEAAPEBHXZ"(ptr %t0)
  ret void
}

define dso_local void @"?r6@conversions@@YAXAEAUX@1@@Z"(ptr %a0) {
L0:
  %v780 = alloca ptr, align 8
  %v782 = alloca ptr, align 8
  store ptr %a0, ptr %v780, align 8
  %t0 = load ptr, ptr %v780, align 8
  %t1 = call ptr @"??BX@conversions@@QEAAPEBHXZ"(ptr %t0)
  store ptr %t1, ptr %v782, align 8
  ret void
}

define dso_local void @"?r7@conversions@@YAXAEAUY@1@@Z"(ptr %a0) {
L0:
  %v787 = alloca ptr, align 8
  store ptr %a0, ptr %v787, align 8
  %t0 = load ptr, ptr %v787, align 8
  %t1 = call ptr @"??BY@conversions@@QEAAPEBHXZ"(ptr %t0)
  ret void
}

define dso_local void @"?r8@conversions@@YAXAEAUY@1@@Z"(ptr %a0) {
L0:
  %v789 = alloca ptr, align 8
  store ptr %a0, ptr %v789, align 8
  %t0 = load ptr, ptr %v789, align 8
  %t1 = call ptr @"??BY@conversions@@QEAAPEBHXZ"(ptr %t0)
  ret void
}

define dso_local i32 @"?r9@conversions@@YAHAEAUZ@1@@Z"(ptr %a0) {
L0:
  %v796 = alloca ptr, align 8
  store ptr %a0, ptr %v796, align 8
  %t0 = load ptr, ptr %v796, align 8
  %t1 = call i16 @"??BZ@conversions@@QEAAFXZ"(ptr %t0)
  %t2 = load ptr, ptr %v796, align 8
  %t3 = call i16 @"??BZ@conversions@@QEAAFXZ"(ptr %t2)
  %t4 = sext i16 %t1 to i32
  %t5 = sext i16 %t3 to i32
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define dso_local ptr @"?r10@conversions@@YAPEAHAEAU?$Q@H@1@@Z"(ptr %a0) {
L0:
  %v803 = alloca ptr, align 8
  store ptr %a0, ptr %v803, align 8
  %t0 = load ptr, ptr %v803, align 8
  %t1 = call ptr @"??B?$Q@H@conversions@@QEAAPEAHXZ"(ptr %t0)
  ret ptr %t1
}

define dso_local ptr @"?r11@conversions@@YAPEAHAEAU?$Q@H@1@@Z"(ptr %a0) {
L0:
  %v805 = alloca ptr, align 8
  store ptr %a0, ptr %v805, align 8
  %t0 = load ptr, ptr %v805, align 8
  %t1 = call ptr @"??B?$Q@H@conversions@@QEAAPEAHXZ"(ptr %t0)
  ret ptr %t1
}

define dso_local double @"?s1@conversions@@YANAEAUM@1@@Z"(ptr %a0) {
L0:
  %v812 = alloca ptr, align 8
  store ptr %a0, ptr %v812, align 8
  %t0 = load ptr, ptr %v812, align 8
  %t1 = call double @"??BM@conversions@@QEAANXZ"(ptr %t0)
  %t2 = load ptr, ptr %v812, align 8
  %t3 = call double @"??BM@conversions@@QEAANXZ"(ptr %t2)
  %t4 = fadd double %t1, %t3
  ret double %t4
}

define dso_local ptr @"?s2@conversions@@YAPEAHAEAUM@1@@Z"(ptr %a0) {
L0:
  %v814 = alloca ptr, align 8
  store ptr %a0, ptr %v814, align 8
  %t0 = load ptr, ptr %v814, align 8
  %t1 = call ptr @"??BM@conversions@@QEAAPEAHXZ"(ptr %t0)
  ret ptr %t1
}

define dso_local i32 @"?s3@conversions@@YAHAEAUM@1@@Z"(ptr %a0) {
L0:
  %v816 = alloca ptr, align 8
  store ptr %a0, ptr %v816, align 8
  %t0 = load ptr, ptr %v816, align 8
  %t1 = call i32 @"??BM@conversions@@QEAAHXZ"(ptr %t0)
  ret i32 %t1
}

define dso_local ptr @"?s4@conversions@@YAP8M@1@EAANXZXZ"() {
L0:
  ret ptr @"??BM@conversions@@QEAANXZ"
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  ret i32 0
}

define linkonce_odr dso_local ptr @"??BW@virtual_bases@@QEAAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr null
}

$"??BW@virtual_bases@@QEAAPEBHXZ" = comdat any

define linkonce_odr dso_local ptr @"??BW@virtual_bases@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?i@?1???BW@virtual_bases@@QEAAAEAHXZ@4HA"
}

$"??BW@virtual_bases@@QEAAAEAHXZ" = comdat any

define linkonce_odr dso_local void @"??$a@$MH00$MH01$$ZHD@two_packs@@YAXU?$P1@HD@0@@Z"(i8 %a0) comdat {
L0:
  %v423 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v423, align 1
  ret void
}

$"??$a@$MH00$MH01$$ZHD@two_packs@@YAXU?$P1@HD@0@@Z" = comdat any

define linkonce_odr dso_local void @"??$a@$S$$ZH@two_packs@@YAXU?$P1@H@0@@Z"(i8 %a0) comdat {
L0:
  %v423 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v423, align 1
  ret void
}

$"??$a@$S$$ZH@two_packs@@YAXU?$P1@H@0@@Z" = comdat any

define linkonce_odr dso_local void @"??$a@$MH00$$Z$$V@two_packs@@YAXU?$P1@$$V@0@@Z"(i8 %a0) comdat {
L0:
  %v423 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v423, align 1
  ret void
}

$"??$a@$MH00$$Z$$V@two_packs@@YAXU?$P1@$$V@0@@Z" = comdat any

define linkonce_odr dso_local void @"??$a@$S$$Z$$V@two_packs@@YAXU?$P1@$$V@0@@Z"(i8 %a0) comdat {
L0:
  %v423 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v423, align 1
  ret void
}

$"??$a@$S$$Z$$V@two_packs@@YAXU?$P1@$$V@0@@Z" = comdat any

define linkonce_odr dso_local void @"??$b@H$$ZD@two_packs@@YAXU?$P1@D@0@@Z"(i8 %a0) comdat {
L0:
  %v428 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v428, align 1
  ret void
}

$"??$b@H$$ZD@two_packs@@YAXU?$P1@D@0@@Z" = comdat any

define linkonce_odr dso_local void @"??$b@$$V$$ZD@two_packs@@YAXU?$P1@D@0@@Z"(i8 %a0) comdat {
L0:
  %v428 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v428, align 1
  ret void
}

$"??$b@$$V$$ZD@two_packs@@YAXU?$P1@D@0@@Z" = comdat any

define linkonce_odr dso_local void @"??$b@H$$Z$$V@two_packs@@YAXU?$P1@$$V@0@@Z"(i8 %a0) comdat {
L0:
  %v428 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v428, align 1
  ret void
}

$"??$b@H$$Z$$V@two_packs@@YAXU?$P1@$$V@0@@Z" = comdat any

define linkonce_odr dso_local void @"??$b@$$V$$Z$$V@two_packs@@YAXU?$P1@$$V@0@@Z"(i8 %a0) comdat {
L0:
  %v428 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v428, align 1
  ret void
}

$"??$b@$$V$$Z$$V@two_packs@@YAXU?$P1@$$V@0@@Z" = comdat any

define linkonce_odr dso_local void @"??$c@HJD$$Z$S$$ZHF@two_packs@@YAXU?$P1@HF@0@H@Z"(i8 %a0, i32 %a1) comdat {
L0:
  %v435 = alloca [1 x i8], align 1
  %v436 = alloca i32, align 4
  store i8 %a0, ptr %v435, align 1
  store i32 %a1, ptr %v436, align 4
  ret void
}

$"??$c@HJD$$Z$S$$ZHF@two_packs@@YAXU?$P1@HF@0@H@Z" = comdat any

define linkonce_odr dso_local void @"??$d@H$$ZHH@two_packs@@YAXHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v821 = alloca i32, align 4
  %v822 = alloca i32, align 4
  store i32 %a0, ptr %v821, align 4
  store i32 %a1, ptr %v822, align 4
  ret void
}

$"??$d@H$$ZHH@two_packs@@YAXHH@Z" = comdat any

define linkonce_odr dso_local void @"??$d@$$V$$ZH@two_packs@@YAXH@Z"(i32 %a0) comdat {
L0:
  %v821 = alloca i32, align 4
  store i32 %a0, ptr %v821, align 4
  ret void
}

$"??$d@$$V$$ZH@two_packs@@YAXH@Z" = comdat any

define linkonce_odr dso_local void @"??$d@$$V$$Z$$V@two_packs@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$d@$$V$$Z$$V@two_packs@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$d@H$$Z$$V@two_packs@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$d@H$$Z$$V@two_packs@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$e@HH$$V@two_packs@@YAXH@Z"(i32 %a0) comdat {
L0:
  %v445 = alloca i32, align 4
  store i32 %a0, ptr %v445, align 4
  ret void
}

$"??$e@HH$$V@two_packs@@YAXH@Z" = comdat any

define linkonce_odr dso_local void @"??$e@HHD@two_packs@@YAXHD@Z"(i32 %a0, i8 %a1) comdat {
L0:
  %v445 = alloca i32, align 4
  %v821 = alloca i8, align 1
  store i32 %a0, ptr %v445, align 4
  store i8 %a1, ptr %v821, align 1
  ret void
}

$"??$e@HHD@two_packs@@YAXHD@Z" = comdat any

define linkonce_odr dso_local void @"??$f@UQ@two_packs@@$$ZH@two_packs@@YAXU?$P1@H@0@@Z"(i8 %a0) comdat {
L0:
  %v454 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v454, align 1
  ret void
}

$"??$f@UQ@two_packs@@$$ZH@two_packs@@YAXU?$P1@H@0@@Z" = comdat any

define linkonce_odr dso_local void @"??$f@$$V$$ZH@two_packs@@YAXU?$P1@H@0@@Z"(i8 %a0) comdat {
L0:
  %v454 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v454, align 1
  ret void
}

$"??$f@$$V$$ZH@two_packs@@YAXU?$P1@H@0@@Z" = comdat any

define linkonce_odr dso_local void @"??$f@UQ@two_packs@@$$Z$$V@two_packs@@YAXU?$P1@$$V@0@@Z"(i8 %a0) comdat {
L0:
  %v454 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v454, align 1
  ret void
}

$"??$f@UQ@two_packs@@$$Z$$V@two_packs@@YAXU?$P1@$$V@0@@Z" = comdat any

define linkonce_odr dso_local void @"??$g@H$$ZH@two_packs@@YAXH@Z"(i32 %a0) comdat {
L0:
  %v821 = alloca i32, align 4
  store i32 %a0, ptr %v821, align 4
  ret void
}

$"??$g@H$$ZH@two_packs@@YAXH@Z" = comdat any

define linkonce_odr dso_local void @"??$h@HHD@two_packs@@YAXU?$P1@D@0@@Z"(i8 %a0) comdat {
L0:
  %v469 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v469, align 1
  ret void
}

$"??$h@HHD@two_packs@@YAXU?$P1@D@0@@Z" = comdat any

define linkonce_odr dso_local void @"??$i@HH@two_packs@@YAXHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v821 = alloca i32, align 4
  %v822 = alloca i32, align 4
  store i32 %a0, ptr %v821, align 4
  store i32 %a1, ptr %v822, align 4
  ret void
}

$"??$i@HH@two_packs@@YAXHH@Z" = comdat any

define linkonce_odr dso_local void @"??$i@$$V@two_packs@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$i@$$V@two_packs@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$m@H@?$O@H@two_packs@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v821 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v821, align 4
  ret void
}

$"??$m@H@?$O@H@two_packs@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local void @"??$m@$$V@?$O@H@two_packs@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"??$m@$$V@?$O@H@two_packs@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"??$m@H@?$O@$$V@two_packs@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v821 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v821, align 4
  ret void
}

$"??$m@H@?$O@$$V@two_packs@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local void @"??$s@H@?$I@D@?$O@H@two_packs@@SAXH@Z"(i32 %a0) comdat {
L0:
  %v821 = alloca i32, align 4
  store i32 %a0, ptr %v821, align 4
  ret void
}

$"??$s@H@?$I@D@?$O@H@two_packs@@SAXH@Z" = comdat any

define linkonce_odr dso_local void @"??$n@HH@?$O@H@two_packs@@QEAAXHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v821 = alloca i32, align 4
  %v822 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v821, align 4
  store i32 %a1, ptr %v822, align 4
  ret void
}

$"??$n@HH@?$O@H@two_packs@@QEAAXHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$a1@$MPEQS@before_deduced@@H0A@$MPEQ12@H03U12@@before_deduced@@YAHAEAUS@0@@Z"(ptr %a0) comdat {
L0:
  %v505 = alloca ptr, align 8
  store ptr %a0, ptr %v505, align 8
  ret i32 1
}

$"??$a1@$MPEQS@before_deduced@@H0A@$MPEQ12@H03U12@@before_deduced@@YAHAEAUS@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$a1@$MPEQS@before_deduced@@H0A@U12@@before_deduced@@YAHAEAUS@0@@Z"(ptr %a0) comdat {
L0:
  %v505 = alloca ptr, align 8
  store ptr %a0, ptr %v505, align 8
  ret i32 1
}

$"??$a1@$MPEQS@before_deduced@@H0A@U12@@before_deduced@@YAHAEAUS@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$a2@$MPEQS@before_deduced@@H0A@$MPEQ12@H03U12@@before_deduced@@YAHAEAUS@0@@Z"(ptr %a0) comdat {
L0:
  %v515 = alloca ptr, align 8
  store ptr %a0, ptr %v515, align 8
  ret i32 1
}

$"??$a2@$MPEQS@before_deduced@@H0A@$MPEQ12@H03U12@@before_deduced@@YAHAEAUS@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$a3@$MPEQS@before_deduced@@H0A@$MPEQ12@H03@before_deduced@@YAHAEAUS@0@@Z"(ptr %a0) comdat {
L0:
  %v521 = alloca ptr, align 8
  store ptr %a0, ptr %v521, align 8
  ret i32 1
}

$"??$a3@$MPEQS@before_deduced@@H0A@$MPEQ12@H03@before_deduced@@YAHAEAUS@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$a4@$MPEAH1?g@before_deduced@@3HAUS@2@@before_deduced@@YAHAEAUS@0@@Z"(ptr %a0) comdat {
L0:
  %v530 = alloca ptr, align 8
  store ptr %a0, ptr %v530, align 8
  ret i32 1
}

$"??$a4@$MPEAH1?g@before_deduced@@3HAUS@2@@before_deduced@@YAHAEAUS@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$a4@$MP6AHXZ1?f@before_deduced@@YAHXZUS@2@@before_deduced@@YAHAEAUS@0@@Z"(ptr %a0) comdat {
L0:
  %v530 = alloca ptr, align 8
  store ptr %a0, ptr %v530, align 8
  ret i32 1
}

$"??$a4@$MP6AHXZ1?f@before_deduced@@YAHXZUS@2@@before_deduced@@YAHAEAUS@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$a4@$MP6AHXZ1?f@before_deduced@@YAHXZ$MH00$MPEAH1?g@2@3HAUS@2@@before_deduced@@YAHAEAUS@0@@Z"(ptr %a0) comdat {
L0:
  %v530 = alloca ptr, align 8
  store ptr %a0, ptr %v530, align 8
  ret i32 1
}

$"??$a4@$MP6AHXZ1?f@before_deduced@@YAHXZ$MH00$MPEAH1?g@2@3HAUS@2@@before_deduced@@YAHAEAUS@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$a4@$M$$T0A@$MH00$MH01US@before_deduced@@@before_deduced@@YAHAEAUS@0@@Z"(ptr %a0) comdat {
L0:
  %v530 = alloca ptr, align 8
  store ptr %a0, ptr %v530, align 8
  ret i32 1
}

$"??$a4@$M$$T0A@$MH00$MH01US@before_deduced@@@before_deduced@@YAHAEAUS@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$a5@$0A@US@before_deduced@@@before_deduced@@YAHAEAUS@0@@Z"(ptr %a0) comdat {
L0:
  %v543 = alloca ptr, align 8
  store ptr %a0, ptr %v543, align 8
  ret i32 1
}

$"??$a5@$0A@US@before_deduced@@@before_deduced@@YAHAEAUS@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$a6@$MPEQS@before_deduced@@H0A@$MPEQ12@H03U12@@before_deduced@@YA?A_PAEAUS@0@@Z"(ptr %a0) comdat {
L0:
  %v550 = alloca ptr, align 8
  store ptr %a0, ptr %v550, align 8
  %t0 = load ptr, ptr %v550, align 8
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 0, %t3
  %t5 = load ptr, ptr %v550, align 8
  %t6 = sext i32 4 to i64
  %t7 = getelementptr inbounds i8, ptr %t5, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t4, %t8
  ret i32 %t9
}

$"??$a6@$MPEQS@before_deduced@@H0A@$MPEQ12@H03U12@@before_deduced@@YA?A_PAEAUS@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$a7@UQ@before_deduced@@U12@US@2@@before_deduced@@YAHAEAUS@0@@Z"(ptr %a0) comdat {
L0:
  %v562 = alloca ptr, align 8
  store ptr %a0, ptr %v562, align 8
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$a7@UQ@before_deduced@@U12@US@2@@before_deduced@@YAHAEAUS@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$a8@$2UL@before_deduced@@H00@$2U12@H01@US@2@@before_deduced@@YAHAEAUS@0@@Z"(ptr %a0) comdat {
L0:
  %v572 = alloca ptr, align 8
  store ptr %a0, ptr %v572, align 8
  %t0 = load i32, ptr @"??__N2UL@before_deduced@@H00@@", align 4
  %t1 = add nsw i32 0, %t0
  %t2 = load i32, ptr @"??__N2UL@before_deduced@@H01@@", align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$a8@$2UL@before_deduced@@H00@$2U12@H01@US@2@@before_deduced@@YAHAEAUS@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$a9@$1?h@before_deduced@@YAHH@Z$1?12@YAHH@ZUS@2@@before_deduced@@YAHAEAUS@0@@Z"(ptr %a0) comdat {
L0:
  %v586 = alloca ptr, align 8
  store ptr %a0, ptr %v586, align 8
  %t0 = call i32 @"?h@before_deduced@@YAHH@Z"(i32 1)
  %t1 = add nsw i32 0, %t0
  %t2 = call i32 @"?h@before_deduced@@YAHH@Z"(i32 1)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$a9@$1?h@before_deduced@@YAHH@Z$1?12@YAHH@ZUS@2@@before_deduced@@YAHAEAUS@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$b1@$2UL@before_deduced@@H00@$2U12@H01@US@2@@before_deduced@@YAHUS@0@@Z"(i64 %a0) comdat {
L0:
  %v597 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v597, align 4
  %t0 = load i32, ptr @"??__N2UL@before_deduced@@H00@@", align 4
  %t1 = add nsw i32 0, %t0
  %t2 = load i32, ptr @"??__N2UL@before_deduced@@H01@@", align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$b1@$2UL@before_deduced@@H00@$2U12@H01@US@2@@before_deduced@@YAHUS@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$b1@$SUS@before_deduced@@@before_deduced@@YAHUS@0@@Z"(i64 %a0) comdat {
L0:
  %v597 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v597, align 4
  ret i32 0
}

$"??$b1@$SUS@before_deduced@@@before_deduced@@YAHUS@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$b2@$2UL@before_deduced@@H00@$2U12@H01@@before_deduced@@YAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"??__N2UL@before_deduced@@H00@@", align 4
  %t1 = add nsw i32 0, %t0
  %t2 = load i32, ptr @"??__N2UL@before_deduced@@H01@@", align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$b2@$2UL@before_deduced@@H00@$2U12@H01@@before_deduced@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$a10@$2UL@before_deduced@@H01@US@2@@before_deduced@@YAHAEAUS@0@@Z"(ptr %a0) comdat {
L0:
  %v593 = alloca ptr, align 8
  store ptr %a0, ptr %v593, align 8
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$a10@$2UL@before_deduced@@H01@US@2@@before_deduced@@YAHAEAUS@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$a10@$MNBDPPIAAAAAAAAAAAA@US@before_deduced@@@before_deduced@@YAHAEAUS@0@@Z"(ptr %a0) comdat {
L0:
  %v593 = alloca ptr, align 8
  store ptr %a0, ptr %v593, align 8
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"??$a10@$MNBDPPIAAAAAAAAAAAA@US@before_deduced@@@before_deduced@@YAHAEAUS@0@@Z" = comdat any

define linkonce_odr dso_local void @"??$tk2@P6AXPEAHPEAD@Z@written_parameters@@YAXP6AXPEAHPEAD@Z@Z"(ptr %a0) comdat {
L0:
  %v631 = alloca ptr, align 8
  store ptr %a0, ptr %v631, align 8
  ret void
}

$"??$tk2@P6AXPEAHPEAD@Z@written_parameters@@YAXP6AXPEAHPEAD@Z@Z" = comdat any

define linkonce_odr dso_local void @"??$t1@H@written_parameters@@YAXPEAHP6AXQEAHPEIAD@Z@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v679 = alloca ptr, align 8
  %v680 = alloca ptr, align 8
  store ptr %a0, ptr %v679, align 8
  store ptr %a1, ptr %v680, align 8
  ret void
}

$"??$t1@H@written_parameters@@YAXPEAHP6AXQEAHPEIAD@Z@Z" = comdat any

define linkonce_odr dso_local void @"??$t2@PEAH@written_parameters@@YAXP6AXQEAH@Z@Z"(ptr %a0) comdat {
L0:
  %v686 = alloca ptr, align 8
  store ptr %a0, ptr %v686, align 8
  ret void
}

$"??$t2@PEAH@written_parameters@@YAXP6AXQEAH@Z@Z" = comdat any

define linkonce_odr dso_local void @"??$t3@H@written_parameters@@YAXP6AXQEAH@ZH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v692 = alloca ptr, align 8
  %v693 = alloca i32, align 4
  store ptr %a0, ptr %v692, align 8
  store i32 %a1, ptr %v693, align 4
  ret void
}

$"??$t3@H@written_parameters@@YAXP6AXQEAH@ZH@Z" = comdat any

define linkonce_odr dso_local ptr @"??BY@written_parameters@@QEAAP6AXQEAHPEIAD@ZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr null
}

$"??BY@written_parameters@@QEAAP6AXQEAHPEIAD@ZXZ" = comdat any

define linkonce_odr dso_local void @"??$t4@P6AXPEAHPEAD@ZP6AX01@Z@written_parameters@@YAXP6AXPEAHPEAD@Z2@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v821 = alloca ptr, align 8
  %v822 = alloca ptr, align 8
  store ptr %a0, ptr %v821, align 8
  store ptr %a1, ptr %v822, align 8
  ret void
}

$"??$t4@P6AXPEAHPEAD@ZP6AX01@Z@written_parameters@@YAXP6AXPEAHPEAD@Z2@Z" = comdat any

define linkonce_odr dso_local void @"??$q@P6AXPEAHPEAD@Z@?$Z@P6AXPEAHPEAD@Z@written_parameters@@QEAAXP6AXPEAHPEAD@Z22@Z"(ptr %this, ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v730 = alloca ptr, align 8
  %v731 = alloca ptr, align 8
  %v732 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v730, align 8
  store ptr %a1, ptr %v731, align 8
  store ptr %a2, ptr %v732, align 8
  ret void
}

$"??$q@P6AXPEAHPEAD@Z@?$Z@P6AXPEAHPEAD@Z@written_parameters@@QEAAXP6AXPEAHPEAD@Z22@Z" = comdat any

define linkonce_odr dso_local ptr @"??BW@conversions@@QEAAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr null
}

$"??BW@conversions@@QEAAPEBHXZ" = comdat any

define linkonce_odr dso_local ptr @"??BX@conversions@@QEAAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr null
}

$"??BX@conversions@@QEAAPEBHXZ" = comdat any

define linkonce_odr dso_local ptr @"??BY@conversions@@QEAAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr null
}

$"??BY@conversions@@QEAAPEBHXZ" = comdat any

define linkonce_odr dso_local i16 @"??BZ@conversions@@QEAAFXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = trunc i32 1 to i16
  ret i16 %t0
}

$"??BZ@conversions@@QEAAFXZ" = comdat any

define linkonce_odr dso_local ptr @"??B?$Q@H@conversions@@QEAAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr null
}

$"??B?$Q@H@conversions@@QEAAPEAHXZ" = comdat any

define linkonce_odr dso_local double @"??BM@conversions@@QEAANXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sitofp i32 2 to double
  ret double %t0
}

$"??BM@conversions@@QEAANXZ" = comdat any

define linkonce_odr dso_local ptr @"??BM@conversions@@QEAAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr null
}

$"??BM@conversions@@QEAAPEAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??BM@conversions@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"??BM@conversions@@QEAAHXZ" = comdat any

define weak_odr dso_local void @"??$fa@$MPEQS@nulls@@H0?0@nulls@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$fa@$MPEQS@nulls@@H0?0@nulls@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$ft@PEQS@nulls@@H$0?0@nulls@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$ft@PEQS@nulls@@H$0?0@nulls@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$fp@$MPEQS@nulls@@H0?0$MH00@nulls@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$fp@$MPEQS@nulls@@H0?0$MH00@nulls@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$fa@$MPEQM@nulls@@H0?0@nulls@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$fa@$MPEQM@nulls@@H0?0@nulls@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$ft@PEQM@nulls@@H$0?0@nulls@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$ft@PEQM@nulls@@H$0?0@nulls@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$fp@$MPEQM@nulls@@H0?0$MH00@nulls@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$fp@$MPEQM@nulls@@H0?0$MH00@nulls@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$fa@$MPEQV@nulls@@H0A@@nulls@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$fa@$MPEQV@nulls@@H0A@@nulls@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$ft@PEQV@nulls@@H$0A@@nulls@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$ft@PEQV@nulls@@H$0A@@nulls@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$fp@$MPEQV@nulls@@H0A@$MH00@nulls@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$fp@$MPEQV@nulls@@H0A@$MH00@nulls@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$fa@$MPEQU@nulls@@H0A@@nulls@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$fa@$MPEQU@nulls@@H0A@@nulls@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$ft@PEQU@nulls@@H$0A@@nulls@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$ft@PEQU@nulls@@H$0A@@nulls@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$fp@$MPEQU@nulls@@H0A@$MH00@nulls@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$fp@$MPEQU@nulls@@H0A@$MH00@nulls@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$fa@$MPEQV1@nulls@@H0A@@nulls@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$fa@$MPEQV1@nulls@@H0A@@nulls@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$ft@PEQV1@nulls@@H$0A@@nulls@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$ft@PEQV1@nulls@@H$0A@@nulls@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$fp@$MPEQV1@nulls@@H0A@$MH00@nulls@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$fp@$MPEQV1@nulls@@H0A@$MH00@nulls@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$fa@$MP8S@nulls@@EAAHH@Z0A@@nulls@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$fa@$MP8S@nulls@@EAAHH@Z0A@@nulls@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$ft@P8S@nulls@@EAAHH@Z$0A@@nulls@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$ft@P8S@nulls@@EAAHH@Z$0A@@nulls@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$fp@$MP8S@nulls@@EAAHH@Z0A@$MH00@nulls@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$fp@$MP8S@nulls@@EAAHH@Z0A@$MH00@nulls@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$fa@$MP8M@nulls@@EAAHH@Z0A@@nulls@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$fa@$MP8M@nulls@@EAAHH@Z0A@@nulls@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$ft@P8M@nulls@@EAAHH@Z$0A@@nulls@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$ft@P8M@nulls@@EAAHH@Z$0A@@nulls@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$fp@$MP8M@nulls@@EAAHH@Z0A@$MH00@nulls@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$fp@$MP8M@nulls@@EAAHH@Z0A@$MH00@nulls@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$fa@$MP8V@nulls@@EAAHH@Z0A@@nulls@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$fa@$MP8V@nulls@@EAAHH@Z0A@@nulls@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$ft@P8V@nulls@@EAAHH@Z$0A@@nulls@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$ft@P8V@nulls@@EAAHH@Z$0A@@nulls@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$fp@$MP8V@nulls@@EAAHH@Z0A@$MH00@nulls@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$fp@$MP8V@nulls@@EAAHH@Z0A@$MH00@nulls@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$fa@$MP8U@nulls@@EAAHH@Z0A@@nulls@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$fa@$MP8U@nulls@@EAAHH@Z0A@@nulls@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$ft@P8U@nulls@@EAAHH@Z$0A@@nulls@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$ft@P8U@nulls@@EAAHH@Z$0A@@nulls@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$fp@$MP8U@nulls@@EAAHH@Z0A@$MH00@nulls@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$fp@$MP8U@nulls@@EAAHH@Z0A@$MH00@nulls@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$fa@$MP8V1@nulls@@EAAHXZ0A@@nulls@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$fa@$MP8V1@nulls@@EAAHXZ0A@@nulls@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$ft@P8V1@nulls@@EAAHXZ$0A@@nulls@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$ft@P8V1@nulls@@EAAHXZ$0A@@nulls@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$fp@$MP8V1@nulls@@EAAHXZ0A@$MH00@nulls@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$fp@$MP8V1@nulls@@EAAHXZ0A@$MH00@nulls@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$fa@$MPEAX0A@@nulls@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$fa@$MPEAX0A@@nulls@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$ft@PEAX$0A@@nulls@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$ft@PEAX$0A@@nulls@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$fp@$MPEAX0A@$MH00@nulls@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$fp@$MPEAX0A@$MH00@nulls@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$fa@$MP6AHXZ0A@@nulls@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$fa@$MP6AHXZ0A@@nulls@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$ft@P6AHXZ$0A@@nulls@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$ft@P6AHXZ$0A@@nulls@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$fp@$MP6AHXZ0A@$MH00@nulls@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$fp@$MP6AHXZ0A@$MH00@nulls@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$fa@$M$$T0A@@nulls@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$fa@$M$$T0A@@nulls@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$ft@$$T$0A@@nulls@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$ft@$$T$0A@@nulls@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$fp@$M$$T0A@$MH00@nulls@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$fp@$M$$T0A@$MH00@nulls@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$fa@$MP8M@nulls@@EAAXXZ0A@@nulls@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$fa@$MP8M@nulls@@EAAXXZ0A@@nulls@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$ft@Q8M@nulls@@EAAXXZ$0A@@nulls@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$ft@Q8M@nulls@@EAAXXZ$0A@@nulls@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$fp@$MP8M@nulls@@EAAXXZ0A@$MH00@nulls@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$fp@$MP8M@nulls@@EAAXXZ0A@$MH00@nulls@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$ap@$1?gi@autos@@3HA@autos@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$ap@$1?gi@autos@@3HA@autos@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$ap@$1?gf@autos@@YAHH@Z@autos@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$ap@$1?gf@autos@@YAHH@Z@autos@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$ap@$0A@@autos@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$ap@$0A@@autos@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$ar@$1?gi@autos@@3HA@autos@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$ar@$1?gi@autos@@3HA@autos@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$ar@$1?gf@autos@@YAHH@Z@autos@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$ar@$1?gf@autos@@YAHH@Z@autos@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$ca@$MH02@autos@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$ca@$MH02@autos@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$ca@$MPEAH1?gi@autos@@3HA@autos@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$ca@$MPEAH1?gi@autos@@3HA@autos@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$ca@$MPEQS@autos@@H0A@@autos@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$ca@$MPEQS@autos@@H0A@@autos@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$am@$0A@@autos@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$am@$0A@@autos@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$co@$MH02@autos@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$co@$MH02@autos@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$af@$1?gf@autos@@YAHH@Z@autos@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$af@$1?gf@autos@@YAHH@Z@autos@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$ap@$MPEAHC1?ga@autos@@3PAHA00@@autos@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$ap@$MPEAHC1?ga@autos@@3PAHA00@@autos@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$ar@$MAEAHC1?ga@autos@@3PAHA00@@autos@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$ar@$MAEAHC1?ga@autos@@3PAHA00@@autos@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$ap@$1?ga@autos@@3PAHA@autos@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$ap@$1?ga@autos@@3PAHA@autos@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$ar@$1?ga@autos@@3PAHA@autos@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$ar@$1?ga@autos@@3PAHA@autos@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$ca@$MPEAY03H1?ga@autos@@3PAHA@autos@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$ca@$MPEAY03H1?ga@autos@@3PAHA@autos@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$ap@$1?gs@autos@@3US@2@A@autos@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$ap@$1?gs@autos@@3US@2@A@autos@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$ap@$MPEAH61?gs@autos@@3US@2@Aa@@@autos@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$ap@$MPEAH61?gs@autos@@3US@2@Aa@@@autos@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$ar@$MAEAH61?gs@autos@@3US@2@Aa@@@autos@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$ar@$MAEAH61?gs@autos@@3US@2@Aa@@@autos@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$fa@$MPEQVb@virtual_bases@@HFBA@A@@virtual_bases@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$fa@$MPEQVb@virtual_bases@@HFBA@A@@virtual_bases@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$fa@$MP8Vb@virtual_bases@@EAAHH@ZI?vf@12@QEAAHH@ZA@A@@virtual_bases@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$fa@$MP8Vb@virtual_bases@@EAAHH@ZI?vf@12@QEAAHH@ZA@A@@virtual_bases@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$ft@PEQVb@virtual_bases@@H$FBA@A@@virtual_bases@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$ft@PEQVb@virtual_bases@@H$FBA@A@@virtual_bases@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$fv@$FBA@A@@virtual_bases@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$fv@$FBA@A@@virtual_bases@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$fw@$I?vf@Vb@virtual_bases@@QEAAHH@ZA@A@@virtual_bases@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$fw@$I?vf@Vb@virtual_bases@@QEAAHH@ZA@A@@virtual_bases@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$fa@$MP8Vb@virtual_bases@@EAAXXZI??_912@$BA@AAA@A@@virtual_bases@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$fa@$MP8Vb@virtual_bases@@EAAXXZI??_912@$BA@AAA@A@@virtual_bases@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$fa@$MP8V1@virtual_bases@@EAAHH@Z1??_912@$BA@AA@virtual_bases@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$fa@$MP8V1@virtual_bases@@EAAHH@Z1??_912@$BA@AA@virtual_bases@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$fa@$MPEQV1@virtual_bases@@H07@virtual_bases@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$fa@$MPEQV1@virtual_bases@@H07@virtual_bases@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$fa@$MPEQV2@virtual_bases@@H07@virtual_bases@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$fa@$MPEQV2@virtual_bases@@H07@virtual_bases@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$fa@$MP8V2@virtual_bases@@EAAHXZ1??_912@$BA@AA@virtual_bases@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$fa@$MP8V2@virtual_bases@@EAAHXZ1??_912@$BA@AA@virtual_bases@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$fa@$MPEQM2@virtual_bases@@H0CA@@virtual_bases@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$fa@$MPEQM2@virtual_bases@@H0CA@@virtual_bases@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$fa@$MP8M2@virtual_bases@@EAAHH@ZH?mf@12@QEAAHH@ZA@@virtual_bases@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$fa@$MP8M2@virtual_bases@@EAAHH@ZH?mf@12@QEAAHH@ZA@@virtual_bases@@YAXXZ" = comdat any

define weak_odr dso_local void @"??$fa@$MP8M2@virtual_bases@@EAAHXZH??_912@$B7AAA@@virtual_bases@@YAXXZ"() comdat {
L0:
  ret void
}

$"??$fa@$MP8M2@virtual_bases@@EAAHXZH??_912@$B7AAA@@virtual_bases@@YAXXZ" = comdat any

define weak_odr dso_local ptr @"??$mk@P6AXPEAHPEAD@Z@written_parameters@@YAP6AXPEAHPEAD@ZXZ"() comdat {
L0:
  ret ptr null
}

$"??$mk@P6AXPEAHPEAD@Z@written_parameters@@YAP6AXPEAHPEAD@ZXZ" = comdat any

define weak_odr dso_local void @"??$tk@P6AXPEAHPEAD@Z@written_parameters@@YAXP6AXPEAHPEAD@Z@Z"(ptr %a0) comdat {
L0:
  %v625 = alloca ptr, align 8
  store ptr %a0, ptr %v625, align 8
  ret void
}

$"??$tk@P6AXPEAHPEAD@Z@written_parameters@@YAXP6AXPEAHPEAD@Z@Z" = comdat any

define weak_odr dso_local void @"?m@?$X@P6AXPEAHPEAD@Z@written_parameters@@QEAAXP6AXPEAHPEAD@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v640 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v640, align 8
  ret void
}

$"?m@?$X@P6AXPEAHPEAD@Z@written_parameters@@QEAAXP6AXPEAHPEAD@Z@Z" = comdat any

define weak_odr dso_local ptr @"?n@?$X@P6AXPEAHPEAD@Z@written_parameters@@QEAAP6AXPEAHPEAD@ZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr null
}

$"?n@?$X@P6AXPEAHPEAD@Z@written_parameters@@QEAAP6AXPEAHPEAD@ZXZ" = comdat any

define weak_odr dso_local void @"?s@?$X@P6AXPEAHPEAD@Z@written_parameters@@SAXPEAP6AXPEAHPEAD@ZP6AHQEAH@Z@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v644 = alloca ptr, align 8
  %v645 = alloca ptr, align 8
  store ptr %a0, ptr %v644, align 8
  store ptr %a1, ptr %v645, align 8
  ret void
}

$"?s@?$X@P6AXPEAHPEAD@Z@written_parameters@@SAXPEAP6AXPEAHPEAD@ZP6AHQEAH@Z@Z" = comdat any

$"??$v1@$1?gi@autos@@3HA$1?12@3HA@autos@@3HA" = comdat any

@"??$v1@$1?gi@autos@@3HA$1?12@3HA@autos@@3HA" = linkonce_odr dso_local global [4 x i8] c"\01\00\00\00", comdat, align 4

$"?i@?1???BW@virtual_bases@@QEAAAEAHXZ@4HA" = comdat any

@"?i@?1???BW@virtual_bases@@QEAAAEAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"??__N2UL@before_deduced@@H00@@" = comdat any

@"??__N2UL@before_deduced@@H00@@" = linkonce_odr dso_local constant [4 x i8] c"\01\00\00\00", comdat, align 4

$"??__N2UL@before_deduced@@H01@@" = comdat any

@"??__N2UL@before_deduced@@H01@@" = linkonce_odr dso_local constant [4 x i8] c"\02\00\00\00", comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

$"??$vt@P6AXPEAHPEAD@Z@written_parameters@@3P6AXPEAHPEAD@ZEA" = comdat any

@"??$vt@P6AXPEAHPEAD@Z@written_parameters@@3P6AXPEAHPEAD@ZEA" = linkonce_odr dso_local global ptr zeroinitializer, comdat, align 8

