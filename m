Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FF0C606A684
	for <linux-riscv@archiver.kernel.org>; Thu, 31 Dec 2026 09:46:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L99FYQ73;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=il3GKn+E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LvMHR+GO9mBXJ15FaD+rpl1nneSLSWIt5adehAuFnLo=; b=L99FYQ730nYExDH3nq3SJ1Ik58
	ZIw2NX49RN6zMKErApMJKv2ox+li1zHWvbAVomE67hsw1/MBRke+OSeO70Uv8qjx/VvyQie0dPHdD
	WMGMTGSRYcXZZOFhYu33IsI9q1tm0FpUmYzOflSiT4mAREgw3UJs99SqmowEoyeh1a0Bk7BjN7SO4
	oYZVdPTBmL7lgnrc+I/luMcSj4jjk4yKsx3ObJgVKIzjFUoidMQ9goQIANISJf3e7UuCuC6o5z00z
	G1n2SRDFDbXBIxFuXOib2+UhohHCF0+fWhr9U+TulITzZKAZTwuHEgwrf0nJUu8eiFd7NR6eQIMga
	OpHlH6Og==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCje-000000078XH-2iFV;
	Thu, 31 Dec 2026 09:46:14 +0000
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCjb-000000078UL-16OB
	for linux-riscv@lists.infradead.org;
	Thu, 31 Dec 2026 09:46:12 +0000
Received: by mail-dy1-x1332.google.com with SMTP id 5a478bee46e88-38ab8092b33so11986153eec.1
        for <linux-riscv@lists.infradead.org>; Thu, 31 Dec 2026 01:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798710370; x=1799315170; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jlTMCzl5PhnHbtpYYoz+ZfVcX38wBIv3EHHF1V6P6TM=;
        b=il3GKn+E6ilQL7IoNrbxw7qAHLeJrtJjV7edcf1XLtKjdXz4+eOBhfv+EfzWs/Zb+b
         ZvbNquHWRAvpwmKZyYYZKPopY8+aogxNaAAIFrlsdT2CvSmGNhBp1XqtWaJfk/WYf10P
         iT46wDs8WKsEXoyf6tRcV0XZicvXLJN5/LfnWaToA7/ihwRn39SmO4BZ9AEHr89DPL6s
         GopZ2vEN94fsU0zQmZYhkB1tgfrktCVHpRE/EGQ4go/cHp52CRPHfbRlUXyxkevcek5H
         Tu4mw1bcaD4e3k1JNfiKbmf34BXWrMkOnShNO6NtZVSgqUHLMPOgdXLGn0/6ZtBeOniZ
         +KfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798710370; x=1799315170;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jlTMCzl5PhnHbtpYYoz+ZfVcX38wBIv3EHHF1V6P6TM=;
        b=Gv+R36LsgLDWOiLO+XZzXe0tH3E06Y+LPdh1SFz9u+oN7YGiMTv8j7Iz7zGFkyD0SA
         w6MVlYLKLyXvtEnHR3RqhoLVL7USHY0fvNFTFRtZ+UeGinxnRM0ciA7zG9K2E0ynXmJ1
         qQNhFTHu45McUR5NGk8hBLKiNid8C6P1zg6vknPydO9fHS+wB1uL51aFlrToMOLuax7b
         uJ575xasAZlWJ5FkelvSiT2yxy1wC8333nLGFs9+W/Qaqb8rXyt+qjdr9i5zWRMQ/OIv
         IjqaRFAepKfVivyn6RZKF4jwF/u699YuO9IhBS7eVl581N0/74Ct72qbZgJedfte/VvM
         3idw==
X-Forwarded-Encrypted: i=1; AL+hErEUiQo6RkPWofz69jYVOcgxCEt3hKF4EoQVU1SopE9AygHMCeYqiwCXMKB9IQoHm8dUW7mU3FvdxdJLNA==@lists.infradead.org
X-Gm-Message-State: AB4q+uE/SQ6/e54qW3lODayHS3HwnPP3sOqtiSoaQGuuP2m6vMFLXxZi
	PZ1XEW6ihAwcNyOEO9F6bVCMpMkppDxjNVguwmOBHXMmQplrBezO72udoPKGk2KiwhUR5UfHiP2
	pJXTY
