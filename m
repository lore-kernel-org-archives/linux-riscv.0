Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A6F9606A682
	for <linux-riscv@archiver.kernel.org>; Tue,  8 Dec 2026 06:54:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l+XpJIQ9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=E9xzGGhj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QbGJr/bYL24yZDBTD9DCeu+U/AxTMtaaDNkha+zEE6M=; b=l+XpJIQ9ghpIIVBpTZ7FAa6h3f
	kfc9AvlsXKvgjYIHnSdGTN2O3tUOzIaIZXzCxVSdiujVVPZLNaIoI8qDAUIRHJnKustxoeiFd+zdS
	Gps3zoZrbi0jiQ7Bzn2MImGCsL+KtVHe2octfFPYwHmhzf1UeY8VJ39A1iyYcrMiU4EuKfJwfAOas
	aBmSJcF3rkTSKIkt2niClwGc7m8SJvajbs6tECcnBRiQr16/uAglqRcNZZ+jFDISHswjHN1CmDWyE
	EUbji8ZuoAcnuRcyuOJMHDRWxgrEEYJcHm3n1pEPuuvNjsjRK3pXo8PM8WcbXrNGyVp0aDgA2oWax
	0RRMGOYQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xap5U-00000008Kg5-3dZZ;
	Tue, 08 Dec 2026 06:54:08 +0000
Received: from out30-132.freemail.mail.aliyun.com ([115.124.30.132])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xap5N-00000008KZI-35Ko
	for linux-riscv@lists.infradead.org;
	Tue, 08 Dec 2026 06:54:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796712840; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=kv//m5qEE7Na5gdK7R/i34LWfc3+He/tDfFEickPBFg=;
	b=E9xzGGhj6wEGTx/hqtB5g9dMVxT410l9iRO/DyXnm/PdeV7sq+WgFkEEIboZgBcd0QEjuUXZFxjdg8T8BXu4Vz9rI2T56xWWiy8GVJ1dayP8Nvvt4UH+KxS7PGVJUOvk5JAeaztFaLGuUcWLlrODa4vW6ty9hocK6h2yWzsJDqI=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R441e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=xueshuai@linux.alibaba.com;NM=1;PH=DS;RN=27;SR=0;TI=SMTPD_---0XGgbJU4_1796712837;
Received: from localhost.localdomain(mailfrom:xueshuai@linux.alibaba.com fp:SMTPD_---0XGgbJU4_1796712837 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 08 Dec 2026 14:53:58 +0800
From: Shuai Xue <xueshuai@linux.alibaba.com>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Miroslav Benes <mbenes@suse.cz>,
	Petr Mladek <pmladek@suse.com>,
	Josh Poimboeuf <jpoimboe@kernel.org>,
	Joe Lawrence <joe.lawrence@redhat.com>,
	Song Liu <song@kernel.org>
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Guo Ren <guoren@kernel.org>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@rivosinc.com>,
	Song Shuai <suagrfillet@gmail.com>,
	Marcos Paulo de Souza <mpdesouza@suse.com>,
	Martin Kaiser <martin@kaiser.cx>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Wang Han <wanghan@linux.alibaba.com>,
	linux-riscv@lists.infradead.org,
	live-patching@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v8 08/13] riscv: rethook: add metadata frame record in arch_rethook_trampoline
Date: Tue,  8 Dec 2026 14:53:18 +0800
Message-ID: <20261208065323.35358-9-xueshuai@linux.alibaba.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208065323.35358-1-xueshuai@linux.alibaba.com>
References: <20261208065323.35358-1-xueshuai@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_225401_951932_3ABD803A 
X-CRM114-Status: UNSURE (   7.79  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a kretprobed function returns to arch_rethook_trampoline(), its
epilogue has already restored s0 to its caller's frame pointer, while the
real return address in that caller lives in current->rethooks until
rethook_trampoline_handler() recovers it and writes it into regs->epc.

Currently arch_rethook_trampoline() allocates struct pt_regs and calls
arch_rethook_trampoline_callback() without initializing S_STACKFRAME or
updating s0.  Unwinding from inside arch_rethook_trampoline_callback()
therefore sees a return address inside arch_rethook_trampoline (past the
exact entry address checked by is_kretprobe_trampoline()) paired directly
with the caller's s0, causing frame-pointer unwinders to skip the caller
of the probed function and allowing arch_stack_walk_reliable() to report
the trace as reliable.

Initialize PT_EPC to arch_rethook_trampoline and build a
FRAME_META_TYPE_PT_REGS metadata frame record in the trampoline pt_regs
with s0 pointing above it before calling
arch_rethook_trampoline_callback().  Normal unwinding can then transition
cleanly through pt_regs to the recovered caller PC (which
rethook_trampoline_handler() stores via instruction_pointer_set()), while
reliable unwinding recognizes the KUNWIND_SOURCE_REGS_PC boundary and
rejects the trace as unreliable.

Signed-off-by: Shuai Xue <xueshuai@linux.alibaba.com>
---
 arch/riscv/kernel/probes/rethook_trampoline.S | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/arch/riscv/kernel/probes/rethook_trampoline.S b/arch/riscv/kernel/probes/rethook_trampoline.S
index c3aa8d8cf5aff..a682f5c69ae52 100644
--- a/arch/riscv/kernel/probes/rethook_trampoline.S
+++ b/arch/riscv/kernel/probes/rethook_trampoline.S
@@ -6,6 +6,7 @@
 
 #include <asm/asm.h>
 #include <asm/asm-offsets.h>
+#include <asm/stacktrace/frame.h>
 
 	.text
 	.altmacro
@@ -82,6 +83,21 @@ SYM_CODE_START(arch_rethook_trampoline)
 	addi sp, sp, -(PT_SIZE_ON_STACK)
 	save_all_base_regs
 
+	/*
+	 * Initialize epc and a nested pt_regs metadata frame record so stack
+	 * unwinders treat arch_rethook_trampoline as an exception-like
+	 * boundary instead of silently skipping the probed function's caller.
+	 * rethook_trampoline_handler() overwrites epc with the recovered
+	 * return address before invoking kretprobe handlers.
+	 */
+	la t0, arch_rethook_trampoline
+	REG_S t0, PT_EPC(sp)
+	REG_S zero, (S_STACKFRAME + FRAME_RECORD_FP)(sp)
+	REG_S zero, (S_STACKFRAME + FRAME_RECORD_RA)(sp)
+	li t0, FRAME_META_TYPE_PT_REGS
+	REG_S t0, S_STACKFRAME_TYPE(sp)
+	addi s0, sp, S_STACKFRAME + STACKFRAME_RECORD_SIZE
+
 	move a0, sp /* pt_regs */
 
 	call arch_rethook_trampoline_callback
-- 
2.39.3


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
