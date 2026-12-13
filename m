Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44FC1606A31D
	for <linux-riscv@archiver.kernel.org>; Sun, 13 Dec 2026 11:22:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TmTTfpTe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i/ZkL5Gd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date
	:From:In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3B5TY1rKddREnaFeoF00chbiY4rE1ON97AY85WJ15Bo=; b=TmTTfpTerx5BGgJXjiKCZduneA
	fgLZxKJ1+31lYBxR9RO+32vc2gkHHop1FS222fOcmD04csA+enEuIQLjJgcR4kZVxphYaqb+yA6GF
	GfrpzPi6V/DF1XMboYUa0djBB7esaRb6oFS6p8V5PbKJBNEO5Lj412O1w4AkBOTRpjWNw2o2RhsvQ
	+6NBStb2Zbn8fOylVrOooPqOlPuo3aQoNc1JMIWl+W0yQW0oBmRh1Huic9PjYXKyIpbdlegqrEM+U
	jI5ZHjHbzrbwI0BMDcAYai5rtQPLSQB0dKukfC6uuOL203/9/AC3650jJR+TLoKQKhrdufIvfe3tN
	1XXR2m7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcheN-00000004fyl-0Yg8;
	Sun, 13 Dec 2026 11:21:55 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcheL-00000004fyU-11b0
	for linux-riscv@lists.infradead.org;
	Sun, 13 Dec 2026 11:21:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5774144E64
	for <linux-riscv@lists.infradead.org>; Sun, 13 Dec 2026 11:21:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C3C41F01566
	for <linux-riscv@lists.infradead.org>; Sun, 13 Dec 2026 11:21:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797160912;
	bh=diH08UdsH/tKoGNE7ru3lef1i3ExiAJTcJUMYNoxSCI=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=i/ZkL5GdYUYKscbPX/YFhXtFTmZiu/yKuIv/3aEtHhfHwX+57U6I2jh9SXVlxD6Mn
	 yvHoqHny2ZsSSsGVVjHl+FdnUWY4jIg7Yvj44lLyoGihntbrUA9WzgBFiNdD5OTUpJ
	 1gvWiokqsXEbF17QKb1HVPlJnda1bKfIvxR0797SOFJ9DiXwowfnbw+6ETFHoLBNg1
	 cSwjsqGCKvN8pvnHvFdExzaUIeWd4UtCeXcnpGmyDv+ZVyH79iCsUbHpgbvPKOxURL
	 CDGP6UmCM2ZKKv8KpgP87w1RG6FjvYAYz/l1fKUg2ADN4U94uLgQVeoTf8Pw2sd5Yc
	 SkxOChHj7IuVw==
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3b008db1662so21302541fa.1
        for <linux-riscv@lists.infradead.org>; Sun, 13 Dec 2026 03:21:52 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFnvz6ZO+FxnIrP0Hs4wookQTRjKRLRvCL68pw9F/3NfRxTbkEJiXa+yZ/bb/UTLqF6TEv6CrdcvQVWEg==@lists.infradead.org
X-Gm-Message-State: AB4q+uHDW8PdVr98s28G36KNN/XVyyGZEdJsTy2QnVbkCeTLtVveHGC5
	LR80lNsU8SYYbZHLzrDMXGyntDN/HtXlZ8w0eQqHnCMhdfodBvXzgHOuES5WvFp/vm0dPJuWVci
	xKhszVGeyzjufPljSzrD1mpj9a2xomR0=
X-Received: by 2002:a05:651c:1549:b0:3ae:2975:a195 with SMTP id
 38308e7fff4ca-3b417f8f194mr9737611fa.23.1797160910244; Sun, 13 Dec 2026
 03:21:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261112-a733-clk-v7-0-db7c5451ffa2@pigmoral.tech>
 <20261112-a733-clk-v7-7-db7c5451ffa2@pigmoral.tech> <20261125115320.3692954-1-alastair@d-silva.org>
 <awroPiqKWB6Wl7yE@makrotopia.org>
