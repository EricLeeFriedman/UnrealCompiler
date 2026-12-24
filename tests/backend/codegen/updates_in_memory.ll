; Numbers added to and the like in memory, by one instruction where that does the same; and what an atomic subtraction leaves.
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.33.0"

%struct.S = type { [40 x i8], i8, i16, i32, i64, i32 }

@__const.main.q = private unnamed_addr constant [2 x i64] [i64 -3, i64 4], align 16
@sum = internal unnamed_addr global i64 0, align 8

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @"?bytes@@YAXPEAUS@@H@Z"(ptr nocapture noundef %0, i32 noundef %1) local_unnamed_addr #0 {
  %3 = sext i32 %1 to i64
  %4 = getelementptr inbounds %struct.S, ptr %0, i64 %3
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 40
  %6 = load i8, ptr %5, align 8
  %7 = add i8 %6, 1
  store i8 %7, ptr %5, align 8
  %8 = getelementptr inbounds nuw i8, ptr %4, i64 42
  %9 = load i16, ptr %8, align 2
  %10 = add i16 %9, -1
  store i16 %10, ptr %8, align 2
  %11 = getelementptr inbounds nuw i8, ptr %4, i64 44
  %12 = load i32, ptr %11, align 4
  %13 = add i32 %12, 128
  store i32 %13, ptr %11, align 4
  %14 = getelementptr inbounds nuw i8, ptr %4, i64 48
  %15 = load i64, ptr %14, align 8
  %16 = add i64 %15, -128
  store i64 %16, ptr %14, align 8
  ret void
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @"?more@@YAXPEAUS@@I_K@Z"(ptr nocapture noundef %0, i32 noundef %1, i64 noundef %2) local_unnamed_addr #0 {
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %5 = load i8, ptr %4, align 8
  %6 = xor i8 %5, -1
  store i8 %6, ptr %4, align 8
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 42
  %8 = load i16, ptr %7, align 2
  %9 = trunc i32 %1 to i16
  %10 = or i16 %8, %9
  store i16 %10, ptr %7, align 2
  %11 = xor i32 %1, -1
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 44
  %13 = load i32, ptr %12, align 4
  %14 = and i32 %13, %11
  store i32 %14, ptr %12, align 4
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %16 = load i64, ptr %15, align 8
  %17 = xor i64 %16, %2
  store i64 %17, ptr %15, align 8
  ret void
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @"?wide@@YAXPEAUS@@_K@Z"(ptr nocapture noundef %0, i64 noundef %1) local_unnamed_addr #0 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 48
  %4 = load i64, ptr %3, align 8
  %5 = sub i64 %1, %4
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 44
  %7 = load i32, ptr %6, align 4
  %8 = xor i32 %7, -1
  store i32 %8, ptr %6, align 4
  %9 = and i64 %5, -553782345729
  %10 = or disjoint i64 %9, 549755813888
  store i64 %10, ptr %3, align 8
  ret void
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @"?two@@YAXPEAUS@@0@Z"(ptr nocapture noundef %0, ptr nocapture noundef readonly %1) local_unnamed_addr #0 {
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 44
  %4 = load i32, ptr %3, align 4
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 44
  %6 = load i32, ptr %5, align 4
  %7 = add i32 %6, %4
  store i32 %7, ptr %5, align 4
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 40
  %9 = load i8, ptr %8, align 8
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %11 = load i8, ptr %10, align 8
  %12 = add i8 %11, %9
  store i8 %12, ptr %10, align 8
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 42
  %14 = load i16, ptr %13, align 2
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 42
  %16 = load i16, ptr %15, align 2
  %17 = and i16 %16, %14
  store i16 %17, ptr %13, align 2
  ret void
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local noundef i32 @"?between@@YAHPEAUS@@PEAI@Z"(ptr nocapture noundef %0, ptr nocapture noundef writeonly initializes((0, 4)) %1) local_unnamed_addr #0 {
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 44
  %4 = load i32, ptr %3, align 4
  store i32 7, ptr %1, align 4
  %5 = add i32 %4, 1
  store i32 %5, ptr %3, align 4
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 56
  %7 = load i32, ptr %6, align 8
  ret i32 %7
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local noundef i32 @"?kept@@YAIPEAUS@@@Z"(ptr nocapture noundef %0) local_unnamed_addr #0 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 44
  %3 = load i32, ptr %2, align 4
  %4 = add i32 %3, 1
  store i32 %4, ptr %2, align 4
  ret i32 %4
}

