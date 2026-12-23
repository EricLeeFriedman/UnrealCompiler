// The `ue-core` speed benchmark: the kernels. Each one works Core's own types the way engine and
// game code does, on inputs made from a fixed seed. See docs/backend/speed-benchmarks.md in the
// UnrealCompiler repository.

#include "UeCoreBench.h"

#include "Algo/BinarySearch.h"
#include "Algo/Sort.h"
#include "Async/ParallelFor.h"
#include "Delegates/Delegate.h"
#include "HAL/UnrealMemory.h"
#include "Hash/CityHash.h"
#include "Misc/Crc.h"
#include "Serialization/MemoryReader.h"
#include "Serialization/MemoryWriter.h"
#include "Tasks/Task.h"
#include "Templates/Function.h"
#include "Templates/UniquePtr.h"

namespace
{
	// ---- Random numbers and checksums: the program's own, so every build sees the same inputs ----

	struct FBenchRng
	{
		uint64 State;

		explicit FBenchRng(uint64 Seed) : State(Seed * 0x9E3779B97F4A7C15ull) {}

		uint64 Next() // xorshift64*
		{
			State ^= State >> 12;
			State ^= State << 25;
			State ^= State >> 27;
			return State * 0x2545F4914F6CDD1Dull;
		}
		uint32 Below(uint32 N) { return (uint32)(((Next() >> 32) * N) >> 32); }
		double Unit() { return (double)(Next() >> 11) * (1.0 / 9007199254740992.0); } // [0, 1)
		double Range(double Lo, double Hi) { return Lo + (Hi - Lo) * Unit(); }
	};

	inline uint64 Fold(uint64 H, uint64 V)
	{
		H = (H ^ V) * 0x9E3779B97F4A7C15ull;
		return H ^ (H >> 29);
	}

	int32 Scaled(uint32 ScalePercent, int32 Full)
	{
		return FMath::Max(16, (int32)((int64)Full * ScalePercent / 100));
	}

	FString RandomWord(FBenchRng& Rng, int32 MinLength, int32 MaxLength)
	{
		static const TCHAR Letters[] = TEXT("abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ");
		const int32 Length = MinLength + (int32)Rng.Below(MaxLength - MinLength + 1);
		FString Word;
		Word.Reserve(Length);
		for (int32 Index = 0; Index < Length; ++Index)
		{
			Word.AppendChar(Letters[Rng.Below(52)]);
		}
		return Word;
	}

	// ---- Arrays: TArray of small structs and of strings ----

	struct FBenchItem
	{
		int32 Key;
		float Weight;
		uint64 Payload;
	};

	class FArraysKernel : public IBenchKernel
	{
	public:
		virtual void Setup(uint32 ScalePercent) override
		{
			FBenchRng Rng(0x2001);
			const int32 Count = Scaled(ScalePercent, 1350000);
			Source.Reserve(Count);
			for (int32 Index = 0; Index < Count; ++Index)
			{
				Source.Add(FBenchItem{ (int32)Rng.Below(1u << 30), (float)Rng.Unit(), Rng.Next() });
			}
			Queries.Reserve(Count);
			for (int32 Index = 0; Index < Count; ++Index)
			{
				Queries.Add((int32)Rng.Below(1u << 30));
			}
			const int32 WordCount = Scaled(ScalePercent, 135000);
			Words.Reserve(WordCount);
			for (int32 Index = 0; Index < WordCount; ++Index)
			{
				Words.Add(RandomWord(Rng, 4, 24));
			}
		}

		virtual void Run() override
		{
			// Grown one element at a time, as most engine arrays are.
			TArray<FBenchItem> Work;
			for (const FBenchItem& Item : Source)
			{
				Work.Add(Item);
			}
			Algo::SortBy(Work, &FBenchItem::Key);

			uint64 Found = 0;
			for (int32 Query : Queries)
			{
				Found += (uint64)Algo::LowerBoundBy(Work, Query, &FBenchItem::Key);
			}

			FBenchRng Rng(0x2002);
			for (int32 Index = Work.Num() / 4; Index > 0; --Index)
			{
				Work.RemoveAtSwap((int32)Rng.Below((uint32)Work.Num()), EAllowShrinking::No);
			}
			for (int32 Index = 0; Index < 256; ++Index)
			{
				Work.Insert(Source[Index], (int32)Rng.Below((uint32)Work.Num()));
			}
			Kept = Work.FilterByPredicate([](const FBenchItem& Item) { return (Item.Key & 3) != 0; });

			SortedWords = Words;
			SortedWords.Sort();
			Total = Found;
		}

