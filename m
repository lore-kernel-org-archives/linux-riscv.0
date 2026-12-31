Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50AF3606A31F
	for <linux-riscv@archiver.kernel.org>; Thu, 31 Dec 2026 09:46:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=34b8CPEV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=O+/T3eHH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wigz09qvXY52yrcg2twbzelJvfWNYVTFkXjCuZdzON4=; b=34b8CPEV5HVgUpx3Wpk1ePQvBB
	A3TvFB304rTWb/TST6FqC7zStu2fw6HFrS2gb4IfWmJrXs1Yx5F3YHYL8ymiH4ub5alvxVPmlL5Wy
	Z6FsmFWjUB9zOQI3du4Cfw6R0NE1AHXltWyTybkxgZ8nu1Ynvwn7TNU2AAOOVqVPKlaGIQMuhyV0S
	Ubn2nJc1N2q2RSxeJFA0BUq+pmNmqQQoGYKdz22R85SFL320Yfw2Z96Hgr785RC0gB9IDeQBnaldM
	jHxXP6vxefd9sPmR1c90ffCqb0wLZ/h1QjftW4HjQti/xRkChh4yukY0x2LzM4fDY5SCsEHDOhPtd
	0N+7roww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCjZ-000000078Su-2IRz;
	Thu, 31 Dec 2026 09:46:09 +0000
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCjX-000000078Qm-0GVb
	for linux-riscv@lists.infradead.org;
	Thu, 31 Dec 2026 09:46:08 +0000
Received: by mail-dy1-x1330.google.com with SMTP id 5a478bee46e88-38aa699ce1cso13503372eec.1
        for <linux-riscv@lists.infradead.org>; Thu, 31 Dec 2026 01:46:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798710366; x=1799315166; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z5U+ZtRXRRMKgyO6Dm2Y4L9vkEWnpgUTayvNxRSIOLI=;
        b=O+/T3eHHKpvoeuQ7VHFfS01qk9X3XIwFQCSjnKNFrtUNejZWbqi9y+PgS+RsHxtLgK
         1Gc6zVHucBDseiHY0UJYgxTePKVO429L0VRmuMDMvU2BjOwwwVbx39xoEDJwPn2qSfpF
         oz+mz4J/MadVDiebWwWMk7ikURgSVM7/iDmunxf4wqRGucNOfj9HsSeLJsmBp10NhKEN
         Uh7I42jWFM3z/VSfquXcroDzTgQ3xlXC2yuV8WjNLN1Du2rcqt52Wg1Wkj1QuUyXchUE
         ZNyPCU3qmJ8uQtRVAW2InXlqXxQpRbqjW1c3j05ChMxGZ5ly08TUpFZ60KXlcRsYp6Yy
         Mx0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798710366; x=1799315166;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z5U+ZtRXRRMKgyO6Dm2Y4L9vkEWnpgUTayvNxRSIOLI=;
        b=NcGn4tHvXqx1cKEHmq/Hqy3/ygFYKA5Cdg6QlpFLxtA4bI7lODhNCvLZgY2Aoqlgow
         1OZjathCcyeDhwirhqSsUDoyI72TFDtr3YsfaEbOaAxh1XJimcS+BD9pvdDkeaTRWRqK
         9W9znxH9yHKKYiZCs9E1+zIm9KYaraagJ/GTW6AHhH0OlxbspeSwG8t6CNL17cC24EWs
         0i5ASXbNcmFktpERfzR4K+mtbRQzsSVeylVzrKgczh5oC7zfArijqOivFUrNYUnNhWyl
         j2sEwfPGJ0oLyoL6XEsUPQ2ArEQXpl4QRFHTw1vZIejpUO/MgUJWwqHDhW7mvJDzQ7S5
         2f4w==
X-Forwarded-Encrypted: i=1; AL+hErHGw25pcnbBYN8bALNfRJUs4XpBQn6wnaiw9DxwuclEdd9+Obv11VSK7Fx/63trqVdTYB9imZgY3L+4Hg==@lists.infradead.org
X-Gm-Message-State: AB4q+uGejcvGqFEkZzt7l9HxUL8ibfMZRZmlKs+ncFKZecDEdo7uSO3V
	7Wnt/zRZduHm/p+1Y1pcWJrcvjiUbMmmYGWQ2yM8GfQyW27/wWns7S/eIJUJXoWoQe0=
X-Gm-Gg: AZFdTZdoLLWOmWj/AudK/qDnChrPnqSJmMAh04maaUWQGV06Uke8unQgCQpy3AazQAi
	o7bJ9Z3zUowGaspLThb5U0kvlxhpYPRxqC011pth1qOl6ugQigG0I0XalZkl52QM76jSWTKMgSM
	k1UvtRJVSW3GoYy9knIVtXsTjFcjnWI0VBjVnttZGLMD4zFkViBMtrsMdNvdgzhY7d+PHWtLb7R
	Mj14gPSKbY+GxzX/jQgK5uJKzTqbQ8WFupAEFdpGq/9PhQLVkgCm9TapeutMmyBvlv2eyhbCexv
	TZjS/oW3LXzZPo55EuQ/nfsFFnWT3CNMU1LvMDQqgKWasKo4Fbnyy8LYt7VEVRyJx0AjnR3d47w
	YwrLpwJmGtdUdvp8NbdNWDZ8kKnc8BLk5j7bAgntarP3YNautETbxhkf2lCJ6oGTDtuFWXYTw9+
	C9kgL10dG/5bZd4KbVjVct3tKD81iMjWRbZB/tuov94opq948Z4vVqe/DYGm2NXSYTa+H/YpRGe
	EYDEXYRetQSatNV1oGHJTjjxRu7B2uZd690vRxnT8f2Tj81dxQ5LgKLLkmFVbYAl1zvC4/89Evs
	PuHpu7c2iZli0Rd/wQe1xvJjvpajYy6lFK0cPOKcglMatLbMmICwImc16C0IsSqGi89JsS9Ua7P
	CVOlo0LmuXSMYdlR7yUhbwYCzxmUIGQ==
