Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9B8A606A687
	for <linux-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 10:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2kvDQS8S;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=giS0hn7K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ap9L05urm61dXbS/PoaFfd+i8wLhfKJ0C297iRkhNlQ=; b=2kvDQS8SRgLfvYC6+vW50jgfyB
	vHFRZVlXTjutP2d8SGH5osUQHgBhO0Es4SF1O4qk2cysxCSPpNQAwanFSFUeHaET1triCUMZAlmuM
	yZkL3y+chP0mLPHbZMYHFsb9vAq11mSEk4F3xE9cebFUrXZ1a8aqb0fIpHmUe7TRYN3qnfp1T4vFx
	KjUGSMZasb/LVz3bP+7bMqtIoihkJAAHaSVZbiX4ZSwAwGxB0QjpVBk0rz+ItfH1QUKbBsiKeYqdy
	mxDwujSAXl6psbX071tWiSZXl/3Thm5DRn5KZpIKWoRcCZ77nDL6DFl0chAPgFPePSTkGdPuAsjiI
	jB3vXmTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfars-00000007kN4-3hjz;
	Mon, 21 Dec 2026 10:43:48 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfarn-00000007kKS-3fpA;
	Mon, 21 Dec 2026 10:43:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D102B44D48;
	Mon, 21 Dec 2026 10:43:42 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797849822;
	b=Ra/QIMa5V9wq4yPMZP152TnxR3HEO9B9e6XUIPd25R+/H4i/k3cs6jCktzIP5HA0Mwl8
	 jeVpjuKCDjMETIyBQlxaYEQNfHnujWgvf7JkHxmH3IIy2pgiil4RHlejs95Ccd2Fl3QaJ
	 IJ/uMprPuWj4xHCV1r7Y+CkREEY6ZrR9l5tLqd1Whl2Wbh5flKEp28f+lcu+zhzbnFdAf
	 8QEihB8KV+XOnbVNgPcnTBuP3ZWCl8fHR8puN8tML/5MTwrm68JCZNUTEM8ZBVfhjRXUE
	 WY8+1EzCeG3dlirs+cpRHYRgt1HTJBfTgiCBmqmFWj/3V28IYgkG500wO4oAJ/gQLrA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797849822;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qpa3V+QNOiUuQ2hL/J3KgRoFHPRzjrmI9mLhvUPToV8=;
	b=QHq/8C/7ngPDWJssUXU5hGF7ofwLdKG5YyHJ1ID/6+3PS9v3Eu0coUs2oOC2YiKPeWQ8
	 OZdua70jbvUsCrHcAEN2HuWw14yTZ8LuBG3GxP7kCuUZeA1xOT6cnTXG2tiZsTqUVpfuW
	 vpIUwiHGBZ0sCtBARkaqotS6dYVrBmxfO6idHvCdATSC+6sUd/zBECiO+3QdezX8aBrY+
	 qyK44Whhl60+CjRgGMCNaf4vCw6M9VHNcMvmINiJ2iY5oUZSC6k0VIB5U8CUss9RDY2eb
	 jDcw9iHkgsbIhRm6PzeOXFvGAVXrLdv9/i5Sbn9CMg8OqxiOpLlzIDhaJ7jGgnDYEpw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AA6A71F000E4;
	Mon, 21 Dec 2026 10:43:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797849822;
	bh=qpa3V+QNOiUuQ2hL/J3KgRoFHPRzjrmI9mLhvUPToV8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=giS0hn7KlWnfwn+J2RprRpPnxcLAzegRft3BAoVSdUH9lnSD3PkVBcN4qc4DN7MW6
	 l91ZJXXXA3OgCU79uay9ufHDgu5nTSGs30qEBIbI/f+objKPc9ASPY0ytcx3B/rVuB
	 4PebztatPSzn4XHXWc77Y4MQ/haO3ZZFF/O21OKkdId2/irWG12xYZGRVH0uJlLtnu
	 SbjnMIq4Jc7sg6Q+KUFaRHOWRXVNXGq2OplDkBk5K0jTDa5pJoeykJfN9IbJCTW6Hx
	 QCHYBCVWhFF0UU0GjIJKwFHRWwggDc7NGpeOUPgEHhz+trMwYrRx8tQk1psIQP3AMN
	 L1uOVgwVx3yzQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F31C5561BE;
	Mon, 21 Dec 2026 10:43:39 +0000 (UTC)
