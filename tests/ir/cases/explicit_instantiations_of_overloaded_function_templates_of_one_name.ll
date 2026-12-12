target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?G@Algo@@YAXAEBU?$Arr@U?$TTr@N@@@@AEBU?$Arr@H@@1AEAU2@@Z"(ptr %a0, ptr %a1, ptr %a2, ptr %a3) {
L0:
  %v44 = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  store ptr %a1, ptr %v45, align 8
  store ptr %a2, ptr %v46, align 8
  store ptr %a3, ptr %v47, align 8
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v74 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v74, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 8, i1 false)
  call void @"??$G@U?$TTr@N@@U?$TTr@M@@@Algo@@YAXAEBU?$Arr@U?$TTr@M@@@@AEBU?$Arr@H@@AEAU?$Arr@U?$TTr@N@@@@@Z"(ptr %m0, ptr %m1, ptr %v74)
  %t0 = load ptr, ptr %v74, align 8
  %t1 = icmp eq ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  ret i32 %t2
}

define weak_odr dso_local dllexport void @"??$G@U?$TTr@N@@U?$TTr@M@@@Algo@@YAXAEBU?$Arr@U?$TTr@M@@@@AEBU?$Arr@H@@AEAU?$Arr@U?$TTr@N@@@@@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v58 = alloca ptr, align 8
  %v59 = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  store ptr %a0, ptr %v58, align 8
  store ptr %a1, ptr %v59, align 8
  store ptr %a2, ptr %v60, align 8
  %t0 = load ptr, ptr %v60, align 8
  store ptr null, ptr %t0, align 8
  ret void
}

$"??$G@U?$TTr@N@@U?$TTr@M@@@Algo@@YAXAEBU?$Arr@U?$TTr@M@@@@AEBU?$Arr@H@@AEAU?$Arr@U?$TTr@N@@@@@Z" = comdat any

define weak_odr dso_local dllexport void @"??$G@U?$TTr@N@@@Algo@@YAXAEBU?$Arr@U?$TTr@N@@@@AEBU?$Arr@H@@0AEAU1@@Z"(ptr %a0, ptr %a1, ptr %a2, ptr %a3) comdat {
L0:
  %v50 = alloca ptr, align 8
  %v51 = alloca ptr, align 8
  %v52 = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  store ptr %a0, ptr %v50, align 8
  store ptr %a1, ptr %v51, align 8
  store ptr %a2, ptr %v52, align 8
  store ptr %a3, ptr %v53, align 8
  ret void
}

$"??$G@U?$TTr@N@@@Algo@@YAXAEBU?$Arr@U?$TTr@N@@@@AEBU?$Arr@H@@0AEAU1@@Z" = comdat any

define weak_odr dso_local dllexport void @"??$G@U?$TTr@N@@U1@@Algo@@YAXAEBU?$Arr@U?$TTr@N@@@@AEBU?$Arr@H@@AEAU1@@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v58 = alloca ptr, align 8
  %v59 = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  store ptr %a0, ptr %v58, align 8
  store ptr %a1, ptr %v59, align 8
  store ptr %a2, ptr %v60, align 8
  %t0 = load ptr, ptr %v60, align 8
  store ptr null, ptr %t0, align 8
  ret void
}

$"??$G@U?$TTr@N@@U1@@Algo@@YAXAEBU?$Arr@U?$TTr@N@@@@AEBU?$Arr@H@@AEAU1@@Z" = comdat any

define weak_odr dso_local dllexport zeroext i1 @"??$Q@M@Mesh@@QEBA_NPEBMHM@Z"(ptr %this, ptr %a0, i32 %a1, float %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v91 = alloca ptr, align 8
  %v92 = alloca i32, align 4
  %v93 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v91, align 8
  store i32 %a1, ptr %v92, align 4
  store float %a2, ptr %v93, align 4
  %t0 = load ptr, ptr %v91, align 8
  %t1 = load i32, ptr %v92, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  %t5 = load float, ptr %t4, align 4
  %t6 = load float, ptr %v93, align 4
  %t7 = fcmp olt float %t5, %t6
  ret i1 %t7
}

$"??$Q@M@Mesh@@QEBA_NPEBMHM@Z" = comdat any

define weak_odr dso_local dllexport zeroext i1 @"??$Q@M@Mesh@@QEBA_NP6AHH@ZHM@Z"(ptr %this, ptr %a0, i32 %a1, float %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v98 = alloca ptr, align 8
  %v99 = alloca i32, align 4
  %v100 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v98, align 8
  store i32 %a1, ptr %v99, align 4
  store float %a2, ptr %v100, align 4
  %t0 = load ptr, ptr %v98, align 8
  %t1 = load i32, ptr %v99, align 4
  %t2 = call i32 %t0(i32 %t1)
  %t3 = load float, ptr %v100, align 4
  %t4 = sitofp i32 %t2 to float
  %t5 = fcmp olt float %t4, %t3
  ret i1 %t5
}

$"??$Q@M@Mesh@@QEBA_NP6AHH@ZHM@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

