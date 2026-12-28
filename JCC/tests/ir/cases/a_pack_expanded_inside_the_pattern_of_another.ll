target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run1@@YAHXZ"() {
L0:
  %v70 = alloca i8, align 1
  %v71 = alloca i16, align 2
  %v72 = alloca i32, align 4
  %t0 = trunc i32 1 to i8
  store i8 %t0, ptr %v70, align 1
  %t1 = trunc i32 2 to i16
  store i16 %t1, ptr %v71, align 2
  store i32 3, ptr %v72, align 4
  %t2 = call i32 @"??$i@HAEADAEAFAEAHAEAJ@?$K@$0A@$00$01@@SAHPEAU?$S@$$A6AHAEADAEAFAEAHAEAJ@Z@@AEADAEAFAEAH@Z"(ptr null, ptr %v70, ptr %v71, ptr %v72)
  %t3 = sext i32 %t2 to i64
  %t4 = add i64 16, %t3
  %t5 = add i64 %t4, 16
  %t6 = trunc i64 %t5 to i32
  ret i32 %t6
}

define dso_local i32 @"?three@@YAHAEADAEAFAEAH@Z"(ptr %a0, ptr %a1, ptr %a2) {
L0:
  %v148 = alloca ptr, align 8
  %v149 = alloca ptr, align 8
  %v150 = alloca ptr, align 8
  store ptr %a0, ptr %v148, align 8
  store ptr %a1, ptr %v149, align 8
  store ptr %a2, ptr %v150, align 8
  %t0 = load ptr, ptr %v148, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = mul nsw i32 %t2, 100
  %t4 = load ptr, ptr %v149, align 8
  %t5 = load i16, ptr %t4, align 2
  %t6 = sext i16 %t5 to i32
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t3, %t7
  %t9 = load ptr, ptr %v150, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v156 = alloca [8 x i8], align 8
  %v161 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v156, i8 0, i64 8, i1 false)
  store ptr @"?three@@YAHAEADAEAFAEAH@Z", ptr %v156, align 8
  call void @"??$?BHAEADAEAFAEAHAEAJ@?$WA@P6AHAEADAEAFAEAH@Z$0A@$00$01@@QEHAA?AU?$Any@$$A6AHAEADAEAFAEAHAEAJ@Z@@XZ"(ptr %v156, ptr sret([4 x i8]) align 4 %v161)
  %t0 = load i32, ptr %v161, align 4
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$i@HAEADAEAFAEAHAEAJ@?$K@$0A@$00$01@@SAHPEAU?$S@$$A6AHAEADAEAFAEAHAEAJ@Z@@AEADAEAFAEAH@Z"(ptr %a0, ptr %a1, ptr %a2, ptr %a3) comdat {
L0:
  %v53 = alloca ptr, align 8
  %v163 = alloca ptr, align 8
  %v164 = alloca ptr, align 8
  %v165 = alloca ptr, align 8
  store ptr %a0, ptr %v53, align 8
  store ptr %a1, ptr %v163, align 8
  store ptr %a2, ptr %v164, align 8
  store ptr %a3, ptr %v165, align 8
  %t0 = load ptr, ptr %v163, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = add nsw i32 0, %t2
  %t4 = load ptr, ptr %v164, align 8
  %t5 = load i16, ptr %t4, align 2
  %t6 = sext i16 %t5 to i32
  %t7 = add nsw i32 %t3, %t6
  %t8 = load ptr, ptr %v165, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

$"??$i@HAEADAEAFAEAHAEAJ@?$K@$0A@$00$01@@SAHPEAU?$S@$$A6AHAEADAEAFAEAHAEAJ@Z@@AEADAEAFAEAH@Z" = comdat any

define linkonce_odr dso_local void @"??$?BHAEADAEAFAEAHAEAJ@?$WA@P6AHAEADAEAFAEAH@Z$0A@$00$01@@QEHAA?AU?$Any@$$A6AHAEADAEAFAEAHAEAJ@Z@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  store ptr %t1, ptr %m0, align 8
  %t2 = load i64, ptr %m0, align 8
  %t3 = call i32 @"??$make@UOA@?1???$?BHAEADAEAFAEAHAEAJ@?$WA@P6AHAEADAEAFAEAH@Z$0A@$00$01@@QEHAA?AU?$Any@$$A6AHAEADAEAFAEAHAEAJ@Z@@XZ@@?$Any@$$A6AHAEADAEAFAEAHAEAJ@Z@@SA?AU0@UOA@?1???$?BHAEADAEAFAEAHAEAJ@?$WA@P6AHAEADAEAFAEAH@Z$0A@$00$01@@QEHAA?AU0@XZ@@Z"(i64 %t2)
  store i32 %t3, ptr %ret, align 4
  ret void
}

