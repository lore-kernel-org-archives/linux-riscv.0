Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 969E3606A681
	for <linux-riscv@archiver.kernel.org>; Tue,  8 Dec 2026 08:58:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JvE98TQl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kyFyViOG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EzeoS+TKBFyjCltZPG/1efed+ELjmyDjCOmjV/5vlgs=; b=JvE98TQlWJHP9moCnLnRHgVucy
	UB87OV/77lWveed6xAzt4s9pDITR8PJ4CLy5fOpLD8omkn+I+mSz4+Dvm20HsIBFHucV5Gw9+W2A5
	TUpaLp/QSlqA/54RoOy3h7xv/xk70eqE3KlLOSSgDZcAWDEDojbam6D8iHZID9OzpHeBvgddKJa6y
	6p/pljf0A1ZSk/isfMKmyoCwKQNeHsgMN2ln1ZmhTyuQpTgrOcXSjjkoOoEwyCczFTqhfl3CT/qL+
	38O5e+784qsWNp3539cuTUmNBLXjOzo7IQlPTghp10cnZ95slO8MOlurPrKLI0JvqTzpt2c7FDfK7
	EP+C9HEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xar1e-00000008ZNN-1ABN;
	Tue, 08 Dec 2026 08:58:18 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xar1d-00000008ZND-0O5x
	for linux-riscv@lists.infradead.org;
	Tue, 08 Dec 2026 08:58:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3395043BD8;
	Tue,  8 Dec 2026 08:58:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 604B21F0092B;
	Tue,  8 Dec 2026 08:58:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796720296;
	bh=FCie8gBYNFbuELIOLihJmjMARRc/0w4lZLwv5x7lGgw=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=kyFyViOG78HiXW0H3LMYQTM6z+CXD10saKdWm3qb0PiwqSdfKuIbcE33jVZLYhf77
	 C//dppUQTOCp8aGzdQ+72WPqlejkdASqIDNxgQ+3wMI4KgUcdC7iTKkyhygLRHAWCP
	 p+Jb0CnyTZDyvjzcsqnuasZtQdQoheD4Is7piEPog4RhmCT/VQQ5IwevpUPCMkuRsJ
	 G6UNDG3tmpWvffxrVSeSS7Ec6I/itHPBtUiVPNrqKmOokqRkzi9dh8PYPIjQe092iV
	 i9kfaCWNUaNaNNPhKZE9y/n+Gveq5eZOIXJXOax8Ob4k8grdq5mXrPDUfyRl1LiCYg
	 IVRTgFR02ct3Q==
From: Thomas Gleixner <tglx@kernel.org>
To: =?utf-8?Q?V=C3=ADtor?= Hugo Silva <vitorhg20080@gmail.com>,
 linux-riscv@lists.infradead.org
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Radu Rendec <radu@rendec.net>
Subject: Re: [PATCH RFC 06/19] irqchip: Add Espressif ESP32-P4 interrupt
 matrix support
In-Reply-To: <20261125233020.1380594-7-vitorhg20080@gmail.com>
References: <20261125233020.1380594-1-vitorhg20080@gmail.com>
 <20261125233020.1380594-7-vitorhg20080@gmail.com>