X-Gm-Gg: AZFdTZe4VJvXHB5+RRJaLVnuDFt64zbakH98NFD0niJlPW5p25AdfTpDjxreJvXqnmc
	enaC3Dpwcdi4D7D0sqJ4TvrdCQSCPUcdUYXK8qkXP8CDql1YZucf5jC8ysFHPArtFAcD7EQHRXH
	3PNpDQyy8Kv6JWHwK7y5VLclA5fxLfbD/zhQXEzw9xyCQYfrq/C8BPQUvOiWz0cUTaPntxRH9GQ
	JKkFrJBxNPfaXIoT+RAcwdMTvtn3LVcGM7+fxiPLVAmfL9pNHDdXNr+HGTRT+iQuUy+TqZwdHBi
	4b6Os1N0UaetabaelSaOzNGklFv5z24jwoKeK1zKKW1fP4YYfoOaOpXxvwwAAD/bgTF2jfSQz7X
	E8tPH9mjgRzmqP6FugkvAaG1acmSofDBveq6LBU2TNhf0SM1nIr4+ORYmqJTZh5PTlYXPK6NZh0
	gDIkdvO43T7VWqVtTMWFRF9m/l/Xxm/BoWhio5w+hozS8ykA5lKwZzC+3diDYcCaQbyDmWJLPeB
	2IePxPt8xSLEJ5a7kbYjcGL4XQ0wr2JUCAldKf87tbOZwBAsXBGsK6ZIItiA+8fAa/CebFlMuzo
	ONHfDnyLpOjEtNiWj7jsvnrSwk/VUXlrZAFxUBeNgmf+YMXYLK4DqGBY0Z0bDKhiG1B6EAx96QR
	4nRRKSC+mGwbBOpn1q8NSRJzhljt6
X-Received: by 2002:a05:7300:2148:b0:38d:1c2:d945 with SMTP id 5a478bee46e88-38d01c2dae6mr41508800eec.17.1798710370346;
        Thu, 31 Dec 2026 01:46:10 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm68901157eec.27.2026.12.31.01.46.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 01:46:09 -0800 (PST)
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
Subject: [PATCH v2 5/7] drivers/perf: riscv: Resume counters on an empty overflow interrupt
Date: Thu, 31 Dec 2026 17:45:40 +0800
Message-ID: <20261231094534.8784-14-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261231094534.8784-9-zhangzhanpeng.jasper@bytedance.com>
References: <20261231094534.8784-9-zhangzhanpeng.jasper@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_014611_314424_F3D8757C 
X-CRM114-Status: GOOD (  18.34  )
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

An event can overflow while interrupts are disabled and be scheduled
out before the IRQ arrives. Resetting its counter can clear the
overflow bit while the interrupt remains pending.

The handler pauses the remaining counters before reading the
overflow status. Returning IRQ_NONE on an empty mask leaves those
counters frozen even though perf still considers them running.

Publish the mask collected by the current STOP requests, including
zero. Resume active counters from their current values before
returning IRQ_NONE.

KVM stops the counters before copying the snapshot to guest memory.
If the copy fails, an empty mask can hide a real overflow. Resuming
a counter that just wrapped can delay the next sample by nearly a
full wrap.

On SBI_ERR_FAILURE, read the affected counters with rvpmu_ctr_read()
while their perf state still indicates they were running. This reads
the CSRs directly. Check each sampling period and reload sampling
counters individually so the restart can proceed even if the snapshot
page remains inaccessible.

Fixes: 4905ec2fb7e6 ("RISC-V: Add sscofpmf extension support")
Fixes: a8625217a054 ("drivers/perf: riscv: Implement SBI PMU snapshot function")
Link: https://lore.kernel.org/r/sashiko-outbox-292529@kernel.org/
Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 drivers/perf/riscv_pmu_sbi.c | 40 +++++++++++++++++++++++++-----------
 1 file changed, 28 insertions(+), 12 deletions(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index d572f81a4e..18127dbc1f 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -1296,7 +1296,7 @@ static u64 rvpmu_get_running_ctr_mask(struct cpu_hw_events *cpu_hw_evt)
 	return ctr_mask;
 }
 
-static inline void rvpmu_sbi_stop_hw_ctrs(struct riscv_pmu *pmu)
+static inline u64 rvpmu_sbi_stop_hw_ctrs(struct riscv_pmu *pmu)
 {
 	struct cpu_hw_events *cpu_hw_evt = this_cpu_ptr(pmu->hw_events);
 	struct riscv_pmu_snapshot_data *sdata = cpu_hw_evt->snapshot_addr;
@@ -1305,6 +1305,7 @@ static inline void rvpmu_sbi_stop_hw_ctrs(struct riscv_pmu *pmu)
 	int i, idx;
 	struct sbiret ret;
 	u64 temp_ctr_overflow_mask = 0;
+	u64 fallback_ctrs = 0;
 
 	if (sbi_pmu_snapshot_available())
 		flag = SBI_PMU_STOP_FLAG_TAKE_SNAPSHOT;
@@ -1326,7 +1327,17 @@ static inline void rvpmu_sbi_stop_hw_ctrs(struct riscv_pmu *pmu)
 				cpu_hw_evt->snapshot_cval_shcopy[i * BITS_PER_LONG + idx] =
 							sdata->ctr_values[idx];
 			/* Save the overflow mask to avoid clobbering */
-			temp_ctr_overflow_mask |= sdata->ctr_overflow_mask << (i * BITS_PER_LONG);
+			temp_ctr_overflow_mask |= (sdata->ctr_overflow_mask & ctr_stop_mask)
+						  << (i * BITS_PER_LONG);
+		} else if (flag && ret.error == SBI_ERR_FAILURE) {
+			/* KVM stops the counters before writing the snapshot. */
+			for_each_set_bit(idx, &ctr_stop_mask, BITS_PER_LONG) {
+				int lidx = i * BITS_PER_LONG + idx;
+
+				cpu_hw_evt->snapshot_cval_shcopy[lidx] =
+					rvpmu_ctr_read(cpu_hw_evt->events[lidx]);
+				fallback_ctrs |= BIT_ULL(lidx);
+			}
 		}
 	}
 
