Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76BF6606A32D
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 16:43:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OiWsiZVq;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=C34TNRTo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DiAaFo2ldIOAxDaLUcSVZAraYCZNSsXN5pG6GaHePHE=; b=OiWsiZVqVG2x7qWr+aSlVSdW1B
	jVBBlspcaHl2B+S0pEuyyrTF451CrY74M7RJdul2vWopLJj9XLwo/uY2I51o+qJs9yy3jSn3z1oho
	Z4lc8UFPektAJL9SJXnzhDLC6HLJLUniO9UrML2J09BWC0gPiwl7jKFnvRtEggdDYr/sSCto5jmRh
	gPBefpqxoVZHP8KfYnGaTa8iwlT/ZgMkA1jmyLKtfHE6slq+4nVBm9xSpf/v8S9ARlQc2Bg5guZyL
	jFVgOoDZw1pZ/BoAMn6EUy9+t8BA1KEt/aC+t6e2yA5962+3jYKmPxxpIwpiRV84om2tUW8KpHezN
	q0qUBtQA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ9u1-0000000FJqG-1Mud;
	Thu, 03 Dec 2026 16:43:25 +0000
Received: from out-61.mta0.migadu.com ([2001:41d0:1004:224b::3d] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ9tw-0000000FJoz-3ZVP
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 16:43:24 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=FOPG9eGak3VncTM21EXn62EnDFzacGK8ZEppQGt/oCo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796316196; v=1; x=1796920996;
 b=C34TNRTootdt7rsl4wniEISPJ/3/OfWxlhpPqvUdylUQkcLrbp6gjEsXac/k71KBp+VHgJTk
 qGV7+ty8znLojIdkH9xr9ak5mGM+JFlndTxc4aRwbPdKKoUDEiq8LTMXot2zejRX52q9hHU7ZuM
 KbgUccEzKYARi/T5gs9nKFog=
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 40732ca38cf372e4;
	Thu, 03 Dec 2026 16:43:16 +0000
X-Mizu-Trace-ID: 40732ca38cf372e4
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 17:42:28 +0100
From: Andrew Jones <andrew.jones@linux.dev>
To: Robin Murphy <robin.murphy@arm.com>
Cc: =?utf-8?B?SsO2cmcgUsO2ZGVs?= <joro@8bytes.org>, 
	linux-riscv@lists.infradead.org, iommu@lists.linux.dev, linux-kernel@vger.kernel.org, 
	tomasz.jeznach@linux.dev, jgg@ziepe.ca, jgg@nvidia.com, will@kernel.org, pjw@kernel.org, 
	palmer@dabbelt.com, anup@brainfault.org, tglx@kernel.org, kevin.tian@intel.com, 
	fangyu.yu@linux.alibaba.com, nutty.liu@hotmail.com
Subject: Re: [PATCH v7 0/5] iommu/riscv: Enable MSI remapping and IOMMU_DMA
Message-ID: <axGbeEXVZvpck_La@orel>
References: <20261022154603.1374754-1-andrew.jones@linux.dev>
 <awQC8jVJC1mQYUTQ@8bytes.org>
 <8e957984-0a63-4a3f-991e-836c911ff166@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <8e957984-0a63-4a3f-991e-836c911ff166@arm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_084321_167234_847364E8 
X-CRM114-Status: UNSURE (   9.68  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 04:27:42PM +0000, Robin Murphy wrote:
> On 2026-11-23 9:11 am, J=F6rg R=F6del wrote:
> > Robin, can you please have a look at the iommu/dma changes?
> =

> I'm still convinced the internals could be even simpler - or rather, at
> least more aligned into the current mechanism so that VFIO MSI cookies can
> work too - but that's sent me down a rabbit hole of refactoring the exist=
ing
> code more than I planned time for... So if the rest is ready, I'm OK with
> landing this version for 7.5, and sending a follow-up proposal later.
>

I'll quickly address Jason's comments with a v8.

Thanks,
drew

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