; Function Attrs: mustprogress nofree noinline norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @"?twice@@YAXPEAUS@@@Z"(ptr nocapture noundef %0) local_unnamed_addr #0 {
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 44
  %3 = load i32, ptr %2, align 4
  %4 = shl i32 %3, 1
  store i32 %4, ptr %2, align 4
  ret void
}

; Function Attrs: mustprogress nofree noinline norecurse nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local noundef zeroext i1 @"?last@@YA_NPECJ@Z"(ptr nocapture noundef %0) local_unnamed_addr #2 {
  %2 = atomicrmw add ptr %0, i32 -1 seq_cst, align 4
  %3 = icmp eq i32 %2, 1
  ret i1 %3
}

; Function Attrs: mustprogress nofree noinline norecurse nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local noundef range(i32 1, 3) i32 @"?release@@YAHPECJPEAH@Z"(ptr nocapture noundef %0, ptr nocapture noundef %1) local_unnamed_addr #2 {
  %3 = atomicrmw sub ptr %0, i32 1 seq_cst, align 4
  %4 = icmp eq i32 %3, 1
  br i1 %4, label %5, label %8

5:                                                ; preds = %2
  %6 = load i32, ptr %1, align 4
  %7 = add nsw i32 %6, 5
  store i32 %7, ptr %1, align 4
  br label %8

8:                                                ; preds = %2, %5
  %9 = phi i32 [ 1, %5 ], [ 2, %2 ]
  ret i32 %9
}

; Function Attrs: mustprogress nofree noinline norecurse nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local noundef range(i32 10, 21) i32 @"?added@@YAHPEC_JH@Z"(ptr nocapture noundef %0, i32 noundef %1) local_unnamed_addr #2 {
  %3 = sext i32 %1 to i64
  %4 = getelementptr inbounds i64, ptr %0, i64 %3
  %5 = atomicrmw add ptr %4, i64 3 seq_cst, align 8
  %6 = icmp eq i64 %5, -3
  %7 = select i1 %6, i32 10, i32 20
  ret i32 %7
}

; Function Attrs: mustprogress nofree noinline norecurse nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local noundef range(i32 3, 5) i32 @"?notlast@@YAHPECJ@Z"(ptr nocapture noundef %0) local_unnamed_addr #2 {
  %2 = atomicrmw add ptr %0, i32 -1 seq_cst, align 4
  %3 = icmp eq i32 %2, 2
  %4 = select i1 %3, i32 3, i32 4
  ret i32 %4
}

; Function Attrs: mustprogress nofree noinline norecurse nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local noundef i32 @"?read_after@@YAHPECJPEAH@Z"(ptr nocapture noundef %0, ptr nocapture noundef readonly %1) local_unnamed_addr #2 {
  %3 = atomicrmw add ptr %0, i32 -1 seq_cst, align 4
  %4 = load i32, ptr %1, align 4
  %5 = icmp eq i32 %3, 1
  %6 = sub nsw i32 0, %4
  %7 = select i1 %5, i32 %4, i32 %6
  ret i32 %7
}

