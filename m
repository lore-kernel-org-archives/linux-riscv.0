Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB587606A68B
	for <linux-riscv@archiver.kernel.org>; Thu, 31 Dec 2026 09:46:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EC1a826I;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=kAuCbxPt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TPFKbeLpVilXf0d0FIC6xS/Ric7JeKH/Qw7FkJeU6HE=; b=EC1a826IJGJwAKVcBWBo1SZpTb
	rj7h36AVNwRBOu3OntVJ6OlSZRpX9EWLwa7dEq+rkCzQq9rMGor1o/rzDdplOekulVoetR/K9GM3Q
	UAkOZSOZyvA4lwwyfCtQd1IdvjyYZCwz0fhaWJ8eRZ/91J89oYE7YUPi0oF5cMGFChzVCmlbIxE6R
	6q0AQoXrSkDhrz5ryU/3bGMOS70qMRUaUMH9Se0dhm5uNKjElmNaRZ0/rk/6rybF53y42S4vLvQe2
	JU8suuU/4SQuYTwoueQGNdxYXMPgETzTLHj+3ZfcDxkyDBFNAU8C5dYuBABogpZYyj1oA5FsPb5ik
	/QPqj6rA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCjU-000000078Q3-2gIA;
	Thu, 31 Dec 2026 09:46:04 +0000
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCjS-000000078PR-2SXz
	for linux-riscv@lists.infradead.org;
	Thu, 31 Dec 2026 09:46:04 +0000
Received: by mail-dy1-x1335.google.com with SMTP id 5a478bee46e88-38a456f1491so81282eec.1
        for <linux-riscv@lists.infradead.org>; Thu, 31 Dec 2026 01:46:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798710362; x=1799315162; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KrM9aiMo/4Jv793+tGkbzgl3lDRZcUgO/z43Uzjv1I0=;
        b=kAuCbxPtljtDjX8on2XQtfUxZBF6ENPE3w7rMBHP320u3SHLxkZX58ZwG3uUR5zRr4
         3hc3GzfXD2W/FgopZy+zGaUeK0HSY4tWq7Z9s9SVjey5zgeNXdM8uJQarkCWlk40vNOe
         cMx1pXVRw7rCHJA6sZd04cvYrgUoff5sw7W8cCaizyrWooLi4l/hCBjIrlygKsxPVdtb
         txKLJmWDaGSCQmxJWvRMhdMPTZzB6qqEsqfjEHyWjIQ64ZG99qEO2d8FJJ1lKYQQVdud
         R9IZGnP/YfCb8LImdYEgL9cr4ye5A4XUO//4oPXFfuwn3xONCfVacD179SJRu+zHKfUo
         hOcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798710362; x=1799315162;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KrM9aiMo/4Jv793+tGkbzgl3lDRZcUgO/z43Uzjv1I0=;
        b=G0uh1lrnLBLD39gbCECokxSo+SLKO9VkLUeRVyHAZsyGF0JHrmTE8k3asp9KDOqSgd
         Cj8rBI7Je3xrb976ZGF695VrEJr7q58sOlNxOKBmV2RzbyxfzgGDlrkdPn6i7lJ4OM8F
         m2aa/H5sBsrpEtTX3YcAKiyBgPHZWegKqMq0xZc6dB+pdJJKJ6pGcoWXKhgS9ikLwZvW
         J0Uh0uhbxx/jKnqOtUfcHJqmDLJW4AJ5aoEHl4tv7YeKAKKTvFszL13Lsh64GuOujjQ8
         NMgz3X6nyTsKqyXH4dzYexqhW5KSoOsseSQDwXaC22lYuO37s3Tl55wMXq0ZR3Vx181a
         ARiQ==