		virtual uint64 Check() override
		{
			uint64 H = Total;
			for (const FBenchItem& Item : Kept)
			{
				H = Fold(Fold(H, (uint32)Item.Key), Item.Payload);
			}
			for (const FString& Word : SortedWords)
			{
				H = Fold(H, FCrc::StrCrc32(*Word));
			}
			return H;
		}

	private:
		TArray<FBenchItem> Source;
		TArray<int32> Queries;
		TArray<FString> Words;
		TArray<FBenchItem> Kept;
		TArray<FString> SortedWords;
		uint64 Total = 0;
	};

	// ---- Maps and sets: keyed by integer, name and string ----

	class FMapsKernel : public IBenchKernel
	{
	public:
		virtual void Setup(uint32 ScalePercent) override
		{
			FBenchRng Rng(0x2003);
			const int32 Count = Scaled(ScalePercent, 1125000);
			Keys.Reserve(Count);
			Queries.Reserve(Count * 2);
			for (int32 Index = 0; Index < Count; ++Index)
			{
				Keys.Add((int32)Rng.Below(1u << 28));
			}
			for (int32 Index = 0; Index < Count * 2; ++Index)
			{
				// Half are stored keys, half are most likely not.
				Queries.Add((Index & 1) ? Keys[Rng.Below((uint32)Count)] : (int32)Rng.Below(1u << 28));
			}
			const int32 WordCount = Scaled(ScalePercent, 60000);
			for (int32 Index = 0; Index < WordCount; ++Index)
			{
				Words.Add(RandomWord(Rng, 6, 28));
				Names.Add(FName(*(TEXT("Bench_") + Words.Last())));
			}
			const int32 UseCount = Scaled(ScalePercent, 1500000);
			Uses.Reserve(UseCount);
			for (int32 Index = 0; Index < UseCount; ++Index)
			{
				Uses.Add((int32)Rng.Below((uint32)WordCount));
			}
		}

		virtual void Run() override
		{
			uint64 Sum = 0;

			TMap<int32, int32> ByInt;
			for (int32 Index = 0; Index < Keys.Num(); ++Index)
			{
				ByInt.Add(Keys[Index], Index);
			}
			for (int32 Query : Queries)
			{
				if (const int32* Value = ByInt.Find(Query))
				{
					Sum += (uint64)*Value;
				}
			}
			for (int32 Index = 0; Index < Keys.Num(); Index += 3)
			{
				ByInt.Remove(Keys[Index]);
			}
			for (const TPair<int32, int32>& Pair : ByInt)
			{
				Sum += Fold((uint32)Pair.Key, (uint32)Pair.Value); // A sum: the order of iteration does not matter.
			}

			TMap<FName, int32> ByName;
			for (int32 Use : Uses)
			{
				ByName.FindOrAdd(Names[Use])++;
			}
			for (int32 Index = 0; Index < Names.Num(); ++Index)
			{
				Sum += Fold((uint64)Index, (uint64)ByName.FindRef(Names[Index]));
			}

			TMap<FString, int32> ByString;
			for (int32 Index = 0; Index < Uses.Num(); Index += 2)
			{
				ByString.FindOrAdd(Words[Uses[Index]]) += Index;
			}
			for (int32 Index = 0; Index < Words.Num(); ++Index)
			{
				Sum += Fold((uint64)Index, (uint64)ByString.FindRef(Words[Index]));
			}

			TSet<uint64> Seen;
			for (int32 Key : Keys)
			{
				Seen.Add((uint64)Key * 0x9E3779B97F4A7C15ull);
			}
			for (int32 Query : Queries)
			{
				Sum += Seen.Contains((uint64)Query * 0x9E3779B97F4A7C15ull) ? 1 : 0;
			}
			Total = Fold(Sum, (uint64)ByInt.Num() + (uint64)ByName.Num() + (uint64)ByString.Num() + (uint64)Seen.Num());
		}

		virtual uint64 Check() override { return Total; }

