Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19000606A684
	for <linux-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 10:44:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FaxT9nl6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IcU6MP4H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dABYWA1JfNiiuLPnWCiIZeo82vqUxrwYRsbVeIJKnoo=; b=FaxT9nl6/Ma0yNwVEpWqQOdh+E
	NSsIWq7VGxPrplcWggoWgy1YJZrcgJHRSUbhzHNz0HSDBjvw0muZPlw4dkXvQd8o5hUsugVkivowO
	3NAJFkRjWswxoUrpWHnPVcf9sOHqmWGZAwFAJbV2OgtQ72C/rMkeYwJj/O8RpaF4qrDNmeq/0Js5/
	aW6dpz976DbV8HHp4DC70awC009Rq17oxp5AeHtCM2FuIHOrF2SfNFghMJw6/25TbNMdXbHm2wS9X
	zC1Ntc0YPO90bMa8rHoagg1upoui+NgMLSWOOGLNPwe6MvbltbYiTWco4vjWdOIg7J4ulr82X4Uqd
	bPzwFmqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfaru-00000007kOi-135M;
	Mon, 21 Dec 2026 10:43:50 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfaro-00000007kKl-1lvO;
	Mon, 21 Dec 2026 10:43:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 228FD40B61;
	Mon, 21 Dec 2026 10:43:43 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797849823;
	b=lQAwJw0OxzWM2gzWcrtG8hMgxAQbFt7xkRWPcWw4xBhoyY3D1Agav9YD1dpRcmHyj2HP
	 jQkQML1GxGTACNdZd8dFRna4fUHfBaDwwSPWzhBwMc9fLgleSk7tRfiEisd41RoeIYfMq
	 ILe1EGgvrSocC2Q4LPHIDFOvH0aLOFgokTNwJrKByf9KSfayL8NSkFL6iRcXnEUyY9SLu
	 F28LQefPpvNxfCkHi+nXELT5V0T/n2bscPjZexeRJVKsc3YhYLQ+AjNz0JqUrxr8yhnhY
	 usTRKYrGrQVtFVOl+RNEWvyqLAwEZA3gSzwn7xlEP3EX4LbwekHmxIeu8j6/avjhK+A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797849823;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SNs2TzEQsbvRl9rYggQChntu2dRxUVME33+zJlvqFiw=;
	b=h19hbpV95j/EpOSfPLKc3BVmYTPnzlX5Xy1uLL0vrY5GotShfAoMsVcgtwnu1YbdHWrO
	 Oq+dYAonfpMGE3BrI4v36+N0NCxtOUN+Devm9a9yVWsNWUM7HqTR5YXUebOTCkAidv1hB
	 MWz3FFdYN878HhZzmpDD8lfQLTStSGnGSwaq+Zjjz520TxnIEUizHL66xhzcGqp/CxwoL
	 fl/41oT5Pek4ypnzHfsek8HoyxqZlEAYHzn3yj9fxaezcYyFPE6WbhJSO7BphlPhl07EO
	 MPBIRuQE166nMXxl+dySjyagJvH0K4hcaOD4mMntI3xfXOvvHu39zBHCIO8dTh2TJjg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2A1781F00AC4;
	Mon, 21 Dec 2026 10:43:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797849823;
	bh=SNs2TzEQsbvRl9rYggQChntu2dRxUVME33+zJlvqFiw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IcU6MP4HH67dc2vtGFOsk0mA0/yWS4AfSEs4XR7mgULaDG4yER5ECTXTwNds7AQCe
	 Zu3mK44Gb6Ad/boTgOd9TkTyBSv5AuRhPr6SIi8Bw1fP2PwMECRGqcUjQ76anGgDi7
	 /+lRZd88hq9DUZWq6spG96ztP7KSeh8fIBZ/sKMZ+Tuu6NFKGNgvQfC69ByltIy7+v
	 tcx3EhqSsoM41YhaYw4b8l3IkJWHcx+tzjxL7gVmOsIQ69HZ2KmKyE11Xkcfv3LNDW
	 HvkdrUZf7kdRwYRjD3PXtCoC3pouB20G2mor4jFeh7S5GiyuvdvwfL1mWev1aZh8S1
	 0Vj6I1e5oC88w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3A539561C2;
	Mon, 21 Dec 2026 10:43:40 +0000 (UTC)
