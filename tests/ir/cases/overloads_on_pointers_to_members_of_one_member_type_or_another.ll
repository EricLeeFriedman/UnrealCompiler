target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [48 x i8], align 8
  %t0 = ptrtoint ptr null to i64
  %t1 = trunc i64 %t0 to i32
  call void @"??$MakeMember@UC@@PEAUUObject@@@@YA?AU?$TMemberDeclaration@UC@@@@PEBDIPEQC@@PEAUUObject@@@Z"(ptr sret([16 x i8]) align 8 %m1, ptr @.str.0, i32 %t1, i32 0)
  %t2 = getelementptr inbounds i8, ptr %m1, i64 16
  %t3 = getelementptr inbounds i8, ptr null, i64 8
  %t4 = ptrtoint ptr %t3 to i64
  %t5 = trunc i64 %t4 to i32
  call void @"??$MakeMember@UC@@PEAUUObject@@@@YA?AU?$TMemberDeclaration@UC@@@@PEBDIPEQC@@U?$TArray@PEAUUObject@@@@@Z"(ptr sret([16 x i8]) align 8 %t2, ptr @.str.1, i32 %t5, i32 8)
  %t6 = getelementptr inbounds i8, ptr %m1, i64 32
  %t7 = getelementptr inbounds i8, ptr null, i64 16
  %t8 = ptrtoint ptr %t7 to i64
  %t9 = trunc i64 %t8 to i32
  call void @"??$MakeMember@UC@@UUObject@@@@YA?AU?$TMemberDeclaration@UC@@@@PEBDIPEQC@@U?$TObjectPtr@UUObject@@@@@Z"(ptr sret([16 x i8]) align 8 %t6, ptr @.str.2, i32 %t9, i32 16)
  store ptr %m1, ptr %m0, align 8
  %t10 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 3, ptr %t10, align 8
  %t11 = call i32 @"??$Declare@UC@@@@YAHHV?$initializer_list@U?$TMemberDeclaration@UC@@@@@std@@@Z"(i32 1, ptr %m0)
  %t12 = sext i32 0 to i64
  %t13 = call i32 @"??$Exact@UC@@@@YAH_KPEQC@@PEAUUObject@@@Z"(i64 %t12, i32 0)
  %t14 = add nsw i32 %t11, %t13
  %t15 = sext i32 0 to i64
  %t16 = call i32 @"??$Exact@UC@@@@YAH_KPEQC@@H@Z"(i64 %t15, i32 24)
  %t17 = mul nsw i32 %t16, 100
  %t18 = add nsw i32 %t14, %t17
  ret i32 %t18
}

define linkonce_odr dso_local void @"??$MakeMember@UC@@PEAUUObject@@@@YA?AU?$TMemberDeclaration@UC@@@@PEBDIPEQC@@PEAUUObject@@@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %a0, i32 %a1, i32 %a2) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v52 = alloca ptr, align 8
  %v53 = alloca i32, align 4
  %v54 = alloca i32, align 4
  store ptr %a0, ptr %v52, align 8
  store i32 %a1, ptr %v53, align 4
  store i32 %a2, ptr %v54, align 4
  store i32 1, ptr %m0, align 4
  %t0 = call ptr @"??$?0AEAPEBDAEAIH@?$TMemberDeclaration@UC@@@@QEAA@AEAPEBDAEAI$$QEAH@Z"(ptr %ret, ptr %v52, ptr %v53, ptr %m0)
  ret void
}

$"??$MakeMember@UC@@PEAUUObject@@@@YA?AU?$TMemberDeclaration@UC@@@@PEBDIPEQC@@PEAUUObject@@@Z" = comdat any

define linkonce_odr dso_local void @"??$MakeMember@UC@@PEAUUObject@@@@YA?AU?$TMemberDeclaration@UC@@@@PEBDIPEQC@@U?$TArray@PEAUUObject@@@@@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %a0, i32 %a1, i32 %a2) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v59 = alloca ptr, align 8
  %v60 = alloca i32, align 4
  %v61 = alloca i32, align 4
  store ptr %a0, ptr %v59, align 8
  store i32 %a1, ptr %v60, align 4
  store i32 %a2, ptr %v61, align 4
  store i32 2, ptr %m0, align 4
  %t0 = call ptr @"??$?0AEAPEBDAEAIH@?$TMemberDeclaration@UC@@@@QEAA@AEAPEBDAEAI$$QEAH@Z"(ptr %ret, ptr %v59, ptr %v60, ptr %m0)
  ret void
}

$"??$MakeMember@UC@@PEAUUObject@@@@YA?AU?$TMemberDeclaration@UC@@@@PEBDIPEQC@@U?$TArray@PEAUUObject@@@@@Z" = comdat any

