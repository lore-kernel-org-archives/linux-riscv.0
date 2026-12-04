Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEF41606A338
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 13:49:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dUBPvqWx;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cSD3JsiY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Jn3BliPjomdaanB2BLYS83m9qls+8S7uKpAgXqAjG1k=; b=dUBPvqWxWzg61q2LMr8OEdcQK2
	7WDbC67+AzYODWQVq0HW6H8WlVv5BkFd9j6esBVTO5EuBXVlFdDAB4qP+dU1OIcjkTLAjqtf+yOxA
	XUWsNh8XSzWYRQ7qnkyyaG9Rv57VvCGFu0ebi/kFQZ/5lmmPhB+65l0jNeoWolLPzTVv6knNH329l
	baKOqrGKJEH/K0BIn/WvUd21UsKEAGnvhQRoro5Hn4+Ho799kkiPd+o+UdUyUnPiUhJ8R11V/M9Bw
	0kDdyQSSrSVVEW7OhBtMjxyKVHNPBrleIGS5Mh0FxbzG21hv4fn0CcMehY5ayIh7o25l7LABCsbF4
	FRMhtEMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTfM-00000000TOe-00I2;
	Fri, 04 Dec 2026 13:49:36 +0000
Received: from out-152.mta1.migadu.com ([2001:41d0:203:375::98] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTfJ-00000000TM6-0csp
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 13:49:34 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=yWY+0CrSkAY+o+8cilpBAdw2SD+6rnwKdkFurg7dWDY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796392171; v=1; x=1796996971;
 b=cSD3JsiY40ZupVQo4I8aimhajNmokxA9pnArd6+lXi+0NID/in/WUH3FXfn9AXOwWR7XaG5G
 gL1/XBmHvi/lYXW1y/qAUv4nquwvZAFeNeFMOgzzDG9R1Hx/NMJISsfbaxHwkPtrTOuN0kXcx0y
 ZQTL+c0H5BoUcTxK3bSS3iuQ=
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 4d7f2c89061c5ac6;
	Fri, 04 Dec 2026 13:49:31 +0000
X-Mizu-Trace-ID: 4d7f2c89061c5ac6
X-Migadu-Flow: FLOW_OUT
Date: Fri, 4 Dec 2026 14:48:44 +0100
From: Andrew Jones <andrew.jones@linux.dev>
To: Robin Murphy <robin.murphy@arm.com>
Cc: =?utf-8?B?SsO2cmcgUsO2ZGVs?= <joro@8bytes.org>, 
	linux-riscv@lists.infradead.org, iommu@lists.linux.dev, linux-kernel@vger.kernel.org, 
	tomasz.jeznach@linux.dev, jgg@ziepe.ca, jgg@nvidia.com, will@kernel.org, pjw@kernel.org, 
	palmer@dabbelt.com, anup@brainfault.org, tglx@kernel.org, kevin.tian@intel.com, 
	fangyu.yu@linux.alibaba.com, nutty.liu@hotmail.com
Subject: Re: [PATCH v7 0/5] iommu/riscv: Enable MSI remapping and IOMMU_DMA
Message-ID: <axLEJdkqCXlPkGvD@orel>
References: <20261022154603.1374754-1-andrew.jones@linux.dev>
 <awQC8jVJC1mQYUTQ@8bytes.org>
 <8e957984-0a63-4a3f-991e-836c911ff166@arm.com>
 <axGbeEXVZvpck_La@orel>
 <2e9c194a-7bf7-4ccd-b558-5aea8de5afe5@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <2e9c194a-7bf7-4ccd-b558-5aea8de5afe5@arm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_054933_479861_FBC26438 
X-CRM114-Status: GOOD (  14.08  )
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
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 05:27:28PM +0000, Robin Murphy wrote:
> On 2026-12-03 4:42 pm, Andrew Jones wrote:
> > On Thu, Dec 03, 2026 at 04:27:42PM +0000, Robin Murphy wrote:
> > > On 2026-11-23 9:11 am, J=F6rg R=F6del wrote:
> > > > Robin, can you please have a look at the iommu/dma changes?
> > > =

> > > I'm still convinced the internals could be even simpler - or rather, =
at
> > > least more aligned into the current mechanism so that VFIO MSI cookie=
s can
> > > work too - but that's sent me down a rabbit hole of refactoring the e=
xisting
> > > code more than I planned time for... So if the rest is ready, I'm OK =
with
> > > landing this version for 7.5, and sending a follow-up proposal later.
> > > =

> > =

> > I'll quickly address Jason's comments with a v8.
> =

> Cool, feel free to take an
> =

> Acked-by: Robin Murphy <robin.murphy@arm.com>
> =

> for these iommu-dma patches for now.

Thanks for the a-b's, Robin. Unfortunately I forgot to pick them up when
posting v8. Please reply to the v8 thread to get them on there.

drew

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
