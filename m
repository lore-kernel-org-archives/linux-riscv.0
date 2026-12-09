Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD6EC606A323
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 21:38:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Vr3kvMs2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tl+/nUld
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:References:Message-Id:Cc:Date:
	In-Reply-To:From:Subject:Mime-Version:Reply-To:Content-ID:Content-Description
	:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4IjY5ErQ4nOOqUcFvH4hp7inI8krUGdAjaBeYXt29OY=; b=Vr3kvMs2psDwrXzbA/rOiG4U6E
	B583a3h8r/ZWf/qGP1ktVYga43ojNnjwr87AUIe3J7OsgwHMJeh1d7dEW30gLa9NC3sRUj190e0GO
	3qXJJ5vDdfwOH2Cdx9HBNAmZWYL1ilDOFj1d0wa1sP7O5BhipqcBKF5O/ZmHP2wESnmETzposA7/s
	0cax1ALjUScDIwo7La454MXiamZBfl3H3yQD8c6BEBWF+r7S9Z+uVii6ltns6IBeFZzo6lo9z+5YP
	rATriPixVgaDmoBTy3DXO2+swYirxSxVK+tKfgbKjQscYpFa+HQwtlGL4tZ2PnCWbwLWb1nOGpjUq
	tfeWbktA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbPML-0000000DLlH-0RKU;
	Wed, 09 Dec 2026 21:37:57 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbPMK-0000000DLl0-0WTV
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 21:37:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3530460E71;
	Wed,  9 Dec 2026 21:37:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACDA51F00A15;
	Wed,  9 Dec 2026 21:37:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796852274;
	bh=P51vS1u/m4VKokPB/QsOfKrLyeCzp0jBMtARP6U37es=;
	h=Subject:From:In-Reply-To:Date:Cc:References:To;
	b=Tl+/nUldAm6EGhnQHI/oPCn/66AkzAEnXkjV+0uPAsNZHp/Vn8BeP1m7xLpPMQ3I2
	 OmrkPQvmLnErb6Zo/+xE5+L7aycXKTGbNQA1nLlMPyC8iQSsaURW8HxgqZwc7Vf8ci
	 236gEtwGU3DS3f5ZEpx53MejXCi5LruR7LaP6kfqaID1oh8yu2V7ogJ4tx5YI8SCWK
	 HBdHpspGomwv5WZOt2jgCjjbOqWwfTpRODvL1F82He102lY+Ls0rRhjxP7D/2bwrVk
	 7EGrM2Mk7hjV3D20x6ETbW7m1gn3ghaj+/yG+EHbPAr9zzxPzI+CCBMFiFn57bkSlZ
	 9/1HgLfMVS+rQ==
Received: from smtpclient.apple (localhost [127.0.0.1])
	by Daniels-MacBook-Air-2.local (Postfix) with ESMTP id DAEBF69857B9;
	Wed,  9 Dec 2026 18:37:52 -0300 (-03)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v7 5/5] rust: clk: add `ExclusiveClk`
From: Daniel Almeida <daniel.almeida@kernel.org>
In-Reply-To: <DNGITYM44AOC.13HRWP5CDE3ZP@mailbox.org>
Date: Wed, 9 Dec 2026 18:37:42 -0300
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
 Viresh Kumar <viresh.kumar@linaro.org>,
 Danilo Krummrich <dakr@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>,
 David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Michal Wilczynski <m.wilczynski@samsung.com>,
 Drew Fustini <fustini@kernel.org>,
 Guo Ren <guoren@kernel.org>,
 Fu Wei <wefu@redhat.com>,
 =?utf-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Miguel Ojeda <ojeda@kernel.org>,
 Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>,
 =?utf-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>,
 Andreas Hindborg <a.hindborg@kernel.org>,
 Trevor Gross <tmgross@umich.edu>,
 Tamir Duberstein <tamird@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>,
 linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org,
 linux-riscv@lists.infradead.org,
 linux-pwm@vger.kernel.org,
 linux-clk@vger.kernel.org,
 rust-for-linux@vger.kernel.org,
 Boris Brezillon <boris.brezillon@collabora.com>,
 =?utf-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Message-Id: <F2AFFAF9-6183-4A25-85D2-D0278241F016@kernel.org>
References: <20261209-clk-type-state-v7-0-98ad23e9dc4d@collabora.com>
 <20261209-clk-type-state-v7-5-98ad23e9dc4d@collabora.com>
 <DNGITYM44AOC.13HRWP5CDE3ZP@mailbox.org>
To: Maurice Hieronymus <mhi@mailbox.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SmVyb21lLAoKPiBPbiA5IERlYyAyMDI2LCBhdCAxODozMSwgTWF1cmljZSBIaWVyb255bXVzIDxt
aGlAbWFpbGJveC5vcmc+IHdyb3RlOgo+IAo+IE9uIFdlZCBEZWMgOSwgMjAyNiBhdCA3OjU4IFBN
IENFVCwgRGFuaWVsIEFsbWVpZGEgd3JvdGU6Cj4+IEJhc2VkIG9uIGEgcGF0Y2ggYnkgTWF1cmlj
ZSBIaWVyb255bXVzLgo+IAo+IFNvcnJ5LCB5b3VyIHF1ZXN0aW9uIG9uIHY2IGdvdCBsb3N0IGlu
IG15IGluYm94LiBJJ20gaGFwcHkgd2l0aCB0aGUKPiBDby1kZXZlbG9wZWQtYnksIHNvIGZlZWwg
ZnJlZSB0byByZXN0b3JlIGl0Ogo+IAo+IENvLWRldmVsb3BlZC1ieTogTWF1cmljZSBIaWVyb255
bXVzIDxtaGlAbWFpbGJveC5vcmc+Cj4gU2lnbmVkLW9mZi1ieTogTWF1cmljZSBIaWVyb255bXVz
IDxtaGlAbWFpbGJveC5vcmc+Cj4gCj4gSWYgaXQgZ29lcyBpbiBhcyBpcywgdGhlICJCYXNlZCBv
biBhIHBhdGNoIGJ5IiBsaW5lIGlzIGZpbmUgd2l0aCBtZSB0b28uCj4gVGhhbmtzIGZvciBjYXJy
eWluZyB0aGlzIGZvcndhcmQuCj4gCj4gQmVzdCwKPiBNYXVyaWNlCj4gCgpDYW4geW91IGFkZCB0
aGlzIG9uIGFwcGx5PyBUaGlzIHZlcnNpb24gY2FtZSBvdXQgdG9kYXksIGEgbmV3ZXIgdmVyc2lv
bgp3b3VsZCBiZSBzcGFtIGltaG8uCgpMZXQgbWUga25vdy4KCuKAlCBEYW5pZWwKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGlu
ZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJh
ZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