From: Pavee Zheng via B4 Relay <devnull+pavee.zheng.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 18:43:39 +0800
Subject: [PATCH 4/5] riscv: mm: treat PROT_NONE PUD entries as present in
 pud_present()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261221-patch-fix-mm2-pud-hugetlb-gup-v1-4-ad2d165c88a4@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797849817; l=2827;
 i=pavee.zheng@gmail.com; s=20261203; h=from:subject:message-id;
 bh=4GPS7YvbwPCqJOYUNZoaBBzjzHLuAfRHtmGqlfQIG9I=;
 b=I4abaCcDId7wSxHyuSEc+kitKf3OLh7P92Gaw+n+sTdd8ZhQu5Ime+rNbbviRmhVkDi84tD+5
 Oyckg/M6dXtDaS6sUm3P1EunNgDvu+iuXgeupDB0usMVXsZL2mWO0yx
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

Unlike pte_present() and pmd_present(), riscv64's pud_present() only
tests _PAGE_PRESENT and omits _PAGE_PROT_NONE. Because pud_leaf() and
pud_trans_huge() depend on pud_present(), they all return false for
PROT_NONE 1 GiB HugeTLB and huge PUD leaves, violating the pgtable
contract documented in include/linux/pgtable.h.

Since commit 9cb28da54643 ("mm/gup: handle hugetlb in the generic
follow_page_mask code"), 1 GiB HugeTLB slow GUP uses follow_pud_mask()
and pud_present() instead of pte_present(). On a PROT_NONE 1 GiB
HugeTLB mapping, FOLL_FORCE GUP sees !pud_present(), calls
hugetlb_fault() which sees pte_present() is true and returns 0 without
modifying the entry, and livelocks in __get_user_pages() until SIGKILL.
For a PROT_NONE 1 GiB DAX PUD installed by change_huge_pud(),
!pud_leaf() and !pud_trans_huge() also cause change_pud_range() to
descend into change_pmd_range() using the 1 GiB DAX PFN as a PMD table,
and zap_pud_range()/copy_pud_range() to clear the entry as pud_bad().

Include _PAGE_PROT_NONE in pud_present() to match pte_present(). Do not
include _PAGE_LEAF, since swap entries with _PAGE_SWP_SOFT_DIRTY reuse
_PAGE_EXEC. With _PAGE_PROT_NONE included, PAGE_NONE PUD leaves (which
carry _PAGE_PROT_NONE | _PAGE_READ) satisfy pud_present(), pud_leaf(),
pud_protnone(), and pud_bad(), while swap entries remain non-present.
All riscv and core mm pud_present() callers handle pud_leaf() safely,
and gup_fast_pud_leaf() now rejects pud_protnone() before calling the
generic pud_access_permitted() fallback.

Backports require the preceding commit ("mm/gup, hmm: honor
pud_protnone() on huge PUDs"). Because riscv inherits the generic
pud_access_permitted() fallback and disables CONFIG_NUMA_BALANCING in
defconfig, backports prior to commit c6f11553c067 ("mm: decouple
protnone helpers from CONFIG_NUMA_BALANCING") must define
pud_protnone() unconditionally on riscv rather than gating it on
CONFIG_NUMA_BALANCING, or gup_fast_pud_leaf() would permit
non-FOLL_FORCE reads of PROT_NONE 1 GiB HugeTLB pages.

Fixes: 9cb28da54643 ("mm/gup: handle hugetlb in the generic follow_page_mask code")
Cc: stable@vger.kernel.org
Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
---
 arch/riscv/include/asm/pgtable-64.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/riscv/include/asm/pgtable-64.h b/arch/riscv/include/asm/pgtable-64.h
index eb7708e35cf9..7b8ea0b6a79f 100644
--- a/arch/riscv/include/asm/pgtable-64.h
+++ b/arch/riscv/include/asm/pgtable-64.h
@@ -210,7 +210,7 @@ static inline u64 riscv_page_io(void)
 
 static inline int pud_present(pud_t pud)
 {
-	return (pud_val(pud) & _PAGE_PRESENT);
+	return (pud_val(pud) & (_PAGE_PRESENT | _PAGE_PROT_NONE));
 }
 
 static inline int pud_none(pud_t pud)

-- 
Git-157)



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