	private:
		TArray<int32> Keys;
		TArray<int32> Queries;
		TArray<FString> Words;
		TArray<FName> Names;
		TArray<int32> Uses;
		uint64 Total = 0;
	};

	// ---- Strings: formatting, splitting, searching, names ----

	class FStringsKernel : public IBenchKernel
	{
	public:
		virtual void Setup(uint32 ScalePercent) override
		{
			FBenchRng Rng(0x2004);
			Count = Scaled(ScalePercent, 520000);
			for (int32 Index = 0; Index < 4096; ++Index)
			{
				Words.Add(RandomWord(Rng, 3, 16));
			}
		}

		virtual void Run() override
		{
			FBenchRng Rng(0x2005);
			uint64 H = 0;
			TArray<FString> Parts;
			for (int32 Index = 0; Index < Count; ++Index)
			{
				const FString& First = Words[Rng.Below(4096)];
				const FString& Second = Words[Rng.Below(4096)];
				FString Line = FString::Printf(TEXT("%s_%d_%08x/%s"), *First, Index, (uint32)(Index * 2654435761u), *Second);
				Line += TEXT("_");
				Line += Second;
				Parts.Reset();
				Line.ParseIntoArray(Parts, TEXT("_"), true);
				H = Fold(H, (uint64)Parts.Num());
				H = Fold(H, (uint64)FCString::Atoi(*Parts[1]));
				H = Fold(H, (uint64)First.Compare(Second, ESearchCase::IgnoreCase));
				H = Fold(H, Line.Contains(TEXT("ab"), ESearchCase::CaseSensitive) ? 1 : 0);
				const FString Replaced = Line.Replace(TEXT("a"), TEXT("bb"), ESearchCase::CaseSensitive);
				Line.ToUpperInline();
				H = Fold(H, FCrc::StrCrc32(*Line));
				H = Fold(H, (uint64)Replaced.Len());
				if ((Index & 7) == 0)
				{
					// A name made, looked up again and turned back into text.
					const FName Name(*Parts[0]);
					H = Fold(H, (uint64)Name.ToString().Len() + (Name == FName(*First) ? 1 : 0));
				}
			}
			Total = H;
		}

		virtual uint64 Check() override { return Total; }

	private:
		TArray<FString> Words;
		int32 Count = 0;
		uint64 Total = 0;
	};

	// ---- Vector math: transforms, quaternions and matrices over arrays ----

	class FMathKernel : public IBenchKernel
	{
	public:
		virtual void Setup(uint32 ScalePercent) override
		{
			FBenchRng Rng(0x2006);
			const int32 Count = Scaled(ScalePercent, 4096);
			Passes = Scaled(ScalePercent, 1700);
			for (int32 Index = 0; Index < Count; ++Index)
			{
				First.Add(RandomTransform(Rng));
				Second.Add(RandomTransform(Rng));
				Points.Add(RandomVector(Rng, -100.0, 100.0));
				Blend.Add(Rng.Unit());
			}
			Out.SetNumZeroed(Count);
		}

		virtual void Run() override
		{
			for (int32 Pass = 0; Pass < Passes; ++Pass)
			{
				for (int32 Index = 0; Index < First.Num(); ++Index)
				{
					const FTransform Combined = First[Index] * Second[Index];
					const FVector Moved = Combined.TransformPosition(Points[Index]);
					const FQuat Between = FQuat::Slerp(First[Index].GetRotation(), Second[Index].GetRotation(), Blend[Index]);
					const FMatrix Matrix = Combined.ToMatrixWithScale() * Second[Index].ToMatrixWithScale();
					const FVector Turned = Between.RotateVector(Points[Index]);
					const FVector4 Through = Matrix.TransformVector(Turned);
					Out[Index] = Moved + Turned + FVector(Through.X, Through.Y, Through.Z) + Matrix.GetOrigin();
				}
			}
		}

		virtual uint64 Check() override { return 0; }

		virtual double Value() override
		{
			double Sum = 0.0;
			for (const FVector& V : Out)
			{
				Sum += FMath::Abs(V.X) + FMath::Abs(V.Y) + FMath::Abs(V.Z);
			}
			return Sum;
		}