In-Reply-To: <awroPiqKWB6Wl7yE@makrotopia.org>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Sun, 13 Dec 2026 19:21:34 +0800
X-Gmail-Original-Message-ID: <CAGb2v64W76T0EiHYe8Gr1geJUF7qVb--f2c+66pukPLoWHeiWg@mail.gmail.com>
X-Gm-Features: Aa3M54r69IF2vEpJQzsSt_v_SaZP66_hPbTbQ_vnRVBX55TobvEawdOnXZYn_rY
Message-ID: <CAGb2v64W76T0EiHYe8Gr1geJUF7qVb--f2c+66pukPLoWHeiWg@mail.gmail.com>
Subject: Re: [PATCH v7 7/8] clk: sunxi-ng: a733: Add bus clock gates
To: Daniel Golle <daniel@makrotopia.org>
Cc: "Alastair D'Silva" <alastair@d-silva.org>, Junhui Liu <junhui.liu@pigmoral.tech>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Richard Cochran <richardcochran@gmail.com>, linux-clk@vger.kernel.org, 
	linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Andre Przywara <andre.przywara@arm.com>, 
	netdev@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-riscv@lists.infradead.org, Jerome Brunet <jbrunet@baylibre.com>, 
	Enzo Adriano <enzo.adriano.code@gmail.com>, Norman Herms <dockseed@proton.me>, 
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Reply-To: wens@kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gU2F0LCBOb3YgMjgsIDIwMjYgYXQgMTA6NDLigK9QTSBEYW5pZWwgR29sbGUgPGRhbmllbEBt
YWtyb3RvcGlhLm9yZz4gd3JvdGU6Cj4KPiBIaSBBbGFzdGFpciwKPgo+IE9uIFdlZCwgTm92IDI1
LCAyMDI2IGF0IDEwOjUzOjIwUE0gKzExMDAsIEFsYXN0YWlyIEQnU2lsdmEgd3JvdGU6Cj4gPiBX
aGlsZSBicmluZ2luZyB1cCBHTUFDMCBvbiB0aGUgT3JhbmdlUGkgNCBQcm8gd2l0aCB0aGlzIHY3
IENDVSBzZXJpZXMsCj4gPiBsaW5rLXVwIGFuZCBETUEgYnJva2UgYXMgc29vbiBhcyBjbGtfZGlz
YWJsZV91bnVzZWQoKSByYW4uCj4gPgo+ID4gYWhiLW1zaS1saXRlMCAoMHg1YzAsIEJJVCgxNikp
IGFuZCBtYnVzLW1zaS1saXRlMCAoMHg1ZTAsIEJJVCgyOSkpIGdhdGUKPiA+IHRoZSBzaGFyZWQg
TVNJLUxpdGUwIGJ1cyBmYWJyaWMgdXNlZCBieSBHTUFDMCBhbmQgb3RoZXIgbWFzdGVycywgd2hl
cmVhcwo+ID4gYnVzLW1zaS1saXRlMCBpcyBvbmx5IGl0cyByZWdpc3RlciBjb25maWd1cmF0aW9u
IGNsb2NrLiBSZWZlcmVuY2luZwo+ID4gYWhiLW1zaS1saXRlMCBhbmQgbWJ1cy1tc2ktbGl0ZTAg
b25seSBpbiBnbWFjMCBkb2VzIG5vdCBtb2RlbCB0aGUKPiA+IHNoYXJlZCBmYWJyaWMsIGFuZCBn
YXRpbmcgdGhlbSBvZmYgYnJlYWtzIEdNQUMwIERNQS4KPiA+Cj4gPiBDb3VsZCB5b3UgcGxlYXNl
IG1hcmsgYWhiX21zaV9saXRlMF9jbGsgYW5kIG1idXNfbXNpX2xpdGUwX2NsayB3aXRoCj4gPiBD
TEtfSVNfQ1JJVElDQUwsIG1hdGNoaW5nIGFoYl9zdG9yZV9jbGsgYW5kIG1idXNfc3RvcmVfY2xr
IGluIHRoaXMKPiA+IGRyaXZlcj8KPgo+IEkgc2VlIHRoZSBzYW1lIG9uIHRoZSBPcmFuZ2UgUGkg
NCBQcm8sIGJ1dCBJIHdvdWxkIHJhdGhlciBub3QgbWFrZQo+IHRoZXNlIHR3byBnYXRlcyBjcml0
aWNhbC4KPgo+IEEgZ2F0ZSBpbiBmcm9udCBvZiBhIHNoYXJlZCBmYWJyaWMgaXMgc3RpbGwgYSBn
YXRlIHRoYXQgZWFjaCBtYXN0ZXIKPiBiZWhpbmQgaXQgZGVwZW5kcyBvbiwgYW5kIHRoZSBjbG9j
ayBmcmFtZXdvcmsgYWxyZWFkeSBoYW5kbGVzIHNoYXJpbmc6Cj4gZXZlcnkgbWFzdGVyIHRoYXQg
bmVlZHMgdGhlIGZhYnJpYyBsaXN0cyB0aGUgZ2F0ZXMsIGFuZCB0aGV5IHN0YXkKPiBlbmFibGVk
IGFzIGxvbmcgYXMgb25lIG9mIHRoZW0gaXMgaW4gdXNlLiBUaGUgQTczMyBVU0IgaG9zdHMgYXJl
IGluIHRoZQo+IHNhbWUgcG9zaXRpb24gd2l0aCBtYnVzLW1zaS1saXRlMiwgd2hpY2ggYm90aCBF
SENJL09IQ0kgcGFpcnMgYW5kIHRoZQo+IERXQzMgY29udHJvbGxlciBuZWVkLCBhbmQgbGlzdGlu
ZyBpdCBpbiB0aG9zZSBub2RlcyBpcyBlbm91Z2ggdGhlcmUuCj4KPiBXaGljaCBtYXN0ZXJzIG90
aGVyIHRoYW4gR01BQzAgc2l0IGJlaGluZCBNU0ktTGl0ZTAgaXMgbm90IGRvY3VtZW50ZWQuCj4g
VGhlIHZlbmRvciBDQ1UgbWFya3MgYm90aCBnYXRlcyBDTEtfSUdOT1JFX1VOVVNFRCwgYW5kIG5v
IG5vZGUgaW4gdGhlCj4gdmVuZG9yIGRldmljZSB0cmVlIG5hbWVzIHRoZW0sIHNvIHRoZSBCU1Ag
ZG9lcyBub3QgdGVsbCB1cyBlaXRoZXIuCj4gQ0xLX0lTX0NSSVRJQ0FMIHdvdWxkIGtlZXAgdGhl
IGZhYnJpYyBjbG9ja2VkIG9uIGV2ZXJ5IEE3MzMgc3lzdGVtLAo+IGluY2x1ZGluZyB0aG9zZSB3
aXRob3V0IEV0aGVybmV0LCBhbmQgdGhlIG5leHQgbWFzdGVyIHRoYXQgdHVybnMgb3V0Cj4gdG8g
bmVlZCBpdCB3b3VsZCB3b3JrIGJ5IGFjY2lkZW50LCB3aXRoIG5vdGhpbmcgaW4gaXRzIG5vZGUg
c2F5aW5nIHNvLgoKQXMgTm9ybWFuIG1lbnRpb25lZCwgdGhlIHVzZXIgbWFudWFsIGRvZXMgaGF2
ZSBhIGRpYWdyYW0gc2hvd2luZyBob3cKdGhpbmdzIGFyZSBvcmdhbml6ZWQuCgpGb3IgdGhlIEFI
QiBjbG9ja3MsIGl0IHdvdWxkIG1ha2Ugc2Vuc2UgdG8gY2hhbmdlIHRoZSBwYXJlbnRzIG9mIHRo
ZQppbmRpdmlkdWFsIHBlcmlwaGVyYWwgYnVzIGdhdGVzIHRvIG1hdGNoIHRoZSBkaWFncmFtLgoK
Rm9yIHRoZSBNQlVTIGNsb2NrcywgaWYgdGhlIHBlcmlwaGVyYWwgZG9lc24ndCBoYXZlIGFuIGlu
ZGl2aWR1YWwgbWJ1cwpnYXRlLCB3ZSBtaWdodCBoYXZlIHRvIG1vZGVsIHRoZSBNU0ktTElURXgg
YmxvY2sgYXMgYSBjbG9jayAocG93ZXIpCmRvbWFpbiBwcm92aWRlciwgb3IgYXMgYW4gaW50ZXJj
b25uZWN0PyBCdXQgdGhlbiB3ZSdkIGFsc28gbmVlZCB0aGUgTlNJLgoKCkNoZW5ZdQoKPiBTbyBJ
IHdvdWxkIHN1Z2dlc3QgbGV0dGluZyB0aGUgQTczMyBHTUFDIGJpbmRpbmcgdGFrZSBhaGItbXNp
LWxpdGUwIGFuZAo+IG1idXMtbXNpLWxpdGUwIGFzIHR3byBhZGRpdGlvbmFsIGNsb2Nrcywgd2l0
aCBHTUFDMCBpbiB0aGUgZHRzaQo+IHJlZmVyZW5jaW5nIHRoZW0gYW5kIHRoZSBnbHVlIGRyaXZl
ciBlbmFibGluZyB0aGVtLCBpbiBwbGFjZSBvZiBhIENDVQo+IGNoYW5nZS4gQW55IG90aGVyIG1h
c3RlciBmb3VuZCB0byBkZXBlbmQgb24gTVNJLUxpdGUwIGNhbiB0aGVuIGxpc3QKPiB0aGUgc2Ft
ZSBnYXRlcy4gQXMgeW91IHBsYW4gdG8gcmViYXNlIHRoZSBPcmFuZ2UgUGkgNCBQcm8gRXRoZXJu
ZXQKPiBzdXBwb3J0IG9uIEplcm9tZSdzIEdNQUMyMTAgc2VyaWVzLCBJIHdpbGwgcmFpc2UgdGhl
IGJpbmRpbmcgc2lkZSBpbgo+IHRoYXQgdGhyZWFkLgo+Cj4gRm9yIHRyYW5zcGFyZW5jeTogYW4g
TExNIGNvZGluZyBhc3Npc3RhbnQgaGVscGVkIHdpdGggdGhlIGFuYWx5c2lzIGFuZAo+IHdpdGgg
ZHJhZnRpbmcgdGhpcyByZXBseS4KPgo+IENoZWVycywKPiBEYW5pZWwKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlz
dApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQu
b3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