From: Pavee Zheng via B4 Relay <devnull+pavee.zheng.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 18:43:40 +0800
Subject: [PATCH 5/5] mm/debug_vm_pgtable: add pud_protnone_tests()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261221-patch-fix-mm2-pud-hugetlb-gup-v1-5-ad2d165c88a4@gmail.com>
References: <20261221-patch-fix-mm2-pud-hugetlb-gup-v1-0-ad2d165c88a4@gmail.com>
In-Reply-To: <20261221-patch-fix-mm2-pud-hugetlb-gup-v1-0-ad2d165c88a4@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, 
 Dave Hansen <dave.hansen@linux.intel.com>, 
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
 Borislav Petkov <bp@alien8.de>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, 
 "Kiryl Shutsemau (Meta)" <kas@kernel.org>, 
 Guillaume Morin <guillaume@morinfr.org>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>, 
 Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>, 
 Alexander Gordeev <agordeev@linux.ibm.com>, 
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>, 
 Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, 
 Christian Borntraeger <borntraeger@linux.ibm.com>, 
 Sven Schnelle <svens@linux.ibm.com>, 
 Martin Schwidefsky <schwidefsky@de.ibm.com>, Arnd Bergmann <arnd@arndb.de>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
 linux-s390@vger.kernel.org, linux-arch@vger.kernel.org, 
 Pavee Zheng <pavee.zheng@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797849817; l=2015;
 i=pavee.zheng@gmail.com; s=20261203; h=from:subject:message-id;
 bh=0U3T0iu5LLMZnNQeKAeHUBWbOYRppgESX8bZ+L5XZRE=;
 b=KmCnqu36/31VydkFMi4CWAVArLqE595dYXZtjU9thHHEeCTxt2qvA0vrYA915ekG8bPZM/YM+
 JfbYicm2tMRCzF9239DZO9x5oQKtiUDzKiNw4INqsvJce6ZTqvr0YiO
X-Developer-Key: i=pavee.zheng@gmail.com; a=ed25519;
 pk=tKWX/JHvHgKJscWsVefc3+t39eSysVDI8/ZkQl1Rlyo=
X-Endpoint-Received: by B4 Relay for pavee.zheng@gmail.com/20261203 with
 auth_id=1729
X-Original-From: Pavee Zheng <pavee.zheng@gmail.com>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Reply-To: pavee.zheng@gmail.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Pavee Zheng <pavee.zheng@gmail.com>

Add a boot-time pgtable helper test matching pte_protnone_tests() and
pmd_protnone_tests() to verify that a PROT_NONE huge PUD entry satisfies
pud_protnone(), pud_present(), and pud_leaf() on architectures with
CONFIG_ARCH_HAS_PTE_PROTNONE and CONFIG_HAVE_ARCH_TRANSPARENT_HUGEPAGE_PUD.

Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
---
 mm/debug_vm_pgtable.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/mm/debug_vm_pgtable.c b/mm/debug_vm_pgtable.c
index 2875fd22d7bb..403894df1c28 100644
--- a/mm/debug_vm_pgtable.c
+++ b/mm/debug_vm_pgtable.c
@@ -696,8 +696,30 @@ static void __init pmd_protnone_tests(struct pgtable_debug_args *args)
 	WARN_ON(!pmd_protnone(pmd));
 	WARN_ON(!pmd_present(pmd));
 }
+
+#ifdef CONFIG_HAVE_ARCH_TRANSPARENT_HUGEPAGE_PUD
+static void __init pud_protnone_tests(struct pgtable_debug_args *args)
+{
+	pud_t pud;
+
+	if (!IS_ENABLED(CONFIG_ARCH_HAS_PTE_PROTNONE))
+		return;
+
+	if (!has_transparent_pud_hugepage())
+		return;
+
+	pr_debug("Validating PUD protnone\n");
+	pud = pud_mkhuge(pfn_pud(args->fixed_pud_pfn, args->page_prot_none));
+	WARN_ON(!pud_protnone(pud));
+	WARN_ON(!pud_present(pud));
+	WARN_ON(!pud_leaf(pud));
+}
+#else  /* !CONFIG_HAVE_ARCH_TRANSPARENT_HUGEPAGE_PUD */
+static void __init pud_protnone_tests(struct pgtable_debug_args *args) { }
+#endif /* CONFIG_HAVE_ARCH_TRANSPARENT_HUGEPAGE_PUD */
 #else  /* !CONFIG_TRANSPARENT_HUGEPAGE */
 static void __init pmd_protnone_tests(struct pgtable_debug_args *args) { }
+static void __init pud_protnone_tests(struct pgtable_debug_args *args) { }
 #endif /* CONFIG_TRANSPARENT_HUGEPAGE */
 
 static void __init pte_soft_dirty_tests(struct pgtable_debug_args *args)
@@ -1315,6 +1337,7 @@ static int __init debug_vm_pgtable(void)
 	pte_special_tests(&args);
 	pte_protnone_tests(&args);
 	pmd_protnone_tests(&args);
+	pud_protnone_tests(&args);
 
 	pte_soft_dirty_tests(&args);
 	pmd_soft_dirty_tests(&args);

-- 
Git-157)



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
