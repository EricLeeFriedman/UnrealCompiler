target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v49 = alloca [4 x i8], align 4
  %v50 = alloca [4 x i8], align 4
  %v51 = alloca i32, align 4
  %v52 = alloca i32, align 4
  %v53 = alloca i32, align 4
  %v54 = alloca i32, align 4
  %v55 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v49, i8 0, i64 4, i1 false)
  store i32 0, ptr %v49, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v50, i8 0, i64 4, i1 false)
  store i32 0, ptr %v50, align 4
  store i32 2, ptr %v51, align 4
  store i32 3, ptr %v52, align 4
  %t0 = call i32 @"??$Do@UOne@@H@?$Visit@U?$Seq@$0A@$00$01@@@@SAHAEAUOne@@AEAH@Z"(ptr %v49, ptr %v51)
  store i32 %t0, ptr %v53, align 4
  %t1 = call i32 @"??$Do@UTwo@@HH@?$Visit@U?$Seq@$0A@$00@@@@SAHAEAUTwo@@AEAH1@Z"(ptr %v50, ptr %v51, ptr %v52)
  store i32 %t1, ptr %v54, align 4
  %t2 = call i32 @"??$Do@UTwo@@HH@?$Visit@U?$Seq@$0A@$00$01$02@@@@SAHAEAUTwo@@AEAH1@Z"(ptr %v50, ptr %v52, ptr %v51)
  store i32 %t2, ptr %v55, align 4
  %t3 = load i32, ptr %v49, align 4
  %t4 = load i32, ptr %v50, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = load i32, ptr %v53, align 4
  %t8 = mul nsw i32 %t7, 10000
  %t9 = add nsw i32 %t6, %t8
  %t10 = load i32, ptr %v54, align 4
  %t11 = mul nsw i32 %t10, 100000
  %t12 = add nsw i32 %t9, %t11
  %t13 = load i32, ptr %v55, align 4
  %t14 = mul nsw i32 %t13, 1000000
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define linkonce_odr dso_local i32 @"??$Do@UOne@@H@?$Visit@U?$Seq@$0A@$00$01@@@@SAHAEAUOne@@AEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v30 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  %v34 = alloca [4 x i32], align 4
  store ptr %a0, ptr %v30, align 8
  store ptr %a1, ptr %v57, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 16, i1 false)
  store i32 0, ptr %v34, align 4
  %t0 = getelementptr inbounds i8, ptr %v34, i64 4
  %t1 = load ptr, ptr %v30, align 8
  %t2 = load ptr, ptr %v57, align 8
  call void @"??$Each@$0A@UOne@@H@?$Visit@U?$Seq@$0A@$00$01@@@@SAXAEAUOne@@AEAH@Z"(ptr %t1, ptr %t2)
  store i32 0, ptr %t0, align 4
  %t3 = getelementptr inbounds i8, ptr %v34, i64 8
  %t4 = load ptr, ptr %v30, align 8
  %t5 = load ptr, ptr %v57, align 8
  call void @"??$Each@$00UOne@@H@?$Visit@U?$Seq@$0A@$00$01@@@@SAXAEAUOne@@AEAH@Z"(ptr %t4, ptr %t5)
  store i32 0, ptr %t3, align 4
  %t6 = getelementptr inbounds i8, ptr %v34, i64 12
  %t7 = load ptr, ptr %v30, align 8
  %t8 = load ptr, ptr %v57, align 8
  call void @"??$Each@$01UOne@@H@?$Visit@U?$Seq@$0A@$00$01@@@@SAXAEAUOne@@AEAH@Z"(ptr %t7, ptr %t8)
  store i32 0, ptr %t6, align 4
  %t9 = udiv i64 16, 4
  %t10 = trunc i64 %t9 to i32
  ret i32 %t10
}