X-Received: by 2002:a05:7300:6c20:b0:38d:19f9:e12b with SMTP id 5a478bee46e88-38d19f9e2bbmr32980566eec.21.1798710365889;
        Thu, 31 Dec 2026 01:46:05 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm68901157eec.27.2026.12.31.01.46.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 01:46:05 -0800 (PST)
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
Subject: [PATCH v2 4/7] drivers/perf: riscv: Track counters rearmed by overflow callbacks
Date: Thu, 31 Dec 2026 17:45:39 +0800
Message-ID: <20261231094534.8784-13-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261231094534.8784-9-zhangzhanpeng.jasper@bytedance.com>
References: <20261231094534.8784-9-zhangzhanpeng.jasper@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_014607_109927_565950A9 
X-CRM114-Status: GOOD (  12.25  )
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

kvm_riscv_pmu_overflow() calls ->start() before returning to the
overflow handler. With counter delegation, a second reload discards
counts accumulated since the callback. On the SBI path it issues
a redundant START, even if the first attempt failed.

riscv_pmu_start() clears PERF_HES_ARCH before attempting a restart.
Only clear PERF_HES_STOPPED for counters that still have the reload
marker. Exclude counters restarted by a callback from the final
reload. A stop request from perf still takes precedence.

Fixes: 16b0bde9a37c ("RISC-V: KVM: Add perf sampling support for guests")
Fixes: 5d0ace07b6ab ("RISC-V: perf: Implement supervisor counter delegation support")
Link: https://lore.kernel.org/r/sashiko-outbox-292538@kernel.org/
Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 drivers/perf/riscv_pmu_sbi.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index f377389b5a..d572f81a4e 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -1447,7 +1447,8 @@ static inline void rvpmu_sbi_start_ovf_ctrs_snapshot(struct cpu_hw_events *cpu_h
 	}
 }
 
-static void rvpmu_start_overflow_mask(struct riscv_pmu *pmu, u64 ctr_ovf_mask)
+static void rvpmu_start_overflow_mask(struct riscv_pmu *pmu, u64 ctr_ovf_mask,
+				      u64 restarted_ctrs)
 {
 	int idx = 0, i;
 	struct perf_event *event;
@@ -1457,7 +1458,7 @@ static void rvpmu_start_overflow_mask(struct riscv_pmu *pmu, u64 ctr_ovf_mask)
 	u64 ctrs_to_restart;
 
 	/* A later overflow can throttle a group member we already handled. */
-	ctrs_to_restart = rvpmu_get_running_ctr_mask(cpu_hw_evt);
+	ctrs_to_restart = rvpmu_get_running_ctr_mask(cpu_hw_evt) & ~restarted_ctrs;
 	ctr_ovf_mask &= ctrs_to_restart;
 
 	/* Delegated counters must not be re-armed from stale snapshot memory */
@@ -1510,6 +1511,7 @@ static irqreturn_t rvpmu_ovf_handler(int irq, void *dev)
 	struct perf_event *event;
 	u64 overflow;
 	u64 overflowed_ctrs = 0;
+	u64 restarted_ctrs = 0;
 	struct cpu_hw_events *cpu_hw_evt = dev;
 	u64 start_clock = sched_clock();
 	struct riscv_pmu_snapshot_data *sdata;
@@ -1602,15 +1604,22 @@ static irqreturn_t rvpmu_ovf_handler(int irq, void *dev)
 			continue;
 		}
 
+		/* KVM can call ->start() from its overflow callback. */
+		if (!(hw_evt->state & PERF_HES_STOPPED)) {
+			restarted_ctrs |= BIT_ULL(lidx);
+			continue;
+		}
+
 		/*
 		 * A sibling's overflow can trigger a group read or stop.
 		 * Keep UPTODATE set until we reload the counter from prev_count
 		 * so the old period is not counted twice.
 		 */
-		hw_evt->state &= ~(PERF_HES_STOPPED | PERF_HES_ARCH);
+		if (hw_evt->state & PERF_HES_ARCH)
+			hw_evt->state &= ~(PERF_HES_STOPPED | PERF_HES_ARCH);
 	}
 
-	rvpmu_start_overflow_mask(pmu, overflowed_ctrs);
+	rvpmu_start_overflow_mask(pmu, overflowed_ctrs, restarted_ctrs);
 	perf_sample_event_took(sched_clock() - start_clock);
 
 	return IRQ_HANDLED;

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
