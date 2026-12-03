Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F3E6606A322
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 16:12:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kVhfqrU1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NRal+juJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:From:To:Cc:
	Subject:Message-Id:Date:Mime-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=y8JFmALxodZh5ZHzwaEzrPFgvGry6w4ZB9OSvqyStno=; b=kVhfqrU1nV1RYHDLsACQJJaQON
	hgTcvzEoMEn0UkoKzbIItIZNBDxbLHqYmY358OX3/QzYXkgGT6yvoVK9moIEdfSwTrkWi7kf8aN2w
	B1Nw+ieozmaR1DYHHoYv/uOOFtesGrN+PLZ6EwrbStR75O1mZzGgBxagxzPg4XWeRGInzx0qocFqH
	zxIVelKcVGsR/sxdtakIpDKzBHa/XEmIqHW90jFrOR4fADnYA+oHrolgFvf59USPZULq28Qj4hfZH
	gP96WETvkXhgfDc7uCACcaam+XvjqUamWyK8cUkYU+IBR3ViOrqGxkMewdE6gfR2eQeVsPbDgoZo6
	wRYObHEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ9Q5-0000000FEyv-0Fjl;
	Thu, 03 Dec 2026 16:12:29 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ9Q2-0000000FEyk-45QI
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 16:12:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1938D614A7;
	Thu,  3 Dec 2026 16:12:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34BC91F000C1;
	Thu,  3 Dec 2026 16:12:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796314345;
	bh=oOl+oMlNEQI4bJwl35hjPGEPuFQj5cQWV9MMW6SL5Es=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=NRal+juJ82ux4s3f3Njad4ZeaLbYDqbLWIv+x9JOy31h4sAoU7KMRUg5Od8Db7sKm
	 LHPcEJ7s9byr90FRuIbsot33oyURGK1bLGcH5fTyBBS/OgyqFM64AXBm38LrYLqYK6
	 PTDjH5SNecma19E7a97HAZiv+wlFuJDZy7AAa0d7NKgRwCVJYVQxzLTJ53HyZzTibk
	 U3wn0l2gAPrttvNPtn6MK0KmkY4P/+91Xtc2D3x5Nb0GnX36C0QOmXm6238pDQ4aUP
	 RcN97AVEITIf5s4gWFq/hZe6fAgnvw021fMoN5und44nS4CteDL/tr5QQ8L1+iu1ol
	 z7d47Av5IIskQ==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Thu, 03 Dec 2026 17:12:17 +0100
Message-Id: <DNB8AEF8FZAL.2BM2TS3G55AMO@kernel.org>
Subject: Re: [PATCH v6 5/7] rust: clk: add devres-managed clks
Cc: "Jerome Brunet" <jbrunet@baylibre.com>, "Daniel Almeida"
 <daniel.almeida@collabora.com>, "Rafael J. Wysocki" <rafael@kernel.org>,
 "Viresh Kumar" <viresh.kumar@linaro.org>, "Alice Ryhl"
 <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona Vetter"
 <simona@ffwll.ch>, "Michal Wilczynski" <m.wilczynski@samsung.com>, "Drew
 Fustini" <fustini@kernel.org>, "Guo Ren" <guoren@kernel.org>, "Fu Wei"
 <wefu@redhat.com>, =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
 "Stephen Boyd" <sboyd@kernel.org>, "Brian Masney" <bmasney+clk@redhat.com>,
 "Jerome Brunet" <jbrunet+clk@baylibre.com>, "Miguel Ojeda"
 <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, "Benno Lossin"
 <lossin@kernel.org>, "Andreas Hindborg" <a.hindborg@kernel.org>, "Trevor
 Gross" <tmgross@umich.edu>, "Tamir Duberstein" <tamird@kernel.org>,
 "Alexandre Courbot" <acourbot@nvidia.com>, <linux-pm@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linux-riscv@lists.infradead.org>, <linux-pwm@vger.kernel.org>,
 <linux-clk@vger.kernel.org>, <rust-for-linux@vger.kernel.org>, "Boris
 Brezillon" <boris.brezillon@collabora.com>, =?utf-8?q?Onur_=C3=96zkan?=
 <work@onurozkan.dev>, "Maurice Hieronymus" <mhi@mailbox.org>
To: "Gary Guo" <gary@garyguo.net>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261013-clk-type-state-v6-0-a5e9977b3509@collabora.com>
 <20261013-clk-type-state-v6-5-a5e9977b3509@collabora.com>
 <DMYELN5M09W3.1SYPKW7DZ70E1@garyguo.net>
 <189F36A9-D1C1-478A-A195-F94D037E4376@collabora.com>
 <179580269373.2809466.3866997464599192193.b4-reply@b4>
 <DN686PEEVSKX.2U3UDJGLRJCQZ@garyguo.net>
