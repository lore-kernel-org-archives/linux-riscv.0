Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 140D2606A31F
	for <linux-riscv@archiver.kernel.org>; Thu, 31 Dec 2026 09:46:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2xbKahi2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=OSqJKVxE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=snfCZMcdP+7mlEQaj3yPnkA8+SRowEehSOwTbirceAg=; b=2xbKahi2uCL7IJ3Xbt+8aANBnd
	RVFumMRx2DNp03jhYnRbPUrKa1fhR65WL+Asc+XX1RU4+8pLouE+Ywruj3joQHqmMkRyeJ9D9dvle
	JvSnq0obe+zOKelicRfSj9aTyCGGPIeEEwaqIRgUPwI9qJdXiaCSb4Z47w0uRNVYthKE1l+DqzD0b
	dMTVyNbLaxbAcfblOEdo/y/aBe5Rj7VLRKZI76ebqgx9nMYRfNAGEw7VR8MbNuF4rUpUn8wBCnts7
	ThFyKHJEieEKtT77vs12632oKTFgVxHGO6IlmbDvOHfQtJqEnHV+sttFnB/OKnabLjKun9NaxNREc
	pDtScc/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCjl-000000078cz-3aR2;
	Thu, 31 Dec 2026 09:46:21 +0000
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCjj-000000078bJ-3cfH
	for linux-riscv@lists.infradead.org;
	Thu, 31 Dec 2026 09:46:21 +0000
Received: by mail-dy1-x1330.google.com with SMTP id 5a478bee46e88-38ab327ff1bso5035861eec.0
        for <linux-riscv@lists.infradead.org>; Thu, 31 Dec 2026 01:46:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798710379; x=1799315179; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IoKGstM5wARiZ7w3hIay+lG0Ljkm8KcViUMoM8TQvT4=;
        b=OSqJKVxESld9f9e3DMNI89ZG81RdkngyPpTYuILqzCuatgRBZ83v7gXqh2XB+gCvsW
         vHDzpRS8JKQtyZ2RuVC9LvKg2ESHxaCHgEsuZQE7js1jGLPiqjk3TSA1KuVCRq8MNSeE
         oVH9elsqVi+VZsDPXIxW5WydkoJi+QwN0aPVFX1sQOhiN1e5cmDvOxGI7EDuKUidIksD
         kWYeH/75pavXGitSXWHlPG8mB3I+sW33Mk9WKQL1dQAYOKfZ0MLkzpzwFhAE7KuALeaZ
         IfemvTBgXpEXXrYHbjYI5mglzpgX/J8OWpGI/06msnNX80oTfKuOdnJBCQra+mM8reja
         3Fjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798710379; x=1799315179;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IoKGstM5wARiZ7w3hIay+lG0Ljkm8KcViUMoM8TQvT4=;
        b=THjq79OR5YLPqa8+/0LBKEgmW87iDbJ+BIRiI0xRi4ixGBS6LolykirpYgDVDBrkBS
         TQ2GbVvhWTKj4rDu9OxlnxP35w8EhG9xNaqk8Eg3HijPf9bHuGKzpvpFANWK+x9+h1uw
         cE87Hz1ju9UKDNTR1PNE5btwO2mTgfXeYy108D1Wg6q0uaUtLzWZEIK3OE1N71lbG2zr
         PVLkspHRu5mp5oARYwnnrQLLkecMNDwXvAngB+URBa/eBe/BH3TNzvPsv42v8hbqQBpi
         qKT/npGnXuNDkK9IKtPJSktTxExrsG5nCR8kAI3SajEZ6KONK7kf3gWIRPG0TLPhCDjr
         aVwA==
X-Forwarded-Encrypted: i=1; AL+hErH6SQVKcya63kd6u0NJbsaTxiezoDQJZl1MfzmV2C4jEQhAbujA/qA4DgWACwmn7pZFK7TjJRnJOfuOIw==@lists.infradead.org
X-Gm-Message-State: AB4q+uEp1ZcLffmYLOIJ9Ynz80tOw82dXxarGkw78bgTFgadta98JYUx
	v8w0510GUiRRzrBSNwgs1pGZckF5qsaLdY8J5QlcQxOQ1IK2G7fzV1d+PWZlRrQ+l7aPLe0U18d
	+NIcF
X-Gm-Gg: AZFdTZdmmOUeMzbX0EPr6r6A4mP0EROzAKr/FFZoGXU+T1J23MZmNbcgLYYF8PYh07f
	1dpd7IGxhvajkLsZxRDqJ+XlmeozXzEIj37ciiJQFv2i1PeJUFu5vC4n2ru8fydyoo0y3+uCJgd
	CeD47/v/9mAAe145Jjg07oJmq8n8fZButN4pvLKl6wcz6cvAHsk13gUEb2MUanG1LskwBu+ORk3
	M/6IfzuKv1/Nca3cGL871LpvOIaN/lKzO7cmTn+kGqob3o22iBv7dzYZNb5P0Bq+O0JB7As1htU
	eYZhrGTYNpgRRuJgV0SQ64x2GjyAS6mUYuqd+bgYxQmfn/YpWa33KrRgwZF+vVYSAdTx7hcJwDP
	GxvuQpF7SeLoT0/lV10fDZqUVa3Zei0ekK1I4a+RkE5W6GwGANtprY8Vj4V9dZFhEZkwH7JgpZD
	yjKeQ+wUOtrs4aHI1V+LBHG4SQmXJ3qge89aSA/yP26/5D9XwQaGxiFJleByFGlVqv81+YcwqSD
	fimd5PH3rtaBbXClfn+aqL2shqWMbcZSzsYNGQBL3ZMbCAjRDRFngQWTf5gUwuXCTZ3G8ZblMt9
	ZQFmFDFwstcCejlRwdfYKIAfRtRagC1v440SqvbrvGeA9G5ReYTQwJeiGw2IM4IpAi5e3zms7Qq
	XcsoC8JE0j2pcq6riM/a6f72IAVff
