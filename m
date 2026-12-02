Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFFE5606A32D
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 11:06:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T+crH4o/;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=openrv64.org header.i=@openrv64.org header.a=rsa-sha256 header.s=mail header.b=qxnT+NXi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=2zceF3BdFQUGkW/rg6lV+dxaSVT0AKrr75cV37yLTzI=; b=T+crH4o/7o56E1L1xcdYi5yHDA
	FK6Y9jUifJMgL0/kBNQvg4bNfwDpxXjx9joIBpZIoJ0R5hFth/n37VyquOP62wr5WgAAWceTBr9vz
	lw0F3Nw1MTkTFK8szsipT6CIyw0I+VjtB8YXPDjeW6JCvyKwzgQwLWdQOckYYJCmc6XY8jPCSehkm
	oEPF4h6PjRKvyI3BpYKUtiXFNS6w64Qc4bpfqEFr9O/yHU6pQ5BmA39bAbTvpSvhzsAyN2RzXFiDh
	Y0VNRNSelGXvjV1Pza2BcrfmtA5tszc+9jvqLhECh9skngOcJgOssxfoXczXV8m8mdvLrvWK4/1Bt
	CcIBJrfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiAG-0000000BGVR-1eHn;
	Wed, 02 Dec 2026 11:06:20 +0000
