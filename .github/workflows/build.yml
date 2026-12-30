name: Build 3DS for Manic EMU

on:
  push:
    branches: [ main ]
  workflow_dispatch:

jobs:
  build:
    runs-on: ubuntu-latest
    container:
      image: devkitpro/devkitarm:latest

    steps:
      - name: Checkout repository
        uses: actions/checkout@v4

      - name: Checkout Project_CTR
        uses: actions/checkout@v4
        with:
          repository: 3DSGuy/Project_CTR
          path: ctr

      - name: Build makerom and compile 3DS
        run: |
          make -C ctr/makerom deps
          make -C ctr/makerom
          python3 -c '
          import textwrap, zlib, struct

          def make_png(w, h, filename):
              raw = b"".join(b"\x00" + b"\x40\x80\xff\xff" * w for _ in range(h))
              def chunk(tag, data):
                  return struct.pack("!I", len(data)) + tag + data + struct.pack("!I", zlib.crc32(tag + data) & 0xffffffff)
              ihdr = struct.pack("!IIBBBBB", w, h, 8, 6, 0, 0, 0)
              open(filename, "wb").write(b"\x89PNG\r\n\x1a\n" + chunk(b"IHDR", ihdr) + chunk(b"IDAT", zlib.compress(raw)) + chunk(b"IEND", b""))

          make_png(48, 48, "icon.png")

          rsf = """
          BasicInfo:
            Title: 3DTest
            ProductCode: CTR-H-TEST
            Logo: Homebrew
          TitleInfo:
            UniqueId: 0x0F9124
            Category: Application
          Option:
            UseOnSD: true
            FreeProductCode: true
            MediaFootPadding: false
            EnableCrypt: false
            EnableCompress: true
          AccessControlInfo:
            IdealProcessor: 0
            AffinityMask: 1
            Priority: 48
            MaxCpu: 0x9E
            CoreVersion: 2
            DescVersion: 2
            ReleaseKernelMajor: "02"
            ReleaseKernelMinor: "33"
            MemoryType: Application
            HandleTableSize: 512
            IORegisterMapping:
              - 1ff00000-1ff7ffff
            MemoryMapping:
              - 1f000000-1f5fffff:r
            SystemCallAccess:
              ControlMemory: 1
              QueryMemory: 2
              ExitProcess: 3
              GetProcessAffinityMask: 4
              SetProcessAffinityMask: 5
              SetProcessIdealProcessor: 6
              GetProcessIdealProcessor: 7
              CreateThread: 8
              ExitThread: 9
              SleepThread: 10
              GetThreadPriority: 11
              SetThreadPriority: 12
              GetThreadAffinityMask: 13
              SetThreadAffinityMask: 14
              GetThreadIdealProcessor: 15
              GetCurrentProcessorNumber: 16
              Run: 17
              CreateMutex: 18
              ReleaseMutex: 19
              CreateSemaphore: 20
              ReleaseSemaphore: 21
              CreateEvent: 22
              SignalEvent: 23
              ClearEvent: 24
              CreateTimer: 25
              SetTimer: 26
              CancelTimer: 27
              ClearTimer: 28
              CreateMemoryBlock: 29
              MapMemoryBlock: 30
              UnmapMemoryBlock: 31
              CreateAddressArbiter: 32
              ArbitrateAddress: 33
              CloseHandle: 34
              WaitSynchronization1: 35
              WaitSynchronizationN: 36
              SignalAndWait: 37
              DuplicateHandle: 38
              GetSystemTick: 39
              GetHandleInfo: 40
              GetSystemInfo: 41
              GetProcessInfo: 42
              GetThreadInfo: 43
              ConnectToPort: 44
              SendSyncRequest1: 45
              SendSyncRequest2: 46
              SendSyncRequest3: 47
              SendSyncRequest4: 48
              SendSyncRequest: 49
              OpenProcess: 50
              OpenThread: 51
              GetProcessId: 52
              GetProcessIdOfThread: 53
              GetThreadId: 54
              GetResourceLimit: 55
              GetResourceLimitLimitValues: 56
              GetResourceLimitCurrentValues: 57
              GetThreadContext: 58
              Break: 59
              OutputDebugString: 60
            InterruptNumbers:
            ServiceAccessControl:
              - APT:U
              - fs:USER
              - gsp::Gpu
              - hid:USER
              - cfg:u
              - ptm:u
            FileSystemAccess:
              - DirectSdmc
          SystemControlInfo:
            SaveDataSize: 0KB
            RemasterVersion: 0
            StackSize: 0x00040000
            JumpId: 0x000400000F912400L
          """
          open("app.rsf", "w").write(textwrap.dedent(rsf).lstrip())
          '
          sed -i 's/^        /\t/g; s/^    /\t/g' Makefile
          make
          smdhtool --create "3D Test" "Custom 3DS Homebrew" "Homebrew" icon.png app.smdh
          ./ctr/makerom/bin/makerom -f cci -o html_viewer.3ds -elf html_viewer.elf -rsf app.rsf -icon app.smdh -target t

      - name: Upload 3DS Artifact
        uses: actions/upload-artifact@v4
        with:
          name: html_viewer_manic
          path: html_viewer.3ds