$"??$Do@UOne@@H@?$Visit@U?$Seq@$0A@$00$01@@@@SAHAEAUOne@@AEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Do@UTwo@@HH@?$Visit@U?$Seq@$0A@$00@@@@SAHAEAUTwo@@AEAH1@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v30 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  %v34 = alloca [3 x i32], align 4
  store ptr %a0, ptr %v30, align 8
  store ptr %a1, ptr %v57, align 8
  store ptr %a2, ptr %v58, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 12, i1 false)
  store i32 0, ptr %v34, align 4
  %t0 = getelementptr inbounds i8, ptr %v34, i64 4
  %t1 = load ptr, ptr %v30, align 8
  %t2 = load ptr, ptr %v57, align 8
  %t3 = load ptr, ptr %v58, align 8
  call void @"??$Each@$0A@UTwo@@HH@?$Visit@U?$Seq@$0A@$00@@@@SAXAEAUTwo@@AEAH1@Z"(ptr %t1, ptr %t2, ptr %t3)
  store i32 0, ptr %t0, align 4
  %t4 = getelementptr inbounds i8, ptr %v34, i64 8
  %t5 = load ptr, ptr %v30, align 8
  %t6 = load ptr, ptr %v57, align 8
  %t7 = load ptr, ptr %v58, align 8
  call void @"??$Each@$00UTwo@@HH@?$Visit@U?$Seq@$0A@$00@@@@SAXAEAUTwo@@AEAH1@Z"(ptr %t5, ptr %t6, ptr %t7)
  store i32 0, ptr %t4, align 4
  %t8 = udiv i64 12, 4
  %t9 = trunc i64 %t8 to i32
  ret i32 %t9
}

$"??$Do@UTwo@@HH@?$Visit@U?$Seq@$0A@$00@@@@SAHAEAUTwo@@AEAH1@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Do@UTwo@@HH@?$Visit@U?$Seq@$0A@$00$01$02@@@@SAHAEAUTwo@@AEAH1@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v30 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  %v34 = alloca [5 x i32], align 4
  store ptr %a0, ptr %v30, align 8
  store ptr %a1, ptr %v57, align 8
  store ptr %a2, ptr %v58, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 20, i1 false)
  store i32 0, ptr %v34, align 4
  %t0 = getelementptr inbounds i8, ptr %v34, i64 4
  %t1 = load ptr, ptr %v30, align 8
  %t2 = load ptr, ptr %v57, align 8
  %t3 = load ptr, ptr %v58, align 8
  call void @"??$Each@$0A@UTwo@@HH@?$Visit@U?$Seq@$0A@$00$01$02@@@@SAXAEAUTwo@@AEAH1@Z"(ptr %t1, ptr %t2, ptr %t3)
  store i32 0, ptr %t0, align 4
  %t4 = getelementptr inbounds i8, ptr %v34, i64 8
  %t5 = load ptr, ptr %v30, align 8
  %t6 = load ptr, ptr %v57, align 8
  %t7 = load ptr, ptr %v58, align 8
  call void @"??$Each@$00UTwo@@HH@?$Visit@U?$Seq@$0A@$00$01$02@@@@SAXAEAUTwo@@AEAH1@Z"(ptr %t5, ptr %t6, ptr %t7)
  store i32 0, ptr %t4, align 4
  %t8 = getelementptr inbounds i8, ptr %v34, i64 12
  %t9 = load ptr, ptr %v30, align 8
  %t10 = load ptr, ptr %v57, align 8
  %t11 = load ptr, ptr %v58, align 8
  call void @"??$Each@$01UTwo@@HH@?$Visit@U?$Seq@$0A@$00$01$02@@@@SAXAEAUTwo@@AEAH1@Z"(ptr %t9, ptr %t10, ptr %t11)
  store i32 0, ptr %t8, align 4
  %t12 = getelementptr inbounds i8, ptr %v34, i64 16
  %t13 = load ptr, ptr %v30, align 8
  %t14 = load ptr, ptr %v57, align 8
  %t15 = load ptr, ptr %v58, align 8
  call void @"??$Each@$02UTwo@@HH@?$Visit@U?$Seq@$0A@$00$01$02@@@@SAXAEAUTwo@@AEAH1@Z"(ptr %t13, ptr %t14, ptr %t15)
  store i32 0, ptr %t12, align 4
  %t16 = udiv i64 20, 4
  %t17 = trunc i64 %t16 to i32
  ret i32 %t17
}