define linkonce_odr dso_local void @"??$MakeMember@UC@@UUObject@@@@YA?AU?$TMemberDeclaration@UC@@@@PEBDIPEQC@@U?$TObjectPtr@UUObject@@@@@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %a0, i32 %a1, i32 %a2) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v66 = alloca ptr, align 8
  %v67 = alloca i32, align 4
  %v68 = alloca i32, align 4
  store ptr %a0, ptr %v66, align 8
  store i32 %a1, ptr %v67, align 4
  store i32 %a2, ptr %v68, align 4
  store i32 3, ptr %m0, align 4
  %t0 = call ptr @"??$?0AEAPEBDAEAIH@?$TMemberDeclaration@UC@@@@QEAA@AEAPEBDAEAI$$QEAH@Z"(ptr %ret, ptr %v66, ptr %v67, ptr %m0)
  ret void
}

$"??$MakeMember@UC@@UUObject@@@@YA?AU?$TMemberDeclaration@UC@@@@PEBDIPEQC@@U?$TObjectPtr@UUObject@@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Declare@UC@@@@YAHHV?$initializer_list@U?$TMemberDeclaration@UC@@@@@std@@@Z"(i32 %a0, ptr %a1) comdat {
L0:
  %v88 = alloca i32, align 4
  %v89 = alloca ptr, align 8
  %v92 = alloca i32, align 4
  %v93 = alloca i64, align 8
  store i32 %a0, ptr %v88, align 4
  store ptr %a1, ptr %v89, align 8
  %t0 = load i32, ptr %v88, align 4
  store i32 %t0, ptr %v92, align 4
  %t1 = sext i32 0 to i64
  store i64 %t1, ptr %v93, align 8
  br label %L1
L1:
  %t2 = load i64, ptr %v93, align 8
  %t3 = load ptr, ptr %v89, align 8
  %t4 = call i64 @"?size@?$initializer_list@U?$TMemberDeclaration@UC@@@@@std@@QEBA_KXZ"(ptr %t3)
  %t5 = icmp ult i64 %t2, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load i32, ptr %v92, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = load ptr, ptr %v89, align 8
  %t9 = call ptr @"?begin@?$initializer_list@U?$TMemberDeclaration@UC@@@@@std@@QEBAPEBU?$TMemberDeclaration@UC@@@@XZ"(ptr %t8)
  %t10 = load i64, ptr %v93, align 8
  %t11 = mul i64 %t10, 16
  %t12 = getelementptr inbounds i8, ptr %t9, i64 %t11
  %t13 = getelementptr inbounds i8, ptr %t12, i64 12
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t7, %t14
  store i32 %t15, ptr %v92, align 4
  br label %L3
L3:
  %t16 = load i64, ptr %v93, align 8
  %t17 = add i64 %t16, 1
  store i64 %t17, ptr %v93, align 8
  br label %L1
L4:
  %t18 = load i32, ptr %v92, align 4
  ret i32 %t18
}

$"??$Declare@UC@@@@YAHHV?$initializer_list@U?$TMemberDeclaration@UC@@@@@std@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Exact@UC@@@@YAH_KPEQC@@PEAUUObject@@@Z"(i64 %a0, i32 %a1) comdat {
L0:
  %v77 = alloca i64, align 8
  %v78 = alloca i32, align 4
  store i64 %a0, ptr %v77, align 8
  store i32 %a1, ptr %v78, align 4
  ret i32 20
}

$"??$Exact@UC@@@@YAH_KPEQC@@PEAUUObject@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Exact@UC@@@@YAH_KPEQC@@H@Z"(i64 %a0, i32 %a1) comdat {
L0:
  %v72 = alloca i64, align 8
  %v73 = alloca i32, align 4
  store i64 %a0, ptr %v72, align 8
  store i32 %a1, ptr %v73, align 4
  ret i32 10
}

$"??$Exact@UC@@@@YAH_KPEQC@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEAPEBDAEAIH@?$TMemberDeclaration@UC@@@@QEAA@AEAPEBDAEAI$$QEAH@Z"(ptr %this, ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v96 = alloca ptr, align 8
  %v97 = alloca ptr, align 8
  %v98 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v96, align 8
  store ptr %a1, ptr %v97, align 8
  store ptr %a2, ptr %v98, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %t0, i8 0, i64 16, i1 false)
  %t1 = load ptr, ptr %v96, align 8
  %t2 = load ptr, ptr %t1, align 8
  store ptr %t2, ptr %t0, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 8
  %t4 = load ptr, ptr %v97, align 8
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %t3, align 4
  %t6 = getelementptr inbounds i8, ptr %t0, i64 12
  %t7 = load ptr, ptr %v98, align 8
  %t8 = load i32, ptr %t7, align 4
  store i32 %t8, ptr %t6, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??$?0AEAPEBDAEAIH@?$TMemberDeclaration@UC@@@@QEAA@AEAPEBDAEAI$$QEAH@Z" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@U?$TMemberDeclaration@UC@@@@@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@U?$TMemberDeclaration@UC@@@@@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@U?$TMemberDeclaration@UC@@@@@std@@QEBAPEBU?$TMemberDeclaration@UC@@@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@U?$TMemberDeclaration@UC@@@@@std@@QEBAPEBU?$TMemberDeclaration@UC@@@@XZ" = comdat any

@.str.0 = private unnamed_addr constant [5 x i8] c"Dest\00", align 1

@.str.1 = private unnamed_addr constant [5 x i8] c"List\00", align 1

@.str.2 = private unnamed_addr constant [4 x i8] c"Ptr\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