; Function Attrs: mustprogress nofree norecurse nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none) uwtable
define dso_local noundef range(i32 0, 13) i32 @main() local_unnamed_addr #3 {
  %1 = alloca [3 x %struct.S], align 16
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca [2 x i64], align 16
  call void @llvm.lifetime.start.p0(i64 192, ptr nonnull %1) #6
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(192) %1, i8 0, i64 192, i1 false)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 64
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 104
  store i8 -1, ptr %6, align 8
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 106
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 108
  store i32 -64, ptr %8, align 4
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 112
  store i64 5, ptr %9, align 16
  call void @"?bytes@@YAXPEAUS@@H@Z"(ptr noundef nonnull %1, i32 noundef 1)
  %10 = load i8, ptr %6, align 8
  %11 = zext i8 %10 to i64
  %12 = load i64, ptr @sum, align 8
  %13 = mul i64 %12, 1000003
  %14 = add i64 %13, %11
  %15 = load i16, ptr %7, align 2
  %16 = zext i16 %15 to i64
  %17 = mul i64 %14, 1000003
  %18 = add i64 %17, %16
  %19 = load i32, ptr %8, align 4
  %20 = zext i32 %19 to i64
  %21 = mul i64 %18, 1000003
  %22 = add i64 %21, %20
  %23 = load i64, ptr %9, align 16
  %24 = mul i64 %22, 1000003
  %25 = add i64 %24, %23
  store i64 %25, ptr @sum, align 8
  %26 = icmp ne i8 %10, 0
  %27 = icmp ne i16 %15, -1
  %28 = select i1 %26, i1 true, i1 %27
  %29 = icmp ne i32 %19, 64
  %30 = select i1 %28, i1 true, i1 %29
  %31 = icmp ne i64 %23, -123
  %32 = select i1 %30, i1 true, i1 %31
  br i1 %32, label %166, label %33

33:                                               ; preds = %0
  call void @"?more@@YAXPEAUS@@I_K@Z"(ptr noundef nonnull %5, i32 noundef 74565, i64 noundef 81985529216486895)
  %34 = load i8, ptr %6, align 8
  %35 = zext i8 %34 to i64
  %36 = mul i64 %25, 1000003
  %37 = add i64 %36, %35
  %38 = load i16, ptr %7, align 2
  %39 = zext i16 %38 to i64
  %40 = mul i64 %37, 1000003
  %41 = add i64 %40, %39
  %42 = load i32, ptr %8, align 4
  %43 = zext i32 %42 to i64
  %44 = mul i64 %41, 1000003
  %45 = add i64 %44, %43
  %46 = load i64, ptr %9, align 16
  %47 = mul i64 %45, 1000003
  %48 = add i64 %47, %46
  store i64 %48, ptr @sum, align 8
  %49 = icmp ne i8 %34, -1
  %50 = icmp ne i16 %38, -1
  %51 = select i1 %49, i1 true, i1 %50
  %52 = icmp ne i32 %42, 0
  %53 = select i1 %51, i1 true, i1 %52
  %54 = icmp ne i64 %46, -81985529216486806
  %55 = select i1 %53, i1 true, i1 %54
  br i1 %55, label %166, label %56

