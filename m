Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8646A606A31A
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 13:41:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XGkboLaD;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=picoheart.com header.i=@picoheart.com header.a=rsa-sha256 header.s=feishu2604151535 header.b=LVi9Ugaj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Date:Subject:Cc:From:Message-Id:
	Mime-Version:To:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	References:List-Unsubscribe-Post:List-Owner;
	bh=prU3T3hyaML8FBb/0sXZU/iOKdEPlTBjdHZZakdQns8=; b=XGkboLaDEdryiI1JkiP1oSCvC7
	va/Vq2PzsoJzFvvU2M9UqPd/sZ2z2gh8rN5QqM62a2O3RFf1wt5cWTjAvV1XIElnwTxROkfhM1Dxr
	9TkF7XVBvbc6HZ231v6Raf9IBhC9ujH3WWUxmu6bPxry8DZcPYz6l9eiJBz/Ag+kRSP1mBT1sTTZT
	jLOrVjk2SbrMcI4CDFdyfLQSaQvOfPqg+vyOexC8gLotaME+ffhYS8VTPKBRh5B+N2T1UvBd2oGv9
	oQOzTAPKsrvfi2wLd2kIjLJK8RYf57MkbhsD2HUqStpUKDND5KbMnMJQwUZsZrLjVG2Ofz1ZxeSW4
	cPT1pZ4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkaO-0000000BcVI-1nOP;
	Wed, 02 Dec 2026 13:41:28 +0000
Received: from va-2-39.ptr.blmpb.com ([209.127.231.39])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkaK-0000000BcUY-2r3G
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 13:41:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2604151535; d=picoheart.com; t=1796218879; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=L0HXHz13KrPtgg4YLjQmgGrFNzO+10n3Au0xjzw4sME=;
 b=LVi9Ugaj6fgRUB3zKo+P/p/N2DzmD1qe5AsIK0d+GbaTOPs2TXfGokCjJkpNTHL7TBcDMq
 F5XPeudkK/NTUK5h2aGAauCYNxZwM+EArMiZbT2JkYnvbOVs/Amtb09OsukNpxucvZBYdc
 6xJ94auhLmnvh8bWZLTy/beb6El4FxG9L+gKgRHJdBtvRFD7+S0EpCF9yAbo4TDR84+IDQ
 +57zH2XknIpg/O9tOtqg1moopOsD60PArpSljc8MrvdBrEyDL3dJ8HiAvnV1XDCYHAGhW/
 PZsIaHQDHPFY+i9lF1FSfrlzt63p6dTCw290CkYbOQG6uovbufPfHiUQsa1ZAg==
To: <pjw@kernel.org>, <palmer@dabbelt.com>, <aou@eecs.berkeley.edu>, 
	<linux-riscv@lists.infradead.org>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b101ffd+efefa1+lists.infradead.org+yang.yicong@picoheart.com>
Received: from G9WYR9K0VW.ramaxel.com ([211.95.64.135]) by smtp.feishu.cn with ESMTPS; Wed, 02 Dec 2026 21:41:16 +0800
Message-Id: <20261202134110.33259-1-yang.yicong@picoheart.com>
X-Original-From: Yicong Yang <yang.yicong@picoheart.com>
X-Mailer: git-send-email 2.54.0
From: "Yicong Yang" <yang.yicong@picoheart.com>
Cc: <alex@ghiti.fr>, <geshijian@picoheart.com>, <yang.yicong@picoheart.com>
Subject: [PATCH] riscv: mm: Add a cmdline option for tlb_flush_all_threshold
Date: Wed,  2 Dec 2026 21:41:10 +0800
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_054125_500942_100466A2 
X-CRM114-Status: GOOD (  11.16  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

tlb_flush_all_threshold is introduced from the point of
performance [1] as threshold * cost of flushing a single entry
could be more expensive than flushing the whole tlb. The cost
depends on the TLB size and uarch implementation so the
current default value is not optimal for all the CPUs.
As tested on our platform, reduce the threshold to 32 will
have a performance improvement:
                                          base  thresh-32
libMicro mprotect latency   32 pages    1.0000   0.9488
libMicro mprotect latency   64 pages    1.0000   0.6465
libMicro munmap latency     64 pages    1.0000   0.9281
libMicro munmap throughput  64 pages    1.0000   1.0826
UnixBench system index      1 copy      1.0000   1.0594
UnixBench system index      31 copies   1.0000   1.0677

Add a cmdline option for setting the tlb_flush_all_threshold
suitable for the platform. Avoid the insane value by a
maximum threshold as PTRS_PER_PTE to avoid potential soft
lockup which is borrowed from arm64.

[1] commit 9d4e8d5fa7db ("riscv: Make __flush_tlb_range() loop over pte instead of flushing the whole tlb")
Signed-off-by: Yicong Yang <yang.yicong@picoheart.com>
---
 .../admin-guide/kernel-parameters.txt          |  6 ++++++
 arch/riscv/mm/tlbflush.c                       | 18 +++++++++++++++++-
 2 files changed, 23 insertions(+), 1 deletion(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 176648941aec..36a6e3bfeb74 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -6715,6 +6715,12 @@ Kernel parameters
 		fcfi	Disable user forward CFI ABI to userspace even if the
 			landing pad extension is available.
 
+	riscv_tlbflush_all_threshold= [RISCV,EARLY]
+			The maximum number of TLB entries to invalidate
+			individually when invalidating a memory range. If the
+			range exceeds this threshold, an entire address space
+			TLB invalidation will be issued.
+
 	ro		[KNL] Mount root device read-only on boot
 
 	rodata=		[KNL,EARLY]
diff --git a/arch/riscv/mm/tlbflush.c b/arch/riscv/mm/tlbflush.c
index a74a7d5258aa..f601df804845 100644
--- a/arch/riscv/mm/tlbflush.c
+++ b/arch/riscv/mm/tlbflush.c
@@ -11,11 +11,27 @@
 
 #define has_svinval()	riscv_has_extension_unlikely(RISCV_ISA_EXT_SVINVAL)
 
+#define	TLB_FLUSH_THRE_DEFAULT	64
+#define	TLB_FLUSH_THRE_MAX	PTRS_PER_PTE
+
 /*
  * Flush entire TLB if number of entries to be flushed is greater
  * than the threshold below.
  */
-unsigned long tlb_flush_all_threshold __read_mostly = 64;
+unsigned long tlb_flush_all_threshold __read_mostly = TLB_FLUSH_THRE_DEFAULT;
+
+static int set_tlb_flush_all_threshold(char *str)
+{
+	unsigned long threshold;
+
+	if (str && !kstrtoul(str, 0, &threshold) && threshold <= TLB_FLUSH_THRE_MAX)
+		tlb_flush_all_threshold = threshold;
+	else
+		pr_err("skip invalid riscv_tlbflush_all_threshold cmdline option");
+
+	return 0;
+}
+early_param("riscv_tlbflush_all_threshold", set_tlb_flush_all_threshold);
 
 static void local_flush_tlb_range_threshold_asid(unsigned long start,
 						 unsigned long size,
-- 
2.54.0 (Apple Git-157)

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
