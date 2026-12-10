Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02BB8606A31A
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 00:19:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GfyJF74r;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CO5tVudU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:References:
	List-Unsubscribe-Post:List-Owner;
	bh=e+7ZP96iF7tdjCQCTIOjdp3ZAm0lRzrNOivbf9vHv7I=; b=GfyJF74rAqb3a9UPZ/yas8ydNq
	x6x4bOJgml4P50cd0UzsBGWWFzhYF3fIZTxFMtjOFx5mrlNaTY8g4wZ3kgkmVRSY4TdIOYpzSfG72
	6Zu16NRjQFxqsohUAKlbtSRD1/uhtPbZ7bGehbqfiDcWcJc6wJZjKVRJ6Y+b9loTpS5t3xiOc3p6y
	+LjMC3ZU0+Dbw45pxig+Oqxwgp3Gkhf98ppy8yqSNKgRg7al8pyQxXTiuO9Lip9Tj4ZH+9RFY1mLu
	76fQcYd1rujZR8sros+Lmk4ERwG/wH/6VOdOwORtqOujSKP1Z9ee3Gi62Ow3oBvfnq6Ixn+zeN0od
	RLzqlpTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRsV-0000000DWXZ-1DOg;
	Thu, 10 Dec 2026 00:19:19 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRsU-0000000DWXJ-0R9Z
	for linux-riscv@lists.infradead.org;
	Thu, 10 Dec 2026 00:19:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 381B56119D;
	Thu, 10 Dec 2026 00:19:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4DE61F0092B;
	Thu, 10 Dec 2026 00:19:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796861956;
	bh=1IodY3AWD50xnbHMTJyZD3FuASd7YwM+hJo7f8IEYKw=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=CO5tVudU9e5RY5UAafmNKilEVIerErFzjLErh3y4GnypTNHHJuzV/3AEmuTmn3Tah
	 Y3HFGmFPXMNIjtbmfswsGnKstpS7QS8l5nGWadkwz8OlDvMqHgniNhN23+gtDEh9bO
	 MDjmPUQBjcM6iRQWXNyzcoi1TSWqYyrkHFk7k3MESJd5TGAqJ3q29LAbtQnnIxyq6Q
	 RcOo9q0RMO/H6ZtEN7sZuz27hSKY45fjkeLHQniXtMz15lA+Tpc2dZNgGqc79OGh8/
	 R96BJ+h8oPt2VNb0n+KIhKawnroe91ap3njgmN4xJTc5u/mbWTEaCiLSdmDvSgLdM3
	 00ITHjlBz/bfg==
Date: Wed, 9 Dec 2026 18:19:15 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: =?utf-8?B?RnLDqWTDqXJpYyBNYWjDqQ==?= <frederic.mahe@cirad.fr>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>, Rob Herring <robh@kernel.org>,
	Yixun Lan <dlan@kernel.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Alex Elder <elder@riscstar.com>,
	Encrow Thorne <encrow.thorne@linux.spacemit.com>,
	Aurelien Jarno <aurelien@aurel32.net>, linux-pci@vger.kernel.org,
	spacemit@lists.linux.dev, linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org, Jingoo Han <jingoohan1@gmail.com>
Subject: Re: [PATCH] PCI: spacemit-k1: Request the Gen2 speed change once the
 link is up
Message-ID: <20261210001915.GA1695643@bhelgaas>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261117085508.83388-1-frederic.mahe@cirad.fr>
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