	private:
		// One number after another, not as arguments of one call: the order of those is the compiler's choice.
		static FVector RandomVector(FBenchRng& Rng, double Low, double High)
		{
			FVector Result;
			Result.Z = Rng.Range(Low, High);
			Result.Y = Rng.Range(Low, High);
			Result.X = Rng.Range(Low, High);
			return Result;
		}

		static FTransform RandomTransform(FBenchRng& Rng)
		{
			const double W = Rng.Range(0.1, 1.0);
			const FVector Axis = RandomVector(Rng, -1.0, 1.0);
			FQuat Rotation(Axis.X, Axis.Y, Axis.Z, W);
			Rotation.Normalize();
			const FVector Translation = RandomVector(Rng, -500.0, 500.0);
			const FVector Scale = RandomVector(Rng, 0.5, 2.0);
			return FTransform(Rotation, Translation, Scale);
		}

		TArray<FTransform> First;
		TArray<FTransform> Second;
		TArray<FVector> Points;
		TArray<double> Blend;
		TArray<FVector> Out;
		int32 Passes = 0;
	};

	// ---- Calls: virtual functions, TFunction, delegates ----

	class FBenchShape
	{
	public:
		virtual ~FBenchShape() = default;
		virtual int32 Step(int32 Value) = 0;
	};

	class FBenchAdder : public FBenchShape
	{
	public:
		explicit FBenchAdder(int32 InAmount) : Amount(InAmount) {}
		virtual int32 Step(int32 Value) override { return Value + Amount; }
		int32 Amount;
	};

	class FBenchMixer : public FBenchShape
	{
	public:
		explicit FBenchMixer(int32 InAmount) : Amount(InAmount) {}
		virtual int32 Step(int32 Value) override { return (int32)(((uint32)Value ^ (uint32)Amount) * 2654435761u); }
		int32 Amount;
	};

	class FBenchCounter : public FBenchShape
	{
	public:
		virtual int32 Step(int32 Value) override { return Value + ++Calls; }
		int32 Calls = 0;
	};

	class FBenchShifter : public FBenchShape
	{
	public:
		virtual int32 Step(int32 Value) override { return (int32)(((uint32)Value >> 3) | ((uint32)Value << 29)); }
	};

	DECLARE_DELEGATE_RetVal_OneParam(int32, FBenchStepDelegate, int32);
	DECLARE_MULTICAST_DELEGATE_OneParam(FBenchTickDelegate, int32);

	class FCallsKernel : public IBenchKernel
	{
	public:
		virtual void Setup(uint32 ScalePercent) override
		{
			FBenchRng Rng(0x2007);
			Passes = Scaled(ScalePercent, 9500);
			for (int32 Index = 0; Index < 4096; ++Index)
			{
				const int32 Amount = (int32)Rng.Below(1000) + 1;
				switch (Rng.Below(4))
				{
				case 0: Shapes.Add(MakeUnique<FBenchAdder>(Amount)); break;
				case 1: Shapes.Add(MakeUnique<FBenchMixer>(Amount)); break;
				case 2:
				{
					TUniquePtr<FBenchCounter> Counter = MakeUnique<FBenchCounter>();
					CounterShapes.Add(Counter.Get());
					Shapes.Add(MoveTemp(Counter));
					break;
				}
				default: Shapes.Add(MakeUnique<FBenchShifter>()); break;
				}
			}
			for (int32 Index = 0; Index < 64; ++Index)
			{
				const int32 Amount = (int32)Rng.Below(1000) + 1;
				if (Index & 1)
				{
					Functions.Add([Amount](int32 Value) { return Value * 31 + Amount; });
					Delegates.Add(FBenchStepDelegate::CreateLambda([Amount](int32 Value) { return Value - Amount; }));
				}
				else
				{
					Functions.Add([Amount](int32 Value) { return (Value ^ Amount) + 7; });
					Delegates.Add(FBenchStepDelegate::CreateRaw(Shapes[Index].Get(), &FBenchShape::Step));
				}
			}
			Listeners.SetNumZeroed(8);
			for (int32 Index = 0; Index < 8; ++Index)
			{
				Tick.AddLambda([this, Index](int32 Value) { Listeners[Index] += (int64)Value * (Index + 1); });
			}
		}

