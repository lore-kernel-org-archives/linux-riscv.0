Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF40E606A31F
	for <linux-riscv@archiver.kernel.org>; Tue, 29 Dec 2026 09:33:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3eutPj3r;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=OUG84wXb;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=c3NEBuMo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JEYqlGLFCrrFjho7IwNDcq1uYxiOxxE4OveAkWEvJFg=; b=3eutPj3riJ/ixGbNRMrD3jGEwi
	R1/pfTJT14DW+t/n8ATc2KuBcFSPrysypYGuBii+757Kuc53Ny3QV4x3spFloR+xl7n3mSs+eM+an
	974XImbsIMYIWSJjs2KMCSnVsOonHKlPOTXda2+4WJBPdtU9L6FSv6PcCrJMe26dImxYdDawK5YDz
	c2sOXKgX+SXSmRM/Gby3sB4951xgD70wphqV2Ak+eRn2zJmYCR8cUTf9SYWtyittTf0ADdj6YBN57
	G6KoyYh8ZMZp7avUqn49Bkdru5H58bNxSQGJWRVmQAqqLNvmRXMF246Wdu34ub+ILzFh4TEgfr4RN
	DI3w8hsw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiTa1-00000003jWN-1w00;
	Tue, 29 Dec 2026 09:33:17 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiTZz-00000003jUw-40KX;
	Tue, 29 Dec 2026 09:33:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=PKxqoeF4BKmWRsc84l2KPoDiiFcA/f9rV4yO/vne8ug=; b=OUG84wXbbMCCrT1q36JIcDV0t3
	Lqc6JZY/pqLbPpZSGSAfiGr96QKAMHOdbP067J+QGGup7AT4X7mMuC/LiYKkjDRadV36B/qDctm1k
	gWkjX/XiSaSu0KVBX5kod1QanGUQP5rSmU2hsdjzecL737pkkenb/3jQK4GYbIicUvhUG/QvJDvBG
	EF1FebPpzKrMFUTbodU4RUsQB0MrMy/tMiDkPabcDh2W2dUqR7ttEWAU7R6XJAc81ml3kRa3S5U0b
	G7DcwEpwK2lL1Sju+dICw1bveCnvAosgEG0XVGEBjDephVXEobQL0mdiWkw+5kCOfMfNN9N5S24G/
	gvgQiVfw==;
Received: from out30-99.freemail.mail.aliyun.com ([115.124.30.99])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiTZv-0000000FVl7-1byF;
	Tue, 29 Dec 2026 09:33:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798536777; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=PKxqoeF4BKmWRsc84l2KPoDiiFcA/f9rV4yO/vne8ug=;
	b=c3NEBuMo81X0z41yy8BYF3FIdfV7KMSDqwAQclcc8nWVv/oJzwpBqt1sq5CKWUkum5GVzld8oXRKaKvSedBCFBkWQjDUQtoTOP/6pioLic5u0YgurEU/aHnFVPsTv3Yv2HAhV35KutzVP7bQSdY4TUdJgEpjH0pyL3AFHcW8Uyw=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R511e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038246;MF=fangyu.yu@linux.alibaba.com;NM=1;PH=DS;RN=16;SR=0;TI=SMTPD_---0XJ28Fjv_1798536776;
Received: from localhost.localdomain(mailfrom:fangyu.yu@linux.alibaba.com fp:SMTPD_---0XJ28Fjv_1798536776 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 29 Dec 2026 17:32:57 +0800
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
Subject: [RFC PATCH 3/3] riscv: mm: Mark the PMD table pointer for the kernel image global
Date: Tue, 29 Dec 2026 17:32:49 +0800
Message-Id: <20261229093249.78801-4-fangyu.yu@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261229093249.78801-1-fangyu.yu@linux.alibaba.com>
References: <20261229093249.78801-1-fangyu.yu@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_093312_150624_50053681 
X-CRM114-Status: GOOD (  12.21  )
X-Spam-Score: -15.7 (---------------)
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

The final RV64 kernel image mapping uses global 2 MiB leaves.
Allow a page walker to reuse the pointer to their PMD table across
ASIDs. This can help a guest with 4 KiB G-stage mappings even when
its VS-stage text mapping uses large pages.

Limit G to the 1 GiB slot containing the image in the final page
table. All address spaces share this slot, including any module or
BPF JIT mappings that KASLR places there. Its pointer is a PGD on
Sv39 and a PUD on Sv48 and Sv57. Larger ancestors can also cover
the KASAN shadow. Leave them and the early page tables unchanged.

Signed-off-by: Fangyu Yu (XuanTie) <fangyu.yu@linux.alibaba.com>
---
 arch/riscv/mm/init.c             | 9 ++++-----
 arch/riscv/mm/pgtable-internal.h | 9 +++++++++
 2 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/arch/riscv/mm/init.c b/arch/riscv/mm/init.c
index 836c49d31252..cf449fa08cce 100644
--- a/arch/riscv/mm/init.c
+++ b/arch/riscv/mm/init.c
@@ -952,11 +952,10 @@ static void __init create_kernel_page_table(pgd_t *pgdir, bool early)
 
 	end_va = kernel_map.virt_addr + kernel_map.size;
 	for (va = kernel_map.virt_addr; va < end_va; va += PMD_SIZE)
-		create_pgd_mapping(pgdir, va,
-				   kernel_map.phys_addr + (va - kernel_map.virt_addr),
-				   PMD_SIZE,
-				   early ?
-					PAGE_KERNEL_EXEC : pgprot_from_va(va));
+		__create_pgd_mapping(pgdir, va,
+				     kernel_map.phys_addr + (va - kernel_map.virt_addr),
+				     PMD_SIZE, early ? PAGE_KERNEL_EXEC : pgprot_from_va(va),
+				     early ? KERNEL_MAP_DEFAULT : KERNEL_MAP_IMAGE);
 }
 
 /*
diff --git a/arch/riscv/mm/pgtable-internal.h b/arch/riscv/mm/pgtable-internal.h
index 3742dc048ad5..a493c58fe94c 100644
--- a/arch/riscv/mm/pgtable-internal.h
+++ b/arch/riscv/mm/pgtable-internal.h
@@ -9,6 +9,7 @@
 enum kernel_map_type {
 	KERNEL_MAP_DEFAULT,
 	KERNEL_MAP_LINEAR,
+	KERNEL_MAP_IMAGE,
 };
 
 static inline pgprot_t kernel_table_prot(enum kernel_map_type type,
@@ -24,6 +25,14 @@ static inline pgprot_t kernel_table_prot(enum kernel_map_type type,
 	    !(flags & _PAGE_LEAF) || (flags & _PAGE_USER))
 		return PAGE_TABLE;
 
+	/*
+	 * Only the 1 GiB slot containing the final kernel image is
+	 * eligible. Larger entries can also cover the KASAN shadow.
+	 */
+	if (type == KERNEL_MAP_IMAGE && size == PUD_SIZE &&
+	    start == (kernel_map.virt_addr & PUD_MASK))
+		return __pgprot(_PAGE_TABLE | _PAGE_GLOBAL);
+
 	/*
 	 * G applies to all descendants. Require the entire entry to lie
 	 * within the linear map and below the KASAN shadow, which can
-- 
2.50.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
