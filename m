Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 800F4606A31F
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 20:35:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZU5AKaDd;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=a+jIvtM3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=i0tkm9aRh/icUzvSUjNKxv3FLsTdQ62+gPi60FbACtE=; b=ZU5AKaDd0H1v+83ETXOGgko+Ke
	2sGeW7AroH4HKFyOICZBXAroYjsax+pCmXnucdcxqW3dnkkVIYuc85dRUFQqejcxj+q1gBKWC4IBL
	S+ZCIzft5JTy2zrDWiA831uiZCwEqXfOtFvxpR/ni9+zatdvLwwniivXIT4vEiddrWg/QfbudnLGg
	F4h8u2zy78zmryCzwpSsfdopLesBeU5kWOhdwVvc/rfqjFIm0t7mvX43YRM94yjRT5x6jLd9UeCii
	iz1Fb5hx+oCpuDYVyPjyXMdXzrBTLzaWdtfemo/Yp2n5j4RCIgSVzM/XSB6lktg0pk9D6onEnP5uM
	1Wqg9cZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiHR5-00000002poH-0MMf;
	Mon, 28 Dec 2026 20:35:15 +0000
Received: from out-111.mta1.migadu.com ([2001:41d0:203:375::6f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiHQW-00000002pDE-1o3J
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 20:34:42 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=jlV8VYHOgOC1Iv6C+Rrs0ySvUcY0fQgMKY4ZpptYzUw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798490078; v=1; x=1799094878;
 b=a+jIvtM30rDfn4TKsM5cy5efL8iGgIUUPZqYqbsVsXY76ci6eUa3qVpk8Ac1Sow9+nJcvGnw
 +3l+bEY7oyUXayVIThOMeZGLmfMch82Nx6diuJrk7pEBwSU2ntv6rtdOjUHK1sgLxvA3Y6pJnQd
 Pkc3lam95YpdvybABo7b9LoE=
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by mta11.migadu.com with ESMTPS id 70511fd9e27be7e6;
	Mon, 28 Dec 2026 20:34:38 +0000
X-Mizu-Trace-ID: 70511fd9e27be7e6
X-Migadu-Flow: FLOW_OUT
From: Atish Patra <atish.patra@linux.dev>
Date: Mon, 28 Dec 2026 12:34:20 -0800
Subject: [PATCH v2 5/8] drivers/perf: riscv: Fix counter state inherited
 across kexec/kdump
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261228-riscv-pmu-cdeleg-fixes-v2-5-b89216655b07@meta.com>
References: <20261228-riscv-pmu-cdeleg-fixes-v2-0-b89216655b07@meta.com>
In-Reply-To: <20261228-riscv-pmu-cdeleg-fixes-v2-0-b89216655b07@meta.com>
To: Atish Patra <atish.patra@linux.dev>, Anup Patel <anup@brainfault.org>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Charlie Jenkins <thecharlesjenkins@gmail.com>
Cc: linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Atish Patra <atishp@meta.com>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.13.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_123440_643075_999D1256 
X-CRM114-Status: GOOD (  12.40  )
X-Spam-Score: -2.1 (--)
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

After kexec, delegated counters may still be running and firmware
counters still mapped by the previous kernel. Since the width probe runs
after scountinhibit is restored, it may read a bogus value.

Probe the widths before restoring scountinhibit, with IRQs off so the
whole probe stays on one hart, and drop any counter from cmask whose
probed width is zero. Pass SBI_PMU_STOP_FLAG_RESET when stopping
firmware counters in rvpmu_starting_cpu() so SBI firmware clears any
stale event-to-counter mappings left by the previous kernel.

Fixes: 5d0ace07b6ab ("RISC-V: perf: Implement supervisor counter delegation support")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/r/sashiko-outbox-263201@kernel.org
Signed-off-by: Atish Patra <atish.patra@linux.dev>
---
 drivers/perf/riscv_pmu_sbi.c | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index c276653fcbc21..f66fe9af69620 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -1582,15 +1582,19 @@ static int rvpmu_deleg_find_ctrs(void)
 {
 	int i, num_hw_ctr = 0;
 	union sbi_pmu_ctr_info cinfo;
-	unsigned long scountinhibit_old = 0;
+	unsigned long scountinhibit_old, flags;
+
+	/*
+	 * Probe on this hart with all counters inhibited: a counter left
+	 * running, e.g. across kexec, would skew its width probe.
+	 */
+	local_irq_save(flags);
 
 	/* Do a WARL write/read to detect which hpmcounters have been delegated */
 	scountinhibit_old = csr_read(CSR_SCOUNTINHIBIT);
 	csr_write(CSR_SCOUNTINHIBIT, -1);
 	cmask[0] = csr_read(CSR_SCOUNTINHIBIT);
 
-	csr_write(CSR_SCOUNTINHIBIT, scountinhibit_old);
-
 	for_each_set_bit(i, cmask, RISCV_MAX_HW_COUNTERS) {
 		if (unlikely(i == 1))
 			continue; /* This should never happen as TM is read only */
@@ -1606,10 +1610,19 @@ static int rvpmu_deleg_find_ctrs(void)
 		else
 			cinfo.width = get_deleg_hw_ctr_width(i);
 
+		/* Not a usable counter if at most bit 0 reads back */
+		if (!cinfo.width) {
+			__clear_bit(i, cmask);
+			continue;
+		}
+
 		num_hw_ctr++;
 		pmu_ctr_list[i].value = cinfo.value;
 	}
 
+	csr_write(CSR_SCOUNTINHIBIT, scountinhibit_old);
+	local_irq_restore(flags);
+
 	return num_hw_ctr;
 }
 
@@ -1918,7 +1931,8 @@ static int rvpmu_starting_cpu(unsigned int cpu, struct hlist_node *node)
 				if (!firmware_cmask[i])
 					continue;
 				sbi_ecall(SBI_EXT_PMU, SBI_EXT_PMU_COUNTER_STOP,
-					  i * BITS_PER_LONG, firmware_cmask[i], 0);
+					  i * BITS_PER_LONG, firmware_cmask[i],
+					  SBI_PMU_STOP_FLAG_RESET);
 			}
 		}
 	} else {

-- 
2.53.1-Meta


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