$"??$?BHAEADAEAFAEAHAEAJ@?$WA@P6AHAEADAEAFAEAH@Z$0A@$00$01@@QEHAA?AU?$Any@$$A6AHAEADAEAFAEAHAEAJ@Z@@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$make@UOA@?1???$?BHAEADAEAFAEAHAEAJ@?$WA@P6AHAEADAEAFAEAH@Z$0A@$00$01@@QEHAA?AU?$Any@$$A6AHAEADAEAFAEAHAEAJ@Z@@XZ@@?$Any@$$A6AHAEADAEAFAEAHAEAJ@Z@@SA?AU0@UOA@?1???$?BHAEADAEAFAEAHAEAJ@?$WA@P6AHAEADAEAFAEAH@Z$0A@$00$01@@QEHAA?AU0@XZ@@Z"(i64 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v122 = alloca [8 x i8], align 8
  %v125 = alloca i32, align 4
  %v126 = alloca i8, align 1
  %v127 = alloca i16, align 2
  %v128 = alloca i32, align 4
  %v129 = alloca i32, align 4
  store i64 %a0, ptr %v122, align 8
  %t0 = trunc i32 1 to i8
  store i8 %t0, ptr %v126, align 1
  %t1 = trunc i32 2 to i16
  store i16 %t1, ptr %v127, align 2
  store i32 3, ptr %v128, align 4
  store i32 4, ptr %v129, align 4
  %t2 = call i32 @"??ROA@?1???$?BHAEADAEAFAEAHAEAJ@?$WA@P6AHAEADAEAFAEAH@Z$0A@$00$01@@QEHAA?AU?$Any@$$A6AHAEADAEAFAEAHAEAJ@Z@@XZ@QEHAAHAEADAEAFAEAHAEAJ@Z"(ptr %v122, ptr %v126, ptr %v127, ptr %v128, ptr %v129)
  store i32 %t2, ptr %v125, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t3 = load i32, ptr %v125, align 4
  store i32 %t3, ptr %m0, align 4
  %t4 = load i32, ptr %m0, align 4
  ret i32 %t4
}

