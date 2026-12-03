Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EF2F606A335
	for <linux-riscv@archiver.kernel.org>; Tue, 29 Dec 2026 23:36:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EQyxT9Lc;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=EUKIA4b5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Subject:Cc:To:From:Mime-Version:Date:
	References:In-Reply-To:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XAQ55xzQ75dQxgZKTMDE7kM/CO5e8VXyQUwMKIU47Rg=; b=EQyxT9LcreAg+TCaJHxeGB72Pn
	7R3ncGubg80coEW1UZ6TQ7cP3WjZcoa7lLMtX2hb9IUd00UYhTlnLoGzd0r0k6fad7pLtGJOM+cxc
	y3xcBVGsu1NE8mAwXH7xcmxQrZ0XiYxcP5Ujr6SabEWkMPFKXzwui/pjNVwEKf5us7y9zc4VS+teQ
	/zyNwaYbfYwQT2S1wNrH4hSgQ+4oe9tHKB+76GRXig/DLLuGmExT7xM5Py+yO8i2ecuYCfdBXEOUl
	B6tUoMW0298F5dojeFLE5rXl9/7syb659BTlzlYwo8Pl7RjHWqrm+AoP3RfBefuPrM8koI5zUEbhG
	g08Tzl/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xigjH-00000004mLU-3fiA;
	Tue, 29 Dec 2026 23:35:43 +0000
Received: from mxhk.zte.com.cn ([160.30.148.34])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ2za-0000000Dy7c-1Noq
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 09:20:54 +0000
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jg8H65Ky9z4yjjK;
	Thu, 03 Dec 2026 17:20:18 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796289618;
	bh=fwb4YMASGoSuEZdRNPSzwY+CV/FSfcTcx8txF5J+vP4=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=EUKIA4b5x4EJ1OQsMYXoekRJBJi04eZa9I4PuHQTvi6RF3TxmrGwlCv76kTqjc40l
	 BNFebt0rUCO1mO004e+Ejdco+YbBBjZM6ZHU55dpluH1AccWp/8ZnNPKXwPv++pYfs
	 1JmzciZFFpWxyR54HIvtmaCr4YG6YVhS7bLR6E4R1iQX7tdA8j3RTUC3ghu5evZl3C
	 nTvBjQzAQ4RQGXhqTQpLuJQFmqIqB/RGG2JcR4Wu/9kWssiFsOLON9ak73qh82KkdR
	 evAstfL6vY/592KxuNGrRmoN4kRi9xwLzxXAaXnHoXwHwu9UKo7A/D0Y1wTDqyGB01
	 cJwswHqUgyyYQ==
Received: from xaxapp02.zte.com.cn ([10.88.97.241])
	by mse-fl1.zte.com.cn with SMTP id 6B39K7MS018842;
	Thu, 3 Dec 2026 17:20:07 +0800 (+08)
	(envelope-from hu.shengming@zte.com.cn)
Received: from mapi (xaxapp02[null])
	by mapi (Zmail) with MAPI id mid32;
	Thu, 3 Dec 2026 17:20:09 +0800 (CST)
X-Zmail-TransId: 2afa6b113449d60-07aa7
X-Mailer: Zmail v1.0
Message-ID: <20261203172009974SZYL_qqDfq0vzeDR-Wz7g@zte.com.cn>
In-Reply-To: <avWqRtXhDwSDqlgs@xhacker>
References: 20261112110525378dgDlKhA-G74_y3b6ZeZkz@zte.com.cn,avWqRtXhDwSDqlgs@xhacker
Date: Thu, 3 Dec 2026 17:20:09 +0800 (CST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
From: <hu.shengming@zte.com.cn>
To: <jszhang@kernel.org>, <yang.yicong@picoheart.com>
Cc: <pjw@kernel.org>, <palmer@dabbelt.com>, <aou@eecs.berkeley.edu>,
        <alex@ghiti.fr>, <akpm@linux-foundation.org>,
        <baolin.wang@linux.alibaba.com>, <wangruikang@iscas.ac.cn>,
        <linux-riscv@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
        <zhang.run@zte.com.cn>, <luo.haiyang@zte.com.cn>
Subject: =?UTF-8?B?UmU6IFtQQVRDSF0gcmlzY3Y6IG1tOiBMaW1pdCBwZXItcGFnZSBUTEIgZmx1c2hlcyBmb3IgbGFyZ2UgUFRFIGJhdGNoZXM=?=
X-MAIL: mse-fl1.zte.com.cn 6B39K7MS018842
X-TLS: YES
X-ENVELOPE-SENDER: hu.shengming@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Thu, 03 Dec 2026 17:20:18 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B113452.000/4jg8H65Ky9z4yjjK
X-Bad-Reply: References and In-Reply-To but no 'Re:' in Subject.
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_012050_543431_78E0C6FC 
X-CRM114-Status: GOOD (  15.27  )
X-Spam-Score: -2.1 (--)
X-Mailman-Approved-At: Tue, 29 Dec 2026 15:35:42 -0800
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
X-Spam-Status: No, score=-5.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> On Thu, Nov 12, 2026 at 11:05:25AM +0800, hu.shengming@zte.com.cn wrote:
> > From: Shengming Hu <hu.shengming@zte.com.cn>
> > 
> > On systems without Svvptc, update_mmu_cache_range() performs one local
> > TLB invalidation per PTE. With 4 KiB pages, installing a PTE-mapped
> > 1 MiB anonymous folio requires 256 SFENCE.VMA instructions, or 256
> > SINVAL.VMA instructions bracketed by SFENCE.W.INVAL and
> > SFENCE.INVAL.IR.
> > 
> > Apply the existing local TLB range-flush policy to PTE batch updates.
> > When nr exceeds tlb_flush_all_threshold, use local_flush_tlb_all_asid()
> > to replace per-page invalidations with a single ASID-wide SFENCE.VMA.
> > This orders the PTE writes before subsequent implicit page-table
> > accesses and invalidates translations for the entire batch. As with
> > range flushes, this may also evict unrelated translations for the same
> > ASID.
> > 
> > Benchmark results from will-it-scale's page_fault1_processes under
> > QEMU 9.1.93 (qemu-9.2.0-0.3.rc3.fc40), with svvptc=false and
> > CONFIG_TRANSPARENT_HUGEPAGE=y (higher is better):> 

> Can you test on real hw rather than on qemu to get the performance numbers?

> > 
> > Folio size      Before       After     Change
> > =============================================
> > 4 KiB           116537      113503      -2.6%
> > 512 KiB        1431962     1977519     +38.1%
> > 1 MiB          1528457     2208209     +44.5%> 

> Since one page is the most case, if we really regressed about 2.6%, then I
> think we need to evaluate whether the gain deserves the pay.

Thanks both for your feedback, and sorry for the late response.

I tested this patch on an 8-core RISC-V machine.
Unfortunately, the results on real hardware are not as
promising as those on QEMU.   :(

The 4 KiB page case shows only a 0.x% performance
regression, while the improvements for larger folios
(512 KiB and 1 MiB) are also marginal, at only 0.x%.

Given that 4 KiB pages are by far the most common case,
this optimization does not seem to provide significant
benefits on real hardware.

--
With Best Regards,
Shengming

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
