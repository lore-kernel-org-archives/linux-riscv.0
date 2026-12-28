Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30502606A31F
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 20:35:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uFLyYMSP;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pOqH571B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tUII0jwf7txPzLYADHr8aRFGe6a05brM7LvC4tV7Llw=; b=uFLyYMSPPPa9S93sFl0/yBnJh0
	QlXfWnbtNUxhm+9rSj844xurRBhDyJhGehVk6Hmb4N7UUO8AZ/w6VHqte/U0kiBSKugGk1Gm558Mh
	Sz7k138lFxsH8czbcoRZkP6Uk/nOQJ/8xk5M8ICjC/KGhQ17oaz3RFqrONaEfD/y8iAtqqq8lEDKJ
	BYKVKPXIsN6oDG1FRJbdRWvfLB1xBg+7OyTq+QP5jCenWjsX/AF1BKig8tbTtefJn80RwKMqO9ALa
	PJ+QQruQ7It6HnHDh3xzMYk821/az10zrDhkVscczrliPNC39MV8b0o+6eY5eAsG7luIHyZ2wo9fh
	iOGitjPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiHRT-00000002qD6-1QWq;
	Mon, 28 Dec 2026 20:35:39 +0000
Received: from out-8.mta0.migadu.com ([2001:41d0:1004:224b::8])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiHQe-00000002pL3-0I9l
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 20:34:51 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=BQHgyBlr1CA9/OR/P/9XkGD1bXuQCNd1mvVbhG0sgpY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798490085; v=1; x=1799094885;
 b=pOqH571BCPFQW8U+G24jcu4l528pbrBpkgHWKyCBCNQyVNv9M0J/vRZk/QTXaRICbEVKVySY
 /6tbaFpcNakMvqMGlLRxOtLPAbd19mJB3cWymdZJTatSfF/e6VyCBXP1F9AP0C1fboN5fUW+NuW
 vqtmzHgghtgXGaIMxAKsnuJQ=
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by mta12.migadu.com with ESMTPS id 66e54d8c2d17081e;
	Mon, 28 Dec 2026 20:34:45 +0000
X-Mizu-Trace-ID: 66e54d8c2d17081e
X-Migadu-Flow: FLOW_OUT
From: Atish Patra <atish.patra@linux.dev>
Date: Mon, 28 Dec 2026 12:34:23 -0800
Subject: [PATCH v2 8/8] drivers/perf: riscv: Unify counter mask lookup and
 fixed-counter selection
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261228-riscv-pmu-cdeleg-fixes-v2-8-b89216655b07@meta.com>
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
X-CRM114-CacheID: sfid-20261228_123448_327481_4C9F70CA 
X-CRM114-Status: GOOD (  19.67  )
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

With counter delegation, get_deleg_fixed_hw_idx() reads counterid_mask
from config2 even for standard events while get_deleg_next_hpm_hw_idx()
reads the vendor table. Standard events pass config2=0, so when a vendor
table maps cycles or instructions exclusively to CY or IR, scheduling
fails with -ENOENT. get_deleg_fixed_hw_idx() also places multi-bit fixed
masks (0x3, 0x5, 0x6, 0x7) onto CY or IR. Its config1 guest branch
ignores the vendor table, and user space can set that flag.

Simplify counter lookup by unifying both programmable and fixed counter
selection in one path, using the vendor table for standard events and
config2 for raw events and selecting CY or IR only when the mask names
that counter alone.

Fixes: 2dbd6b3bded2 ("RISC-V: perf: Use config2/vendor table for event to counter mapping")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/r/sashiko-outbox-263282@kernel.org
Link: https://lore.kernel.org/r/sashiko-outbox-263325@kernel.org
Signed-off-by: Atish Patra <atish.patra@linux.dev>
---
 drivers/perf/riscv_pmu_sbi.c | 104 ++++++++++---------------------------------
 1 file changed, 23 insertions(+), 81 deletions(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index d68835a47fb65..2f36ecea3aa10 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -1655,89 +1655,26 @@ static int rvpmu_deleg_find_ctrs(void)
 	return num_hw_ctr;
 }
 
