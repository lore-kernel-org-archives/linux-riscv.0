Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33815606A31A
	for <linux-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 10:36:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=opyFX5X/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yz6fUg25
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0LVjwUD8hjB1P2CTRPpElQjkhqleXqpnsIE2eZKuFyU=; b=opyFX5X/sbzpqJUgIZfdJdp432
	YS5X65k0QFlQGYNPdkjEeHHEHuXlobzBnhICB8gJPbGoZVEKPuXdNjpZuJgnNOzjcTqR0/ove/jXE
	mwpNsexA3GZIZIBMLUsn4Z/S2ZY5cfhcTrNJe2wmxeQs34OGoYtBeZz8ZORf/3sQJk0WCjGA5LbrG
	VyjQMRfEm+3+laRMkACxjKBdn7zPn0NP7UCm0muXdDiLtT0dbteyHQNrJlFPCJuNZA6M22wDfM63d
	yFa84AjVbnXssa/zIfPLDUjyvohBVv0NcZ6XqV+NVpNgC/P69tx7m82PbY005gNVne0rKuFHD2dK1
	j/VPHHZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJhd-0000000CzaW-2A99;
	Wed, 23 Dec 2026 10:36:13 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJhb-0000000CzZm-3FvX;
	Wed, 23 Dec 2026 10:36:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2548A4432D;
	Wed, 23 Dec 2026 10:36:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A1891F000D9;
	Wed, 23 Dec 2026 10:36:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798022171;
	bh=lpcD/aEa4Cbmw4p2BVYRjkIOnibACiqtewYTQpS4uAk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Yz6fUg25M2n2ne4SLk7JPZxkl/V20eqe7xtjKt78K8fSD0gs3FCXmul5NLVokNFbU
	 Vk2g5pEcdzgm9ovf+OdydwHNAzg1tszMvw9wlitWJyWdcmSkSX9LSp8HVXCjl6E8VZ
	 zEcmWzxdpLlrMrXHYm8tPanj0T3LCgPZNB639wHwF7sW815H4TpvJBRmfv7/ewLkKq
	 +KwfDsHUEFeV2oD2xfbC0JPr4C8GJi437fg3/6Wmu9QiOc1Vj0W8zcYqcviQH7R+l+
	 HtIKVD6zGJRf4rrqz69T3TyC2ho3roCFrxfA94S7FA0elgH/mEeZg0Cqr3he5VtDj2
	 iocZk1SO5yVDw==
Date: Wed, 23 Dec 2026 16:05:59 +0530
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
	Byron Stanoszek <gandalf@winds.org>
Subject: Re: [PATCH v8 3/5] phy: rockchip: inno-hdmi: Use the common
 Innosilicon PHY helpers
Message-ID: <ayujvK0G7F0ZBU4j@debian>
References: <20261124-jh7110-inno-hdmi-phy-v8-0-5e3008122cba@samsung.com>
 <CGME20261124095557eucas1p2c0a2eb2c433a7fdb2b9535674b10906f@eucas1p2.samsung.com>
 <20261124-jh7110-inno-hdmi-phy-v8-3-5e3008122cba@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261124-jh7110-inno-hdmi-phy-v8-3-5e3008122cba@samsung.com>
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

T24gVHVlLCBOb3YgMjQsIDIwMjYgYXQgMTA6NTQ6MDBBTSArMDEwMCwgTWljaGFsIFdpbGN6eW5z
a2kgd3JvdGU6Cj4gVGhlIFJLMzMyOCBwcmUtUExMIHByb2dyYW1taW5nLCBpdHMgdGFibGUgbG9v
a3VwIGFuZCBpdHMgcmVjYWxjX3JhdGUgYW5kCj4gZGV0ZXJtaW5lX3JhdGUgaW1wbGVtZW50YXRp
b25zIGFyZSB0aGUgZ2VuZXJpYyBJbm5vc2lsaWNvbiBvbmVzLCBzbyBkcm9wCj4gdGhlIGxvY2Fs
IGNvcGllcyBhbmQgdXNlIHRoZSBzaGFyZWQgaGVscGVycyBpbnN0ZWFkLgo+IAo+IFRoZSBSSzMy
MjggcHJlLVBMTCBzaXRzIGF0IGRpZmZlcmVudCByZWdpc3RlciBhZGRyZXNzZXMsIHNvIGl0IGtl
ZXBzIGl0cwo+IG93biByZWdpc3RlciBsZXZlbCBjb2RlIGFuZCBvbmx5IHNoYXJlcyB0aGUgdGFi
bGUgbG9va3VwLgo+IAo+IFRoZSBub3cgdW51c2VkIFJLMzMyOCBwcmUtUExMIHJlZ2lzdGVyIG1h
Y3JvcyBnbyB3aXRoIGl0LCBhcyBkb2VzIHRoZQo+IGxvY2FsIHByZS1QTEwgY29uZmlnIGxvb2t1
cCB3cmFwcGVyOyBib3RoIGNhbGwgc2l0ZXMgYWxyZWFkeSBoYXZlIHRoZQo+IFRNRFMgY2xvY2sg
dG8gaGFuZCBhbmQgY2FsbCBpbm5vX2hkbWlfcGh5X3ByZV9wbGxfbG9va3VwKCkgZGlyZWN0bHku
Cj4gCj4gVGhlIFJLMzMyOCByZWNhbGNfcmF0ZSB1c2VkIHRvIGxvZyB0aGUgcHJlLVBMTCBvdXRw
dXQgYXMgInZjbyIuIFRoZQo+IHNoYXJlZCBoZWxwZXIgbG9ncyBpdCB0b28sIGFuZCByZXBvcnRz
IHRoZSBhY3R1YWwgVkNPIGZyZXF1ZW5jeQo+IGFsb25nc2lkZSB0aGUgcmF0ZSwgd2hpY2ggaXMg
dGhlIHZhbHVlIHdpdGggdGhlIDEuNC0zLjIgR0h6IGNvbnN0cmFpbnQuCj4gCj4gVGhlIHJlZ2lz
dGVyIHdyaXRlcywgdGhlaXIgb3JkZXIgYW5kIHRoZSB2YWx1ZXMgd3JpdHRlbiBhcmUgdW5jaGFu
Z2VkLgo+IE5vIGZ1bmN0aW9uYWwgY2hhbmdlIGludGVuZGVkLgo+IAo+IFJldmlld2VkLWJ5OiBI
ZWlrbyBTdHVlYm5lciA8aGVpa29Ac250ZWNoLmRlPgo+IFJldmlld2VkLWJ5OiBDaGFveWkgQ2hl
biA8Y2hhb3lpLmNoZW5Acm9jay1jaGlwcy5jb20+Cj4gVGVzdGVkLWJ5OiBCeXJvbiBTdGFub3N6
ZWsgPGdhbmRhbGZAd2luZHMub3JnPgo+IFNpZ25lZC1vZmYtYnk6IE1pY2hhbCBXaWxjenluc2tp
IDxtLndpbGN6eW5za2lAc2Ftc3VuZy5jb20+CgpSZXZpZXdlZC1ieTogTWFuaXZhbm5hbiBTYWRo
YXNpdmFtIDxtYW5pdmFubmFuLnNhZGhhc2l2YW1Ab3NzLnF1YWxjb21tLmNvbT4KCi0gTWFuaQoK
LS0gCuCuruCuo+Cuv+CuteCuo+CvjeCuo+CuqeCvjSDgrprgrqTgrr7grprgrr/grrXgrq7gr40K
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJp
c2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9s
aXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
