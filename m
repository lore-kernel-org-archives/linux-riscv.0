Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93DEA606A31A
	for <linux-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 09:33:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lyNhX/Sb;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JlpYFp8C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RkwwMyc9luUuY0jO2g61kx5X2q03JU6ViX5Jha4yQCg=; b=lyNhX/SbBdFUQgVUaTzFFNyUpQ
	GOCCXLLG7Lh8y7FOB8xyiBxtRztgFCwTeP01qYLzffy04yL5kcsgzpHCQrDAO/LuagiY3eqCZxh6g
	Xjy2FYiVXhCjOsSdLDbBqLVeiJLCuz1V6pgJupIm+ZklWyu4FCSHnAozIJO+qImdNOftGACbiz7Bt
	qOS8veGaYY19dMQcAHN/y439ApIbE/WjRjdzANPM9oN9PtGwiaAwg/QeMcQ6CYQrvuEEUQJmZ3SuM
	OED3oOEwX0QKT/E6nOUr4dbzZ8jAwFURVFH21ZOHO7StlQdAgVAMjH16W5mFRYB4Xif3JQlk8fus7
	U+jfUJsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwF2-0000000AGHh-06di;
	Tue, 22 Dec 2026 09:33:08 +0000
Received: from out-221.mta1.migadu.com ([2001:41d0:203:375::dd] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwEy-0000000AGG4-3YoS
	for linux-riscv@lists.infradead.org;
	Tue, 22 Dec 2026 09:33:06 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=q9J08l78Htu8KGAH8JeMnWp3yb3ozgr94nYQ22eF/WM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797931982; v=1; x=1798536782;
 b=JlpYFp8CfDHLiJcRS1bLYuj9sWSOoizbcbUVfY/59RRd0g8atW/SIk2a234HwylgwSgB8tP9
 ojNw5RPcMWhrgH1FUQtUSEQ6m9Er4HN5JlQyMTgCqFUfZUhl5os9XL6OfnpUXMYICEeLiIpgBYu
 I3XQQQxUJQXaRCxig+YRqLJ8=
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by mta12.migadu.com with ESMTPS id 47f895b4f7f4dee8;
	Tue, 22 Dec 2026 09:33:02 +0000
X-Mizu-Trace-ID: 47f895b4f7f4dee8
X-Migadu-Flow: FLOW_OUT
From: Atish Patra <atish.patra@linux.dev>
Date: Tue, 22 Dec 2026 01:32:57 -0800
Subject: [PATCH 1/7] drivers/perf: riscv: Fix cyclecfg and instretcfg
 writes for counter delegation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261222-riscv-pmu-cdeleg-fixes-v1-1-180055bed085@meta.com>
References: <20261222-riscv-pmu-cdeleg-fixes-v1-0-180055bed085@meta.com>
In-Reply-To: <20261222-riscv-pmu-cdeleg-fixes-v1-0-180055bed085@meta.com>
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
X-CRM114-CacheID: sfid-20261222_013305_033046_0727038C 
X-CRM114-Status: GOOD (  13.90  )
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Smcntrpmf extension defines only the inhibit bits (62:58) for CY and IR.
However, currently write_deleg_hpmevent() writes both event code and OF bit
into those reserved bits which is not compliant with specification.

Write only filter_bits for fixed counters to make it spec compliant.

Fixes: 5d0ace07b6ab ("RISC-V: perf: Implement supervisor counter delegation support")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/r/sashiko-outbox-263201@kernel.org
Link: https://lore.kernel.org/r/sashiko-outbox-263325@kernel.org
Signed-off-by: Atish Patra <atish.patra@linux.dev>
---
 drivers/perf/riscv_pmu_sbi.c | 39 ++++++++++++++++-----------------------
 1 file changed, 16 insertions(+), 23 deletions(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index 546f0912412af..a04420677e1f7 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -1715,14 +1715,22 @@ static int get_deleg_next_hpm_hw_idx(struct cpu_hw_events *cpuc, struct perf_eve
 
 static void write_deleg_hpmevent(int counter_idx, uint64_t event_value, uint64_t filter_bits)
 {
-	u64 hpmevent_value = 0;
+	bool fixed_ctr = counter_idx <= MAX_FIXED_HW_CTR_ID;
+	u64 hpmevent_value;
 
-	/* OF bit should be enable during the start if sampling is requested */
-	hpmevent_value = (event_value & ~HPMEVENT_MASK) | filter_bits | HPMEVENT_OF;
+	if (fixed_ctr) {
+		if (!riscv_isa_extension_available(NULL, SMCNTRPMF))
+			return;
+		hpmevent_value = filter_bits;
+	} else {
+		/* OF masks LCOFI until a sampling event clears it at start */
+		hpmevent_value = (event_value & ~HPMEVENT_MASK) | filter_bits | HPMEVENT_OF;
+	}
 #if defined(CONFIG_32BIT)
 	csr_indirect_write(CSR_SIREG2, SISELECT_SSCCFG_BASE, counter_idx,
 			   hpmevent_value & 0xFFFFFFFF);
-	if (riscv_isa_extension_available(NULL, SSCOFPMF))
+	/* cyclecfgh/instretcfgh come with Smcntrpmf, hpmeventh with Sscofpmf */
+	if (fixed_ctr || riscv_isa_extension_available(NULL, SSCOFPMF))
 		csr_indirect_write(CSR_SIREG5, SISELECT_SSCCFG_BASE, counter_idx,
 				   hpmevent_value >> BITS_PER_LONG);
 #else
@@ -1730,16 +1738,6 @@ static void write_deleg_hpmevent(int counter_idx, uint64_t event_value, uint64_t
 #endif
 }
 
-/* cyclecfg/instretcfg only exist with Smcntrpmf; writing them otherwise traps */
-static void clear_deleg_hpmevent(int counter_idx)
-{
-	if ((counter_idx == 0 || counter_idx == 2) &&
-	    !riscv_isa_extension_available(NULL, SMCNTRPMF))
-		return;
-
-	write_deleg_hpmevent(counter_idx, 0, 0);
-}
-
 static int rvpmu_deleg_ctr_get_idx(struct perf_event *event)
 {
 	struct hw_perf_event *hwc = &event->hw;
@@ -1752,15 +1750,13 @@ static int rvpmu_deleg_ctr_get_idx(struct perf_event *event)
 	if (!is_sampling_event(event)) {
 		idx = get_deleg_fixed_hw_idx(cpuc, event);
 		if (idx == 0 || idx == 2) {
-			/* Priv mode filter bits are only available if smcntrpmf is present */
-			if (riscv_isa_extension_available(NULL, SMCNTRPMF))
-				goto found_idx;
 			/*
 			 * Without smcntrpmf, the fixed counters can't honour exclude_*;
 			 * use a programmable counter if any filtering was requested.
 			 */
-			if (!get_deleg_priv_filter_bits(event))
-				goto skip_update;
+			if (riscv_isa_extension_available(NULL, SMCNTRPMF) ||
+			    !get_deleg_priv_filter_bits(event))
+				goto found_idx;
 		}
 	}
 
@@ -1776,9 +1772,6 @@ static int rvpmu_deleg_ctr_get_idx(struct perf_event *event)
 		goto out_err;
 	write_deleg_hpmevent(idx, hwc->config, priv_filter);
 	return idx;
-skip_update:
-	set_bit(idx, cpuc->used_hw_ctrs);
-	return idx;
 out_err:
 	return -ENOENT;
 }
@@ -1813,7 +1806,7 @@ static void rvpmu_ctr_stop(struct perf_event *event, unsigned long flag)
 		if (flag != RISCV_PMU_STOP_FLAG_RESET)
 			rvpmu_deleg_ctr_stop_mask(BIT(hwc->idx));
 		else
-			clear_deleg_hpmevent(hwc->idx);
+			write_deleg_hpmevent(hwc->idx, 0, 0);
 	} else {
 		rvpmu_sbi_ctr_stop(event, flag);
 	}

-- 
2.53.1-Meta


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
