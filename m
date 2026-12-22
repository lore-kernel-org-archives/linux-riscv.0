Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0201F606A31A
	for <linux-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 09:33:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fhei82/l;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bMIxeILa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+iTkfI60HLj+mGqeTHco+EETmmZdHn3Rx3HoBu0ofjs=; b=fhei82/l/2oFsrYLm3BGOKW9ev
	d4UZVyIUQd3dDCEHJJ8hEmTJOkCLqfPn2IrdPOskzDsmjB7yowcDhX5UegFocBvjZVv4KOfNgfhDA
	3ftsfnr4dh5sNkGM7gLahhRI7hJWrIWClezxcgMswfiGyWjyKllCzKB3BgqHth5bcCOAVBp2HvuwQ
	YgYKS/+X9MaZ7s7TZJbnVqFz2gNCOcmX5a6xyiW/+XHLlE2LlrSM3g0QpttZ5mQT4S1XAdx9Xi5ou
	Ch9X3qRyyOKNlsGOynDJCAdxRylNrV8FGoDxhfIzAKgAgsvHpWhj4O6nnlgkifgeUebFbnWfsdxRv
	5brxD7aQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwFT-0000000AGhr-3Sbx;
	Tue, 22 Dec 2026 09:33:35 +0000
Received: from out-247.mta1.migadu.com ([2001:41d0:203:375::f7] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwFF-0000000AGPh-0VdK
	for linux-riscv@lists.infradead.org;
	Tue, 22 Dec 2026 09:33:22 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=PKunENHnfVi4s20wv9els77ZY/c06+csnuTa8QnEJv0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797931999; v=1; x=1798536799;
 b=bMIxeILaG7/BB2SYDsE+vzZ0qQnRQEZ2f17f0ct64Lfp+sxsMJMc4NGm70ou8OYraEDO0Bib
 e9RLQz4nlmF1PdOy5i2C0bF4LiaZyaYiz75pNzEJf2w5WtinoRhYmALwFqVQmLUVzsMbsXm6b8m
 qxEnb9qt7dfQqDVw9t+mVvbo=
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by mta11.migadu.com with ESMTPS id 768b48d09619901d;
	Tue, 22 Dec 2026 09:33:19 +0000
X-Mizu-Trace-ID: 768b48d09619901d
X-Migadu-Flow: FLOW_OUT
From: Atish Patra <atish.patra@linux.dev>
Date: Tue, 22 Dec 2026 01:33:01 -0800
Subject: [PATCH 5/7] drivers/perf: riscv: Reprogram delegated counters
 after suspend
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261222-riscv-pmu-cdeleg-fixes-v1-5-180055bed085@meta.com>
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
X-CRM114-CacheID: sfid-20261222_013321_321476_8E70271D 
X-CRM114-Status: UNSURE (   7.76  )
X-CRM114-Notice: Please train this message.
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

On resume from non-retentive suspend, firmware clears delegated
mhpmevent selectors and filters, which may leave unused
counters running.

On CPU_PM_EXIT and CPU_PM_ENTER_FAILED, re-inhibit all delegated
counters and reprogram each active delegated event before restarting it.

Fixes: 5d0ace07b6ab ("RISC-V: perf: Implement supervisor counter delegation support")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/r/sashiko-outbox-263201@kernel.org
Signed-off-by: Atish Patra <atish.patra@linux.dev>
---
 drivers/perf/riscv_pmu_sbi.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index e97877b5c585d..7bde7190e8565 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -2029,6 +2029,14 @@ static int riscv_pm_pmu_notify(struct notifier_block *b, unsigned long cmd,
 	struct perf_event *event;
 	int idx;
 
+	/*
+	 * A non-retentive suspend loses the delegated counters' event selectors
+	 * and filters. So inhibit them all together at once here.
+	 */
+	if (riscv_pmu_cdeleg_available() &&
+	    (cmd == CPU_PM_EXIT || cmd == CPU_PM_ENTER_FAILED))
+		rvpmu_deleg_ctr_stop_mask(cmask[0]);
+
 	if (!enabled)
 		return NOTIFY_OK;
 
@@ -2049,6 +2057,9 @@ static int riscv_pm_pmu_notify(struct notifier_block *b, unsigned long cmd,
 			/*
 			 * Restore and enable the counter.
 			 */
+			if (rvpmu_is_deleg_event(event))
+				write_deleg_hpmevent(idx, event->hw.config,
+						     get_deleg_priv_filter_bits(event));
 			riscv_pmu_start(event, PERF_EF_RELOAD);
 			break;
 		default:

-- 
2.53.1-Meta


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