$"??$make@UOA@?1???$?BHAEADAEAFAEAHAEAJ@?$WA@P6AHAEADAEAFAEAH@Z$0A@$00$01@@QEHAA?AU?$Any@$$A6AHAEADAEAFAEAHAEAJ@Z@@XZ@@?$Any@$$A6AHAEADAEAFAEAHAEAJ@Z@@SA?AU0@UOA@?1???$?BHAEADAEAFAEAHAEAJ@?$WA@P6AHAEADAEAFAEAH@Z$0A@$00$01@@QEHAA?AU0@XZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??ROA@?1???$?BHAEADAEAFAEAHAEAJ@?$WA@P6AHAEADAEAFAEAH@Z$0A@$00$01@@QEHAA?AU?$Any@$$A6AHAEADAEAFAEAHAEAJ@Z@@XZ@QEHAAHAEADAEAFAEAHAEAJ@Z"(ptr %this, ptr %a0, ptr %a1, ptr %a2, ptr %a3) comdat {
L0:
  %m0 = alloca [40 x i8], align 8
  %m1 = alloca [40 x i8], align 8
  %m2 = alloca [40 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v163 = alloca ptr, align 8
  %v164 = alloca ptr, align 8
  %v165 = alloca ptr, align 8
  %v166 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v163, align 8
  store ptr %a1, ptr %v164, align 8
  store ptr %a2, ptr %v165, align 8
  store ptr %a3, ptr %v166, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v166, align 8
  %t2 = load ptr, ptr %v165, align 8
  %t3 = load ptr, ptr %v164, align 8
  %t4 = load ptr, ptr %v163, align 8
  call void @"??$pack_@AEADAEAFAEAHAEAJ@@YA?AU?$tp@AEADAEAFAEAHAEAJ@@AEADAEAFAEAHAEAJ@Z"(ptr sret([40 x i8]) align 8 %m0, ptr %t4, ptr %t3, ptr %t2, ptr %t1)
  %t5 = call ptr @"??$get@$01AEADAEAFAEAHAEAJ@@YAAEA_P$$QEAU?$tp@AEADAEAFAEAHAEAJ@@@Z"(ptr %m0)
  %t6 = load ptr, ptr %v166, align 8
  %t7 = load ptr, ptr %v165, align 8
  %t8 = load ptr, ptr %v164, align 8
  %t9 = load ptr, ptr %v163, align 8
  call void @"??$pack_@AEADAEAFAEAHAEAJ@@YA?AU?$tp@AEADAEAFAEAHAEAJ@@AEADAEAFAEAHAEAJ@Z"(ptr sret([40 x i8]) align 8 %m1, ptr %t9, ptr %t8, ptr %t7, ptr %t6)
  %t10 = call ptr @"??$get@$00AEADAEAFAEAHAEAJ@@YAAEA_P$$QEAU?$tp@AEADAEAFAEAHAEAJ@@@Z"(ptr %m1)
  %t11 = load ptr, ptr %v166, align 8
  %t12 = load ptr, ptr %v165, align 8
  %t13 = load ptr, ptr %v164, align 8
  %t14 = load ptr, ptr %v163, align 8
  call void @"??$pack_@AEADAEAFAEAHAEAJ@@YA?AU?$tp@AEADAEAFAEAHAEAJ@@AEADAEAFAEAHAEAJ@Z"(ptr sret([40 x i8]) align 8 %m2, ptr %t14, ptr %t13, ptr %t12, ptr %t11)
  %t15 = call ptr @"??$get@$0A@AEADAEAFAEAHAEAJ@@YAAEA_P$$QEAU?$tp@AEADAEAFAEAHAEAJ@@@Z"(ptr %m2)
  %t16 = call i32 @"?Call@?$Fn@$$A6AHAEADAEAFAEAH@Z@@QEHAAHAEADAEAFAEAH@Z"(ptr %t0, ptr %t15, ptr %t10, ptr %t5)
  ret i32 %t16
}

$"??ROA@?1???$?BHAEADAEAFAEAHAEAJ@?$WA@P6AHAEADAEAFAEAH@Z$0A@$00$01@@QEHAA?AU?$Any@$$A6AHAEADAEAFAEAHAEAJ@Z@@XZ@QEHAAHAEADAEAFAEAHAEAJ@Z" = comdat any

define linkonce_odr dso_local void @"??$pack_@AEADAEAFAEAHAEAJ@@YA?AU?$tp@AEADAEAFAEAHAEAJ@@AEADAEAFAEAHAEAJ@Z"(ptr sret([40 x i8]) align 8 %ret, ptr %a0, ptr %a1, ptr %a2, ptr %a3) comdat {
L0:
  %v163 = alloca ptr, align 8
  %v164 = alloca ptr, align 8
  %v165 = alloca ptr, align 8
  %v166 = alloca ptr, align 8
  store ptr %a0, ptr %v163, align 8
  store ptr %a1, ptr %v164, align 8
  store ptr %a2, ptr %v165, align 8
  store ptr %a3, ptr %v166, align 8
  %t0 = load ptr, ptr %v163, align 8
  %t1 = load ptr, ptr %v164, align 8
  %t2 = load ptr, ptr %v165, align 8
  %t3 = load ptr, ptr %v166, align 8
  %t4 = call ptr @"??0?$tp@AEADAEAFAEAHAEAJ@@QEAA@AEADAEAFAEAHAEAJ@Z"(ptr %ret, ptr %t0, ptr %t1, ptr %t2, ptr %t3)
  ret void
}

$"??$pack_@AEADAEAFAEAHAEAJ@@YA?AU?$tp@AEADAEAFAEAHAEAJ@@AEADAEAFAEAHAEAJ@Z" = comdat any

define linkonce_odr dso_local ptr @"??$get@$01AEADAEAFAEAHAEAJ@@YAAEA_P$$QEAU?$tp@AEADAEAFAEAHAEAJ@@@Z"(ptr %a0) comdat {
L0:
  %v93 = alloca ptr, align 8
  store ptr %a0, ptr %v93, align 8
  %t0 = load ptr, ptr %v93, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = call ptr @"??$get@$00AEAFAEAHAEAJ@@YAAEA_P$$QEAU?$tp@AEAFAEAHAEAJ@@@Z"(ptr %t1)
  ret ptr %t2
}

$"??$get@$01AEADAEAFAEAHAEAJ@@YAAEA_P$$QEAU?$tp@AEADAEAFAEAHAEAJ@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$get@$00AEADAEAFAEAHAEAJ@@YAAEA_P$$QEAU?$tp@AEADAEAFAEAHAEAJ@@@Z"(ptr %a0) comdat {
L0:
  %v93 = alloca ptr, align 8
  store ptr %a0, ptr %v93, align 8
  %t0 = load ptr, ptr %v93, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = call ptr @"??$get@$0A@AEAFAEAHAEAJ@@YAAEA_P$$QEAU?$tp@AEAFAEAHAEAJ@@@Z"(ptr %t1)
  ret ptr %t2
}

$"??$get@$00AEADAEAFAEAHAEAJ@@YAAEA_P$$QEAU?$tp@AEADAEAFAEAHAEAJ@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$get@$0A@AEADAEAFAEAHAEAJ@@YAAEA_P$$QEAU?$tp@AEADAEAFAEAHAEAJ@@@Z"(ptr %a0) comdat {
L0:
  %v93 = alloca ptr, align 8
  store ptr %a0, ptr %v93, align 8
  %t0 = load ptr, ptr %v93, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??$get@$0A@AEADAEAFAEAHAEAJ@@YAAEA_P$$QEAU?$tp@AEADAEAFAEAHAEAJ@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?Call@?$Fn@$$A6AHAEADAEAFAEAH@Z@@QEHAAHAEADAEAFAEAH@Z"(ptr %this, ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v163 = alloca ptr, align 8
  %v164 = alloca ptr, align 8
  %v165 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v163, align 8
  store ptr %a1, ptr %v164, align 8
  store ptr %a2, ptr %v165, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %v165, align 8
  %t3 = load ptr, ptr %v164, align 8
  %t4 = load ptr, ptr %v163, align 8
  %t5 = call i32 %t1(ptr %t4, ptr %t3, ptr %t2)
  ret i32 %t5
}

$"?Call@?$Fn@$$A6AHAEADAEAFAEAH@Z@@QEHAAHAEADAEAFAEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$tp@AEADAEAFAEAHAEAJ@@QEAA@AEADAEAFAEAHAEAJ@Z"(ptr %this, ptr %a0, ptr %a1, ptr %a2, ptr %a3) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v88 = alloca ptr, align 8
  %v163 = alloca ptr, align 8
  %v164 = alloca ptr, align 8
  %v165 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v88, align 8
  store ptr %a1, ptr %v163, align 8
  store ptr %a2, ptr %v164, align 8
  store ptr %a3, ptr %v165, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v88, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v165, align 8
  %t5 = load ptr, ptr %v164, align 8
  %t6 = load ptr, ptr %v163, align 8
  %t7 = call ptr @"??0?$tp@AEAFAEAHAEAJ@@QEAA@AEAFAEAHAEAJ@Z"(ptr %t3, ptr %t6, ptr %t5, ptr %t4)
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0?$tp@AEADAEAFAEAHAEAJ@@QEAA@AEADAEAFAEAHAEAJ@Z" = comdat any

define linkonce_odr dso_local ptr @"??$get@$00AEAFAEAHAEAJ@@YAAEA_P$$QEAU?$tp@AEAFAEAHAEAJ@@@Z"(ptr %a0) comdat {
L0:
  %v93 = alloca ptr, align 8
  store ptr %a0, ptr %v93, align 8
  %t0 = load ptr, ptr %v93, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = call ptr @"??$get@$0A@AEAHAEAJ@@YAAEA_P$$QEAU?$tp@AEAHAEAJ@@@Z"(ptr %t1)
  ret ptr %t2
}

$"??$get@$00AEAFAEAHAEAJ@@YAAEA_P$$QEAU?$tp@AEAFAEAHAEAJ@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$get@$0A@AEAFAEAHAEAJ@@YAAEA_P$$QEAU?$tp@AEAFAEAHAEAJ@@@Z"(ptr %a0) comdat {
L0:
  %v93 = alloca ptr, align 8
  store ptr %a0, ptr %v93, align 8
  %t0 = load ptr, ptr %v93, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??$get@$0A@AEAFAEAHAEAJ@@YAAEA_P$$QEAU?$tp@AEAFAEAHAEAJ@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$tp@AEAFAEAHAEAJ@@QEAA@AEAFAEAHAEAJ@Z"(ptr %this, ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v88 = alloca ptr, align 8
  %v163 = alloca ptr, align 8
  %v164 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v88, align 8
  store ptr %a1, ptr %v163, align 8
  store ptr %a2, ptr %v164, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v88, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v164, align 8
  %t5 = load ptr, ptr %v163, align 8
  %t6 = call ptr @"??0?$tp@AEAHAEAJ@@QEAA@AEAHAEAJ@Z"(ptr %t3, ptr %t5, ptr %t4)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0?$tp@AEAFAEAHAEAJ@@QEAA@AEAFAEAHAEAJ@Z" = comdat any

define linkonce_odr dso_local ptr @"??$get@$0A@AEAHAEAJ@@YAAEA_P$$QEAU?$tp@AEAHAEAJ@@@Z"(ptr %a0) comdat {
L0:
  %v93 = alloca ptr, align 8
  store ptr %a0, ptr %v93, align 8
  %t0 = load ptr, ptr %v93, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??$get@$0A@AEAHAEAJ@@YAAEA_P$$QEAU?$tp@AEAHAEAJ@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$tp@AEAHAEAJ@@QEAA@AEAHAEAJ@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v88 = alloca ptr, align 8
  %v163 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v88, align 8
  store ptr %a1, ptr %v163, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v88, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v163, align 8
  %t5 = call ptr @"??0?$tp@AEAJ@@QEAA@AEAJ@Z"(ptr %t3, ptr %t4)
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$tp@AEAHAEAJ@@QEAA@AEAHAEAJ@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$tp@AEAJ@@QEAA@AEAJ@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v88 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v88, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v88, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$tp@AEAJ@@QEAA@AEAJ@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