X-Forwarded-Encrypted: i=1; AL+hErGurSoW/6pKDxmbSxBwfXR6Zom9YGEHloDJzvOLLMGmDdqtO6+/56R0Bcap4coV2zJrYv09EK85miX9AA==@lists.infradead.org
X-Gm-Message-State: AB4q+uFfcHGCRg2TKeHHSFUKZdQ0KcCSqY/ZaQD0UkWyL1KZCUlZiuqm
	uvlt+EcnGa1b3FkZbdNLcEhOGQZJETr7q7Hpu8E2DvJMo6krrHjJ8NvL2CiZTzDa9dI=
X-Gm-Gg: AZFdTZf5a+V4nGANcwRqqYw5ramZv/4ikQEHqz1X6ayYnAeztju/2G3OTHyq7gvy4Hx
	Ku6TLZ3LYKIuCqV3AaqDT6jFf6BGXEkawAw+9mB0CVNn3aLrLtIb46nHWCzNmoGqs9969Dp2k2r
	sMSqB2xfTOBtDS95Sz9iipuKMDIyONhC2oOSiZ5eEISb/jFgnSjK8P9KtVCObtESAU4P8J6g5CG
	kZn2Y8Bn8ela2xpSMR9iVAjxNIHujgwFsYSepTCEQsSZqLvRDMOyfxys+nV5OYd3NeqbQppAwcW
	o2gMM/xr1GevFkuAYhCU9Iodq0yXuSAqsz1r3aSCvL6p/5ZR+B9HksiEwiI5gdpTocjLxCqYsV/
	CWsu6eVjJonExr1sNbWmxcLf6aBCpp01cYF8vy/Tqxng31o+mlnmOuK4TmqDO+GdNIPF31RQsjv
	J0W+oSEhTIwF0XxXU7yYk/qv5Z90Rd7SmTlOpfdjtcroNac+yZSULoMsYz6g1ezSEXNuOXpG/r8
	ZZE149gb6UBl3xYUb/fy4fp4fbHE2j/K3M6Hquow65M7u0XR7X3A+SW7dNeGzPcHYVKP3E2abMI
	NYJ5EULwkHLjWvaMpSwMXSwRtR+6wDe6GPu6/0QfHILYq2i2qVcaYpimS/7yNJ0IERwaVQm8MAX
	WTBFLche+0eY/2yU5cU0iAjsOTNVFow==
X-Received: by 2002:a05:7300:507:b0:38a:cbdb:3693 with SMTP id 5a478bee46e88-38b277f5350mr45160186eec.27.1798710361432;
        Thu, 31 Dec 2026 01:46:01 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm68901157eec.27.2026.12.31.01.45.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 01:46:01 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: Atish Patra <atish.patra@linux.dev>,
	Anup Patel <anup@brainfault.org>
Cc: cuiyunhui@bytedance.com,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-riscv@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 3/7] drivers/perf: riscv: Keep throttled events stopped after overflow
Date: Thu, 31 Dec 2026 17:45:38 +0800
Message-ID: <20261231094534.8784-12-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261231094534.8784-9-zhangzhanpeng.jasper@bytedance.com>
References: <20261231094534.8784-9-zhangzhanpeng.jasper@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_014602_635412_0208A031 
X-CRM114-Status: GOOD (  26.22  )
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

A throttled event keeps its counter. The overflow handler restarts
all allocated counters, so an event with a short sample period can
keep generating interrupts while perf is throttling it.

Honor the stop request from perf_event_overflow() even if the
callback restarted the counter. A later callback can throttle the
whole group, including members already processed. Recheck
PERF_HES_STOPPED after all callbacks and use the resulting mask for
both batch restarts and individual reloads.

Keep PERF_HES_UPTODATE set until the counter is reloaded. If two
members overflow together, the second callback can read or stop the
first member while its prev_count already refers to the next period.
The flag prevents the driver from counting the old period twice.

Limit SBI STOP requests to running counters as well. Including a
stopped counter can cause KVM to return SBI_ERR_ALREADY_STOPPED,
which makes the driver discard the snapshot for the whole batch.

