Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A4D4606A32F
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 17:27:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zNs8pMc+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=jaUU2+Fj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RtsCKacGXmIFmhGk+vCanmixvZ1GG4oVk5WHiEbU7bo=; b=zNs8pMc+3WUVIDponvMKHM1rm6
	7L2nn5EP9kzd5dC7lC7B92B9SAp/SK1CdecoMD8VbiuVFqYlxoPtDDd/jNVG5PPCDkPPlNUrzl0mS
	DUjqVlKKCoZHdBAQiqi3XRyyTdAHI+nzwIKYozfSbod9Hu1FIgqJbokrNGtFd9Tss9QkPl1pyVOwb
	eUvLBNxSM13u4g7fYvapcqpQyevDB2q3ZnPbXu2RKMh65tV0rvKRe5kzxDP3PAnH+211Px5mfNFFU
	m2D+9ScN3WBQ75azuPvNOddrvl25pavUb5vi0L7o4t2SjF7B9yyZ4eoBUt06aYELfPZMXl6/HzXJy
	wvODpa4Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAas-0000000FRrT-1d6s;
	Thu, 03 Dec 2026 17:27:42 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAao-0000000FRqU-30oy
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 17:27:40 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id EAB401477;
	Thu,  3 Dec 2026 09:27:34 -0800 (PST)
Received: from [10.57.93.206] (unknown [10.57.93.206])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 43DE63F7D8;
	Thu,  3 Dec 2026 09:27:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796318857; bh=8KQmB4akG7t7+S8g895xXlHfWBsyCkPJfc11tJMEOGM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=jaUU2+Fj1LQqNg2r7dXsI6/RelWVn6zL+jxzpomJDnlXGEBrd1WejDeIBCIrXwNVJ
	 sNbCfuEOwn02vYqAtdZR8VCIbrpPogwRxgLMWYibTGD0m4XNJaNVkvLuCgqpOwP3qf
	 suoUaCRaQF1jH5zQ1Agzb4ehp0vbNJt58m+s7ycM=
Message-ID: <2e9c194a-7bf7-4ccd-b558-5aea8de5afe5@arm.com>
Date: Thu, 3 Dec 2026 17:27:28 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 0/5] iommu/riscv: Enable MSI remapping and IOMMU_DMA
To: Andrew Jones <andrew.jones@linux.dev>
Cc: =?UTF-8?B?SsO2cmcgUsO2ZGVs?= <joro@8bytes.org>,
 linux-riscv@lists.infradead.org, iommu@lists.linux.dev,
 linux-kernel@vger.kernel.org, tomasz.jeznach@linux.dev, jgg@ziepe.ca,
 jgg@nvidia.com, will@kernel.org, pjw@kernel.org, palmer@dabbelt.com,
 anup@brainfault.org, tglx@kernel.org, kevin.tian@intel.com,
 fangyu.yu@linux.alibaba.com, nutty.liu@hotmail.com
References: <20261022154603.1374754-1-andrew.jones@linux.dev>
 <awQC8jVJC1mQYUTQ@8bytes.org> <8e957984-0a63-4a3f-991e-836c911ff166@arm.com>
 <axGbeEXVZvpck_La@orel>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <axGbeEXVZvpck_La@orel>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_092739_173339_500CD305 
X-CRM114-Status: UNSURE (   7.99  )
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMjAyNi0xMi0wMyA0OjQyIHBtLCBBbmRyZXcgSm9uZXMgd3JvdGU6Cj4gT24gVGh1LCBEZWMg
MDMsIDIwMjYgYXQgMDQ6Mjc6NDJQTSArMDAwMCwgUm9iaW4gTXVycGh5IHdyb3RlOgo+PiBPbiAy
MDI2LTExLTIzIDk6MTEgYW0sIErDtnJnIFLDtmRlbCB3cm90ZToKPj4+IFJvYmluLCBjYW4geW91
IHBsZWFzZSBoYXZlIGEgbG9vayBhdCB0aGUgaW9tbXUvZG1hIGNoYW5nZXM/Cj4+Cj4+IEknbSBz
dGlsbCBjb252aW5jZWQgdGhlIGludGVybmFscyBjb3VsZCBiZSBldmVuIHNpbXBsZXIgLSBvciBy
YXRoZXIsIGF0Cj4+IGxlYXN0IG1vcmUgYWxpZ25lZCBpbnRvIHRoZSBjdXJyZW50IG1lY2hhbmlz
bSBzbyB0aGF0IFZGSU8gTVNJIGNvb2tpZXMgY2FuCj4+IHdvcmsgdG9vIC0gYnV0IHRoYXQncyBz
ZW50IG1lIGRvd24gYSByYWJiaXQgaG9sZSBvZiByZWZhY3RvcmluZyB0aGUgZXhpc3RpbmcKPj4g
Y29kZSBtb3JlIHRoYW4gSSBwbGFubmVkIHRpbWUgZm9yLi4uIFNvIGlmIHRoZSByZXN0IGlzIHJl
YWR5LCBJJ20gT0sgd2l0aAo+PiBsYW5kaW5nIHRoaXMgdmVyc2lvbiBmb3IgNy41LCBhbmQgc2Vu
ZGluZyBhIGZvbGxvdy11cCBwcm9wb3NhbCBsYXRlci4KPj4KPiAKPiBJJ2xsIHF1aWNrbHkgYWRk
cmVzcyBKYXNvbidzIGNvbW1lbnRzIHdpdGggYSB2OC4KCkNvb2wsIGZlZWwgZnJlZSB0byB0YWtl
IGFuCgpBY2tlZC1ieTogUm9iaW4gTXVycGh5IDxyb2Jpbi5tdXJwaHlAYXJtLmNvbT4KCmZvciB0
aGVzZSBpb21tdS1kbWEgcGF0Y2hlcyBmb3Igbm93LgoKQ2hlZXJzLApSb2Jpbi4KCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxp
bmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZy
YWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