$"??$Do@UTwo@@HH@?$Visit@U?$Seq@$0A@$00$01$02@@@@SAHAEAUTwo@@AEAH1@Z" = comdat any

define linkonce_odr dso_local void @"??$Each@$0A@UOne@@H@?$Visit@U?$Seq@$0A@$00$01@@@@SAXAEAUOne@@AEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v24 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  store ptr %a1, ptr %v57, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load ptr, ptr %v57, align 8
  %t2 = load i32, ptr %t1, align 4
  call void @"??ROne@@QEAAXIH@Z"(ptr %t0, i32 0, i32 %t2)
  ret void
}

$"??$Each@$0A@UOne@@H@?$Visit@U?$Seq@$0A@$00$01@@@@SAXAEAUOne@@AEAH@Z" = comdat any

define linkonce_odr dso_local void @"??$Each@$00UOne@@H@?$Visit@U?$Seq@$0A@$00$01@@@@SAXAEAUOne@@AEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v24 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  store ptr %a1, ptr %v57, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load ptr, ptr %v57, align 8
  %t2 = load i32, ptr %t1, align 4
  call void @"??ROne@@QEAAXIH@Z"(ptr %t0, i32 1, i32 %t2)
  ret void
}

$"??$Each@$00UOne@@H@?$Visit@U?$Seq@$0A@$00$01@@@@SAXAEAUOne@@AEAH@Z" = comdat any

define linkonce_odr dso_local void @"??$Each@$01UOne@@H@?$Visit@U?$Seq@$0A@$00$01@@@@SAXAEAUOne@@AEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v24 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  store ptr %a1, ptr %v57, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load ptr, ptr %v57, align 8
  %t2 = load i32, ptr %t1, align 4
  call void @"??ROne@@QEAAXIH@Z"(ptr %t0, i32 2, i32 %t2)
  ret void
}

$"??$Each@$01UOne@@H@?$Visit@U?$Seq@$0A@$00$01@@@@SAXAEAUOne@@AEAH@Z" = comdat any

define linkonce_odr dso_local void @"??$Each@$0A@UTwo@@HH@?$Visit@U?$Seq@$0A@$00@@@@SAXAEAUTwo@@AEAH1@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v24 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  store ptr %a1, ptr %v57, align 8
  store ptr %a2, ptr %v58, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load ptr, ptr %v57, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v58, align 8
  %t4 = load i32, ptr %t3, align 4
  call void @"??RTwo@@QEAAXIHH@Z"(ptr %t0, i32 0, i32 %t2, i32 %t4)
  ret void
}

$"??$Each@$0A@UTwo@@HH@?$Visit@U?$Seq@$0A@$00@@@@SAXAEAUTwo@@AEAH1@Z" = comdat any

define linkonce_odr dso_local void @"??$Each@$00UTwo@@HH@?$Visit@U?$Seq@$0A@$00@@@@SAXAEAUTwo@@AEAH1@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v24 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  store ptr %a1, ptr %v57, align 8
  store ptr %a2, ptr %v58, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load ptr, ptr %v57, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v58, align 8
  %t4 = load i32, ptr %t3, align 4
  call void @"??RTwo@@QEAAXIHH@Z"(ptr %t0, i32 1, i32 %t2, i32 %t4)
  ret void
}

$"??$Each@$00UTwo@@HH@?$Visit@U?$Seq@$0A@$00@@@@SAXAEAUTwo@@AEAH1@Z" = comdat any

