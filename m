Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E4C2606A31D
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 11:29:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dzwi9upo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g/Rj7Dz/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ACd6qUwQABWZlpcObTMFDkcnpjmYK9KzIHuzlBAd5eo=; b=dzwi9upoKvw6Z/rJ6IFpE4Z9yJ
	nMPg+9s4LesqYyKUhTnesYmiX+vQNnVJcBuZhJHs7xA8D0lCR0BF0LzYuNGUDJuv1ZO4omFa7PSWV
	IW7bPvCXRTSMHSF8mqjbS79bzBJvX8oYIYEq1ZHuSrP4a4rP9S/M1PQ1DsD0vOYWlLDN7QnqrdM8e
	zDE+aS0bQ+NnJpxrIieO4iaroyyoG7XMVfk3Bxrs6fzBXJF6Pt0J6sKAjBoXF+vTHCZkvAPdXkZ1x
	p3rOiikjuIZiHe2n4lzbdHVPwgs2ezy9VRfZ+fjrgWmIR9aSnZs/sWp4fDwt2XiuSxqVyzLZhLWpw
	b2DTxpEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcKs-0000000Emfs-2qfp;
	Thu, 10 Dec 2026 11:29:18 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcKq-0000000Emfm-3Gbk
	for linux-riscv@lists.infradead.org;
	Thu, 10 Dec 2026 11:29:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8540342D67;
	Thu, 10 Dec 2026 11:29:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F4371F0092B;
	Thu, 10 Dec 2026 11:29:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796902156;
	bh=q5k1cZiLeXTJUcPmUa/RmpRnAlV5OaqmcRJgKRlcW4U=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=g/Rj7Dz/ulQGgs0Q3I2aCSci6niosy1AkT6llUsAH8ZUyBWowZdq9iSDZCrm2xaNe
	 dJQNyG1dFfrTTbo29nibV7Bpgi/NIR4ZwhrUvnnhzDE3wbykX+ZS5ZrMoztPmQSNXR
	 4BcZLrfZef2rB1lGLRzccRToNacu+opl3xgMmpz17b4BkOCfqczqBGjmUsquiGKhRW
	 haOMjfvuU2yMOK4OFpRgOkQrT0wePfJe2H8xcooGomFbWdSp1wRViCnlMSGirfXYpH
	 PeDanglUplKZxn+Kyg86bz5RC0TFMfbtyUOX7Bi1iIOqI3G1jJrACzvvdlaa6/G1l9
	 GCRhAToKD0wfg==
Message-ID: <1c4a3331-05f7-4540-8017-d9e57f58c2d4@kernel.org>
Date: Thu, 10 Dec 2026 12:29:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND] riscv: mm: make pud_leaf() only care about the
 leaf bits
To: Jingyi Sun <1045704958@qq.com>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>
Cc: Alexandre Ghiti <alex@ghiti.fr>, linux-riscv@lists.infradead.org,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <tencent_7367D11A5AF64E6FDC8F74BD2A6884C6E009@qq.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <tencent_7367D11A5AF64E6FDC8F74BD2A6884C6E009@qq.com>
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 12:23, Jingyi Sun wrote:
> Since commit c3cc2a4a3a23 ("riscv: Add support for PUD THP"), riscv can
> map huge PUDs, e.g. 1G pfnmaps of VFIO BARs. mprotect(PROT_NONE) on such
> a mapping goes through change_huge_pud(), which writes back
> pud_modify(pud, PAGE_NONE). PAGE_NONE does not have _PAGE_PRESENT, and
> pud_leaf() requires pud_present(), so afterwards pud_leaf() and
> pud_trans_huge() return false for an entry that still maps 1G.
> 
> Core mm then treats the leaf entry as a pointer to a PMD table:
> 
> - munmap(): zap_pud_range() skips zap_huge_pud(), and
>   pud_none_or_clear_bad() reports "bad pud 00000001000001e2." and clears
>   the entry.
> 
> - mprotect() back to PROT_READ|PROT_WRITE: change_pud_range() calls
>   change_pmd_range(), which uses the physical address of the 1G mapping
>   as a PMD table. For a BAR that address is not in the linear map, so
>   the kernel takes a paging fault at 0xff60000380000000 (the linear map
>   alias of the BAR) and oopses:
> 
>     epc : change_protection+0x498/0xf74
>      ra : change_protection+0x2e4/0xf74
>     [<ffffffff80263f4e>] change_protection+0x498/0xf74
>     [<ffffffff80264c18>] mprotect_fixup+0x1ee/0x32c
>     [<ffffffff80264f96>] __riscv_sys_mprotect+0x240/0x344
> 
> pmd_present() already treats _PAGE_PROT_NONE as present, so PMD-sized
> mappings are fine. x86 had the same problem with PUDs and fixed it in
> commit 144bb0aee33a ("mm/x86: make pud_leaf() only care about PSE bit"):
> PROT_NONE entries must still be reported as leaves. Do the same for
> riscv and only check _PAGE_LEAF in pud_leaf(). pud_present() is left
> alone, so pud_access_permitted() and GUP-fast still reject PROT_NONE
> PUDs.
> 
> Reproduced in QEMU (riscv64 virt, Sv57) on v7.3-rc2 and on mainline as
> of 2026-11-19 (v7.4-rc3+), with an ivshmem-plain device (2G BAR) bound
> to vfio-pci in no-IOMMU mode. The reproducer mmaps the first 1G of BAR2
> at a 1G-aligned address and touches it; vfio-pci dynamic debug shows
> vfio_pci_mmap_huge_fault() with order 18 returning VM_FAULT_NOPAGE.
> Then:
> 
> - mprotect(PROT_NONE) + munmap(): "bad pud" in 3/3 runs, 0/3 with this
>   patch;
> - mprotect(PROT_NONE) + mprotect(PROT_READ|PROT_WRITE) + access: oops in
>   3/3 runs, 0/3 with this patch (the data is read back and written
>   normally);
> - mprotect(PROT_READ) + munmap(): no "bad pud" (control).
> 
> x86_64 with the same reproducer shows neither problem.
> 
> The issue was found with a research static analyzer for
> cross-architecture inconsistencies and confirmed with the QEMU
> reproducer described above.
> 
> Fixes: c3cc2a4a3a23 ("riscv: Add support for PUD THP")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jingyi Sun <1045704958@qq.com>
> ---
> Resending after two weeks with no feedback; no changes from the original
> posting, and pud_leaf() in arch/riscv/include/asm/pgtable-64.h is still
> unchanged on v7.4-rc6 / riscv fixes / linux-next.

I'm afraid risc-v maintainers are not responsive these days.

-- 
Cheers,

David

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
