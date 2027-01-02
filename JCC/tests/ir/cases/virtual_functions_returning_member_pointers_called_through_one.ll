target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?v@M@@UEAAP8V@@EAAHH@ZH@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v44 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v44, align 4
  %t0 = load i32, ptr %v44, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t0, %t3
  %t5 = icmp sgt i32 %t4, 4
  br i1 %t5, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t6 = phi { ptr, i32 } [ { ptr @"?f@V@@QEAAHH@Z", i32 0 }, %L1 ], [ { ptr @"?g@V@@QEAAHH@Z", i32 0 }, %L2 ]
  store { ptr, i32 } %t6, ptr %ret, align 8
  ret void
}

define dso_local void @"?w@M@@UEAAP8V@@EAAHH@ZHH@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %this, i32 %a0, i32 %a1) {
L0:
  %this.addr = alloca ptr, align 8
  %v46 = alloca i32, align 4
  %v47 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v46, align 4
  store i32 %a1, ptr %v47, align 4
  %t0 = load i32, ptr %v47, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp sgt i32 %t0, %t3
  br i1 %t4, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi { ptr, i32 } [ { ptr @"?f@V@@QEAAHH@Z", i32 0 }, %L1 ], [ { ptr @"?g@V@@QEAAHH@Z", i32 0 }, %L2 ]
  store { ptr, i32 } %t5, ptr %ret, align 8
  ret void
}

define dso_local void @"?v@N@@UEAAP8V@@EAAHH@ZH@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v49 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v49, align 4
  store { ptr, i32 } { ptr @"?f@V@@QEAAHH@Z", i32 0 }, ptr %ret, align 8
  ret void
}

define dso_local void @"?v@O@@UEAAP8V@@EAAHH@ZH@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v51 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v51, align 4
  %t0 = load i32, ptr %v51, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 32
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t0, %t3
  br i1 %t4, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi { ptr, i32 } [ { ptr @"?f@V@@QEAAHH@Z", i32 0 }, %L1 ], [ { ptr @"?g@V@@QEAAHH@Z", i32 0 }, %L2 ]
  store { ptr, i32 } %t5, ptr %ret, align 8
  ret void
}

define dso_local i32 @"?with@@YAHP8V@@EAAHH@Z@Z"(ptr %a0) {
L0:
  %v53 = alloca ptr, align 8
  %v55 = alloca [12 x i8], align 4
  store ptr %a0, ptr %v53, align 8
  store i32 1, ptr %v55, align 4
  %t0 = getelementptr inbounds i8, ptr %v55, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v55, i64 8
  store i32 5, ptr %t1, align 4
  %t2 = load ptr, ptr %v53, align 8
  %t3 = load { ptr, i32 }, ptr %t2, align 8
  %t4 = extractvalue { ptr, i32 } %t3, 0
  %t5 = extractvalue { ptr, i32 } %t3, 1
  %t6 = sext i32 %t5 to i64
  %t7 = getelementptr inbounds i8, ptr %v55, i64 %t6
  %t8 = call i32 %t4(ptr %t7, i32 4)
  ret i32 %t8
}

define dso_local ptr @"?other@@YAAEAUN@@AEAUO@@@Z"(ptr %a0) {
L0:
  %v56 = alloca ptr, align 8
  store ptr %a0, ptr %v56, align 8
  %t0 = load ptr, ptr %v56, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  ret ptr %t1
}

define dso_local ptr @"?first@@YAAEAUM@@AEAU1@@Z"(ptr %a0) {
L0:
  %v58 = alloca ptr, align 8
  store ptr %a0, ptr %v58, align 8
  %t0 = load ptr, ptr %v58, align 8
  ret ptr %t0
}