define linkonce_odr dso_local void @"??$Each@$0A@UTwo@@HH@?$Visit@U?$Seq@$0A@$00$01$02@@@@SAXAEAUTwo@@AEAH1@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v24 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  store ptr %a1, ptr %v57, align 8
  store ptr %a2, ptr %v58, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load ptr, ptr %v57, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v58, align 8
  %t4 = load i32, ptr %t3, align 4
  call void @"??RTwo@@QEAAXIHH@Z"(ptr %t0, i32 0, i32 %t2, i32 %t4)
  ret void
}

$"??$Each@$0A@UTwo@@HH@?$Visit@U?$Seq@$0A@$00$01$02@@@@SAXAEAUTwo@@AEAH1@Z" = comdat any

define linkonce_odr dso_local void @"??$Each@$00UTwo@@HH@?$Visit@U?$Seq@$0A@$00$01$02@@@@SAXAEAUTwo@@AEAH1@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v24 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  store ptr %a1, ptr %v57, align 8
  store ptr %a2, ptr %v58, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load ptr, ptr %v57, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v58, align 8
  %t4 = load i32, ptr %t3, align 4
  call void @"??RTwo@@QEAAXIHH@Z"(ptr %t0, i32 1, i32 %t2, i32 %t4)
  ret void
}

$"??$Each@$00UTwo@@HH@?$Visit@U?$Seq@$0A@$00$01$02@@@@SAXAEAUTwo@@AEAH1@Z" = comdat any

define linkonce_odr dso_local void @"??$Each@$01UTwo@@HH@?$Visit@U?$Seq@$0A@$00$01$02@@@@SAXAEAUTwo@@AEAH1@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v24 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  store ptr %a1, ptr %v57, align 8
  store ptr %a2, ptr %v58, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load ptr, ptr %v57, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v58, align 8
  %t4 = load i32, ptr %t3, align 4
  call void @"??RTwo@@QEAAXIHH@Z"(ptr %t0, i32 2, i32 %t2, i32 %t4)
  ret void
}

$"??$Each@$01UTwo@@HH@?$Visit@U?$Seq@$0A@$00$01$02@@@@SAXAEAUTwo@@AEAH1@Z" = comdat any

define linkonce_odr dso_local void @"??$Each@$02UTwo@@HH@?$Visit@U?$Seq@$0A@$00$01$02@@@@SAXAEAUTwo@@AEAH1@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v24 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  store ptr %a1, ptr %v57, align 8
  store ptr %a2, ptr %v58, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load ptr, ptr %v57, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v58, align 8
  %t4 = load i32, ptr %t3, align 4
  call void @"??RTwo@@QEAAXIHH@Z"(ptr %t0, i32 3, i32 %t2, i32 %t4)
  ret void
}

$"??$Each@$02UTwo@@HH@?$Visit@U?$Seq@$0A@$00$01$02@@@@SAXAEAUTwo@@AEAH1@Z" = comdat any

define linkonce_odr dso_local void @"??ROne@@QEAAXIH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca i32, align 4
  %v39 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v38, align 4
  store i32 %a1, ptr %v39, align 4
  %t0 = load i32, ptr %v38, align 4
  %t1 = add i32 %t0, 1
  %t2 = load i32, ptr %v39, align 4
  %t3 = mul nsw i32 %t1, %t2
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, %t3
  store i32 %t6, ptr %t4, align 4
  ret void
}

$"??ROne@@QEAAXIH@Z" = comdat any

define linkonce_odr dso_local void @"??RTwo@@QEAAXIHH@Z"(ptr %this, i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v44 = alloca i32, align 4
  %v45 = alloca i32, align 4
  %v46 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v44, align 4
  store i32 %a1, ptr %v45, align 4
  store i32 %a2, ptr %v46, align 4
  %t0 = load i32, ptr %v44, align 4
  %t1 = add i32 %t0, 1
  %t2 = load i32, ptr %v45, align 4
  %t3 = mul nsw i32 %t1, %t2
  %t4 = load i32, ptr %v46, align 4
  %t5 = add nsw i32 %t3, %t4
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t7, %t5
  store i32 %t8, ptr %t6, align 4
  ret void
}

$"??RTwo@@QEAAXIHH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