In-Reply-To: <DN686PEEVSKX.2U3UDJGLRJCQZ@garyguo.net>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpIE5vdiAyNywgMjAyNiBhdCA4OjA0IFBNIENFVCwgR2FyeSBHdW8gd3JvdGU6Cj4gT24g
RnJpIE5vdiAyNywgMjAyNiBhdCA2OjA0IFBNIEdNVCwgSmVyb21lIEJydW5ldCB3cm90ZToKPj4g
T24gMjAyNi0xMS0xOCAxMTo0NyAtMDMwMCwgRGFuaWVsIEFsbWVpZGEgd3JvdGU6Cj4+PiAKPj4+
IAo+Pj4gPiBPbiAxOCBOb3YgMjAyNiwgYXQgMTE6MjQsIEdhcnkgR3VvIDxnYXJ5QGdhcnlndW8u
bmV0PiB3cm90ZToKPj4+ID4gCj4+PiA+IE9uIFR1ZSBPY3QgMTMsIDIwMjYgYXQgNjowNyBQTSBC
U1QsIERhbmllbCBBbG1laWRhIHdyb3RlOgo+Pj4gPj4gTWFueSBkcml2ZXJzIG9ubHkgbmVlZCBh
IGNsb2NrIHJ1bm5pbmcgZm9yIGFzIGxvbmcgYXMgdGhlIGRldmljZSBpcwo+Pj4gPj4gYm91bmQg
YW5kIG5ldmVyIHRvdWNoIGl0IGFmdGVyd2FyZHMuIEluIEMsIGRldm1fY2xrX2dldF9lbmFibGVk
KCkgYW5kCj4+PiA+PiBkZXZtX2Nsa19nZXRfb3B0aW9uYWxfZW5hYmxlZCgpIGNvdmVyIHRoaXMg
Y2FzZS4KPj4+ID4+IAo+Pj4gPj4gQWRkIGRldm1fZW5hYmxlKCksIGRldm1fZW5hYmxlX29wdGlv
bmFsKCkgYW5kCj4+PiA+PiBkZXZtX2VuYWJsZV9vcHRpb25hbF93aXRoX3JhdGUoKSwgd2hpY2gg
d3JhcCB0aGUgQyBoZWxwZXJzLiBUaGV5IHJldHVybgo+Pj4gPj4gbm8gaGFuZGxlLCBzbyB0aGUg
ZHJpdmVyIGtlZXBzIG5vdGhpbmcgaW4gaXRzIGRhdGEgYW5kIGNhbm5vdCBjaGFuZ2UgdGhlCj4+
PiA+PiBzdGF0ZSBvZiB0aGUgY2xvY2suIFRoZSBjbG9jayBpcyBkaXNhYmxlZCwgdW5wcmVwYXJl
ZCBhbmQgcHV0IHdoZW4gdGhlCj4+PiA+PiBkZXZpY2UgaXMgdW5ib3VuZC4KPj4+ID4+IAo+Pj4g
Pj4gVGhpcyBtaXJyb3JzIHJlZ3VsYXRvcjo6ZGV2bV9lbmFibGUoKSBhbmQgZGV2bV9lbmFibGVf
b3B0aW9uYWwoKS4KPj4+ID4+IAo+Pj4gPj4gUmV2aWV3ZWQtYnk6IEFsZXhhbmRyZSBDb3VyYm90
IDxhY291cmJvdEBudmlkaWEuY29tPgo+Pj4gPj4gU2lnbmVkLW9mZi1ieTogRGFuaWVsIEFsbWVp
ZGEgPGRhbmllbC5hbG1laWRhQGNvbGxhYm9yYS5jb20+Cj4+PiA+IAo+Pj4gPiBHaXZlbiBhbGwg
dGhlIGRldmljZSByZXNvdXJjZSBsaWZldGltZSBjaGFuZ2VzLCBkbyB3ZSBzdGlsbCBuZWVkIHRo
aXMgbm93LCBvcgo+Pj4gPiB3b3VsZCBwdXR0aW5nIGEgZ3VhcmQgaW4gZHJpdmVyIHByaXZhdGUg
ZGF0YSB0byBiZSBkcm9wcGVkIGF1dG9tYXRpY2FsbHkgdXBvbgo+Pj4gPiB1bmJpbmQgYmUgc3Vm
ZmljaWVudD8KPj4+IAo+Pj4gSSB0aGluayB3ZSBzaG91bGQgc3RpbGwgcHJvdmlkZSB0aGlzLiBN
YW55IGRyaXZlcnMgb25seSBjYXJlIHRoYXQgdGhlIGNsb2NrIGJlCj4+PiBlbmFibGVkIGF0IGEg
Z2l2ZW4gcmF0ZSwgYW5kIGRvIG5vdCBjYXJlIGFib3V0IHRoZSBoYW5kbGUuIEkgdGhpbmsgdGhp
cyBoYXMKPj4+IGxpdHRsZSB0byBkbyB3aXRoIEMgb3IgUnVzdCBhbmQgc2hvdWxkIGJlIHN1cHBv
cnRlZCBpbiBSdXN0IHRvby4KPj4+IAo+Pj4g4oCUIERhbmllbAo+Pgo+PiBHYXJ5LCBpcyB0aGlz
IE9LIHdpdGggeW91ID8gaWYgaXQgaXMsIEkgY2FuIHRha2UgYXMgaXQgaXMuCj4KPiBJdCdzIGEg
Yml0IGFnYWluc3QgdGhlIHRyZW5kIHRoYXQgd2UncmUgZG9pbmcgZWxzZXdoZXJlIHdoZXJlIHRo
aW5ncyB0aGF0IGFyZQo+IG1hbmFnZWQgQVBJcyBhcmUgY2hhbmdlZCB0byBiZWNvbWUgZ3VhcmRz
IHRoYXQgZ2V0cyBlbWJlZGRlZCBpbiBkcml2ZXJzIChzbyB0aGUKPiBsaWZldGltZSByZWxhdGlv
bnNoaXAgaXMgdHJhY2tlZCBieSB0aGUgdHlwZSBzeXN0ZW0pLiBUaGF0IHNhaWQsIGNsay9yZWd1
bGF0b3JzCj4gdXN1YWxseSBkb24ndCBpbnRlcmFjdCB3aXRoIG90aGVyIGRldmljZSByZXNvdXJj
ZXMsIHNvIHByb2JhYmx5IGtlZXBpbmcgZGV2bSBpcwo+IGZpbmUsIHNvIG5vdCBhIGJsb2NraW5n
IGNvbmNlcm4gZnJvbSBtZS4KPgo+IFRoYXQgc2FpZCwgSSdkIGxpa2UgdG8gaGVhciBEYW5pbG8n
cyB0aG91Z2h0IG9uIHRoaXMgb25lLgoKRm9yIGNsayBhbmQgcmVndWxhdG9ycyBzcGVjaWZpY2Fs
bHkgaXQgaXMgbm90IGEgaHVnZSBjb25jZXJuIGZvciBtZSB0byBoYXZlCmRldm1fKiBoZWxwZXJz
LCBidXQgaW4gZ2VuZXJhbCBJIGRvbid0IHdhbnQgdG8gYWRkIG1vcmUgb2YgdGhlbS4KCkknZCBy
YXRoZXIgd2FudCB0byBnZXQgcmlkIG9mIGRldnJlcyBpbiBSdXN0LCBhcyBpdCBjYW4gbGVhZCB0
byBzdWJ0bGUgb3JkZXJpbmcKaXNzdWVzIHdpdGggdGhlIGxpZmV0aW1lIGRlc2lnbiB3ZSBoYXZl
IGZvciBkZXZpY2UgcmVzb3VyY2VzLgoKU28sIGlmIHdlIGRvbid0IHRoaW5rIHRoZXkgYWRkIGEg
bG90IG9mIGJlbmVmaXQsIGxldCdzIGp1c3QgYXZvaWQgdGhlbSBzbyB3ZQpkb24ndCBnaXZlIHBl
b3BsZSBpZGVhcy4gOikKCkluZGVwZW5kZW50IGZyb20gdGhhdCwgYm90aCB0aGUgY2xrIGFuZCBy
ZWd1bGF0b3IgQVBJcyBzaG91bGQgYmUgY29uc3RyYWluZWQgYnkKdGhlIGxpZmV0aW1lIG9mIHRo
ZWlyIGNvcnJlc3BvbmRpbmcgRGV2aWNlPEJvdW5kPiB0aGV5IGFyZSBhc3NvY2lhdGVkIHdpdGgu
CgpJJ20gZmluZSBpZiB0aGlzIGlzIGRvbmUgYXMgYSBmb2xsb3cgdXAgdGhvdWdoLgoKVGhhbmtz
LApEYW5pbG8KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3Jn
Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
