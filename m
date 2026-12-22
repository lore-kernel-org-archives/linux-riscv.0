Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ED78606A31A
	for <linux-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 09:33:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s9bmMLFV;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MnYsh9u7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fXceQJ+dmVpJ08ETBUsDHJUAM6Y1TMH/GRAYHRL17Mk=; b=s9bmMLFVvvrwyToNSAGyHLn/xp
	RvBJWADVfHZYJHrlRn3YGZUzUEdlN9uYk3a9gM3ed5sGdZxnASLD+Zg5fJV3GTi1AscXIeBQvTkSF
	ptiga/tcLBY7cLXQR8uDAUx2TAejwui71USu3JCFGa+dLQUNFcioJG3KpHMZmeKG1UONPdjPJ5R/2
	U8apyrIolhsh0z7U9w20oNFBGh2yebKbQfPb1OxZrysTH//uEUAzC2SVnOd1yxx6KTyJPZ9f7ksZi
	237Oi+DVmXzIDXy3p/Kj+GAUYDyW/5cPVvZcds1jqkKg5nNiWNsSaYaDkmC0IegCYxaHw/q5LRY5e
	erw8mBTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwFA-0000000AGM2-44ma;
	Tue, 22 Dec 2026 09:33:16 +0000
Received: from out-42.mta0.migadu.com ([2001:41d0:1004:224b::2a] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwF7-0000000AGJZ-2dku
	for linux-riscv@lists.infradead.org;
	Tue, 22 Dec 2026 09:33:15 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=cy7jYCEKtsUn1MvdnNcDlXsZd5FJ5dHeGYKGXGlvyUI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797931991; v=1; x=1798536791;
 b=MnYsh9u7z6Hdgx49dTm0EARH5R1HrwyRFrjIHfOExdPpccNZugY3j9E+7w55QjRxUDADtCq+
 zsnCXBd7TM2vVvOj4nJZwy5kLey3QbJcEhZ0dBo3hE9lgNOUXaA7eizvpGp0oTAuBnHgyKmurhr
 N42P6vbfOsIEJ7oTN+xodEbA=
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by mta12.migadu.com with ESMTPS id 914b7cdd06ef1733;
	Tue, 22 Dec 2026 09:33:11 +0000
X-Mizu-Trace-ID: 914b7cdd06ef1733
X-Migadu-Flow: FLOW_OUT
From: Atish Patra <atish.patra@linux.dev>
Date: Tue, 22 Dec 2026 01:32:59 -0800
Subject: [PATCH 3/7] drivers/perf: riscv: Reject raw event codes wider than
 hpmevent
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261222-riscv-pmu-cdeleg-fixes-v1-3-180055bed085@meta.com>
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
X-CRM114-CacheID: sfid-20261222_013313_840284_02621530 
X-CRM114-Status: UNSURE (   9.85  )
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

With counter delegation, raw event code bits 56-62, and bits above 31 on
RV32 without Sscofpmf, never reach hpmevent, so the counter counts a
different event. Reject such codes with -EINVAL.

Fixes: 5d0ace07b6ab ("RISC-V: perf: Implement supervisor counter delegation support")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/r/sashiko-outbox-263201@kernel.org
Signed-off-by: Atish Patra <atish.patra@linux.dev>
---
 drivers/perf/riscv_pmu_sbi.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index ff332a6394410..4bc8329954f31 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -943,6 +943,7 @@ static int rvpmu_cdeleg_event_map(struct perf_event *event, u64 *econfig)
 {
 	u32 type = event->attr.type;
 	u64 config = event->attr.config;
+	u64 raw_mask;
 	int ret = 0;
 
 	/*
@@ -985,7 +986,13 @@ static int rvpmu_cdeleg_event_map(struct perf_event *event, u64 *econfig)
 		 */
 		if (event->attr.config2 & ~GENMASK_ULL(31, 0))
 			return -EINVAL;
-		*econfig = config & RISCV_PMU_DELEG_RAW_EVENT_MASK;
+		raw_mask = RISCV_PMU_DELEG_RAW_EVENT_MASK;
+		/* RV32 has no hpmeventh without Sscofpmf */
+		if (IS_ENABLED(CONFIG_32BIT) && !riscv_isa_extension_available(NULL, SSCOFPMF))
+			raw_mask = GENMASK_ULL(31, 0);
+		if (config & ~raw_mask)
+			return -EINVAL;
+		*econfig = config;
 		break;
 	default:
 		ret = -ENOENT;

-- 
2.53.1-Meta


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