56:                                               ; preds = %33
  call void @"?wide@@YAXPEAUS@@_K@Z"(ptr noundef nonnull %5, i64 noundef 77)
  %57 = load i8, ptr %6, align 8
  %58 = zext i8 %57 to i64
  %59 = mul i64 %48, 1000003
  %60 = add i64 %59, %58
  %61 = load i16, ptr %7, align 2
  %62 = zext i16 %61 to i64
  %63 = mul i64 %60, 1000003
  %64 = add i64 %63, %62
  %65 = load i32, ptr %8, align 4
  %66 = zext i32 %65 to i64
  %67 = mul i64 %64, 1000003
  %68 = add i64 %67, %66
  %69 = load i64, ptr %9, align 16
  %70 = mul i64 %68, 1000003
  %71 = add i64 %70, %69
  %72 = getelementptr inbounds nuw i8, ptr %1, i64 40
  store i8 -56, ptr %72, align 8
  %73 = getelementptr inbounds nuw i8, ptr %1, i64 42
  store i16 -3856, ptr %73, align 2
  %74 = getelementptr inbounds nuw i8, ptr %1, i64 44
  store i32 9, ptr %74, align 4
  call void @"?two@@YAXPEAUS@@0@Z"(ptr noundef nonnull %1, ptr noundef nonnull %5)
  %75 = load i8, ptr %72, align 8
  %76 = zext i8 %75 to i64
  %77 = mul i64 %71, 1000003
  %78 = add i64 %77, %76
  %79 = load i16, ptr %73, align 2
  %80 = zext i16 %79 to i64
  %81 = mul i64 %78, 1000003
  %82 = add i64 %81, %80
  %83 = load i32, ptr %74, align 4
  %84 = zext i32 %83 to i64
  %85 = mul i64 %82, 1000003
  %86 = add i64 %85, %84
  %87 = getelementptr inbounds nuw i8, ptr %1, i64 48
  %88 = load i64, ptr %87, align 16
  %89 = mul i64 %86, 1000003
  %90 = add i64 %89, %88
  store i64 %90, ptr @sum, align 8
  %91 = icmp ne i8 %75, -57
  %92 = icmp ne i16 %79, -3856
  %93 = select i1 %91, i1 true, i1 %92
  br i1 %93, label %166, label %94

94:                                               ; preds = %56
  %95 = load i32, ptr %8, align 4
  %96 = add i32 %95, 9
  %97 = icmp eq i32 %83, %96
  br i1 %97, label %98, label %166

98:                                               ; preds = %94
  %99 = getelementptr inbounds nuw i8, ptr %1, i64 128
  %100 = getelementptr inbounds nuw i8, ptr %1, i64 172
  store i32 41, ptr %100, align 4
  %101 = call noundef i32 @"?between@@YAHPEAUS@@PEAI@Z"(ptr noundef nonnull %99, ptr noundef nonnull %100)
  %102 = icmp ne i32 %101, 0
  %103 = load i32, ptr %100, align 4
  %104 = icmp ne i32 %103, 42
  %105 = select i1 %102, i1 true, i1 %104
  br i1 %105, label %166, label %106

106:                                              ; preds = %98
  %107 = call noundef i32 @"?kept@@YAIPEAUS@@@Z"(ptr noundef nonnull %99)
  %108 = icmp ne i32 %107, 43
  %109 = load i32, ptr %100, align 4
  %110 = icmp ne i32 %109, 43
  %111 = select i1 %108, i1 true, i1 %110
  br i1 %111, label %166, label %112

112:                                              ; preds = %106
  call void @"?twice@@YAXPEAUS@@@Z"(ptr noundef nonnull %99)
  %113 = load i32, ptr %100, align 4
  %114 = icmp eq i32 %113, 86
  br i1 %114, label %115, label %166

115:                                              ; preds = %112
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %2) #6
  store i32 2, ptr %2, align 4
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3) #6
  store i32 0, ptr %3, align 4
  %116 = call noundef zeroext i1 @"?last@@YA_NPECJ@Z"(ptr noundef nonnull %2)
  br i1 %116, label %164, label %117

117:                                              ; preds = %115
  %118 = call noundef zeroext i1 @"?last@@YA_NPECJ@Z"(ptr noundef nonnull %2)
  %119 = load i32, ptr %2, align 4
  %120 = icmp eq i32 %119, 0
  %121 = select i1 %118, i1 %120, i1 false
  br i1 %121, label %122, label %164

122:                                              ; preds = %117
  store i32 2, ptr %2, align 4
  %123 = call noundef i32 @"?release@@YAHPECJPEAH@Z"(ptr noundef nonnull %2, ptr noundef nonnull %3)
  %124 = icmp ne i32 %123, 2
  %125 = load i32, ptr %3, align 4
  %126 = icmp ne i32 %125, 0
  %127 = select i1 %124, i1 true, i1 %126
  br i1 %127, label %164, label %128