WytjYyBKaW5nb28sIGFub3RoZXIgRFdDIGNvcmUgbWFpbnRhaW5lcl0KCk9uIFR1ZSwgTm92IDE3
LCAyMDI2IGF0IDA5OjU1OjA2QU0gKzAxMDAsIEZyw6lkw6lyaWMgTWFow6kgd3JvdGU6Cj4gT24g
YSBCYW5hbmEgUGkgQlBJLUYzLCBhbiBOVk1lIFNTRCBpbiB0aGUgTS4yIHNsb3QgKHBjaWUxKSBh
bHdheXMgY29tZXMKPiB1cCBhdCAyLjUgR1QvcywgYWx0aG91Z2ggdGhlIHJvb3QgcG9ydCBhbmQg
dGhlIGRyaXZlIGJvdGggc3VwcG9ydAo+IDUgR1Qvcy4gVGhlIERpcmVjdGVkIFNwZWVkIENoYW5n
ZSB0aGF0IGR3X3BjaWVfc2V0dXBfcmMoKSByZXF1ZXN0cwo+IGJlZm9yZSB0aGUgTFRTU00gaXMg
ZW5hYmxlZCBoYXMgbm8gZWZmZWN0IG9uIEsxLiBTZXR0aW5nIFJldHJhaW4gTGluawo+IGluIHRo
ZSByb290IHBvcnQncyBMaW5rIENvbnRyb2wgZnJvbSB1c2Vyc3BhY2UgYnJpbmdzIHRoZSBsaW5r
IHRvCj4gNSBHVC9zLCBzbyB0aGUgbGluayBpdHNlbGYgaXMgZmluZS4KPiAKPiBPbmNlIHRoZSBs
aW5rIGlzIHVwLCByZXF1ZXN0IHRoZSBzcGVlZCBjaGFuZ2UgYWdhaW4sIHdhaXQgZm9yIHRoZQo+
IGNvbnRyb2xsZXIgdG8gY2xlYXIgU1BFRURfQ0hBTkdFIChhcyBwY2ktaW14NiBkb2VzKSwgdGhl
biBicmllZmx5IGZvcgo+IExpbmsgU3RhdHVzIHRvIHJlcG9ydCB0aGUgbmV3IHNwZWVkLiBBIHBv
cnQgd2l0aCBub3RoaW5nIGJlaGluZCBpdCBpcwo+IHNraXBwZWQgYWZ0ZXIgMTAwIG1zLgo+IAo+
IFdpdGggYW4gU0sgaHluaXggQkM1MTEsIHRoZSBsaW5rIG5vdyB0cmFpbnMgYXQgNSBHVC9zIHgy
IGFuZCBmaW8KPiBzZXF1ZW50aWFsIHJlYWQgZ29lcyBmcm9tIDM5NyB0byA1NzUtNjQwIE1CL3Mu
IERhdGEgdmVyaWZpZWQgd2l0aCBmaW8KPiBjcmMzMmMuIFRoZSBlbXB0eSBwY2llMiBwb3J0IGJl
aGF2ZXMgYXMgYmVmb3JlLgo+IAo+IFRoaXMgY2hhbmdlIHdhcyBkZXZlbG9wZWQgd2l0aCB0aGUg
aGVscCBvZiBDbGF1ZGUgKEFudGhyb3BpYyk7IEkKPiByZXZpZXdlZCBhbmQgdGVzdGVkIGl0IG9u
IGhhcmR3YXJlLgo+IAo+IFNpZ25lZC1vZmYtYnk6IEZyw6lkw6lyaWMgTWFow6kgPGZyZWRlcmlj
Lm1haGVAY2lyYWQuZnI+Cj4gLS0tCj4gVGhlIEsxIFBDSWUgY292ZXIgbGV0dGVyIHNheXMgYWxs
IHBvcnRzIHJ1biBhdCA1IEdUL3MsIHNvIG1heWJlIHRoaXMKPiBkZXBlbmRzIG9uIHRoZSBkcml2
ZSBvciB0aGUgZmlybXdhcmU7IG9uIHRoaXMgYm9hcmQgdGhlIGxpbmsgYWx3YXlzIGNhbWUKPiB1
cCBhdCAyLjUgR1QvcyBiZWZvcmUgdGhpcyBwYXRjaC4gVGVzdGVkIG9uIHRvcCBvZiB2Ny40LXJj
MSB3aXRoICJQQ0k6Cj4gc3BhY2VtaXQ6IElnbm9yZSBQRVJTVCMgaW5wdXQgaW4gUkMgbW9kZSBv
biBLMSIgKGFwcGxpZXMgY2xlYW5seSB3aXRob3V0Cj4gaXQgdG9vKS4KPiAKPiAgZHJpdmVycy9w
Y2kvY29udHJvbGxlci9kd2MvcGNpZS1zcGFjZW1pdC1rMS5jIHwgNDggKysrKysrKysrKysrKysr
KysrKwo+ICAxIGZpbGUgY2hhbmdlZCwgNDggaW5zZXJ0aW9ucygrKQo+IAo+IGRpZmYgLS1naXQg
YS9kcml2ZXJzL3BjaS9jb250cm9sbGVyL2R3Yy9wY2llLXNwYWNlbWl0LWsxLmMgYi9kcml2ZXJz
L3BjaS9jb250cm9sbGVyL2R3Yy9wY2llLXNwYWNlbWl0LWsxLmMKPiBpbmRleCA5MmE3MWVhOTAu
LjRhY2MxNGVmYSAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL3BjaS9jb250cm9sbGVyL2R3Yy9wY2ll
LXNwYWNlbWl0LWsxLmMKPiArKysgYi9kcml2ZXJzL3BjaS9jb250cm9sbGVyL2R3Yy9wY2llLXNw
YWNlbWl0LWsxLmMKPiBAQCAtMTEsNiArMTEsNyBAQAo+ICAjaW5jbHVkZSA8bGludXgvZGV2aWNl
Lmg+Cj4gICNpbmNsdWRlIDxsaW51eC9lcnIuaD4KPiAgI2luY2x1ZGUgPGxpbnV4L2dmcC5oPgo+
ICsjaW5jbHVkZSA8bGludXgvaW9wb2xsLmg+Cj4gICNpbmNsdWRlIDxsaW51eC9tZmQvc3lzY29u
Lmg+Cj4gICNpbmNsdWRlIDxsaW51eC9vZi5oPgo+ICAjaW5jbHVkZSA8bGludXgvcGh5L3BoeS5o
Pgo+IEBAIC0yMDksNiArMjEwLDUxIEBAIHN0YXRpYyBib29sIGsxX3BjaWVfbGlua191cChzdHJ1
Y3QgZHdfcGNpZSAqcGNpKQo+ICAJcmV0dXJuICh2YWwgJiBSRExIX0xJTktfVVApICYmICh2YWwg
JiBTTUxIX0xJTktfVVApOwo+ICB9Cj4gIAo+ICsvKgo+ICsgKiBUaGUgRGlyZWN0ZWQgU3BlZWQg
Q2hhbmdlIHJlcXVlc3RlZCBieSBkd19wY2llX3NldHVwX3JjKCkgYmVmb3JlIHRoZQo+ICsgKiBs
aW5rIGlzIHN0YXJ0ZWQgZG9lcyBub3QgdGFrZSBlZmZlY3Qgb24gSzEsIGFuZCB0aGUgbGluayBz
dGF5cyBhdAo+ICsgKiAyLjUgR1Qvcy4gIFJlcXVlc3QgaXQgYWdhaW4gb25jZSB0aGUgbGluayBp
cyB1cC4KPiArICovCj4gK3N0YXRpYyB2b2lkIGsxX3BjaWVfc3BlZWRfY2hhbmdlKHN0cnVjdCBk
d19wY2llICpwY2kpCj4gK3sKPiArCXU4IG9mZnNldCA9IGR3X3BjaWVfZmluZF9jYXBhYmlsaXR5
KHBjaSwgUENJX0NBUF9JRF9FWFApOwo+ICsJYm9vbCB1cDsKPiArCXUxNiBzdGE7Cj4gKwl1MzIg
dmFsOwo+ICsJaW50IHJldDsKPiArCj4gKwlpZiAocGNpLT5tYXhfbGlua19zcGVlZCA8IDIpCj4g
KwkJcmV0dXJuOwo+ICsKPiArCS8qIE5vdGhpbmcgdG8gZG8gaWYgdGhlcmUgaXMgbm8gZGV2aWNl
IGJlaGluZCB0aGUgcG9ydCAqLwo+ICsJcmV0ID0gcmVhZF9wb2xsX3RpbWVvdXQoazFfcGNpZV9s
aW5rX3VwLCB1cCwgdXAsIDEwMDAsCj4gKwkJCQkxMDAgKiBVU0VDX1BFUl9NU0VDLCBmYWxzZSwg
cGNpKTsKPiArCWlmIChyZXQpCj4gKwkJcmV0dXJuOwo+ICsKPiArCXZhbCA9IGR3X3BjaWVfcmVh
ZGxfZGJpKHBjaSwgTElOS19XSURUSF9TUEVFRF9DVFJMKTsKPiArCWR3X3BjaWVfd3JpdGVsX2Ri
aShwY2ksIExJTktfV0lEVEhfU1BFRURfQ1RSTCwgdmFsICYgflNQRUVEX0NIQU5HRSk7Cj4gKwlk
d19wY2llX3dyaXRlbF9kYmkocGNpLCBMSU5LX1dJRFRIX1NQRUVEX0NUUkwsIHZhbCB8IFNQRUVE
X0NIQU5HRSk7CgpmdTc0MF9wY2llX3N0YXJ0X2xpbmsoKSwgaW14X3BjaWVfc3RhcnRfbGluaygp
LCBhbmQKcmNhcl9nZW40X3BjaWVfc3RhcnRfbGluaygpIGhhdmUgc2ltaWxhciBjb2RlLgoKSXQg
c2VlbXMgc29ydCBvZiB3ZWlyZCB0aGF0IHRoZSBEV0MgY29yZSBkb2VzIHRoaXMgaW4KZHdfcGNp
ZV9zZXR1cF9yYygpLCB3aGljaCBoYXBwZW5zIGJlZm9yZSBkd19wY2llX3N0YXJ0X2xpbmsoKS4K
SSBkb24ndCBoYXZlIGFueSBEV0MgaW50ZXJuYWwga25vd2xlZGdlLCBidXQgSSBjb3VsZCBiZWxp
ZXZlIHRoYXQKd2hhdGV2ZXIgU1BFRURfQ0hBTkdFIGRvZXMsIG1heWJlIGl0IGRvZXNuJ3Qgd29y
ayBiZWZvcmUgdGhlIGxpbmsgaXMKdXAuCgo+ICsJLyogVGhlIGNvbnRyb2xsZXIgY2xlYXJzIFNQ
RUVEX0NIQU5HRSB3aGVuIHRoZSBzcGVlZCBjaGFuZ2UgaXMgZG9uZSAqLwo+ICsJcmV0ID0gcmVh
ZF9wb2xsX3RpbWVvdXQoZHdfcGNpZV9yZWFkbF9kYmksIHZhbCwgISh2YWwgJiBTUEVFRF9DSEFO
R0UpLAo+ICsJCQkJMTAwMCwgMTAwICogVVNFQ19QRVJfTVNFQywgZmFsc2UsCj4gKwkJCQlwY2ks
IExJTktfV0lEVEhfU1BFRURfQ1RSTCk7Cj4gKwlpZiAocmV0KSB7Cj4gKwkJZGV2X3dhcm4ocGNp
LT5kZXYsICJsaW5rIHNwZWVkIGNoYW5nZSB0aW1lZCBvdXRcbiIpOwo+ICsJCXJldHVybjsKPiAr
CX0KPiArCj4gKwkvKgo+ICsJICogTG5rU3RhIGxhZ3MgYmVoaW5kIFNQRUVEX0NIQU5HRTsgd2Fp
dCBhIGxpdHRsZSBmb3IgdGhlIG5ldyBzcGVlZAo+ICsJICogKHN0YXlzIGF0IDIuNSBHVC9zIGlm
IHRoZSBkZXZpY2UgaXMgR2VuMSBvbmx5KS4KPiArCSAqLwo+ICsJcmVhZF9wb2xsX3RpbWVvdXQo
ZHdfcGNpZV9yZWFkd19kYmksIHN0YSwKPiArCQkJICBGSUVMRF9HRVQoUENJX0VYUF9MTktTVEFf
Q0xTLCBzdGEpID4gMSwKPiArCQkJICAxMDAwLCAyMCAqIFVTRUNfUEVSX01TRUMsIGZhbHNlLAo+
ICsJCQkgIHBjaSwgb2Zmc2V0ICsgUENJX0VYUF9MTktTVEEpOwo+ICt9Cj4gKwo+ICBzdGF0aWMg
aW50IGsxX3BjaWVfc3RhcnRfbGluayhzdHJ1Y3QgZHdfcGNpZSAqcGNpKQo+ICB7Cj4gIAlzdHJ1
Y3QgazFfcGNpZSAqazEgPSB0b19rMV9wY2llKHBjaSk7Cj4gQEAgLTIyNiw2ICsyNzIsOCBAQCBz
dGF0aWMgaW50IGsxX3BjaWVfc3RhcnRfbGluayhzdHJ1Y3QgZHdfcGNpZSAqcGNpKQo+ICAJdmFs
IHw9IFBDSUVfSU5URVJSVVBUX0VOOwo+ICAJd3JpdGVsX3JlbGF4ZWQodmFsLCBrMS0+bGluayAr
IEsxX1BIWV9BSEJfSVJRX0VOKTsKPiAgCj4gKwlrMV9wY2llX3NwZWVkX2NoYW5nZShwY2kpOwo+
ICsKPiAgCXJldHVybiAwOwo+ICB9Cj4gIAo+IAo+IGJhc2UtY29tbWl0OiA2NjI4ZTdkNGM2YjI1
YzhkMThmMTM0NWUzYTIwZDIxODI5YWFlN2U0Cj4gLS0gCj4gMi40Ny4zCj4gCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5n
IGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFk
ZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
