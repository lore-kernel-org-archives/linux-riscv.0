Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DDC8606A31A
	for <linux-riscv@archiver.kernel.org>; Sat, 26 Dec 2026 01:35:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2Dh4Bcn9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=iKZmLt9b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Subject:Cc:To:From:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mhIbRd3moaIhKDbyyP7pgY0056Aize1MYyLhgLHjOxk=; b=2Dh4Bcn9DG4ikSQuSncc7Yr1DW
	4CR8qQ5t09tz2IEY/0vdInfIfs5svZTfeeQeCUmJaWxWtEGf+4tlPWq2I0RXfL+fN+ap7UcTzAKfl
	WQBU/iBDsoaOBDTnhGWHWN3GNKLWFK1ByBlKouIWstkChRY7BgcO1wryusdpXF0evawlBcFcM0I+R
	4nQPKdakak/yMP0r9U6p1HFcAm52Zq4LHIBbrLPxJoi+tXhneg5fYuUzCr52kjnonHGSkUTOciQli
	XfM0Lyoeu/1Z0pFmkPl6i0hh13T1EAJUcAJtIxqKNemlDWaqS8cyzoV1sn2v4olGXhM/5L9KNMuQa
	gncOIFaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhGgH-0000000GtcF-0naa;
	Sat, 26 Dec 2026 01:34:45 +0000
Received: from out162-62-63-194.mail.qq.com ([162.62.63.194])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhGgD-0000000Gtbs-1SBW
	for linux-riscv@lists.infradead.org;
	Sat, 26 Dec 2026 01:34:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798248873; bh=VdqAFmkYptCrbUQ8IueEF1Mlst1cUUpqO/NllBDMa2A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iKZmLt9bAceOzDHjy1uAAbJdg0tWiSJjd+s4D+iEcoVa40jwoIAhEAa7NVHCuJNm9
	 vQ1JMUtkgp0jGuNjkZd7rbqO9yBno5/Lkvsqgd17Rfb8tb4PBMILhU5NNuu4YeaqBI
	 DvCT+HEWCPTP8drFFy16pfbkttih+W5FS5OGm0vc=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 896B526C; Sat, 26 Dec 2026 09:34:22 +0800
X-QQ-mid: xmsmtpt1798248862tp7mkdvnc
Message-ID: <tencent_E1857CE0A7D1F65A624EABDDB175F32A7C09@qq.com>
X-QQ-XMAILINFO: OZMlMiGBv3y9P2KjeZZRgu/GlAPs7jyj0HG/h83PCE100UA7zV1pi7rvB3Or23
	 hLBtmso/PiRycQEKxYXBibigMm/OY5SE1CDAEEKhu6f5PwHGLpRDMZ2nm676Lb3mpRRRzyH9B6zA
	 0e7ixqxopcrEqwuUBiVPfN/MlA4XfgW1lOKpGpRJe8N4pGuimXmbJM1pEFMC43NWMiHc8z5kWnY7
	 YJxS7lUeU6HxSxbVZVv4n2+wVz1SVG0lo8YYda6P6bxeozn0FxUM7nH5Lc1XXFiglCCW2DbmWw8i
	 ez6djIDDnJotblt1OnyYMgok9RN+h66YQzUMbz9JNX+m91F0irZ0GPCdFhV2tv1s8SF403KV6/Up
	 ydTpO/tOki82llwOica6Rj1kr9aX0QFgwjPiTqrUQo7ZA9G99iTbfJ+Klbh9v9Bf1kgGg1iVuNc8
	 oQXs166F1bEk0moei0rL09mWfR6YpPyBdHyZCfMOMAf2jR1uAqbr+7HKmo+mvyftrbeHLCGAdysS
	 kHoBtJb5LspnXjPURcUwwqIM+Tgd1kAI82hbhbATH568wXXB3Ga/T+lu8ZaPfdUIvUg7GWllPSqp
	 Mp0rbQbvSGEGfy+YewNQypfu+Q1CuwqD0DdtqIBxR6xC/d3NGO++bfVbpiAsFq5+HAnlvLAqfMds
	 VXx+NFe+N3pvD7N7bAlDelP7sKO5Tnz89+4B1mI7gIwwzqQ+7kyQVF3NJn7TdIgHBKr0h29o1WWf
	 lIEGnoa0XmT+1qZI3CnpomQA+jI0vS9NDbYRT0Rn2pIgkvMjUm7I/whOWomWVAimJvOU11nW+t8B
	 NKttoqsEMfyeALDWqoS1uutM62WN94lpxw9iyykT/HXVNT65mCjKx5OukjXa9afJ4kxS+dvup/KB
	 aDJe8B2gVhYmApESrwRnMplPv/9EMngqrriHL+u2wEvTXPJYh0eiMMVYcZx7ir/U/iTL3dU+vOu0
	 v2Erfn0aBu5mdLTTypou7EFmYdSgfO1E/C3SN7A2l2CQpAh+ASBpf57hO8E/i0GCjiCAOS40ZwF5
	 E09mqUluBT6pUY4FaEs0uXasjcFySk4ZCGyhZpeiJhnR4gUugCEuUi5T9GKmxED2yQE19pwPl7/x
	 O6teED
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
X-QQ-USESPAMBG: true
From: Jingyi Sun <1045704958@qq.com>
To: Brian Mak <brian@bmak.me>
Cc: Pavee Zheng <pavee.zheng@gmail.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	David Hildenbrand <david@kernel.org>,
	linux-riscv@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>
