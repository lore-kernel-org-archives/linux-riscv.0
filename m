Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89D42606A682
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 19:53:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZRhyIQi5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MhpwtRzA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=HjOq2dD9e0sULMjHxcm/J07cmPuCQ6YLdX2luItvjok=; b=ZRhyIQi5c79GwtRM4xIs+cJ6ne
	QciNmBXH4F8W1PJwLjJTJ5oprPMs03KEQM+NcxJOGwD6nHjxZiH5KCl453X7+CpIk2wgCQ1bKN5jy
	1/Yjqnx8sT3wCDPev5Yu9xM5lP2N8a35evJSCEIGapQKvFL4QalhEZSVpZgsEaoivOt/yHsyhYIGD
	k5PtVqhUd2VPCQR412B0iLKPwEyJ4Lo7kCjibjz4chtOtXPXQEaThcZO94WG5kG0u58vC2S/QS4TF
	//EDfV6R+kKsNTMPYjI5fVlcpT4M45Op6pZspQ9YzPI4xqAeZi2Rq9buKFwdY7FRdNUt/LAtpIbSj
	oUeF6zew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiGm3-00000002nhh-2YpY;
	Mon, 28 Dec 2026 19:52:51 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiGm1-00000002nhX-3Yvj
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 19:52:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4BCBF41FE9;
	Mon, 28 Dec 2026 19:52:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E32C91F000DA;
	Mon, 28 Dec 2026 19:52:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798487569;
	bh=LPipnLDKAgGntYKSaoKcGrGUItfuAafhKiSW87p9OjA=;
	h=From:To:Cc:Subject:Date;
	b=MhpwtRzAZb+YpOoF+rjnpo/ZA5ATXxEkWtohfxMLPU2zPWtGrzl4z3SJZZcvvjZ0K
	 SWKDHGm3hl11qb7an74qAXXi/qpS2keUgQLucbjd5WQSxXRsJ8dzW4tg9nQrh2mgYN
	 XdWZgi/0uys+5LXnkUAzhH01C8Fh4LzWyCZ9i4uMTdF8s4iugABbl/s0GFh5a+CkY8
	 Mcs1Xg8qyHT7lUNjKo4OqZmpbjirdKTrmE/F0JK6HMmTilqsVM3tk9hkt8qvYeM4Zd
	 a0J0VbYgcksmmPJ6Fg0WYuV0QvMSzkAHh+L3qlJA+wF5FEiVA1/7KJUs18ToU9AcSN
	 Wqt2Q3AovE8yw==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-riscv@lists.infradead.org,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>
Cc: Alexandre Ghiti <alex@ghiti.fr>,
	llvm@lists.linux.dev,
	Zongmin Zhou <zhouzongmin@kylinos.cn>,
	Eric Biggers <ebiggers@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] riscv: Pass -fno-jump-tables to pre-MMU code
Date: Mon, 28 Dec 2026 11:52:01 -0800
Message-ID: <20261228195201.833518-1-ebiggers@kernel.org>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Pre-MMU code runs before virtual memory is enabled, so it is built with
-fno-pie and -mcmodel=medany to avoid GOT accesses and absolute
addresses.  However, even with -mcmodel=medany, Clang still emits jump
tables in .rodata with absolute virtual addresses in non-PIE code.

On 32-bit RISC-V kernels built with Clang, this breaks boot when
CONFIG_RISCV_ALTERNATIVE_EARLY is enabled.  In __sbi_base_ecall(), Clang
folds the success check and the sbi_err_map_linux_errno() switch into a
jump table.  During apply_early_boot_alternatives(), __sbi_base_ecall()
loads a virtual address from that table and jumps to it with the MMU
still off, hanging boot.  Commit 298510bbc7c3 ("riscv: errata: select
RISCV_ALTERNATIVE_EARLY for THEAD GHOSTWRITE") exposed this on RV32.

Pass -fno-jump-tables to the pre-MMU compilation units so the compiler
emits PC-relative branches instead of jump tables.  Also document this
requirement in Documentation/arch/riscv/boot.rst.

Fixes: 1ff95eb2bebd ("riscv: Fix RISCV_ALTERNATIVE_EARLY")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 Documentation/arch/riscv/boot.rst | 3 +++
 arch/riscv/errata/Makefile        | 1 +
 arch/riscv/kernel/Makefile        | 6 +++---
 arch/riscv/mm/Makefile            | 2 +-
 4 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/Documentation/arch/riscv/boot.rst b/Documentation/arch/riscv/boot.rst
index 6077b587a842e..5ed6cc2faa675 100644
--- a/Documentation/arch/riscv/boot.rst
+++ b/Documentation/arch/riscv/boot.rst
@@ -161,6 +161,9 @@ That code must be very carefully compiled as:
   is only relocated virtually.
 - ``-mcmodel=medany``: Any access to a global symbol must be PC-relative to
   avoid any relocations to happen before the MMU is setup.
+- ``-fno-jump-tables``: Jump tables generated for switch statements in non-PIE
+  code can contain absolute virtual addresses, which cannot be used before the
+  MMU is enabled.
 - *all* instrumentation must also be disabled (that includes KASAN, ftrace and
   others).
 
diff --git a/arch/riscv/errata/Makefile b/arch/riscv/errata/Makefile
index 02a7a3335b1d5..fc77d473dbd38 100644
--- a/arch/riscv/errata/Makefile
+++ b/arch/riscv/errata/Makefile
@@ -7,6 +7,7 @@ KBUILD_CFLAGS += -fno-pie -mcmodel=medany
 endif
 
 ifdef CONFIG_RISCV_ALTERNATIVE_EARLY
+KBUILD_CFLAGS += -fno-jump-tables
 ifdef CONFIG_FORTIFY_SOURCE
 KBUILD_CFLAGS += -D__NO_FORTIFY
 endif
diff --git a/arch/riscv/kernel/Makefile b/arch/riscv/kernel/Makefile
index f54c336bf547c..9a7ae9c77ab4b 100644
--- a/arch/riscv/kernel/Makefile
+++ b/arch/riscv/kernel/Makefile
@@ -12,9 +12,9 @@ endif
 
 # cmodel=medany and notrace when patching early
 ifdef CONFIG_RISCV_ALTERNATIVE_EARLY
-CFLAGS_alternative.o := -mcmodel=medany
-CFLAGS_cpufeature.o := -mcmodel=medany
-CFLAGS_sbi_ecall.o := -mcmodel=medany
+CFLAGS_alternative.o := -mcmodel=medany -fno-jump-tables
+CFLAGS_cpufeature.o := -mcmodel=medany -fno-jump-tables
+CFLAGS_sbi_ecall.o := -mcmodel=medany -fno-jump-tables
 ifdef CONFIG_FTRACE
 CFLAGS_REMOVE_alternative.o = $(CC_FLAGS_FTRACE)
 CFLAGS_REMOVE_cpufeature.o = $(CC_FLAGS_FTRACE)
diff --git a/arch/riscv/mm/Makefile b/arch/riscv/mm/Makefile
index b916a68d324ad..89a4865e178fb 100644
--- a/arch/riscv/mm/Makefile
+++ b/arch/riscv/mm/Makefile
@@ -1,6 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0-only
 
-CFLAGS_init.o := -mcmodel=medany
+CFLAGS_init.o := -mcmodel=medany -fno-jump-tables
 ifdef CONFIG_RELOCATABLE
 CFLAGS_init.o += -fno-pie
 endif

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.98.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