-/*
- * The fixed counters count cycles/instret whatever the event code is. Thus, a
- * fixed counter is used only if the counter list in the json (or config2)
- * names nothing but counter 0 or counter 2. Otherwise, a programmable counter
- * is picked if available.
- */
-static int get_deleg_fixed_hw_idx(struct cpu_hw_events *cpuc, struct perf_event *event)
-{
-	bool guest_events = event->attr.config1 & RISCV_PMU_CONFIG1_GUEST_EVENTS;
-	int idx;
-
-	/* event_base is 0 on the delegation path; match via the original perf attrs. */
-	if (guest_events) {
-		if (event->attr.type != PERF_TYPE_HARDWARE)
-			return -EINVAL;
-		if (event->attr.config == PERF_COUNT_HW_CPU_CYCLES)
-			idx = 0; /* CY counter */
-		else if (event->attr.config == PERF_COUNT_HW_INSTRUCTIONS)
-			idx = 2; /* IR counter */
-		else
-			return -EINVAL;
-	} else if (event->attr.config2 & ~GENMASK_ULL(MAX_FIXED_HW_CTR_ID, 0)) {
-		return -EINVAL;
-	} else if (event->attr.config2 & RISCV_PMU_CYCLE_FIXED_CTR_MASK) {
-		idx = 0; /* CY counter */
-	} else if (event->attr.config2 & RISCV_PMU_INSTRUCTION_FIXED_CTR_MASK) {
-		idx = 2; /* IR counter */
-	} else {
-		return -EINVAL;
-	}
-
-	/* Take the fixed counter only if delegated and free, else fall back. */
-	if (!(cmask[0] & BIT(idx)) || test_bit(idx, cpuc->used_hw_ctrs))
-		return -EINVAL;
-
-	return idx;
-}
-
-static int get_deleg_next_hpm_hw_idx(struct cpu_hw_events *cpuc, struct perf_event *event)
+static u32 get_deleg_counterid_mask(struct perf_event *event)
 {
-	u32 hw_ctr_mask = 0, temp_mask = 0;
-	u32 type = event->attr.type;
 	u64 config = event->attr.config;
-	int ret;
-
-	/* Select only available hpmcounters */
-	hw_ctr_mask = cmask[0] & (~0x7) & ~(cpuc->used_hw_ctrs[0]);
+	u32 mask = 0;
 
-	switch (type) {
+	switch (event->attr.type) {
 	case PERF_TYPE_HARDWARE:
-		temp_mask = current_pmu_hw_event_map[config].counterid_mask;
+		mask = current_pmu_hw_event_map[config].counterid_mask;
 		break;
 	case PERF_TYPE_HW_CACHE:
-		ret = cdeleg_pmu_event_find_cache(config, NULL, &temp_mask);
-		if (ret)
-			return ret;
+		/* Validated at event init */
+		cdeleg_pmu_event_find_cache(config, NULL, &mask);
 		break;
 	case PERF_TYPE_RAW:
-		/*
-		 * Mask off the counters that can't monitor this event (specified via json)
-		 * The counter mask for this event is set in config2 via the property
-		 * 'CounterIDMask' in the json file or manual configuration of config2. If the
-		 * config2 is not set, it is assumed all the available hpmcounters can monitor
-		 * this event.
-		 * Note: This assumption may fail for virtualization use case where they hypervisor
-		 * (e.g. KVM) virtualizes the counter. Any event to counter mapping provided by the
-		 * guest is meaningless from a hypervisor perspective. Thus, the hypervisor doesn't
-		 * set config2 when creating kernel counter and relies default host mapping.
-		 */
-		if (event->attr.config2)
-			temp_mask = event->attr.config2;
-		break;
-	default:
+		/* KVM passes 0: guest counter masks mean nothing on the host */
+		mask = event->attr.config2;
 		break;
 	}
 
-	if (temp_mask)
-		hw_ctr_mask &= temp_mask;
-
-	if (!hw_ctr_mask)
-		return -EINVAL;
-
-	return __ffs(hw_ctr_mask);
+	return mask;
 }
 
 static void write_deleg_hpmevent(int counter_idx, uint64_t event_value, uint64_t filter_bits)
@@ -1806,6 +1743,7 @@ static int rvpmu_deleg_ctr_get_idx(struct perf_event *event)
 	struct cpu_hw_events *cpuc = this_cpu_ptr(rvpmu->hw_events);
 	u64 priv_filter = get_deleg_priv_filter_bits(event);
 	u32 avail = cmask[0] & ~cpuc->used_hw_ctrs[0];
+	u32 ctr_mask = get_deleg_counterid_mask(event);
 	int idx;
 
 	if (event->hw.flags & PERF_EVENT_FLAG_LEGACY) {
@@ -1817,16 +1755,20 @@ static int rvpmu_deleg_ctr_get_idx(struct perf_event *event)
 		}
 	}
 
-	if (!is_sampling_event(event) &&
-	    (!priv_filter || riscv_isa_extension_available(NULL, SMCNTRPMF))) {
-		idx = get_deleg_fixed_hw_idx(cpuc, event);
-		if (idx == 0 || idx == 2)
-			goto found;
-	}
-
-	idx = get_deleg_next_hpm_hw_idx(cpuc, event);
-	if (idx <= MAX_FIXED_HW_CTR_ID)
+	/*
+	 * CY and IR ignore the event code, so a counting event uses one
+	 * only when its mask names that counter alone.
+	 */
+	if (is_sampling_event(event) ||
+	    (ctr_mask != RISCV_PMU_CYCLE_FIXED_CTR_MASK &&
+	     ctr_mask != RISCV_PMU_INSTRUCTION_FIXED_CTR_MASK) ||
+	    (priv_filter && !riscv_isa_extension_available(NULL, SMCNTRPMF)))
+		avail &= ~GENMASK(MAX_FIXED_HW_CTR_ID, 0);
+	if (ctr_mask)
+		avail &= ctr_mask;
+	if (!avail)
 		return -ENOENT;
+	idx = __ffs(avail);
 
 found:
 	set_bit(idx, cpuc->used_hw_ctrs);

-- 
2.53.1-Meta


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