Fixes: 4905ec2fb7e6 ("RISC-V: Add sscofpmf extension support")
Link: https://lore.kernel.org/r/20260415032017.10712-1-zhangzhanpeng.jasper@bytedance.com
Link: https://lore.kernel.org/r/6f07e5eb-306a-4d29-840c-c29771cff9bd@kernel.org
Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 drivers/perf/riscv_pmu_sbi.c | 114 +++++++++++++++++++++--------------
 1 file changed, 70 insertions(+), 44 deletions(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index ab8f830e8d..f377389b5a 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -1280,10 +1280,27 @@ static inline void rvpmu_sbi_stop_all(struct riscv_pmu *pmu)
 	}
 }
 
+/* Build a mask of running counters from used_hw_ctrs. */
+static u64 rvpmu_get_running_ctr_mask(struct cpu_hw_events *cpu_hw_evt)
+{
+	struct perf_event *event;
+	u64 ctr_mask = 0;
+	int idx;
+
+	for_each_set_bit(idx, cpu_hw_evt->used_hw_ctrs, RISCV_MAX_COUNTERS) {
+		event = cpu_hw_evt->events[idx];
+		if (event && !(event->hw.state & PERF_HES_STOPPED))
+			ctr_mask |= BIT_ULL(idx);
+	}
+
+	return ctr_mask;
+}
+
 static inline void rvpmu_sbi_stop_hw_ctrs(struct riscv_pmu *pmu)
 {
 	struct cpu_hw_events *cpu_hw_evt = this_cpu_ptr(pmu->hw_events);
 	struct riscv_pmu_snapshot_data *sdata = cpu_hw_evt->snapshot_addr;
+	u64 ctrs_to_stop = rvpmu_get_running_ctr_mask(cpu_hw_evt);
 	unsigned long flag = 0;
 	int i, idx;
 	struct sbiret ret;
@@ -1296,12 +1313,16 @@ static inline void rvpmu_sbi_stop_hw_ctrs(struct riscv_pmu *pmu)
 	memset(cpu_hw_evt->snapshot_cval_shcopy, 0, sizeof(u64) * RISCV_MAX_COUNTERS);
 
 	for (i = 0; i < BITS_TO_LONGS(RISCV_MAX_COUNTERS); i++) {
-		/* No need to check the error here as we can't do anything about the error */
-		ret = sbi_ecall(SBI_EXT_PMU, SBI_EXT_PMU_COUNTER_STOP, i * BITS_PER_LONG,
-				cpu_hw_evt->used_hw_ctrs[i], flag);
+		unsigned long ctr_stop_mask = ctrs_to_stop >> (i * BITS_PER_LONG);
+
+		if (!ctr_stop_mask)
+			continue;
+
+		ret = sbi_ecall(SBI_EXT_PMU, SBI_EXT_PMU_COUNTER_STOP,
+				i * BITS_PER_LONG, ctr_stop_mask, flag);
 		if (!ret.error && sbi_pmu_snapshot_available()) {
 			/* Save the counter values to avoid clobbering */
-			for_each_set_bit(idx, &cpu_hw_evt->used_hw_ctrs[i], BITS_PER_LONG)
+			for_each_set_bit(idx, &ctr_stop_mask, BITS_PER_LONG)
 				cpu_hw_evt->snapshot_cval_shcopy[i * BITS_PER_LONG + idx] =
 							sdata->ctr_values[idx];
 			/* Save the overflow mask to avoid clobbering */
@@ -1386,7 +1407,7 @@ static void rvpmu_deleg_ctr_stop_mask(unsigned long mask)
 }
 
 static inline void rvpmu_sbi_start_ovf_ctrs_snapshot(struct cpu_hw_events *cpu_hw_evt,
-						     u64 ctr_ovf_mask)
+						     u64 ctr_ovf_mask, u64 ctrs_to_restart)
 {
 	int i, idx = 0;
 	struct perf_event *event;
@@ -1399,6 +1420,7 @@ static inline void rvpmu_sbi_start_ovf_ctrs_snapshot(struct cpu_hw_events *cpu_h
 		if (ctr_ovf_mask & BIT_ULL(idx)) {
 			event = cpu_hw_evt->events[idx];
 			hwc = &event->hw;
+			hwc->state &= ~PERF_HES_UPTODATE;
 			max_period = riscv_pmu_ctr_get_width_mask(event);
 			init_val = local64_read(&hwc->prev_count) & max_period;
 			cpu_hw_evt->snapshot_cval_shcopy[idx] = init_val;
@@ -1410,56 +1432,60 @@ static inline void rvpmu_sbi_start_ovf_ctrs_snapshot(struct cpu_hw_events *cpu_h
 	}
 
 	for (i = 0; i < BITS_TO_LONGS(RISCV_MAX_COUNTERS); i++) {
-		/* Restore the counter values to relative indices for used hw counters */
-		for_each_set_bit(idx, &cpu_hw_evt->used_hw_ctrs[i], BITS_PER_LONG)
+		unsigned long ctr_start_mask = ctrs_to_restart >> (i * BITS_PER_LONG);
+
+		if (!ctr_start_mask)
+			continue;
+
+		/* Snapshot indices are relative to the SBI counter base. */
+		for_each_set_bit(idx, &ctr_start_mask, BITS_PER_LONG)
 			sdata->ctr_values[idx] =
 					cpu_hw_evt->snapshot_cval_shcopy[idx + i * BITS_PER_LONG];
-		/* Start all the counters in a single shot */
+
 		sbi_ecall(SBI_EXT_PMU, SBI_EXT_PMU_COUNTER_START,
-			  i * BITS_PER_LONG,
-			  cpu_hw_evt->used_hw_ctrs[i], flag);
+			  i * BITS_PER_LONG, ctr_start_mask, flag);
 	}
 }
 
-/*
- * This function starts all the used counters in two step approach.
- * Any counter that did not overflow can be start in a single step
- * while the overflowed counters need to be started with updated initialization
- * value.
- */
 static void rvpmu_start_overflow_mask(struct riscv_pmu *pmu, u64 ctr_ovf_mask)
 {
 	int idx = 0, i;
 	struct perf_event *event;
-	unsigned long ctr_start_mask = 0;
 	u64 max_period, init_val = 0;
 	struct hw_perf_event *hwc;
 	struct cpu_hw_events *cpu_hw_evt = this_cpu_ptr(pmu->hw_events);
+	u64 ctrs_to_restart;
+
+	/* A later overflow can throttle a group member we already handled. */
+	ctrs_to_restart = rvpmu_get_running_ctr_mask(cpu_hw_evt);
+	ctr_ovf_mask &= ctrs_to_restart;
 
 	/* Delegated counters must not be re-armed from stale snapshot memory */
 	if (sbi_pmu_snapshot_available() && !riscv_pmu_cdeleg_available())
-		return rvpmu_sbi_start_ovf_ctrs_snapshot(cpu_hw_evt, ctr_ovf_mask);
+		return rvpmu_sbi_start_ovf_ctrs_snapshot(cpu_hw_evt, ctr_ovf_mask, ctrs_to_restart);
 
-	/* Start all the counters that did not overflow */
+	/* Counters that did not overflow can resume without a reload. */
+	ctrs_to_restart &= ~ctr_ovf_mask;
 	if (riscv_pmu_cdeleg_available()) {
-		ctr_start_mask = cpu_hw_evt->used_hw_ctrs[0] & ~ctr_ovf_mask;
-		rvpmu_deleg_ctr_start_mask(ctr_start_mask);
+		rvpmu_deleg_ctr_start_mask(ctrs_to_restart);
 	} else {
 		for (i = 0; i < BITS_TO_LONGS(RISCV_MAX_COUNTERS); i++) {
-			ctr_start_mask = cpu_hw_evt->used_hw_ctrs[i] & ~ctr_ovf_mask;
+			unsigned long ctr_start_mask = ctrs_to_restart >> (i * BITS_PER_LONG);
+
 			if (!ctr_start_mask)
 				continue;
-			/* Start all the counters that did not overflow in a single shot */
-			sbi_ecall(SBI_EXT_PMU, SBI_EXT_PMU_COUNTER_START, i * BITS_PER_LONG,
-				  ctr_start_mask, 0, 0, 0, 0);
+
+			sbi_ecall(SBI_EXT_PMU, SBI_EXT_PMU_COUNTER_START,
+				  i * BITS_PER_LONG, ctr_start_mask, 0, 0, 0, 0);
 		}
 	}
 
-	/* Reinitialize and start all the counter that overflowed */
+	/* Each overflowed counter needs its own reload value. */
 	while (ctr_ovf_mask) {
 		if (ctr_ovf_mask & 0x01) {
 			event = cpu_hw_evt->events[idx];
 			hwc = &event->hw;
+			hwc->state &= ~PERF_HES_UPTODATE;
 			max_period = riscv_pmu_ctr_get_width_mask(event);
 			init_val = local64_read(&hwc->prev_count) & max_period;
 			if (riscv_pmu_cdeleg_available())
@@ -1536,12 +1562,6 @@ static irqreturn_t rvpmu_ovf_handler(int irq, void *dev)
 	regs = get_irq_regs();
 
 	for_each_set_bit(lidx, cpu_hw_evt->used_hw_ctrs, RISCV_MAX_COUNTERS) {
-		struct perf_event *event = cpu_hw_evt->events[lidx];
-
-		/* Skip if invalid event or user did not request a sampling */
-		if (!event || !is_sampling_event(event))
-			continue;
-
 		info = &pmu_ctr_list[lidx];
 		/* Do a sanity check */
 		if (!info || info->type != SBI_PMU_CTR_TYPE_HW)
@@ -1558,6 +1578,11 @@ static irqreturn_t rvpmu_ovf_handler(int irq, void *dev)
 		if (!(overflow & BIT_ULL(hidx)))
 			continue;
 
+		event = cpu_hw_evt->events[lidx];
+		if (!event || !is_sampling_event(event) ||
+		    (event->hw.state & PERF_HES_STOPPED))
+			continue;
+
 		/*
 		 * Keep a track of overflowed counters so that they can be started
 		 * with updated initial value.
@@ -1569,19 +1594,20 @@ static irqreturn_t rvpmu_ovf_handler(int irq, void *dev)
 		riscv_pmu_event_update(event);
 		hw_evt->state |= PERF_HES_UPTODATE;
 		perf_sample_data_init(&data, 0, hw_evt->last_period);
-		if (riscv_pmu_event_set_period(event)) {
-			/*
-			 * Unlike other ISAs, RISC-V don't have to disable interrupts
-			 * to avoid throttling here. As per the specification, the
-			 * interrupt remains disabled until the OF bit is set.
-			 * Interrupts are enabled again only during the start.
-			 * TODO: We will need to stop the guest counters once
-			 * virtualization support is added.
-			 */
-			perf_event_overflow(event, &data, regs);
+		if (riscv_pmu_event_set_period(event) &&
+		    perf_event_overflow(event, &data, regs)) {
+			/* A callback may have restarted a throttled event. */
+			hw_evt->state &= ~PERF_HES_ARCH;
+			riscv_pmu_stop(event, PERF_EF_UPDATE);
+			continue;
 		}
-		/* Reset the state as we are going to start the counter after the loop */
-		hw_evt->state = 0;
+
+		/*
+		 * A sibling's overflow can trigger a group read or stop.
+		 * Keep UPTODATE set until we reload the counter from prev_count
+		 * so the old period is not counted twice.
+		 */
+		hw_evt->state &= ~(PERF_HES_STOPPED | PERF_HES_ARCH);
 	}
 
 	rvpmu_start_overflow_mask(pmu, overflowed_ctrs);

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
