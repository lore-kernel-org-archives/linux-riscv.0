Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F0A1606A335
	for <linux-riscv@archiver.kernel.org>; Tue, 29 Dec 2026 09:33:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NnO3ZQS0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=lGcd+vR9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jO8SYk1lCmwZYFJQrYDf1ZkThpE7T/5u6stOFDR4mh0=; b=NnO3ZQS09qn05QtH7xdhxvVcIF
	MJP4ALJpURPnsB6CcnK0Z0ZhlH/nIPHil1e4UG9Zf7n1QKQECVElUtcWNfWN59RZ6tf/Q+7IGKd4V
	XcedMiyWwjiW7RGcgl3hu7encZmA/rbkOnaqlr1JZisWZHrEgIUri0U8ZxFZOOJCbkFoqjjjSdcfn
	EXiRKkRs4hbKE2cZ45njPARMFupKfbS1nfdAWpp+070z4KShZd1ZfoYNvKgIWVlzf6CMdLKJEhElZ
	VQYRglg6VJKcKJH/J9kE+CUcLdwXhSNgR1PkqcRTT06a03tKx+a5hmoT3bMc6HEt/pEIyEgQOwGwP
	og5Oc8qA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiTZp-00000003jPv-0m6U;
	Tue, 29 Dec 2026 09:33:05 +0000
Received: from out30-99.freemail.mail.aliyun.com ([115.124.30.99])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiTZl-00000003jMv-0tK5;
	Tue, 29 Dec 2026 09:33:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798536775; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=VYa3SJuahDIniDTerSMxte9rbr52xmZY5G4iABZ3uTc=;
	b=lGcd+vR9HDCdfGaLF8SEp1w1a4rS8RLb00p6pjZt6nYf0oLDLQbSkiNNfx15q6RnVQUEQWB5W2MTc9FHlsf9+matRAEnsd0mv5P+YN7brPRHeeVNTIB1s8/DWnGZwuU1vKzrZggDppqZN+cLsp3k9Kn10hTCnmKEEw7W9eJXbiI=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R131e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038125;MF=fangyu.yu@linux.alibaba.com;NM=1;PH=DS;RN=16;SR=0;TI=SMTPD_---0XJ28Fio_1798536773;
Received: from localhost.localdomain(mailfrom:fangyu.yu@linux.alibaba.com fp:SMTPD_---0XJ28Fio_1798536773 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 29 Dec 2026 17:32:54 +0800
From: "Fangyu Yu (XuanTie)" <fangyu.yu@linux.alibaba.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	anup@brainfault.org
Cc: david@kernel.org,
	muchun.song@linux.dev,
	jszhang@kernel.org,
	akpm@linux-foundation.org,
	rppt@kernel.org,
	fangyu.yu@linux.alibaba.com,
	guoren@kernel.org,
	linux-riscv@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Subject: [RFC PATCH 1/3] riscv: mm: Add an option for global non-leaf kernel PTEs
Date: Tue, 29 Dec 2026 17:32:47 +0800
Message-Id: <20261229093249.78801-2-fangyu.yu@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261229093249.78801-1-fangyu.yu@linux.alibaba.com>
References: <20261229093249.78801-1-fangyu.yu@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_013301_412564_4066340E 
X-CRM114-Status: UNSURE (   9.34  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Setting the G bit in a non-leaf PTE makes all mappings below it
global. A page table walker that caches intermediate entries can
then reuse the pointer across address space identifiers (ASIDs)
without first walking down to a global leaf.

Add CONFIG_RISCV_NONLEAF_G for RV64 kernels with an MMU. Leave it
disabled by default since the benefit depends on how the hardware
caches intermediate entries.

This patch only introduces the option. The following patches use it
for the linear map and the kernel image, where the mappings below
the selected pointers are shared by all address spaces.

Signed-off-by: Fangyu Yu (XuanTie) <fangyu.yu@linux.alibaba.com>
---
 arch/riscv/Kconfig | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/riscv/Kconfig b/arch/riscv/Kconfig
index 5d1bab5ff331..c5fad28076ae 100644
--- a/arch/riscv/Kconfig
+++ b/arch/riscv/Kconfig
@@ -1145,6 +1145,17 @@ config PARAVIRT_TIME_ACCOUNTING
 
 	  If in doubt, say N here.
 
+config RISCV_NONLEAF_G
+	bool "Set the global bit in shared kernel page table pointers"
+	depends on 64BIT && MMU
+	help
+	  Set the G bit in selected non-leaf entries for the linear map
+	  and the kernel image. This allows page table walkers to reuse
+	  cached pointers across address space identifiers (ASIDs).
+	  The benefit depends on the page table walker's implementation.
+
+	  If unsure, say N.
+
 config RELOCATABLE
 	bool "Build a relocatable kernel"
 	select MODULE_SECTIONS if MODULES
-- 
2.50.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
