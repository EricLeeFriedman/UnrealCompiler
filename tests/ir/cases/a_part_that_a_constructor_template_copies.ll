target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?h@@3IA" = internal global i32 0, align 4

define dso_local ptr @"??BC3@@QEBAAEBUC1@@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 326)
  ret ptr @"static.51.0"
}

define dso_local void @"?f@@YAXAEBUC0@@@Z"(ptr %a0) {
L0:
  %v52 = alloca ptr, align 8
  store ptr %a0, ptr %v52, align 8
  %t0 = load ptr, ptr %v52, align 8
  %t1 = load i32, ptr %t0, align 4
  call void @"?note@@YAXH@Z"(i32 %t1)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v60 = alloca [1 x i8], align 1
  %v61 = alloca ptr, align 8
  %v62 = alloca ptr, align 8
  store i32 0, ptr @"?h@@3IA", align 4
  call void @"??$copy@UH1@@@@YAXXZ"()
  call void @"??$copy@UH0@@@@YAXXZ"()
  call void @"??$copy@UH3@@@@YAXXZ"()
  call void @"??$copy@UH5@@@@YAXXZ"()
  %t0 = call ptr @"??BC3@@QEBAAEBUC1@@XZ"(ptr %v60)
  store ptr %t0, ptr %v61, align 8
  %t1 = load ptr, ptr %v61, align 8
  %t2 = load i32, ptr %t1, align 4
  call void @"?note@@YAXH@Z"(i32 %t2)
  %t3 = call ptr @"??BC3@@QEBAAEBUC1@@XZ"(ptr %v60)
  call void @"?f@@YAXAEBUC0@@@Z"(ptr %t3)
  call void @"??$?BUC0@@@C3@@QEBA?AUC0@@XZ"(ptr %v60, ptr sret([4 x i8]) align 4 %m0)
  store ptr %m0, ptr %v62, align 8
  %t4 = load ptr, ptr %v62, align 8
  %t5 = load i32, ptr %t4, align 4
  call void @"?note@@YAXH@Z"(i32 %t5)
  %t6 = load i32, ptr @"?h@@3IA", align 4
  %t7 = urem i32 %t6, 100000007
  ret i32 %t7
}

define internal void @"?note@@YAXH@Z"(i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr @"?h@@3IA", align 4
  %t1 = mul i32 %t0, 131
  %t2 = load i32, ptr %v12, align 4
  %t3 = add i32 %t1, %t2
  %t4 = add i32 %t3, 1
  store i32 %t4, ptr @"?h@@3IA", align 4
  ret void
}

define linkonce_odr dso_local void @"??$copy@UH1@@@@YAXXZ"() comdat {
L0:
  %v57 = alloca [4 x i8], align 4
  %v58 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0L0@@QEAA@XZ"(ptr %v57)
  %t1 = call ptr @"??$?0AEAUL0@@@L0@@QEAA@AEAU0@@Z"(ptr %v58, ptr %v57)
  call void @"?note@@YAXH@Z"(i32 1000)
  ret void
}

$"??$copy@UH1@@@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$copy@UH0@@@@YAXXZ"() comdat {
L0:
  %v57 = alloca [8 x i8], align 4
  %v58 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0L0@@QEAA@XZ"(ptr %v57)
  %t1 = getelementptr inbounds i8, ptr %v57, i64 4
  %t2 = call ptr @"??0L0@@QEAA@XZ"(ptr %t1)
  %t3 = call ptr @"??$?0AEAUL0@@@L0@@QEAA@AEAU0@@Z"(ptr %v58, ptr %v57)
  %t4 = getelementptr inbounds i8, ptr %v58, i64 4
  %t5 = getelementptr inbounds i8, ptr %v57, i64 4
  %t6 = call ptr @"??$?0AEAUL0@@@L0@@QEAA@AEAU0@@Z"(ptr %t4, ptr %t5)
  call void @"?note@@YAXH@Z"(i32 1000)
  ret void
}

$"??$copy@UH0@@@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$copy@UH3@@@@YAXXZ"() comdat {
L0:
  %v57 = alloca [4 x i8], align 4
  %v58 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0L0@@QEAA@XZ"(ptr %v57)
  %t1 = call ptr @"??$?0AEAUL0@@@L0@@QEAA@AEAU0@@Z"(ptr %v58, ptr %v57)
  call void @"?note@@YAXH@Z"(i32 1000)
  ret void
}

$"??$copy@UH3@@@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$copy@UH5@@@@YAXXZ"() comdat {
L0:
  %v57 = alloca [8 x i8], align 4
  %v58 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0L0@@QEAA@XZ"(ptr %v57)
  %t1 = getelementptr inbounds i8, ptr %v57, i64 4
  %t2 = call ptr @"??0L0@@QEAA@XZ"(ptr %t1)
  %t3 = call ptr @"??$?0AEAUL0@@@L0@@QEAA@AEAU0@@Z"(ptr %v58, ptr %v57)
  %t4 = getelementptr inbounds i8, ptr %v58, i64 4
  %t5 = getelementptr inbounds i8, ptr %v57, i64 4
  %t6 = call ptr @"??$?0AEAUL0@@@L0@@QEAA@AEAU0@@Z"(ptr %t4, ptr %t5)
  call void @"?note@@YAXH@Z"(i32 1000)
  ret void
}

$"??$copy@UH5@@@@YAXXZ" = comdat any

define linkonce_odr dso_local void @"??$?BUC0@@@C3@@QEBA?AUC0@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 324)
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  store i32 9, ptr %ret, align 4
  ret void
}

$"??$?BUC0@@@C3@@QEBA?AUC0@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0L0@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0L0@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEAUL0@@@L0@@QEAA@AEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  call void @"?note@@YAXH@Z"(i32 77)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0AEAUL0@@@L0@@QEAA@AEAU0@@Z" = comdat any

@"static.51.0" = internal global [4 x i8] c"\09\00\00\00", align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

