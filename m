Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80720606A688
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 21:28:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EgJaHczk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F89mGKy1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	Mime-Version:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	References:List-Unsubscribe-Post:List-Owner;
	bh=FOR3AdnuWgo6oBH0LVZY6uf51gevrcxShxwQ9kDJQs0=; b=EgJaHczkhv0mxOZLh91INCPju3
	CXxeaAq1Q+1KDdh4xiKEm3mSRiKqdINcKJL1r+wCyujH8X9wR5vPptbd/USGKsA92042HnLyOqQB2
	P1aZ8890heE35TKY8D4tHJY4h6KUijal9OMZqra+VTgXHQn7Ihc3+7uTNwSLvFcwUuRFqO+j1IHkT
	O7tPonukPN2ZFkbh8IuXOOpb6queaTxndPvcJiD0AI3bBtjm0SCIp0dFMLvWhy8sfIbp5kfZMEqkx
	4HV6BNmDWylrh6RsVx75qoROhR5jklYfiRG8Jpblvw+ncnwU8khfoT04i0AMP6SAz9RiUjYas2id9
	9E//z3Qw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagG5-00000007RND-0EVi;
	Mon, 07 Dec 2026 21:28:29 +0000
Received: from mail-pf1-x447.google.com ([2607:f8b0:4864:20::447])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagG0-00000007RJh-2AXo
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 21:28:28 +0000
Received: by mail-pf1-x447.google.com with SMTP id d2e1a72fcca58-8e119cacab1so1204542b3a.0
        for <linux-riscv@lists.infradead.org>; Mon, 07 Dec 2026 13:28:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796678903; x=1797283703; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZzwDD7+R6ZlkrCI0XA4BaTW4DAAiGJyQA4gvy1QH4CA=;
        b=F89mGKy1qrLDzpnhQG6oxS31W/Sot9A+S8zAGt9Zaa0XCPteob+kLvTAiMv4hsa1bp
         qJnEm2RgEPXnGcBlybZP1DK0luCVQVoEKwqztL7qffeE/H8ZkusxajrEXklIywa9yA2T
         x/m75b5Y9HKf9lEKjQaGA7bQTkLT9oKwy0kdYqel5slEoAgv4o4Ozge3Jq2UQ/jIfjkP
         VwUc0xlCOiNl4dsaJO4aNzZUc2R2fZAgSPUFBPIk83+LIXLfXRDbwaH7/5P8M3ngA3T4
         EEA1CFKD31fu9xaxPDBfoRyKEwzxSPEqFpONmffx00lEiRQFrCwZjjSzLjIsJKyWwKML
         pJug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678903; x=1797283703;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZzwDD7+R6ZlkrCI0XA4BaTW4DAAiGJyQA4gvy1QH4CA=;
        b=ZgSxqg2neNU8bvLy7G8ffszjdhNmD/j50IvCqZ79HNYt6X2B1VojqSS0p7TiK/KVmY
         HakKYiueqnijaRnbF9m9WzH9q+Tmhqs3gPzRXqEwIH5qEbMtd2kDCg6x1Zt6Sw/dJ3HN
         Hl2SULwD/Qr1ykPbtGEBEla+DbCceqPj303VEDo1Jecn7VgxHFjXctr5BeqX0mBngmbj
         jmV7obij5y4eE8+Di8gR8T3BiL7XCJapG7dLAwlhrPZNjv59SwOeazpJ8MM+zIb7bxAc
         Gdd6ooIWJZwK+p2HPsBl8pZM9ZxvpOk0AQDZbVZZqF9etH7lgMXxLW+9mboCMropCH7t
         /ySA==
X-Forwarded-Encrypted: i=1; AL+hErGSZK3LKXweZoAXQZ8T2XM+uko7IkZXD1LGao4tKtLgUF4GoDBc8ilmrnLOLFIEbWsOR8xqvQxO4T5oUQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uG23KOen6vdZCia26f/WwECggMhmYTqhtjn9hUgUFHLgu1TeWuu
	7bCDslTtIJdpyWEG7NZoOChxUtZifL+Q77GhHy8/QhVY2X1cs9vTwQY7oWPSwpUQ0/gachnfNmG
	cr2FzMImb1w==
X-Received: from pjblb2.prod.google.com ([2002:a17:90b:4a42:b0:3ab:d09d:a37a])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:3d90:b0:3b4:1926:9e9c
 with SMTP id 98e67ed59e1d1-3b5e06370damr9927196a91.30.1796678903010; Mon, 07
 Dec 2026 13:28:23 -0800 (PST)
