Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 322FD606A31D
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 07:18:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SlbxQfXB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k34uCfCv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9Vg7iMVre7W0+lC+xu7eMfY2z8pXxzUsvzlKNRxlhP4=; b=SlbxQfXBvhlhGcZeTcUopI22ni
	2SYyin1Ptalc3ESqJRSbs0E1L+PiZcpMcnLxntXgFW992yo0HA0Bb9aiFo+mTQ1qkNwkqhqnIXVzX
	lovc2oUR7HRd7CbUL4r8DmxeWXwSfP1SRb4iz05f1h7NliDuAw2CmA0eSMUlkOxbCYG+a/vgOEkrC
	14pom1RDvKu20ZKzM4rfP5HDxKzjKdJdEzbj4/pq3APhq46sqS77XlY3sWf80TzMjuLPYUGQsMuE4
	hbORTPtHwxhESL39YDzPkwWdpOco/WkNxACTsbf5ZPDHz1KZXDX4scDsgnWAlBo0Jrj6g1NdTdF2O
	tcmwA75Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBwi-0000000B3Kw-2Zlr;
	Wed, 09 Dec 2026 07:18:36 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBbg-0000000B13y-3sHc
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 06:57:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BEEED6021C;
	Wed,  9 Dec 2026 06:56:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC6011F00A1C;
	Wed,  9 Dec 2026 06:56:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796799411;
	bh=OcYFxeqNb572QZHkaXRgRMe7/RGKqL29OBRLaHmrI3E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=k34uCfCvY8ot5BFNqaGCKyAOgdrm51pho78iOsdVbOHlJhO8vX1HEbT+XlI5zFxmR
	 KatCC9IhTAqcKOixgbONiBHJgHJRkl1BoJnpAG4K8HceNTfXSJHkk8T1FhnBf3H6e2
	 ltegC6mYkVJAIXrlS9y7aqNQivOydCLIYSmhUrUkAawJBZxT7uh21DaNTmXXRYEe3b
	 GOveOI7y5FgEkALeLi4i4H0uhNWm7F+zzX8Q8UO5XPWtmoJ48lUSG4IIxDstkbmFkZ
	 3XFc3/xyMKRBnw8CN+F14KT/G5P1WQWrlEvMFTXCTZn8BmCmDmsGyrhCDmEAMYsJth
	 ElDM8fVPdwb2g==
Date: Wed, 9 Dec 2026 06:56:44 +0000
From: Yixun Lan <dlan@kernel.org>
To: Stefan =?utf-8?B?RMO2c2luZ2Vy?= <stefandoesinger@gmail.com>
Subject: Re: [PATCH] pmdomain: core: connect consumer with supplier via
 device link
Message-ID: <20261209065644-GKB92780@kernel.org>
References: <20261112-01-pm-device-link-v1-1-8932e0862378@kernel.org>
 <GeX11p9TRk6WFUNHgqnoWg@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <GeX11p9TRk6WFUNHgqnoWg@gmail.com>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Cc: Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Troy Mitchell <troy.mitchell@linux.spacemit.com>, Paul Walmsley <pjw@kernel.org>, spacemit@lists.linux.dev, linux-riscv@lists.infradead.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgU3RlZmFuLAoKT24gMjI6MzMgVHVlIDAxIERlYyAgICAgLCBTdGVmYW4gRMO2c2luZ2VyIHdy