Date: Tue, 08 Dec 2026 09:58:12 +0100
Message-ID: <871p7sjgij.ffs@fw13>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBOb3YgMjUgMjAyNiBhdCAyMzozMCwgVsOtdG9yIEh1Z28gU2lsdmEgd3JvdGU6Cj4g
UmVnaXN0ZXIgYSBjaGlsZCBJUlEgZG9tYWluIGZvciB0aGUgRVNQMzItUDQgaW50ZXJydXB0IG1h
dHJpeC4KCkknbSBub3Qgc2VpbmcgbXVjaCBvZiBhIG1hdHJpeCBoZXJlLiBUaGF0IHRoaW5nIGlz
IGFuIGludGVycnVwdCByb3V0ZXIsCm5vPwoKPiBBbGxvY2F0ZSBhIENMSUMgZXh0ZXJuYWwgaW50
ZXJydXB0IGlucHV0IGZvciBlYWNoIHBlcmlwaGVyYWwgaW50ZXJydXB0Cj4gYW5kIHByb2dyYW0g
dGhlIHJvdXRlIHdoZW4gdGhlIGludGVycnVwdCBpcyBhY3RpdmF0ZWQuIFN1cHBvcnQKPiBhY3Rp
dmUtaGlnaCBsZXZlbCBpbnRlcnJ1cHRzIGZvciBzb3VyY2UgbnVtYmVycyAwIHRocm91Z2ggMTI3
LgoKU2VlIHByZXZpb3VzIHJlcGx5LiBFeHBsYWluIHdoYXQgdGhpcyBtYXRyaXggdGhpbmcgaXMg
YWJvdXQgYW5kIG5vdAp3aGljaCBpbXBsZW1lbnRhdGlvbiBkZXRhaWxzIHRvIHVzZWQuCgo+ICsj
ZGVmaW5lIENMSUNfRklSU1RfRVhUX0lSUQkxNgoKSSd2ZSBzZWVuIHRoaXMgZGVmaW5lIGluIHRo
ZSBvdGhlciBkcml2ZXIgYWxyZWFkeS4gCgo+ICsjZGVmaW5lIENMSUNfTEFTVF9FWFRfSVJRCTQ3
Cgp3aGljaCBkZWZpbmVzIENMSUNfTlJfSVJRUyA0OCAKCk9oIHdlbGwuCgo+ICtzdGF0aWMgY29u
c3Qgc3RydWN0IGlycV9jaGlwIGVzcDMycDRfaW50bXR4X2NoaXAgPSB7Cj4gKwkubmFtZQkJPSAi
RVNQMzItUDQgaW50ZXJydXB0IG1hdHJpeCIsCgpObyBzcGFjZXMgaW4gdGhlIGNoaXAgbmFtZS4g
VGhhdCBjb25mdXNlcyBwYXJzZXJzLgoKPiArCS5pcnFfbWFzawk9IGlycV9jaGlwX21hc2tfcGFy
ZW50LAo+ICsJLmlycV91bm1hc2sJPSBpcnFfY2hpcF91bm1hc2tfcGFyZW50LAo+ICsJLmlycV9z
ZXRfdHlwZQk9IGlycV9jaGlwX3NldF90eXBlX3BhcmVudCwKPiArfTsKPiArCj4gK3N0YXRpYyBp
bnQgZXNwMzJwNF9pbnRtdHhfZG9tYWluX2FsbG9jKHN0cnVjdCBpcnFfZG9tYWluICpkb21haW4s
Cj4gKwkJCQkgICAgICAgdW5zaWduZWQgaW50IHZpcnEsIHVuc2lnbmVkIGludCBucl9pcnFzLAo+
ICsJCQkJICAgICAgIHZvaWQgKmFyZykKPiArewo+ICsJc3RydWN0IGlycV9md3NwZWMgKmZ3c3Bl
YyA9IGFyZzsKPiArCXN0cnVjdCBpcnFfZndzcGVjIHBhcmVudF9md3NwZWMgPSB7Cj4gKwkJLmZ3
bm9kZSA9IGRvbWFpbi0+cGFyZW50LT5md25vZGUsCj4gKwkJLnBhcmFtX2NvdW50ID0gMiwKPiAr
CQkucGFyYW1bMV0gPSBJUlFfVFlQRV9MRVZFTF9ISUdILAo+ICsJfTsKPiArCXVuc2lnbmVkIGlu
dCBjbGljX2lycTsKPiArCWludCByZXQ7Cj4gKwo+ICsJaWYgKG5yX2lycXMgIT0gMSB8fCAhZndz
cGVjIHx8IGZ3c3BlYy0+cGFyYW1fY291bnQgIT0gMikKPiArCQlyZXR1cm4gLUVJTlZBTDsKPiAr
CWlmIChmd3NwZWMtPnBhcmFtWzBdID49IElOVE1UWF9OUl9NQVBfUkVHUyB8fAo+ICsJICAgIGZ3
c3BlYy0+cGFyYW1bMV0gIT0gSVJRX1RZUEVfTEVWRUxfSElHSCkKPiArCQlyZXR1cm4gLUVJTlZB
TDsKPiArCj4gKwkvKiBUaGUgSVJRIGRvbWFpbiBjb3JlIHNlcmlhbGl6ZXMgYWxsb2NhdGlvbiBh
Y3Jvc3MgdGhlIGhpZXJhcmNoeS4gKi8KPiArCWZvciAoY2xpY19pcnEgPSBDTElDX0ZJUlNUX0VY
VF9JUlE7IGNsaWNfaXJxIDw9IENMSUNfTEFTVF9FWFRfSVJROwo+ICsJICAgICBjbGljX2lycSsr
KSB7Cj4gKwkJaWYgKCFpcnFfZmluZF9tYXBwaW5nKGRvbWFpbi0+cGFyZW50LCBjbGljX2lycSkp
Cj4gKwkJCWJyZWFrOwo+ICsJfQo+ICsJaWYgKGNsaWNfaXJxID4gQ0xJQ19MQVNUX0VYVF9JUlEp
Cj4gKwkJcmV0dXJuIC1FTk9TUEM7CgpZb3UgZ2V0IGNyZWF0aXZpdHkgcG9pbnRzIGhlcmUsIGJ1
dCBzZXJpb3VzbHk/CgpUaGUgd2hvbGUgcG9pbnQgb2YgaGllcmFyY2hpY2FsIGRvbWFpbnMgaXMg
dGhhdCB0aGUgY2hpbGQgbGV0cyB0aGUKcGFyZW50IGRvbWFpbihzKSBkZWFsIHdpdGggYW4gYWxs
b2NhdGlvbiByZXF1ZXN0IGFuZCBsZXQgdGhhdCBmYWlsIHdoZW4KaXQgY2FuJ3QgYmUgZ3JhbnRl
ZC4KCllvdXIgb3ZlcmFsbCBkZXNpZ24gaXMgZmxhd2VkIGJlY2F1c2UgeW91IG1ha2UgdGhlIENM
SUMgZG9tYWluIGEgbWl4IG9mCmhhbmRsaW5nIHRoZSBmaXhlZCBwZXIgQ1BVIGludGVycnVwdHMg
KDAgLi4gQ0xJQ19GSVJTVF9FWFRfSVJRIC0gMSkKZGlyZWN0bHkgYW5kIGF0IHRoZSBzYW1lIHRp
bWUgaGFuZGxlIGR5bmFtaWMgYWxsb2NhdGlvbnMgZm9yIHRoZQpleHRlcm5hbCBpbnRlcnJ1cHRz
IHdoaWNoIGNvbWUgdGhyb3VnaCB0aGUgcm91dGVyLgoKSW5zdGVhZCBvZiBkb2luZyB0aGlzIGFs
bCBpbiBvbmUgbWFnaWMsIHdoaWNoIHJlcXVpcmVzIHlvdSB0byBkbyB0aGVzZQp3b3JrYXJvdW5k
cywgc2VwZXJhdGUgdGhlIHBlciBDUFUgaW50ZXJydXB0cyBvdXQgaW50byB0aGVpciBvd24gZG9t
YWluCndoaWNoIHNpdHMgb24gdG9wIG9mIHRoZSBDTElDIHJvb3QgZG9tYWluLgoKICAgICAgICAg
ICAgICB8IC0tIFtQRVJDUFVdCiAgICAgIFtDTElDXS0tfAogICAgICAgICAgICAgIHwgLS0gW0VY
VElOVF0KClRoZSBQRVJDUFUgYW5kIHRoZSBFWFRJTlQgZG9tYWlucyBhcmUgdGhvc2Ugd2hpY2gg
YXJlIGV4cG9zZWQgdmlhIE9GIGZvcgptYXBwaW5ncy4KClRoZW4gYWxsb2NhdGlvbnMgYmVjb21l
OgoKcGVyY3B1X2FsbG9jKCkKICAgICAgICBpZiAoZndzcGVjLT5wYXJhbVswXSA+PSBGSVJTVF9F
WFRfSVJRKQogICAgICAgIAlyZXR1cm4gLUVJTlZBTDsKCiAgICAgICAgc2V0X3BlcmNwdSgpOwog
ICAgICAgIHNldF9od2lycV9hbmRfY2hpcCgpOwoKCWFsbG9jLnBhcmFtWzBdID0gZndzcGVjLT5w
YXJhbVswXTsKICAgICAgICBhbGxvYy5wYXJhbV9jb3VudCA9IDE7CglyZXR1cm4gaXJxX2RvbWFp
bl9hbGxvY19pcnFzX3BhcmVudCguLi4sICZhbGxvYyk7CgpleHRpbnRfYWxsb2MoKQogICAgICAg
IGlmIChmd3NwZWMtPnBhcmFtWzBdIC4uLikKICAgICAgICAJcmV0dXJuIC1FSU5WQUw7CgogICAg
ICAgIHNldF9od2lycV9hbmRfY2hpcCgpOwoKCWFsbG9jLnBhcmFtWzBdID0gQ0xJQ19BTExPQ19E
WU47CiAgICAgICAgYWxsb2MucGFyYW1fY291bnQgPSAxOwoJcmV0dXJuIGlycV9kb21haW5fYWxs
b2NfaXJxc19wYXJlbnQoLi4uLCAmYWxsb2MpOwoKY2xpY19hbGxvYygpCiAgICAgICAgaWYgKGZ3
c3BlYy0+cGFyYW1bMF0gPCBGSVJTVF9FWFRfSVJRKSB7CiAgICAgICAgICAgICAgICBzZXRfZG9t
YWluX2luZm8oKTsKICAgICAgICAgICAgICAgIHJldHVybiAwOwogICAgICAgIH0KICAgICAgICBp
ZiAoZndzcGVjLT5wYXJhbVswXSAhPSBEWU4pCiAgICAgICAgCXJldHVybiAtRUlOVkFMOwoKCWNs
ZCA9IGRvbWFpbi0+aG9zdF9kYXRhOwogICAgICAgIGh3aXJxID0gZmluZF9maXJzdF96ZXJvX2Jp
dChjbGQtPmV4aW50cywgTlVNX0VYVCk7CiAgICAgICAgaWYgKGh3aXJxID49IE5VTV9FWFQpCiAg
ICAgICAgCXJldHVybiAtRU5PU1BDOwogICAgICAgIHNldF9iaXQoaHdpcnEsIGNsZC0+ZXh0aW50
cyk7CiAgICAgICAgc2V0X2RvbWFpbl9pbmZvKC4uLik7CiAgICAgICAgcmV0dXJuIDA7CgpPciB3
aGF0ZXZlciBmd3NwZWMgcGFyYW0gcHJvdG9jb2wgeW91IGRlZmluZSBoZXJlIHRvIGNvbW11bmlj
YXRlIGJldHdlZW4KcGVyY3B1L2V4aW50IGFuZCBjbGljIGRvbWFpbnMgYW5kIGFsbCB0aGVzZSBo
YWNrcyBnbyBtYWdpY2FsbHkgYXdheS4KCk5vPwoKVGhhbmtzLAoKICAgICAgICB0Z2x4CgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBt
YWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMu
aW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
