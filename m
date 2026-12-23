Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4E1E606A31A
	for <linux-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 10:34:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Wtwo9/mv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BgnfYQU6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jUUlgD1fUy59T94swKYNDiWab7IGP7PDnrg0ukZ8yKY=; b=Wtwo9/mvMitjg3D4Uokg87+TAt
	l76ntKs6O2fdkWPjOzaO+VSnPo7LH9e4S4zGxKoPjnU6vGPQoz2C0uE8RlL57Y6uosT96jAMhS8fu
	DRcOHqSAOH9K/fSjwTg3pWhPELv+RwGXOpM4VG0oO5L7QxV+ZuT65iRjT6Gq5o8dVbNekFnc4o/Xe
	9/TE6Gh2ZKdRVtkPIcXSz8owoZsDyd+lREoM4pcnB5KapEoxWQiNKZS5mkB7iZHqZxBwpgYrtRGIt
	yUW3RGK0F9mlGAC9bD+LKb482e4WK+w3CbksucDCozkoDmbb5zxo2aFeyu2RAeekQjVd6+kB3GWtW
	lgQW/zQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJg0-0000000CzCB-3kce;
	Wed, 23 Dec 2026 10:34:32 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJfy-0000000CzBR-2si9;
	Wed, 23 Dec 2026 10:34:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 148E0436D9;
	Wed, 23 Dec 2026 10:34:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60ECA1F000DA;
	Wed, 23 Dec 2026 10:34:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798022070;
	bh=erUPD46ho4flBT7w4yFcele4eGqH0CwlRc9SZPsWtz0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BgnfYQU6abYnvS1IkcJnmFEJmIDdeMDhyqhgOBjgS4KmtIU48nMSgIfhTJjqkr2+C
	 RjVj1AO6Oy4h9GTdSyn34IoCluROoKQjPhZsSQifijnX88+8nWCCJjen713SRDN1E1
	 Nrj0gxEJS6tvZkrAdqV4AQp6PL1zi3KyfLrGwUBVXSP3tI3CscX3RR4UQ4VvkCXIzW
	 eCaHsDmp0WPB4px+2/mlRtZP1Ugc34WM41tLzZB9Sw6TxmfHLb2KQEvqPGD//Ea278
	 9gF0vXPhxkMaiUE5+PPq+DwFCQHRXpn2QZbPprFZfJsIH6TRyFblw59LweK70mF6Wc
	 A9FTiTWgNd8RA==
Date: Wed, 23 Dec 2026 16:04:17 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Emil Renner Berthing <kernel@esmil.dk>, 
	Hal Feng <hal.feng@starfivetech.com>, Dominique Belhachemi <db@domibel.de>, 
	Andy Yan <andyshrk@163.com>, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-riscv@lists.infradead.org, 
	Marek Szyprowski <m.szyprowski@samsung.com>, Icenowy Zheng <zhengxingda@iscas.ac.cn>, 
	Chaoyi Chen <chaoyi.chen@rock-chips.com>, Joshua Peisach <jpeisach@ubuntu.com>, 
	Byron Stanoszek <gandalf@winds.org>, OOHehir <oo.hehir@gmail.com>
Subject: Re: [PATCH v8 2/5] phy: Add common Innosilicon HDMI PHY helpers
Message-ID: <ayujdMowd3Knmtrf@debian>
References: <20261124-jh7110-inno-hdmi-phy-v8-0-5e3008122cba@samsung.com>
 <CGME20261124095556eucas1p13d3736e03b086733d417c7f4eafc6953@eucas1p1.samsung.com>
 <20261124-jh7110-inno-hdmi-phy-v8-2-5e3008122cba@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261124-jh7110-inno-hdmi-phy-v8-2-5e3008122cba@samsung.com>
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBOb3YgMjQsIDIwMjYgYXQgMTA6NTM6NTlBTSArMDEwMCwgTWljaGFsIFdpbGN6eW5z
a2kgd3JvdGU6Cj4gVGhlIElubm9zaWxpY29uIEhETUkgUEhZIElQIGlzIHVzZWQgYnkgc2V2ZXJh
bCBTb0NzLiBUaGV5IGRpZmZlciBpbgo+IHdoZXJlIHRoZSBQSFkgcmVnaXN0ZXIgYmxvY2sgc2l0
cyBpbiB0aGUgcmVnaXN0ZXIgc3BhY2UgYW5kIGluIHdoaWNoCj4gcGl4ZWwgY2xvY2tzIHRoZXkg
c3VwcG9ydCwgYnV0IHRoZSBwcmUtUExMIHByb2dyYW1taW5nIHNlcXVlbmNlIGFuZCB0aGUKPiBs
YXlvdXQgb2YgaXRzIHJlZ2lzdGVycyBhcmUgdGhlIHNhbWUuCj4gCj4gQWRkIGEgc21hbGwgbGli
cmFyeSBob2xkaW5nIHRoYXQgc2hhcmVkIHBhcnQ6IHRoZSBwcmUtUExMIGNvbmZpZ3VyYXRpb24K
PiB0YWJsZSBmb3JtYXQsIGEgbG9va3VwLCBjbGtfb3BzIGRldGVybWluZV9yYXRlIGFuZCByZWNh
bGNfcmF0ZSBoZWxwZXJzLAo+IGFuZCB0aGUgcHJlLVBMTCByZWdpc3RlciBwcm9ncmFtbWluZy4g
Q2FsbGVycyBwYXNzIGEgcmVnbWFwLCBhIHJlZ2lzdGVyCj4gb2Zmc2V0IGZvciB0aGUgUEhZIGJs
b2NrLCBhbmQgdGhlaXIgb3duIHBpeGVsIGNsb2NrIHRhYmxlIGFuZCBpdHMKPiBzaXplLgo+IAo+
IE5vIGRyaXZlciB1c2VzIGl0IHlldDsgdGhlIHVzZXJzIGFyZSBjb252ZXJ0ZWQgc2VwYXJhdGVs
eS4KPiAKPiBSZXZpZXdlZC1ieTogQ2hhb3lpIENoZW4gPGNoYW95aS5jaGVuQHJvY2stY2hpcHMu
Y29tPgo+IFJldmlld2VkLWJ5OiBKb3NodWEgUGVpc2FjaCA8anBlaXNhY2hAdWJ1bnR1LmNvbT4K
PiBSZXZpZXdlZC1ieTogSGVpa28gU3R1ZWJuZXIgPGhlaWtvQHNudGVjaC5kZT4KPiBUZXN0ZWQt
Ynk6IEJ5cm9uIFN0YW5vc3playA8Z2FuZGFsZkB3aW5kcy5vcmc+Cj4gVGVzdGVkLWJ5OiBPT0hl
aGlyIDxvby5oZWhpckBnbWFpbC5jb20+Cj4gU2lnbmVkLW9mZi1ieTogTWljaGFsIFdpbGN6eW5z
a2kgPG0ud2lsY3p5bnNraUBzYW1zdW5nLmNvbT4KClJldmlld2VkLWJ5OiBNYW5pdmFubmFuIFNh
ZGhhc2l2YW0gPG1hbml2YW5uYW4uc2FkaGFzaXZhbUBvc3MucXVhbGNvbW0uY29tPgoKLSBNYW5p
CgotLSAK4K6u4K6j4K6/4K614K6j4K+N4K6j4K6p4K+NIOCumuCupOCuvuCumuCuv+CuteCuruCv
jQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgt
cmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDov
L2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