		virtual void Run() override
		{
			for (FBenchCounter* Counter : CounterShapes)
			{
				Counter->Calls = 0; // Every run starts the same.
			}
			for (int64& Listener : Listeners)
			{
				Listener = 0;
			}
			int32 Value = 1;
			for (int32 Pass = 0; Pass < Passes; ++Pass)
			{
				for (TUniquePtr<FBenchShape>& Shape : Shapes)
				{
					Value = Shape->Step(Value);
				}
				for (int32 Round = 0; Round < 16; ++Round)
				{
					for (const TFunction<int32(int32)>& Function : Functions)
					{
						Value = Function(Value);
					}
					for (const FBenchStepDelegate& Delegate : Delegates)
					{
						Value = Delegate.Execute(Value);
					}
					Tick.Broadcast(Value & 0xFFFF);
				}
			}
			Result = Value;
		}

		virtual uint64 Check() override
		{
			uint64 H = (uint32)Result;
			for (int64 Listener : Listeners)
			{
				H = Fold(H, (uint64)Listener);
			}
			return H;
		}

	private:
		TArray<TUniquePtr<FBenchShape>> Shapes;
		TArray<FBenchCounter*> CounterShapes;
		TArray<TFunction<int32(int32)>> Functions;
		TArray<FBenchStepDelegate> Delegates;
		FBenchTickDelegate Tick;
		TArray<int64> Listeners;
		int32 Passes = 0;
		int32 Result = 0;
	};

	// ---- Allocator: FMemory blocks of mixed sizes, allocated and freed in a fixed pattern ----

	class FAllocatorKernel : public IBenchKernel
	{
	public:
		virtual void Setup(uint32 ScalePercent) override
		{
			Count = Scaled(ScalePercent, 12400000);
			Slots.SetNumZeroed(4096);
		}

		virtual void Run() override
		{
			static const uint32 Sizes[] = { 16, 24, 32, 48, 64, 96, 128, 256, 512, 1024, 2048, 40, 72, 200, 16, 32 };
			FBenchRng Rng(0x2008);
			uint64 Sum = 0;
			for (int32 Index = 0; Index < Count; ++Index)
			{
				uint64*& Slot = Slots[Rng.Below(4096)];
				if (Slot)
				{
					Sum += *Slot;
					FMemory::Free(Slot);
				}
				Slot = (uint64*)FMemory::Malloc(Sizes[Rng.Below(16)]);
				*Slot = (uint64)Index;
			}
			for (uint64*& Slot : Slots)
			{
				if (Slot)
				{
					Sum = Fold(Sum, *Slot);
					FMemory::Free(Slot);
					Slot = nullptr;
				}
			}
			Total = Sum;
		}

		virtual uint64 Check() override { return Total; }

	private:
		TArray<uint64*> Slots;
		int32 Count = 0;
		uint64 Total = 0;
	};

	// ---- Serialization: records through FArchive, to memory and back ----

	struct FBenchRecord
	{
		int32 Id = 0;
		FString Name;
		FVector Position = FVector::ZeroVector;
		TArray<uint8> Blob;
		float Weights[4] = {};

		friend FArchive& operator<<(FArchive& Ar, FBenchRecord& Record)
		{
			Ar << Record.Id;
			Ar << Record.Name;
			Ar << Record.Position;
			Ar << Record.Blob;
			Ar.Serialize(Record.Weights, sizeof(Record.Weights));
			return Ar;
		}
	};

	class FSerializationKernel : public IBenchKernel
	{
	public:
		virtual void Setup(uint32 ScalePercent) override
		{
			FBenchRng Rng(0x2009);
			const int32 Count = Scaled(ScalePercent, 20000);
			Passes = 118;
			Records.SetNum(Count);
			for (int32 Index = 0; Index < Count; ++Index)
			{
				FBenchRecord& Record = Records[Index];
				Record.Id = Index;
				Record.Name = RandomWord(Rng, 4, 32);
				Record.Position.Z = (double)Rng.Below(100000);
				Record.Position.Y = (double)Rng.Below(100000);
				Record.Position.X = (double)Rng.Below(100000);
				Record.Blob.SetNumUninitialized((int32)Rng.Below(64));
				for (uint8& Byte : Record.Blob)
				{
					Byte = (uint8)Rng.Below(256);
				}
				for (float& Weight : Record.Weights)
				{
					Weight = (float)Rng.Below(1024);
				}
			}
		}