X-Received: by 2002:a05:7301:1484:b0:38a:4653:4fd5 with SMTP id 5a478bee46e88-38b27ad3efamr48664185eec.14.1798710379091;
        Thu, 31 Dec 2026 01:46:19 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm68901157eec.27.2026.12.31.01.46.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 01:46:18 -0800 (PST)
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
Subject: [PATCH v2 7/7] drivers/perf: riscv: Preserve counter snapshots across single stops
Date: Thu, 31 Dec 2026 17:45:42 +0800
Message-ID: <20261231094534.8784-16-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261231094534.8784-9-zhangzhanpeng.jasper@bytedance.com>
References: <20261231094534.8784-9-zhangzhanpeng.jasper@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_014619_927509_7D4265F0 
X-CRM114-Status: GOOD (  16.46  )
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

A single-counter SBI STOP returns the counter value in slot zero,
relative to the requested counter base. During group throttling,
stopping a firmware counter can overwrite the snapshot of hardware
counter zero before perf accounts it.

The hardware counter was stopped on entry to the overflow handler.
Another STOP can return SBI_ERR_ALREADY_STOPPED, leaving perf to
read the wrong value from the shared page.

Save single-counter results in the same per-CPU array as batch
results. Read stopped counters from that array so each event keeps
its value across subsequent SBI calls.

Fixes: a8625217a054 ("drivers/perf: riscv: Implement SBI PMU snapshot function")
Link: https://lore.kernel.org/r/sashiko-outbox-292532@kernel.org/
Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 drivers/perf/riscv_pmu_sbi.c | 32 ++++++--------------------------
 1 file changed, 6 insertions(+), 26 deletions(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index b358424ae5..fa90a7e7f0 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -1100,18 +1100,12 @@ static u64 rvpmu_ctr_read(struct perf_event *event)
 	u64 val = 0;
 	struct riscv_pmu *pmu = to_riscv_pmu(event->pmu);
 	struct cpu_hw_events *cpu_hw_evt = this_cpu_ptr(pmu->hw_events);
-	struct riscv_pmu_snapshot_data *sdata = cpu_hw_evt->snapshot_addr;
 	union sbi_pmu_ctr_info info = pmu_ctr_list[idx];
 
-	/*
-	 * Read from shared memory only if the counter is stopped. Delegated
-	 * counters stop via scountinhibit, so their snapshot copy is stale.
-	 */
+	/* Only SBI STOP saves the counter value in the snapshot. */
 	if (sbi_pmu_snapshot_available() && (hwc->state & PERF_HES_STOPPED) &&
-	    !rvpmu_is_deleg_event(event)) {
-		val = sdata->ctr_values[idx];
-		return val;
-	}
+	    !rvpmu_is_deleg_event(event))
+		return cpu_hw_evt->snapshot_cval_shcopy[idx];
 
 	if (pmu_sbi_is_fw_event(event) && riscv_pmu_sbi_available()) {
 		ret = sbi_ecall(SBI_EXT_PMU, SBI_EXT_PMU_COUNTER_FW_READ,
@@ -1197,18 +1191,8 @@ static void rvpmu_sbi_ctr_stop(struct perf_event *event, unsigned long flag)
 	ret = sbi_ecall(SBI_EXT_PMU, SBI_EXT_PMU_COUNTER_STOP,
 			hwc->idx, 1, flag);
 	if (!ret.error && sbi_pmu_snapshot_available()) {
-		/*
-		 * The counter snapshot is based on the index base specified by hwc->idx.
-		 * The actual counter value is updated in shared memory at index 0 when counter
-		 * mask is 0x01. To ensure accurate counter values, it's necessary to transfer
-		 * the counter value to shared memory. However, if hwc->idx is zero, the counter
-		 * value is already correctly updated in shared memory, requiring no further
-		 * adjustment.
-		 */
-		if (hwc->idx > 0) {
-			sdata->ctr_values[hwc->idx] = sdata->ctr_values[0];
-			sdata->ctr_values[0] = 0;
-		}
+		/* A single-counter STOP uses the counter index as its base. */
+		cpu_hw_evt->snapshot_cval_shcopy[hwc->idx] = sdata->ctr_values[0];
 	} else if (ret.error && (ret.error != SBI_ERR_ALREADY_STOPPED) &&
 		flag != SBI_PMU_STOP_FLAG_RESET) {
 		pr_err("Stopping counter idx %d failed with error %d\n",
@@ -1341,12 +1325,8 @@ static inline u64 rvpmu_sbi_stop_hw_ctrs(struct riscv_pmu *pmu)
 		}
 	}
 
-	/* Restore the counter values to the shared memory for used hw counters */
-	if (sbi_pmu_snapshot_available()) {
-		for_each_set_bit(idx, cpu_hw_evt->used_hw_ctrs, RISCV_MAX_COUNTERS)
-			sdata->ctr_values[idx] = cpu_hw_evt->snapshot_cval_shcopy[idx];
+	if (sbi_pmu_snapshot_available())
 		sdata->ctr_overflow_mask = temp_ctr_overflow_mask;
-	}
 
 	return fallback_ctrs;
 }

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