b3RlOgo+IEhpLAo+IAo+IEFtIERvbm5lcnN0YWcsIDEyLiBOb3ZlbWJlciAyMDI2LCAxMDo0NTo0
MyBPc3RhZnJpa2FuaXNjaGUgWmVpdCBzY2hyaWViIFlpeHVuIAo+IExhbjoKPiA+IENvbm5lY3Qg
ZG93bnN0cmVhbSBQb3dlciBEb21haW4gY29uc3VtZXIgd2l0aCB0aGUgc3VwcGxpZXIgdGhyb3Vn
aAo+ID4gdGhlIGRldmljZSBsaW5rIEFQSSwgU28gd2hlbiB0aGUgcG1kb21haW4gZHJpdmVyIGlz
IHVubG9hZGVkIG9yIHVuYmluZGVkLAo+ID4gdGhlIGNvbnN1bWVyIGNhbiBiZSBhdXRvbWF0aWNh
bGx5IG5vdGlmaWVkIGFuZCBwdXJnZWQgZ3JhY2VmdWxseS4KPiAKPiBJIHJhbiBpbnRvIHRoZSBz
YW1lIGlzc3VlIHdpdGggdGhlIHp4Mjk3NTIwdjMgcG1kb21haW4gZHJpdmVyIEkgc3VibWl0dGVk
IFswXS4KPiAKTm8sIGl0J3Mgbm90IHRoZSBzYW1lIGlzc3VlLi4KClRoZSBwcm9ibGVtIEknbSBm
YWNpbmcgaXMgdGhlIHBtZG9tYWluIGFjdCBhcyBhIHByb3ZpZGVyIGFuZCB0aGUgb3RoZXIgZGV2
aWNlcywKbGlrZSBHUFUsIERpc3BsYXkgYXMgY29uc3VtZXIuIFdoaWxlIHlvdXIgY2FzZSBoZXJl
IGlzIHBhcmVudC9jaGlsZCByZWxhdGlvbnNoaXAsCnRoZSBwbWRvbWFpbiBhY3QgYXMgYSBjb25z
dW1lci4uCgo+IFRoZSBpc3N1ZSBoYXBwZW5zIHdoZW4gdGhlIHBtIGRvbWFpbiBkZXZpY2UgaXMg
YW4gTUZEIGNoaWxkIHJlZ2lzdGVyZWQgd2l0aCAKPiBtZmRfYWRkX2RldmljZXMoKSBhbmQgdGhl
ICNwb3dlci1kb21haW4tY2VsbHMgcm9sbGVkIGludG8gdGhlIE1GRCBwYXJlbnQncyBEVFMgCj4g
bm9kZS4gSW4gdGhpcyBjYXNlIGZyb20gdGhlIERUUydzIHBvaW50IG9mIHZpZXcgdGhlIHByb3Zp
ZGVyIGlzIHRoZSBNRkQgCj4gcGFyZW50LCB3aGVyZWFzIHRoZSBydW50aW1lIHByb3ZpZGVyIGlz
IHRoZSBNRkQgY2hpbGQuCj4gCllvdXIgY2FzZSBoZXJlIGlzIHZlcnkgc2ltaWxhciB0byBUcm95
J3MgY29tbWVudCB3aGljaCByYWlzZWQgaW4gdGhpcyBzYW1lIHRocmVhZAppbXgtcGdjIHBvd2Vy
IGRvbWFpbiBkZXZpY2UgaXMgYSBjaGlsZCBvZiBpbXgtZ3BjIGNvbnRyb2xsZXIgcGxhdGZvcm0g
ZGV2aWNlLgoKPiBMaW5raW5nIHRoZSBjb25zdW1lciB0byB0aGUgTUZEIGNoaWxkIHRoYXQgYWN0
dWFsbHkgcHJvdmlkZXMgdGhlIHBtZG9tYWluIAo+IG1ha2VzIHN1cmUgdGhhdCB0aGUgY29uc3Vt
ZXIgZ2V0cyB1bmJvdW5kIHdoZW4gdGhlIE1GRCBjaGlsZCBnZXRzIHVuYm91bmQuCj4gCkkgdGhp
bmsgYm90aCBjYXNlIHNob3VsZCBtYWludGFpbiBpdHMgb3duIGRldmljZSBsaW5rIHNlcGFyYXRl
bHkuCgpTdGVmYW4sIGNhbiB5b3UgY29uZmlybSB0aGF0IHRoZSBwYXRjaCBJIHN1Ym1pdHRlZCBo
ZXJlIHdpbGwgX05PVF8gCnNvbHZlIHlvdXIgcHJvYmxlbSwgSSB0aGluayBpdCdzIHR3byBkaWZm
ZXJlbnQgaXNzdWVzLgoKPiBXaHkgbm90IG1ha2UgdGhlIHBtZG9tYWluIGNoaWxkIGEgRFRTIG5v
ZGU/IHdyaXRpbmctYmluZGluZ3MucnN0IGV4cGxpY2l0bHkgCj4gZGlzY291cmFnZXMgaXQ6Cj4g
Cj4gPiAtIERPTidUIGNyZWF0ZSBub2RlcyBqdXN0IGZvciB0aGUgc2FrZSBvZiBpbnN0YW50aWF0
aW5nIGRyaXZlcnMuIE11bHRpLQo+ID4gZnVuY3Rpb24gZGV2aWNlcyBvbmx5IG5lZWQgY2hpbGQg
bm9kZXMgd2hlbiB0aGUgY2hpbGQgbm9kZXMgaGF2ZSB0aGVpciBvd24KPiA+IERUIHJlc291cmNl
cy4gQSBzaW5nbGUgbm9kZSBjYW4gYmUgbXVsdGlwbGUgcHJvdmlkZXJzIChlLmcuIGNsb2NrcyBh
bmQKPiA+IHJlc2V0cykuCj4gCj4gSW4gbXkgY2FzZSBLcnp5c3p0b2YgS296bG93c2tpIHJlaXRl
cmF0ZWQgdGhhdCBpbiBbMV0uCj4gCj4gVGhlIGNsayBzdWJzeXN0ZW0gdGFrZXMgZXh0cmEgY2Fy
ZSB0byBoYW5kbGUgcHJvdmlkZXIgcmVnaXN0cmF0aW9uIGZyb20gYSBNRkQgCj4gY2hpbGQgLSBz
ZWUgZGV2X29yX3BhcmVudF9vZl9ub2RlKCkuCj4gCj4gSSBkb24ndCBkZWVwbHkgY2FyZSBhYm91
dCBiZWluZyBhYmxlIHRvIHVuYmluZCBteSBwbWRvbWFpbiBkcml2ZXIgYW5kL29yIGJ1aWxkIAo+
IGl0IGFzIG1vZHVsZSBhbmQgdW5sb2FkIGl0LiBJIGltcGxlbWVudGVkIGl0IGJlY2F1c2UgQnJp
YW4gTWFzbmV5IGFza2VkIG1lIHRvIAo+IGJ1aWxkIHRoZSBjbGsgZHJpdmVycyB0aGlzIHdheVsy
XS4gT24gbXkgaGFyZHdhcmUgdGhlIHBtZG9tYWluIGlzIGVhc3kgdG8gc2h1dCAKPiBkb3duIHdp
dGhvdXQgY3Jhc2hpbmcvcG93ZXJpbmcgb2ZmIHRoZSBib2FyZCwgc28gSSBtaWdodCBhcyB3ZWxs
LiBBbmQgdG8gbWUgCj4gYmVpbmcgYWJsZSB0byB1bndpbmQgYSBkZXZpY2UgcmVnaXN0cmF0aW9u
IGlzIGEgZ29vZCBjaGVjayB0aGF0IHRoZSBkZXZpY2UgCj4gcmVnaXN0cmF0aW9uIGl0c2VsZiBp
cyBidWlsdCB0aGUgcmlnaHQgd2F5Lgo+IAo+IENoZWVycywKPiBTdGVmYW4KPiAKPiAwOiBodHRw
czovL2xvcmUua2VybmVsLm9yZy9saW51eC1hcm0ta2VybmVsLzIwMjYxMTIwLXp4Mjl1c2ItdjEt
My1iMDQzMzI1OGU1MWJAZ21haWwuY29tLwo+IDE6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2xp
bnV4LWFybS1rZXJuZWwvMjAyNjA3MTctdW5jb3ZlcmVkLWZlYXRoZXJlZC1ncm91bmRob2ctZWFi
MTZlQHF1b2xsLwo+IDI6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2xpbnV4LWFybS1rZXJuZWwv
YW5QRC1JOUdEeU9aU0RPN0ByZWRoYXQuY29tLwoKCgotLSAKWWl4dW4gTGFuIChkbGFuKQoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3Yg
bWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3Rz
LmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