		virtual void Run() override
		{
			uint64 H = 0;
			for (int32 Pass = 0; Pass < Passes; ++Pass)
			{
				Bytes.Reset();
				FMemoryWriter Writer(Bytes);
				Writer << Records;

				TArray<FBenchRecord> Back;
				FMemoryReader Reader(Bytes);
				Reader << Back;
				H = Fold(H, (uint64)Back.Num());
				H = Fold(H, (uint64)Back.Last().Name.Len() + (uint64)Back.Last().Blob.Num());
			}
			Total = H;
		}

		virtual uint64 Check() override { return Fold(Total, CityHash64((const char*)Bytes.GetData(), (uint32)Bytes.Num())); }

	private:
		TArray<FBenchRecord> Records;
		TArray<uint8> Bytes;
		int32 Passes = 0;
		uint64 Total = 0;
	};

	// ---- Tasks: ParallelFor and a tree of tasks with prerequisites ----

	class FTasksKernel : public IBenchKernel
	{
	public:
		virtual void Setup(uint32 ScalePercent) override
		{
			FBenchRng Rng(0x200A);
			Rounds = Scaled(ScalePercent, 320);
			Data.SetNumUninitialized(Chunks * ChunkSize);
			for (uint64& Word : Data)
			{
				Word = Rng.Next();
			}
			Results.SetNumZeroed(Chunks);
		}

		virtual void Run() override
		{
			uint64 H = 0;
			for (int32 Round = 0; Round < Rounds; ++Round)
			{
				ParallelFor(Chunks, [this, Round](int32 Chunk)
				{
					Results[Chunk] = HashChunk(Chunk, (uint64)Round);
				});
				for (uint64 Result : Results)
				{
					H = Fold(H, Result);
				}

				TArray<UE::Tasks::TTask<uint64>> Leaves;
				Leaves.Reserve(32);
				for (int32 Leaf = 0; Leaf < 32; ++Leaf)
				{
					Leaves.Add(UE::Tasks::Launch(TEXT("BenchLeaf"), [this, Leaf, Round] { return HashChunk(Leaf * 7 % Chunks, (uint64)Round + 1); }));
				}
				UE::Tasks::TTask<uint64> Join = UE::Tasks::Launch(TEXT("BenchJoin"), [&Leaves]
				{
					uint64 Sum = 0;
					for (UE::Tasks::TTask<uint64>& Leaf : Leaves)
					{
						Sum = Fold(Sum, Leaf.GetResult());
					}
					return Sum;
				}, Leaves);
				H = Fold(H, Join.GetResult());
			}
			Total = H;
		}

		virtual uint64 Check() override { return Total; }

	private:
		uint64 HashChunk(int32 Chunk, uint64 Salt) const
		{
			const uint64* Words = &Data[Chunk * ChunkSize];
			uint64 H = Salt;
			for (int32 Index = 0; Index < ChunkSize; ++Index)
			{
				H = Fold(H, Words[Index]);
			}
			return H;
		}

		static constexpr int32 Chunks = 256;
		static constexpr int32 ChunkSize = 16384;
		TArray<uint64> Data;
		TArray<uint64> Results;
		int32 Rounds = 0;
		uint64 Total = 0;
	};

	template <typename KernelType>
	IBenchKernel* MakeKernel()
	{
		return new KernelType();
	}

	const FBenchKernelEntry GBenchKernels[] =
	{
		{ TEXT("arrays"), true, false, &MakeKernel<FArraysKernel> },
		{ TEXT("maps"), true, false, &MakeKernel<FMapsKernel> },
		{ TEXT("strings"), true, false, &MakeKernel<FStringsKernel> },
		{ TEXT("math"), false, false, &MakeKernel<FMathKernel> },
		{ TEXT("calls"), true, false, &MakeKernel<FCallsKernel> },
		{ TEXT("allocator"), true, false, &MakeKernel<FAllocatorKernel> },
		{ TEXT("serialization"), true, false, &MakeKernel<FSerializationKernel> },
		{ TEXT("tasks"), true, true, &MakeKernel<FTasksKernel> },
	};
}

TConstArrayView<FBenchKernelEntry> GetBenchKernels()
{
	return MakeArrayView(GBenchKernels);
}