define dso_local i32 @"?c_0@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %v61 = alloca [40 x i8], align 8
  %v63 = alloca ptr, align 8
  %v65 = alloca ptr, align 8
  store ptr @"??_7M@@6B@", ptr %v61, align 8
  %t0 = getelementptr inbounds i8, ptr %v61, i64 8
  store i32 3, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v61, i64 16
  store ptr @"??_7N@@6B@", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 9, ptr %t2, align 4
  store ptr @"??_7O@@6BM@@@", ptr %v61, align 8
  %t3 = getelementptr inbounds i8, ptr %v61, i64 16
  store ptr @"??_7O@@6BN@@@", ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %v61, i64 32
  store i32 11, ptr %t4, align 4
  store ptr @"??_9M@@$BA@AA", ptr %v63, align 8
  store ptr @"??_9N@@$BA@AA", ptr %v65, align 8
  %t5 = call ptr @"?first@@YAAEAUM@@AEAU1@@Z"(ptr %v61)
  %t6 = load ptr, ptr %v63, align 8
  call void %t6(ptr sret([16 x i8]) align 8 %m1, ptr %t5, i32 11)
  %t7 = load { ptr, i32 }, ptr %m1, align 8
  store { ptr, i32 } %t7, ptr %m0, align 8
  %t8 = call i32 @"?with@@YAHP8V@@EAAHH@Z@Z"(ptr %m0)
  %t9 = mul nsw i32 %t8, 100
  %t10 = call ptr @"?other@@YAAEAUN@@AEAUO@@@Z"(ptr %v61)
  %t11 = load ptr, ptr %v65, align 8
  call void %t11(ptr sret([16 x i8]) align 8 %m3, ptr %t10, i32 1)
  %t12 = load { ptr, i32 }, ptr %m3, align 8
  store { ptr, i32 } %t12, ptr %m2, align 8
  %t13 = call i32 @"?with@@YAHP8V@@EAAHH@Z@Z"(ptr %m2)
  %t14 = add nsw i32 %t9, %t13
  ret i32 %t14
}

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %v67 = alloca [16 x i8], align 8
  %v70 = alloca ptr, align 8
  store ptr @"??_7M@@6B@", ptr %v67, align 8
  %t0 = getelementptr inbounds i8, ptr %v67, i64 8
  store i32 3, ptr %t0, align 4
  store ptr @"??_9M@@$B7AA", ptr %v70, align 8
  %t1 = load ptr, ptr %v70, align 8
  call void %t1(ptr sret([16 x i8]) align 8 %m1, ptr %v67, i32 1, i32 4)
  %t2 = load { ptr, i32 }, ptr %m1, align 8
  store { ptr, i32 } %t2, ptr %m0, align 8
  %t3 = call i32 @"?with@@YAHP8V@@EAAHH@Z@Z"(ptr %m0)
  %t4 = mul nsw i32 %t3, 100
  %t5 = load ptr, ptr %v70, align 8
  call void %t5(ptr sret([16 x i8]) align 8 %m3, ptr %v67, i32 4, i32 1)
  %t6 = load { ptr, i32 }, ptr %m3, align 8
  store { ptr, i32 } %t6, ptr %m2, align 8
  %t7 = call i32 @"?with@@YAHP8V@@EAAHH@Z@Z"(ptr %m2)
  %t8 = add nsw i32 %t4, %t7
  ret i32 %t8
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v72 = alloca i32, align 4
  store i32 0, ptr %v72, align 4
  %t0 = load i32, ptr %v72, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v72, align 4
  %t4 = load i32, ptr %v72, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v72, align 4
  %t8 = load i32, ptr %v72, align 4
  %t9 = and i32 %t8, 2147483647
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"?f@V@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v20, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %v20, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"?f@V@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@V@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v22, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %v22, align 4
  %t4 = mul nsw i32 %t2, %t3
  ret i32 %t4
}

$"?g@V@@QEAAHH@Z" = comdat any

@"??_7M@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?v@M@@UEAAP8V@@EAAHH@ZH@Z", ptr @"?w@M@@UEAAP8V@@EAAHH@ZHH@Z"], comdat, align 8

$"??_7M@@6B@" = comdat any

@"??_7N@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?v@N@@UEAAP8V@@EAAHH@ZH@Z"], comdat, align 8

$"??_7N@@6B@" = comdat any

@"??_7O@@6BM@@@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?v@O@@UEAAP8V@@EAAHH@ZH@Z", ptr @"?w@M@@UEAAP8V@@EAAHH@ZHH@Z"], comdat, align 8

$"??_7O@@6BM@@@" = comdat any

define linkonce_odr dso_local void @"?v@O@@WBA@EAAP8V@@EAAHH@ZH@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %this, i32 %a0) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 -16
  tail call void @"?v@O@@UEAAP8V@@EAAHH@ZH@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %t0, i32 %a0)
  ret void
}

$"?v@O@@WBA@EAAP8V@@EAAHH@ZH@Z" = comdat any

@"??_7O@@6BN@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?v@O@@WBA@EAAP8V@@EAAHH@ZH@Z"], comdat, align 8

$"??_7O@@6BN@@@" = comdat any

$"??_9M@@$BA@AA" = comdat any

define linkonce_odr dso_local void @"??_9M@@$BA@AA"(ptr %ret, ptr %this, ...) "thunk" comdat {
L0:
  %table = load ptr, ptr %this, align 8
  %place = getelementptr inbounds ptr, ptr %table, i64 0
  %function = load ptr, ptr %place, align 8
  musttail call void (ptr, ptr, ...) %function(ptr %ret, ptr %this, ...)
  ret void
}

$"??_9N@@$BA@AA" = comdat any

define linkonce_odr dso_local void @"??_9N@@$BA@AA"(ptr %ret, ptr %this, ...) "thunk" comdat {
L0:
  %table = load ptr, ptr %this, align 8
  %place = getelementptr inbounds ptr, ptr %table, i64 0
  %function = load ptr, ptr %place, align 8
  musttail call void (ptr, ptr, ...) %function(ptr %ret, ptr %this, ...)
  ret void
}

$"??_9M@@$B7AA" = comdat any

define linkonce_odr dso_local void @"??_9M@@$B7AA"(ptr %ret, ptr %this, ...) "thunk" comdat {
L0:
  %table = load ptr, ptr %this, align 8
  %place = getelementptr inbounds ptr, ptr %table, i64 1
  %function = load ptr, ptr %place, align 8
  musttail call void (ptr, ptr, ...) %function(ptr %ret, ptr %this, ...)
  ret void
}