Subject: Re: [PATCH RESEND] riscv: mm: make pud_leaf() only care about the leaf bits
Date: Sat, 26 Dec 2026 09:34:16 +0800
X-OQ-MSGID: <20261226013416.31068-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <ay10-UVMJblwp4hf@bmak.me>
References: <ay10-UVMJblwp4hf@bmak.me>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_173441_941153_C4BC1049 
X-CRM114-Status: UNSURE (   6.24  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Brian, Pavee,

Thanks for pointing out Pavee's series!

I took a closer look at [1] and agree that Pavee's series addresses the
problem more broadly -- in addition to the change_huge_pud()/zap_pud_range()
PROT_NONE PUD failure we reproduced on a 1G VFIO BAR, it also covers the
1 GiB HugeTLB FOLL_FORCE livelock and wires pud_protnone() into GUP/HMM.

Looking closely at Patch 4/5 also reminded me of an edge case in my
standalone patch: on riscv with CONFIG_MEM_SOFT_DIRTY (SVRSW60T59B),
_PAGE_SWP_SOFT_DIRTY borrows _PAGE_EXEC (bit 3, which is inside
_PAGE_LEAF), so checking bare (pud_val(pud) & _PAGE_LEAF) without gating
on (_PAGE_PRESENT | _PAGE_PROT_NONE) would misclassify a soft-dirty
non-present PUD swap entry as a leaf.

At the same time, note that with Patch 4/5 making pud_present() return
true for _PAGE_PROT_NONE, mm/memory.c:follow_pfnmap_start() currently
checks pud_present() and pud_leaf() without rejecting pud_protnone() (as
also flagged by sashiko-bot on Patch 4/5). That path directly intersects
with VM_PFNMAP 1G BAR mappings revoked via mprotect(PROT_NONE).

Since fixing the full pud_present()/pud_protnone() contract cleanly is
better long-term, I am happy to hold/drop my standalone patch in favor of
Pavee's series once the follow_pfnmap_start() PROT_NONE check is addressed
(after the holiday freeze). I already have a QEMU riscv64 Sv57 + ivshmem
VFIO 1G BAR reproducer set up and would be glad to test v2 of Pavee's
series against it and provide a Tested-by.

[1] https://lore.kernel.org/all/20261221-patch-fix-mm2-pud-hugetlb-gup-v1-0-ad2d165c88a4@gmail.com/

Best regards,
Jingyi Sun


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
