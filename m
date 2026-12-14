Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 896EF606A31D
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 06:54:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sg8DeUoh;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=picoheart.com header.i=@picoheart.com header.a=rsa-sha256 header.s=feishu2604151535 header.b=r80giyGE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Mime-Version:Message-Id:Date:Subject:
	From:Cc:To:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=nNUjEIIPFX0+pa97Mr/X3bLxyoraDnNDSvBzmcsBtkM=; b=sg8DeUohtcNK3TqA/Yplxzw8WB
	EAhqnUOaeXH9vz72SXFvTt3ZExE2sXqFC3vGYRlgnx51vYhJ6dEPguMGR17dwISuJmmH2B0Qy7Q4V
	Zx7wppJ/a1jnL4InTWfWr1fZbikRvM0xBBP/b9IxiRXexc2xvA66JiugnGMH+iMPdtPt8U9tSho56
	ftMkXzq97z26NU9oqEoNwjn5P3xAkKzuQX2b3DuB+aG8zdS+mjDI5n6rqd3ho1SM0p2CdssWkWTLA
	6SoS/Rhz/tiMRN86+67+iwVZ62Fc8ohliN2jfx4MzbhJdD3shfvN28CoRblxOwPRvITgWfb2dqiAN
	tHs7CjZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczxJ-00000006O2y-0i8P;
	Mon, 14 Dec 2026 06:54:41 +0000
Received: from sg-3-27.ptr.tlmpb.com ([101.45.255.27])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczxG-00000006O2B-0NQD
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 06:54:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2604151535; d=picoheart.com; t=1797231232; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=kxu3E+sRcea4EmxRn/8LdAmbDKnk5HXO/lLbqreCER8=;
 b=r80giyGE1try0DXFlKCAQEZ0aoAeWACS86CSRQ3UKknuikZI3VePp719toWx9WAoiq4M0B
 XMtE9YW+SEjg3nGFh8mGMtKLovP0agyMfPnLzMbJKGO6SK51iOEIKte2JzLUMiV/qeej8M
 PmOY9Mgsal/sDm4pw9C4pTEcPllg8WYz9Spukq6fkt8FDThKutA3HAyu91aaF6yi5xcZpK
 JcyGuFgY/izVW1bUTiFSbgeh14/yFyRsu6mHrAiuV/B+7aHe4ScpFJ9SthjcM45DZiXh9V
 VHpI7bii+gDk1/KHECvm80cE4v/ssDZYwh7thM4wAtTtJWfhjG/BtDlA/PvYnw==
To: <pjw@kernel.org>, <palmer@dabbelt.com>, <aou@eecs.berkeley.edu>, 
	<linux-riscv@lists.infradead.org>
