Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59A01606A322
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 16:28:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Flo4U3mT;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=obQFIn+8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=O6R2mRJTv4/XX67Zv99BxE5cI6jYCVpqBqglZowL6L0=; b=Flo4U3mT5Tkxk2+T95HYG11W/y
	TxcLid+5+yCFZ/FZ+8b0b0BlJFlZszSMhqN4GOYHdrRixG2rPmoOSWBMszoJzf9GnE5RK5R785wch
	auMXDBtBTCTh3xUXGhgtB11VtPb/FzAQ7EE/3UjyH0AqNCFhkWt4aPSYW+MKFbd198/X0dvfciJkd
	qg6N5RgBRNrYfAbq0Cfn9fNTNvZinBe3TabxKPz+H3+0VwywLHwcpSHeid6sdQwFQwSvLaauaCVBI
	/sNv5Yde8To+cAoSa9zH7vKMY3v5VHJ+W4aciSUHjQ7KxLQJuSgZD2Eo5cGuvDsgDLFGqjWvkez3Z
	WOnXl7eg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ9f1-0000000FHMJ-2BIF;
	Thu, 03 Dec 2026 16:27:55 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ9ey-0000000FHKE-3lVv
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 16:27:54 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1E62A1477;
	Thu,  3 Dec 2026 08:27:46 -0800 (PST)
Received: from [10.57.93.206] (unknown [10.57.93.206])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 17C273F86F;
	Thu,  3 Dec 2026 08:27:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796315268; bh=jhV5v8B6b9DJ/D6W/GoOOAs6jAcNK9xLCGIwrAf3q8Q=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=obQFIn+8/ZoGmf6RLigc+0qeTVudm5fA8YraC8unbV3qL1HlzhCoD+6e4DT4VlFO8
	 3QrdW8+qqP/TajplqDB94aBZu+UCjp0rr+P3Rif9Q5XUQ0hRTxC0JVayesM61EGNeM
	 QOGWwgwXL/bgmHSeeFUOBk+hbvZhE+Lmsrqikgsw=
Message-ID: <8e957984-0a63-4a3f-991e-836c911ff166@arm.com>
Date: Thu, 3 Dec 2026 16:27:42 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 0/5] iommu/riscv: Enable MSI remapping and IOMMU_DMA
To: =?UTF-8?B?SsO2cmcgUsO2ZGVs?= <joro@8bytes.org>,
 Andrew Jones <andrew.jones@linux.dev>
Cc: linux-riscv@lists.infradead.org, iommu@lists.linux.dev,
 linux-kernel@vger.kernel.org, tomasz.jeznach@linux.dev, jgg@ziepe.ca,
 jgg@nvidia.com, will@kernel.org, pjw@kernel.org, palmer@dabbelt.com,
 anup@brainfault.org, tglx@kernel.org, kevin.tian@intel.com,
 fangyu.yu@linux.alibaba.com, nutty.liu@hotmail.com
References: <20261022154603.1374754-1-andrew.jones@linux.dev>
 <awQC8jVJC1mQYUTQ@8bytes.org>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <awQC8jVJC1mQYUTQ@8bytes.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_082753_050608_80420776 
X-CRM114-Status: UNSURE (   5.87  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.4 (----)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMjAyNi0xMS0yMyA5OjExIGFtLCBKw7ZyZyBSw7ZkZWwgd3JvdGU6Cj4gUm9iaW4sIGNhbiB5
b3UgcGxlYXNlIGhhdmUgYSBsb29rIGF0IHRoZSBpb21tdS9kbWEgY2hhbmdlcz8KCkknbSBzdGls
bCBjb252aW5jZWQgdGhlIGludGVybmFscyBjb3VsZCBiZSBldmVuIHNpbXBsZXIgLSBvciByYXRo
ZXIsIGF0IApsZWFzdCBtb3JlIGFsaWduZWQgaW50byB0aGUgY3VycmVudCBtZWNoYW5pc20gc28g
dGhhdCBWRklPIE1TSSBjb29raWVzIApjYW4gd29yayB0b28gLSBidXQgdGhhdCdzIHNlbnQgbWUg
ZG93biBhIHJhYmJpdCBob2xlIG9mIHJlZmFjdG9yaW5nIHRoZSAKZXhpc3RpbmcgY29kZSBtb3Jl
IHRoYW4gSSBwbGFubmVkIHRpbWUgZm9yLi4uIFNvIGlmIHRoZSByZXN0IGlzIHJlYWR5LCAKSSdt
IE9LIHdpdGggbGFuZGluZyB0aGlzIHZlcnNpb24gZm9yIDcuNSwgYW5kIHNlbmRpbmcgYSBmb2xs
b3ctdXAgCnByb3Bvc2FsIGxhdGVyLgoKQ2hlZXJzLApSb2Jpbi4KCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QK
bGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