Received: from ec2-50-18-237-193.us-west-1.compute.amazonaws.com ([50.18.237.193] helo=mail.321.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiAD-0000000BGUU-3fD2
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 11:06:19 +0000
Received: from xev.wo.x3ns.net (78-73-21-30-no600.tbcn.telia.com [78.73.21.30])
	by mail.321.com (Postfix) with ESMTPSA id BF4739C685E;
	Wed,  2 Dec 2026 11:06:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=openrv64.org;
	s=mail; t=1796209577;
	bh=3iDS/x2SSkwU7tc0ePxqq7wH3wpcahLP1zNu8a1w0mI=;
	h=From:To:Cc:Subject:Date:From;
	b=qxnT+NXibru/1tHgZDJjpEqqnG+0xDqupGS8VTlnYRu09+bQiqLCNj+yeo85B8RTb
	 +CbClF1mvXLeg8Z7SQxcm0Hd3gj48wu8qk6EXK2d14Nkpms3bKjnwF5liBqWbwP37o
	 7GSiiP1EkUe0dfeTMXCHDK+bVue4ldCKAgGdtfOYfBXHKGG8eIpdI0n2cWIUzlSoFZ
	 9PLxsuAZb2vuQvQjMrTnDTTwKwgPJkBSGbPMHwrRSd6B7I6EWywCSi8v6HcMPlDHlo
	 uXKmfOlukEf8/BotGplnmYrV68aCvpK/+2yRaimTI9AP95Q3VXU61rpciXgVtjYZ89
	 A0peyRr1MWGWQ==
From: Ananth Jasty <ananth@openrv64.org>
To: linux-riscv@lists.infradead.org
Cc: Ananth Jasty <ananth@openrv64.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	=?utf-8?b?UmFkaW0gS3LEjW3DocWZ?= <radim.krcmar@oss.qualcomm.com>,
	Guodong Xu <guodong.xu@oss.qualcomm.com>,
	Andy Chiu <tchiu@tenstorrent.com>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>
Subject: [RFC PATCH 0/4] riscv: ELF affinity for asymmetric F+D systems
Date: Wed,  2 Dec 2026 11:06:06 +0000
Message-ID: <20261201-asymmetric-fpu-rfc-0-af15b40d06de@openrv64.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_030617_924481_C5E2E0FF 
X-CRM114-Status: GOOD (  20.38  )
X-Spam-Score: -1.1 (-)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This RFC enables hard-float userspace on machines where only a subset of
CPUs implement F+D. It keeps the first policy small: with the explicit
allow_mismatched_fpu boot option, a single- or double-float executable OR
ELF interpreter selects the usable F+D CPUs before entering userspace.
Fork inherits the requirement; exec recomputes it. A soft-float exec can
restore the saved user affinity. A forbidden affinity request fails with
EINVAL. Quad-float is rejected while this policy is active. The longer-term
goal includes asymmetric RVV and other extension support.

The implementation reuses the scheduler's architecture compatibility hooks.
The task carries a pointer to a shared immutable compatible-CPU mask, with
NULL meaning unrestricted. F+D supplies the only mask in this series.
Vector state, differing VLEN values and instruction-triggered migration
remain separate work; a future policy must supply masks satisfying all
requirements and establish state-format, lifetime and hotplug guarantees.

The four patches remain: per-CPU FP state, ELF/mask enforcement,
activation/discovery, and selftests. Patches 1 and 2 leave the policy off.
No generic scheduler changes, new prctl or vector ABI are proposed.

Review questions
----------------

1. Is executable-or-interpreter ELF ABI classification an acceptable
   initial restriction, including pinning hard-float programs that happen
   to use only integer instructions? Should incompatible exec fail instead
   of overriding saved affinity? Alternatively, a future revision could
   defer the restriction until an FP illegal-instruction trap occurs on a
   CPU without F+D.
2. ELF flags describe calling convention, not instruction use. Soft-float
   ABI binaries containing FP instructions get no requirement from this
   mechanism and have no promised FP migration contract. Is that boundary
   acceptable, or is an explicit task opt-in needed before merging?
3. This RFC leaves HWCAP at the system-wide intersection and uses hwprobe
   for selected-CPU F+D discovery. Alternatively, should HWCAP advertise
   F+D whenever a usable F+D CPU exists, with the kernel enforcing F+D
   affinity on an FP illegal-instruction trap from a non-FPU CPU, then
   migrating the task and retrying the instruction? That would also cover
   soft-float programs and libraries that select FP code through HWCAP.
4. The existing compatibility fallback may escape a non-FPU leaf cpuset to
   an ancestor with a usable CPU while retaining cgroup membership. The
   tests demonstrate this and restoration on soft-float exec. Should we
   retain that fallback or reject the hard-float exec instead?
5. To guarantee a destination, this RFC makes one active usable F+D CPU
   non-offlineable. Is that minimal policy acceptable, or should protection
   move dynamically and reject only removal of the last eligible CPU?

Rebase and related work
-----------------------

Base is RISC-V for-next 2359fc3f3501b9de725c1f5699344c3ad11ac607, fetched
2026-12-01 and re-fetched unchanged 2026-12-02. This address-only
respin preserves source tree b6945d1fd61f7010955f5b41914841b99e44c5d4
from tested commit 9824e65cd3016159c97dfb3a789e7e4eab77626d.
The current commit is
af15b40d06de0f8a965a7948df9d634da52099ca; only author and
committer addresses and draft message metadata changed. FP-state
preparation retains upstream's preemption-disabled accessors. The
separate local sigreturn FP fix is dropped from this submission; no
independent FP or SBI fixes or board optimizations are in the four
patches.

Radim's v2 "do not report disabled extensions" work [1] and Guodong's
RVA23U64 v10 [2] are not yet in this base. The relevant FP gate patch and
the four RVA23 patches apply together after this RFC and cross-build.
When the FP gates land, the scalar gate should use
riscv_fpu_cpus_supported(cpus), preserving the selected-CPU policy; that
adaptation was also built. Existing vector gates stay conservative.
Guodong's profile test derives its result from the reported extension keys,
so it must continue to consume their policy-filtered result. There is no
new profile key or task-relative hwprobe interface in this RFC.

The initial RFC is directed to linux-riscv, with Palmer, Andy, Radim,
Guodong and Troy copied for the architecture and related-work discussion.
The SpacemiT K3 discussion [3] is relevant to the reusable mask boundary;
its VLEN/state problems remain outside this series. Subsystem reviewers
can be brought in as the RISC-V discussion identifies specific questions.

Evidence and limits
-------------------

The motivation is working two-core XC7K480T FPGA hardware: two OpenRV64 cores
at 16 MHz, with F+D only on CPU 0. The exact four-patch kernel boots both
cores and passes executable/interpreter placement, forbidden affinity,
fork/exec, cpuset fallback, four steering cases and 100 CPU-1 hotplug cycles.
CPU 0 offline is rejected. With the boot option disabled, all three ELF
cases also pass on the physical board, including interpreter-only
execution.

FP-state stress testing used a separate patch, "riscv: fix FP state
corruption during sigreturn", for a pre-existing race in the base kernel.
The race is not introduced by this series, and its fix is outside this RFC.
With that fix applied, the full board suite passed 100 hotplug
cycles, 309 raw/vDSO hwprobe comparisons, 100,398 blocking switches,
166 signal restorations and two fork checks, preserving all 32 FP
registers and FCSR with zero mismatches or unexpected kernel diagnostics.
A focused signal-state test also passed 20,002 signal restorations.
The FPGA bitstream, firmware, DT, rootfs and tests were unchanged.

For the source tree tested as 9824e65cd301 (identical in this respin):

* Every intermediate patch builds; final RV64 CONFIG_FPU=n and
  CONFIG_FPU=y/CONFIG_COMPAT=y builds pass. The final kernel Image and
  nolibc selftests build without compiler warnings.
* QEMU runs pass executable-only and interpreter-only requirement checks,
  actual CPU placement, forbidden affinity, fork/exec transitions, cpuset
  fallback, boot-option-disabled behavior, and homogeneous F+D systems
  both with and without the boot option.
* A single-thread TCG policy-emulation run passes 100 CPU-1 offline/online
  cycles, protects CPU 0 with EPERM, and compares raw/vDSO hwprobe answers
  309 times across seven keys. Two workers preserve all 32 FP registers
  and FCSR through 311,308 blocking switches,
  442 signal restorations and two fork checks, with zero
  mismatches or unexpected kernel diagnostics.

QEMU validates the mixed-DT affinity and discovery policy. Execution on a
CPU without F+D is covered by the physical FPGA tests above.

The in-tree tests are patch 4. The register/signal/hotplug stress harness
is external to this RFC. Review of the five policy questions above should
drive the next revision and its additional tests.

OpenAI Codex assisted with the implementation, rebase, test expansion,
execution, analysis and drafting. The prompts requested a four-patch F+D
RFC, reusable ISA masks, exact-revision evidence and early ABI review.

[1] https://lore.kernel.org/linux-riscv/20261110175048.82208-1-radim.krcmar@oss.qualcomm.com/
[2] https://lore.kernel.org/linux-riscv/20261126-rva23u64-hwprobe-v2-v10-0-bea130335fc4@oss.qualcomm.com/
[3] https://lpc.events/event/20/contributions/2479/

Ananth Jasty (4):
  riscv: prepare FPU state handling for per-CPU availability
  riscv: constrain ELF tasks with ISA-compatible CPU masks
  riscv: enable opt-in asymmetric FPU execution and discovery
  selftests/riscv: test ELF FPU requirements across exec and cpusets

 .../admin-guide/kernel-parameters.txt         |   6 +
 Documentation/arch/riscv/asymmetric-fpu.rst   | 114 +++++++++
 Documentation/arch/riscv/index.rst            |   1 +
 arch/riscv/Kconfig                            |   1 +
 arch/riscv/include/asm/elf.h                  |  26 +++
 arch/riscv/include/asm/fpu.h                  |  62 ++++-
 arch/riscv/include/asm/isa_affinity.h         |  24 ++
 arch/riscv/include/asm/mmu_context.h          |  31 +++
 arch/riscv/include/asm/processor.h            |   3 +
 arch/riscv/include/asm/switch_to.h            |  23 +-
 arch/riscv/include/asm/thread_info.h          |   2 +
 arch/riscv/include/asm/vdso/arch_data.h       |   3 +
 arch/riscv/include/uapi/asm/elf.h             |   6 +
 arch/riscv/kernel/Makefile                    |   2 +
 arch/riscv/kernel/compat_signal.c             |   4 +-
 arch/riscv/kernel/elf.c                       |  41 ++++
 arch/riscv/kernel/fpu_asymmetric.c            |  91 ++++++++
 arch/riscv/kernel/process.c                   |  22 +-
 arch/riscv/kernel/signal.c                    |   4 +-
 arch/riscv/kernel/sys_hwprobe.c               |  10 +-
 arch/riscv/kernel/vdso/hwprobe.c              |   5 +
 tools/testing/selftests/riscv/Makefile        |   2 +-
 tools/testing/selftests/riscv/elf/.gitignore  |   3 +
 tools/testing/selftests/riscv/elf/Makefile    |  27 +++
 tools/testing/selftests/riscv/elf/README      |  68 ++++++
 .../selftests/riscv/elf/float-abi-cpuset.sh   |  52 +++++
 .../selftests/riscv/elf/float-abi-helper.c    | 139 +++++++++++
 tools/testing/selftests/riscv/elf/float-abi.c | 216 ++++++++++++++++++
 tools/testing/selftests/riscv/elf/float-abi.h |  46 ++++
 29 files changed, 1018 insertions(+), 16 deletions(-)
 create mode 100644 Documentation/arch/riscv/asymmetric-fpu.rst
 create mode 100644 arch/riscv/include/asm/isa_affinity.h
 create mode 100644 arch/riscv/kernel/elf.c
 create mode 100644 arch/riscv/kernel/fpu_asymmetric.c
 create mode 100644 tools/testing/selftests/riscv/elf/.gitignore
 create mode 100644 tools/testing/selftests/riscv/elf/Makefile
 create mode 100644 tools/testing/selftests/riscv/elf/README
 create mode 100755 tools/testing/selftests/riscv/elf/float-abi-cpuset.sh
 create mode 100644 tools/testing/selftests/riscv/elf/float-abi-helper.c
 create mode 100644 tools/testing/selftests/riscv/elf/float-abi.c
 create mode 100644 tools/testing/selftests/riscv/elf/float-abi.h


base-commit: 2359fc3f3501b9de725c1f5699344c3ad11ac607
-- 
2.47.3


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