Date: Mon,  7 Dec 2026 13:28:07 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207212817.1541814-1-irogers@google.com>
Subject: [RFC PATCH 0/9] tools/unwind: Add standalone libLLVM unwind verifier (verify_unwind)
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org
Cc: peterz@infradead.org, jpoimboe@kernel.org, rostedt@goodmis.org, 
	mingo@redhat.com, acme@kernel.org, namhyung@kernel.org, mark.rutland@arm.com, 
	alexander.shishkin@linux.intel.com, jolsa@kernel.org, adrian.hunter@intel.com, 
	james.clark@linaro.org, nathan@kernel.org, ndesaulniers@google.com, 
	morbo@google.com, justinstitt@google.com, llvm@lists.linux.dev, 
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, jremus@linux.ibm.com, wnliu@google.com, 
	dylanbhatch@google.com, Ian Rogers <irogers@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_132824_571073_88FB22D9 
X-CRM114-Status: GOOD (  11.39  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Overview
========

This companion RFC series (stacked on the Minimal DWARF CFI user-space
unwinding v3 series) adds an optional standalone host static unwind
table verifier under tools/unwind/ (verify_unwind), built via
`make -C tools/unwind` or `make -C tools unwind` when libLLVM 21+
development files are detected via tools/build/Makefile.feature (and
gracefully skipped otherwise).

In RFC v2 of the Minimal DWARF CFI series, this tool was included as
tools/unwind/verify_cfi. Following feedback on RFC v2, it has been
split into its own optional tooling series, renamed to verify_unwind,
and extended with standalone x86-64 ORC verification so it can verify
stock upstream CONFIG_UNWINDER_ORC=y vmlinux binaries directly even
when no .eh_frame section is present.

While verify_unwind was originally written to validate
kernel/unwind/dwarf_cfi.c, its machine-instruction CFG oracle is
format-neutral (via UnwindTableView) and directly verifies both
user-space ELF binaries (.eh_frame / .eh_frame_hdr) and kernel images
(.orc_unwind / .orc_unwind_ip or .eh_frame) across x86-64, ARM64, and
RISC-V. It can also help audit compiler/assembler unwind metadata and
catch toolchain CFI bugs (which affect .eh_frame, .sframe, and derived
tables alike).


Three Verification Oracles
==========================

1. Oracle 1 -- Reference DWARF vs. Kernel Minimal DWARF Interpreter
   (when .eh_frame + .eh_frame_hdr are present):
   Links kernel/unwind/dwarf_cfi.c verbatim via dwarf_cfi_host.c
   (using synced tools/include/ headers verified by
   tools/perf/check-headers.sh) and cross-checks both the windowed
   user-stream path (dwarf_cfi_unwind_user_eh_frame_hdr()) and the
   direct kmem path (dwarf_cfi_unwind_eh_frame_hdr()) against libLLVM's
   reference llvm::dwarf::createUnwindTable() at every FDE start,
   row-transition boundary (pc - 1 and pc), and end PC.

2. Oracle 2 -- Multi-Architecture CFG Machine-Instruction Execution
   (DWARF CFI or standalone x86-64 ORC):
   Disassembles every covered STT_FUNC symbol via LLVM MC across
   x86_64, aarch64, and riscv64, propagates symbolic register and stack
   state across basic-block CFGs (reusing tools/objtool/noreturns.h for
   kernel noreturn callees), and verifies at every reachable
   instruction that the unwind table recovers the exact caller CFA, RA
   (including AArch64 PAC-RET sign state), and FP.
   - Automatically verifies .orc_unwind / .orc_unwind_ip when an x86-64
     binary has ORC without .eh_frame (stock CONFIG_UNWINDER_ORC=y
     vmlinux).
   - Accepts --orc to verify .orc_unwind directly even when .eh_frame
     is also present.

3. Oracle 3 -- Direct x86-64 ORC vs. Minimal DWARF Cross-Check
   (when both .orc_unwind and .eh_frame are present):
   Cross-checks every ORC_TYPE_CALL instruction against
   kernel/unwind/dwarf_cfi.c using tools/arch/x86/include/asm/orc_types.h
   (host-architecture independent).


Empirical Verification Results
==============================

Running `./tools/unwind/verify_unwind` on real user-space ELF binaries,
stock upstream CONFIG_UNWINDER_ORC=y vmlinux images, and multi-arch
CFI vmlinux builds:

  Binary                           Table      Oracle 1     Oracle 2 (funcs clean / insns)
  -------------------------------- ---------- ------------ --------------------------------
  /bin/bash (x86_64)               DWARF CFI  0 / 32,949   1,759 / 1,760 (99.94%, 116K)
  libc.so.6 (x86_64)               DWARF CFI  0 / 42,518   2,269 / 2,271 (99.91%, 106K)
  vmlinux (stock x86_64 ORC, s1)   ORC only   n/a          39,568 / 39,599 (99.92%, 1.49M)
  vmlinux (stock x86_64 ORC, full) ORC only   n/a          128,854 / 128,899 (99.97%, 7.35M)
  vmlinux (arm64 Clang 21)         DWARF CFI  0 / 696,322  68,176 / 68,196 (99.97%, 4.34M)
  vmlinux (riscv64 GCC)            DWARF CFI  0 / 264,674  3,950 / 3,951 (99.97%, 261K)

Real toolchain bugs already uncovered by verify_unwind during testing:
 - LLD 21.1.8 (--eh-frame-hdr): sorts signed datarel|sdata4 table
   offsets as unsigned u32, inverting .init.text vs .text ordering and
   breaking binary search on kernel images.
 - Clang 21.1.8 (AArch64): post-RA prologue scheduler moves
   `stp xN, x30, [sp, #off]` after `sub sp, sp, #imm` without moving
   `.cfi_offset w30` (seen in panic, skb_panic, clk_register_mux_table).
 - GCC 15.2 (AArch64): epilogue .cfi mis-scheduling on certain
   __builtin_frame_address(0) frames with outgoing stack arguments.


Series Structure
================

 - Patches 1-4: Sync tools/include/linux/{kmsan-checks,nospec,
   unwind_dwarf_cfi}.h (registered in tools/perf/check-headers.sh) and
   add a minimal tools/include/linux/uaccess.h stub.
 - Patch 5: Add tools/unwind/ build integration, host wrapper for
   kernel/unwind/dwarf_cfi.c, CLI harness, and Oracle 1.
 - Patch 6: Add multi-arch symbolic instruction lifters (x86_64, arm64,
   riscv64) and generic MCInstrDesc register-def clobber fallback.
 - Patch 7: Add format-neutral UnwindTableView and Oracle 2 CFG
   instruction abstract execution.
 - Patch 8: Add x86-64 ORC standalone verification (Oracle 2) and
   ORC-vs-CFI cross-check (Oracle 3).
 - Patch 9: Update MAINTAINERS with tools/unwind/ and
   tools/include/linux/unwind_dwarf_cfi.h.

Ian Rogers (9):
  tools headers: Add linux/kmsan-checks.h copy from the kernel sources
  tools headers: Add linux/nospec.h copy from the kernel sources
  tools headers: Add linux/unwind_dwarf_cfi.h copy from the kernel
    sources
  tools include: Add linux/uaccess.h stub for userspace tools
  tools/unwind: Add standalone libLLVM unwind verifier (verify_unwind)
  tools/unwind: Add multi-arch symbolic instruction lifters for
    verify_unwind
  tools/unwind: Add CFG instruction abstract execution oracle to
    verify_unwind
  tools/unwind: Add x86-64 ORC standalone verification and cross-check
    to verify_unwind
  MAINTAINERS: Add tools/unwind/verify_unwind entry

 MAINTAINERS                            |   2 +
 tools/Makefile                         |  13 +-
 tools/include/linux/kernel.h           |   1 +
 tools/include/linux/kmsan-checks.h     |  98 +++
 tools/include/linux/nospec.h           |  74 ++
 tools/include/linux/uaccess.h          |   9 +
 tools/include/linux/unwind_dwarf_cfi.h | 160 +++++
 tools/perf/check-headers.sh            |   3 +
 tools/unwind/.gitignore                |   4 +
 tools/unwind/Makefile                  | 139 ++++
 tools/unwind/dwarf_cfi_host.c          |  80 +++
 tools/unwind/dwarf_cfi_host.h          |  41 ++
 tools/unwind/verify_insn.cpp           | 394 +++++++++++
 tools/unwind/verify_insn.hpp           | 104 +++
 tools/unwind/verify_insn_arch.cpp      | 811 ++++++++++++++++++++++
 tools/unwind/verify_orc.cpp            | 365 ++++++++++
 tools/unwind/verify_unwind.cpp         | 921 +++++++++++++++++++++++++
 tools/unwind/verify_unwind.hpp         | 176 +++++
 18 files changed, 3389 insertions(+), 6 deletions(-)
 create mode 100644 tools/include/linux/kmsan-checks.h
 create mode 100644 tools/include/linux/nospec.h
 create mode 100644 tools/include/linux/uaccess.h
 create mode 100644 tools/include/linux/unwind_dwarf_cfi.h
 create mode 100644 tools/unwind/.gitignore
 create mode 100644 tools/unwind/Makefile
 create mode 100644 tools/unwind/dwarf_cfi_host.c
 create mode 100644 tools/unwind/dwarf_cfi_host.h
 create mode 100644 tools/unwind/verify_insn.cpp
 create mode 100644 tools/unwind/verify_insn.hpp
 create mode 100644 tools/unwind/verify_insn_arch.cpp
 create mode 100644 tools/unwind/verify_orc.cpp
 create mode 100644 tools/unwind/verify_unwind.cpp
 create mode 100644 tools/unwind/verify_unwind.hpp

base-commit: d627bd468cbcf10035b5731269b780aa5013afe3
-- 
2.56.1.915.g69d5ec7298-goog


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