@@ -1334,9 +1345,10 @@ static inline void rvpmu_sbi_stop_hw_ctrs(struct riscv_pmu *pmu)
 	if (sbi_pmu_snapshot_available()) {
 		for_each_set_bit(idx, cpu_hw_evt->used_hw_ctrs, RISCV_MAX_COUNTERS)
 			sdata->ctr_values[idx] = cpu_hw_evt->snapshot_cval_shcopy[idx];
-		if (temp_ctr_overflow_mask)
-			sdata->ctr_overflow_mask = temp_ctr_overflow_mask;
+		sdata->ctr_overflow_mask = temp_ctr_overflow_mask;
 	}
+
+	return fallback_ctrs;
 }
 
 static void rvpmu_deleg_ctr_start_mask(unsigned long mask)
@@ -1448,7 +1460,7 @@ static inline void rvpmu_sbi_start_ovf_ctrs_snapshot(struct cpu_hw_events *cpu_h
 }
 
 static void rvpmu_start_overflow_mask(struct riscv_pmu *pmu, u64 ctr_ovf_mask,
-				      u64 restarted_ctrs)
+				      u64 restarted_ctrs, bool snapshot_failed)
 {
 	int idx = 0, i;
 	struct perf_event *event;
@@ -1461,8 +1473,9 @@ static void rvpmu_start_overflow_mask(struct riscv_pmu *pmu, u64 ctr_ovf_mask,
 	ctrs_to_restart = rvpmu_get_running_ctr_mask(cpu_hw_evt) & ~restarted_ctrs;
 	ctr_ovf_mask &= ctrs_to_restart;
 
-	/* Delegated counters must not be re-armed from stale snapshot memory */
-	if (sbi_pmu_snapshot_available() && !riscv_pmu_cdeleg_available())
+	/* A failed snapshot must not be used to reload counters. */
+	if (ctr_ovf_mask && !snapshot_failed && sbi_pmu_snapshot_available() &&
+	    !riscv_pmu_cdeleg_available())
 		return rvpmu_sbi_start_ovf_ctrs_snapshot(cpu_hw_evt, ctr_ovf_mask, ctrs_to_restart);
 
 	/* Counters that did not overflow can resume without a reload. */
@@ -1510,6 +1523,7 @@ static irqreturn_t rvpmu_ovf_handler(int irq, void *dev)
 	struct riscv_pmu *pmu;
 	struct perf_event *event;
 	u64 overflow;
+	u64 fallback_ctrs = 0;
 	u64 overflowed_ctrs = 0;
 	u64 restarted_ctrs = 0;
 	struct cpu_hw_events *cpu_hw_evt = dev;
@@ -1538,7 +1552,7 @@ static irqreturn_t rvpmu_ovf_handler(int irq, void *dev)
 	if (riscv_pmu_cdeleg_available())
 		rvpmu_deleg_ctr_stop_mask(cpu_hw_evt->used_hw_ctrs[0]);
 	else
-		rvpmu_sbi_stop_hw_ctrs(pmu);
+		fallback_ctrs = rvpmu_sbi_stop_hw_ctrs(pmu);
 
 	/*
 	 * Overflow status register should only be read after counter are stopped.
@@ -1547,7 +1561,7 @@ static irqreturn_t rvpmu_ovf_handler(int irq, void *dev)
 	 * snapshot is also available.
 	 */
 	if (sbi_pmu_snapshot_available() && !riscv_pmu_cdeleg_available())
-		overflow = sdata->ctr_overflow_mask;
+		overflow = sdata->ctr_overflow_mask | fallback_ctrs;
 	else
 		ALT_SBI_PMU_OVERFLOW(overflow);
 
@@ -1557,9 +1571,11 @@ static irqreturn_t rvpmu_ovf_handler(int irq, void *dev)
 	 */
 	ALT_SBI_PMU_OVF_CLEAR_PENDING(riscv_pmu_irq_mask);
 
-	/* No overflow bit is set */
-	if (!overflow)
+	/* The event that triggered the IRQ may have been scheduled out. */
+	if (!overflow) {
+		rvpmu_start_overflow_mask(pmu, 0, 0, false);
 		return IRQ_NONE;
+	}
 
 	regs = get_irq_regs();
 
@@ -1619,7 +1635,7 @@ static irqreturn_t rvpmu_ovf_handler(int irq, void *dev)
 			hw_evt->state &= ~(PERF_HES_STOPPED | PERF_HES_ARCH);
 	}
 
-	rvpmu_start_overflow_mask(pmu, overflowed_ctrs, restarted_ctrs);
+	rvpmu_start_overflow_mask(pmu, overflowed_ctrs, restarted_ctrs, fallback_ctrs != 0);
 	perf_sample_event_took(sched_clock() - start_clock);
 
 	return IRQ_HANDLED;

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