Cc: <alex@ghiti.fr>, <geshijian@picoheart.com>, <yang.yicong@picoheart.com>
From: "Yicong Yang" <yang.yicong@picoheart.com>
X-Mailer: git-send-email 2.54.0
X-Original-From: Yicong Yang <yang.yicong@picoheart.com>
Received: from G9WYR9K0VW ([120.234.49.250]) by smtp.feishu.cn with ESMTPS; Mon, 14 Dec 2026 14:53:50 +0800
X-Lms-Return-Path: <lba+26b1f927f+99955f+lists.infradead.org+yang.yicong@picoheart.com>
Subject: [PATCH] riscv: mm: Avoid unnecessary TLB flush on mprotect when possible
Date: Mon, 14 Dec 2026 14:53:48 +0800
Message-Id: <20261214065348.74850-1-yang.yicong@picoheart.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_225438_470037_9001EF14 
X-CRM114-Status: GOOD (  11.85  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently mprotect will always performs TLB flush which
is unnecessary in below cases:
- invalid to valid transition doesn't require flush with
  Svvptc
- software bits update doesn't require flush

Elide the TLB flush on above conditions will lead to
performance improvement. Tested with libmicro mprotect
on a 32 CPU RISC-V server with Svvptc and Svade:
mprotect -P 1 -T <threads> -C 200 -D 20 -L -S -f MAP_ANON -l <size> -w

Pages  Threads  Throughput  Median latency
   64        1      +14.6%           -2.3%
   64        2       +7.4%          -50.8%
   64        8      +22.0%          -31.6%
   64       32      +54.8%          -49.0%

Signed-off-by: Yicong Yang <yang.yicong@picoheart.com>
---
 arch/riscv/include/asm/pgtable.h  |  4 +++-
 arch/riscv/include/asm/tlbflush.h | 38 +++++++++++++++++++++++++++++++
 2 files changed, 41 insertions(+), 1 deletion(-)

diff --git a/arch/riscv/include/asm/pgtable.h b/arch/riscv/include/asm/pgtable.h
index 07ccacd51ab5..f9196417103a 100644
--- a/arch/riscv/include/asm/pgtable.h
+++ b/arch/riscv/include/asm/pgtable.h
@@ -124,7 +124,6 @@
 #ifndef __ASSEMBLER__
 
 #include <asm/page.h>
-#include <asm/tlbflush.h>
 #include <linux/mm_types.h>
 #include <asm/compat.h>
 #include <asm/cpufeature.h>
@@ -144,6 +143,9 @@
 
 #include <linux/page_table_check.h>
 
+/* Include after the pgtable-*.h for pXd_t definition */
+#include <asm/tlbflush.h>
+
 struct pt_alloc_ops {
 	pte_t *(*get_pte_virt)(phys_addr_t pa);
 	phys_addr_t (*alloc_pte)(uintptr_t va);
diff --git a/arch/riscv/include/asm/tlbflush.h b/arch/riscv/include/asm/tlbflush.h
index 9636d07fe9ee..df7dc998783b 100644
--- a/arch/riscv/include/asm/tlbflush.h
+++ b/arch/riscv/include/asm/tlbflush.h
@@ -66,6 +66,37 @@ static inline void local_flush_tlb_page_asid(unsigned long addr,
 		local_flush_tlb_page(addr);
 }
 
+static inline bool __pte_flags_need_flush(unsigned long oldval, unsigned long newval)
+{
+	unsigned long diff = oldval ^ newval;
+
+	if (!riscv_has_extension_unlikely(RISCV_ISA_EXT_SVVPTC))
+		return true;
+
+	/* Svvptc only ensures the flush free for invalid to valid transition */
+	if (!(oldval & _PAGE_PRESENT))
+		return false;
+
+	/*
+	 * new pte will inherit the A/D bit from the old one. Flush is demand
+	 * to avoid spurious page fault on Svade system.
+	 */
+	if (!riscv_has_extension_unlikely(RISCV_ISA_EXT_SVADU) &&
+	    (oldval & (_PAGE_ACCESSED | _PAGE_DIRTY)))
+		return true;
+
+	/* Flush is unnecessary for the software reserved bits */
+	diff &= ~((unsigned long)_PAGE_SOFT | _PAGE_SOFT_DIRTY | _PAGE_UFFD);
+
+	return diff != 0;
+}
+
+#define pte_needs_flush pte_needs_flush
+static inline bool pte_needs_flush(pte_t oldpte, pte_t newpte)
+{
+	return __pte_flags_need_flush(pte_val(oldpte), pte_val(newpte));
+}
+
 void flush_tlb_all(void);
 void flush_tlb_mm(struct mm_struct *mm);
 void flush_tlb_mm_range(struct mm_struct *mm, unsigned long start,
@@ -81,6 +112,13 @@ void flush_pmd_tlb_range(struct vm_area_struct *vma, unsigned long start,
 			unsigned long end);
 void flush_pud_tlb_range(struct vm_area_struct *vma, unsigned long start,
 			 unsigned long end);
+
+#define huge_pmd_needs_flush huge_pmd_needs_flush
+static inline bool huge_pmd_needs_flush(pmd_t oldpmd, pmd_t newpmd)
+{
+	return __pte_flags_need_flush(pmd_val(oldpmd), pmd_val(newpmd));
+}
+
 #endif
 
 bool arch_tlbbatch_should_defer(struct mm_struct *mm);
-- 
2.54.0 (Apple Git-157)

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