128:                                              ; preds = %122
  %129 = call noundef i32 @"?release@@YAHPECJPEAH@Z"(ptr noundef nonnull %2, ptr noundef nonnull %3)
  %130 = icmp ne i32 %129, 1
  %131 = load i32, ptr %3, align 4
  %132 = icmp ne i32 %131, 5
  %133 = select i1 %130, i1 true, i1 %132
  br i1 %133, label %164, label %134

134:                                              ; preds = %128
  call void @llvm.lifetime.start.p0(i64 16, ptr nonnull %4) #6
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %4, ptr noundef nonnull align 16 dereferenceable(16) @__const.main.q, i64 16, i1 false)
  %135 = call noundef i32 @"?added@@YAHPEC_JH@Z"(ptr noundef nonnull %4, i32 noundef 0)
  %136 = icmp eq i32 %135, 10
  br i1 %136, label %137, label %162

137:                                              ; preds = %134
  %138 = call noundef i32 @"?added@@YAHPEC_JH@Z"(ptr noundef nonnull %4, i32 noundef 1)
  %139 = icmp ne i32 %138, 20
  %140 = load i64, ptr %4, align 16
  %141 = icmp ne i64 %140, 0
  %142 = select i1 %139, i1 true, i1 %141
  %143 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %144 = load i64, ptr %143, align 8
  %145 = icmp ne i64 %144, 7
  %146 = select i1 %142, i1 true, i1 %145
  br i1 %146, label %162, label %147

147:                                              ; preds = %137
  store i32 2, ptr %2, align 4
  %148 = call noundef i32 @"?notlast@@YAHPECJ@Z"(ptr noundef nonnull %2)
  %149 = icmp eq i32 %148, 3
  br i1 %149, label %150, label %162

150:                                              ; preds = %147
  %151 = call noundef i32 @"?notlast@@YAHPECJ@Z"(ptr noundef nonnull %2)
  %152 = icmp eq i32 %151, 4
  br i1 %152, label %153, label %162

153:                                              ; preds = %150
  store i32 1, ptr %2, align 4
  %154 = call noundef i32 @"?read_after@@YAHPECJPEAH@Z"(ptr noundef nonnull %2, ptr noundef nonnull %3)
  %155 = icmp eq i32 %154, 5
  br i1 %155, label %156, label %162

156:                                              ; preds = %153
  %157 = call noundef i32 @"?read_after@@YAHPECJPEAH@Z"(ptr noundef nonnull %2, ptr noundef nonnull %3)
  %158 = icmp eq i32 %157, -5
  br i1 %158, label %159, label %162

159:                                              ; preds = %156
  %160 = icmp eq i64 %90, -8517926168192456829
  %161 = select i1 %160, i32 0, i32 12
  br label %162

162:                                              ; preds = %153, %156, %147, %150, %134, %137, %159
  %163 = phi i32 [ %161, %159 ], [ 9, %137 ], [ 9, %134 ], [ 10, %150 ], [ 10, %147 ], [ 11, %156 ], [ 11, %153 ]
  call void @llvm.lifetime.end.p0(i64 16, ptr nonnull %4) #6
  br label %164

164:                                              ; preds = %122, %128, %115, %117, %162
  %165 = phi i32 [ %163, %162 ], [ 7, %117 ], [ 7, %115 ], [ 8, %128 ], [ 8, %122 ]
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3) #6
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %2) #6
  br label %166

166:                                              ; preds = %112, %106, %98, %56, %94, %33, %0, %164
  %167 = phi i32 [ %165, %164 ], [ 1, %0 ], [ 2, %33 ], [ 3, %94 ], [ 3, %56 ], [ 4, %98 ], [ 5, %106 ], [ 6, %112 ]
  call void @llvm.lifetime.end.p0(i64 192, ptr nonnull %1) #6
  ret i32 %167
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #4

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #5

attributes #0 = { mustprogress nofree noinline norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+crc32,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { mustprogress nofree noinline norecurse nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+crc32,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree norecurse nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+crc32,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #5 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { nounwind }


