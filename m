Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80C27606A31D
	for <linux-riscv@archiver.kernel.org>; Tue,  8 Dec 2026 07:46:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XdjNl/bo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l8MKS0z8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VlWCP8LRn0jroncleVDbDCjFo48CdB31yoooGRz9kHM=; b=XdjNl/bo4EOU5Rj7dtZklY912t
	B/4x591Qsaj4yMrM0QFeCZTZcOZYwFVPnphOm1Ctg8koDkqwTanGXd+aXF0Mc0rFXVH0u/POC+qG1
	UxJpOcD9b/tshDaD1F5R0zGJG+uPmbKFbjSqADltT3k2iiGfDQYYb7gC2TwSPlPqMwKUallPRxvuN
	/nmnmth2ONtw6Vdjv5/5BROKYdiniVSYQOcvnASRUKCPqOY1QJScIeVFrp7NRpOxBCQEVZN2Q3w84
	7T5JU/pU8MiHSL14QTmK0TJZ2A7eFlA6jXAQu8QuDqh2tV6FxCSFCUUfPvQo13P7f+dOfr1TGQ88q
	EyJimtSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xapuQ-00000008QWO-1uwd;
	Tue, 08 Dec 2026 07:46:46 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xapuM-00000008QVs-0pPd
	for linux-riscv@lists.infradead.org;
	Tue, 08 Dec 2026 07:46:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4A1A4611B9;
	Tue,  8 Dec 2026 07:46:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40BE21F00936;
	Tue,  8 Dec 2026 07:46:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796716001;
	bh=b5/yG63yW5f3xn7P4lUFWHG4hMNqVLWUEDm/5KSJB4Q=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=l8MKS0z85PBLV0g62P78i33fJZivLxcZXdlD49T9qxrUS/2MmF+CdXNb6VRR0rty5
	 hlIWJLaSylMM5ZTa+WgVgZeFYACSjW6Gs+qTu6ZkZmkwgF6qfhro34ro46qU1yG7im
	 CvA4+GUc7I2eqIBZ3n3Zi305XnMY7Ma0+u4e0y0KHx1e4Vi/umV5Xb581nThY/lMiT
	 NQj9z9LBYrqnhyH5EuzzQFJW3c+8msMc8hnkq9ggtw/WryAczzocBm1QXzONn6yDEg
	 N+INN0jZajrzvy4Wk5Rvaj+1g6x4XtsugQNqnnWJBCHtI08Kp/a7DRJwPRoNoDbCcz
	 INaMbBOyGWXWw==
From: Thomas Gleixner <tglx@kernel.org>
To: =?utf-8?Q?V=C3=ADtor?= Hugo Silva <vitorhg20080@gmail.com>,
 linux-riscv@lists.infradead.org
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Radu Rendec <radu@rendec.net>
Subject: Re: [PATCH RFC 04/19] irqchip: Add Espressif ESP32-P4 CLIC support
In-Reply-To: <20261125233020.1380594-5-vitorhg20080@gmail.com>
References: <20261125233020.1380594-1-vitorhg20080@gmail.com>
 <20261125233020.1380594-5-vitorhg20080@gmail.com>
Date: Tue, 08 Dec 2026 08:46:37 +0100
Message-ID: <874icojjtu.ffs@fw13>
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
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBOb3YgMjUgMjAyNiBhdCAyMzozMCwgVsOtdG9yIEh1Z28gU2lsdmEgd3JvdGU6Cj4g
UmVnaXN0ZXIgYSBoaWVyYXJjaGljYWwgSVJRIGRvbWFpbiBmb3IgdGhlIEVTUDMyLVA0IENMSUMu
IEhhbmRsZQo+IHBlci1DUFUgc29mdHdhcmUgYW5kIHRpbWVyIGludGVycnVwdHMgYW5kIHN1cHBv
cnQgYWN0aXZlLWhpZ2ggbGV2ZWwKPiB0cmlnZ2VyaW5nIG9uIHRoZSAzMiBleHRlcm5hbCBpbnRl
cnJ1cHQgaW5wdXRzLgoKVGhpcyB0ZWxscyBfd2hhdF8gdGhlIHBhdGNoIGlzIGRvaW5nLCB3aGlj
aCBjYW4gYmUgc2VlbiBmcm9tIHRoZQpjb2RlLiBJdCBzaG91bGQgdGVsbCBzb21ldGhpbmcgYWJv
dXQgdGhlIGNoaXAgYW5kIHBvdGVudGlhbCBvZGRpdGllcyB0bwpsb29rIGZvci4KCj4gVGVzdGVk
IG9uIHRoZSBXYXZlc2hhcmUgRVNQMzItUDQtTW9kdWxlLURFVi1LSVQgaGFyZHdhcmUuCj4gVmVy
aWZpZWQgdGhhdCB0aGUgQ0xJQyBoYW5kbGVkIGxvY2FsIHRpbWVyIGludGVycnVwdHMgZnJvbSB0
aGUKPiBDTElOVCBhbmQgZXh0ZXJuYWwgaW50ZXJydXB0cyByb3V0ZWQgdGhyb3VnaCB0aGUgaW50
ZXJydXB0IG1hdHJpeC4KCldlIGFzc3VtZSB0aGF0IHRoaXMgdGVzdGVkIHdoZW4geW91IHN1Ym1p
dCBuZXcgY29kZS4gTm9ib2R5IGNhcmVzIHdoaWNoCmJvYXJkIHlvdSB1c2VkIGFuZCB3aGF0IHlv
dSB2ZXJpZmllZC4KCkFsc28gdGhpcyBpcyBtdW1ibGluZyBhYm91dCBhbiBpbnRlcnJ1cHQgbWF0
cml4LCBidXQgSSBjYW4ndCBmaW5kIGV2ZW4KdGhlIHdvcmQgbWF0cml4IGFueXdoZXJlIGluIHRo
ZSBjb2RlLgoKPiBBSSBhc3Npc3RlZCB3aXRoIGRyaXZlciBkZXZlbG9wbWVudCwgdmFsaWRhdGlv
biBhbmQgdGVzdGluZy4KClB1dCB0aGF0IGJlbG93IHRoZSAnLS0tJyBzZXBlcmF0b3IgCgo+IC0t
LSAvZGV2L251bGwKPiArKysgYi9kcml2ZXJzL2lycWNoaXAvaXJxLWVzcDMycDQtY2xpYy5jCj4g
QEAgLTAsMCArMSwxNzggQEAKPiArLy8gU1BEWC1MaWNlbnNlLUlkZW50aWZpZXI6IEdQTC0yLjAt
b25seQo+ICsvKgo+ICsgKiBFc3ByZXNzaWYgRVNQMzItUDQgQ29yZS1Mb2NhbCBJbnRlcnJ1cHQg
Q29udHJvbGxlcgo+ICsgKgo+ICsgKiBBdXRob3I6IFbDrXRvciBIdWdvIFNpbHZhIDx2aXRvcmhn
MjAwODBAZ21haWwuY29tPgo+ICsgKiBFU1AzMi1QNCBUZWNobmljYWwgUmVmZXJlbmNlIE1hbnVh
bCwgc2VjdGlvbiAyLjkuMiAoQ0xJQykKPiArICogaHR0cHM6Ly9kb2N1bWVudGF0aW9uLmVzcHJl
c3NpZi5jb20vZXNwMzItcDRfdGVjaG5pY2FsX3JlZmVyZW5jZV9tYW51YWxfZW4ucGRmCgpUaGlz
IGxpbmsgaXMgc3RhbGUgYnkgdGhlIHRpbWUgdGhlIHBhdGNoZXMgaGl0IG1haW5saW5lLiAKCj4g
K3N0YXRpYyBzdHJ1Y3QgaXJxX2RvbWFpbiAqZXNwMzJwNF9jbGljX2RvbWFpbiBfX3JvX2FmdGVy
X2luaXQ7CgpXaGF0J3MgdGhpcyBwb2ludGVyIGZvcj8gSXQncyBhc3NpZ25lZCBpbiBwcm9iZSgp
IGFuZCBub3RoaW5nIHVzZXMgaXQuCgo+ICtzdGF0aWMgaW50IGVzcDMycDRfY2xpY19kb21haW5f
YWxsb2Moc3RydWN0IGlycV9kb21haW4gKmRvbWFpbiwKPiArCQkJCSAgICAgdW5zaWduZWQgaW50
IHZpcnEsIHVuc2lnbmVkIGludCBucl9pcnFzLAo+ICsJCQkJICAgICB2b2lkICphcmcpCgpZb3Ug
aGF2ZSAxMDAgY2hhcmFjdGVycy4gR2V0IHJpZCBvZiB0aGUgbGluZSBicmVha3MgYXMgZmFyIGFz
IHBvc3NpYmxlLgoKPiArc3RhdGljIHZvaWQgZXNwMzJwNF9jbGljX2hhbmRsZV9pcnEoc3RydWN0
IHB0X3JlZ3MgKnJlZ3MpCj4gK3sKPiArCXVuc2lnbmVkIGxvbmcgaHdpcnEgPSByZWdzLT5jYXVz
ZSAmIH5DQVVTRV9JUlFfRkxBRzsKPiArCj4gKwlpZiAoZ2VuZXJpY19oYW5kbGVfZG9tYWluX2ly
cShlc3AzMnA0X2NsaWNfZG9tYWluLCBod2lycSkpCj4gKwkJcHJfd2Fybl9yYXRlbGltaXRlZCgi
RVNQMzItUDQgQ0xJQzogdW5oYW5kbGVkIElSUSAlbHVcbiIsIGh3aXJxKTsKClRoZSBpbnRlcnJ1
cHQgaXMgbm90IGhhbmRsZWQgYmVjYXVzZSBpdCBpcyBub3QgbWFwcGVkLiBTbyB0aGUgcHJfd2Fy
bigpCmlzIGZpbmUsIGJ1dCBzaG91bGRuJ3QgeW91IG1hc2sgaXQgYXMgaXQgbWlnaHQgY29tZSBi
YWNrIGZvcmV2ZXIgaWYgdW5tYXNrZWQuCgo+ICtzdGF0aWMgaW50IF9faW5pdCBlc3AzMnA0X2Ns
aWNfaW5pdChzdHJ1Y3QgZGV2aWNlX25vZGUgKm5vZGUsCj4gKwkJCQkgICAgc3RydWN0IGRldmlj
ZV9ub2RlICpwYXJlbnQpCj4gK3sKPiArCXN0cnVjdCBpcnFfZG9tYWluICpkb21haW47Cj4gKwl2
b2lkIF9faW9tZW0gKmJhc2U7Cj4gKwl1bnNpZ25lZCBpbnQgaHdpcnE7Cj4gKwlpbnQgcmV0Owo+
ICsKPiArCWJhc2UgPSBvZl9pb21hcChub2RlLCAwKTsKPiArCWlmICghYmFzZSkKPiArCQlyZXR1
cm4gLUVOT01FTTsKPiArCj4gKwlkb21haW4gPSBpcnFfZG9tYWluX2NyZWF0ZV9oaWVyYXJjaHko
TlVMTCwgMCwgQ0xJQ19OUl9JUlFTLAo+ICsJCQkJCSAgICAgb2ZfZndub2RlX2hhbmRsZShub2Rl
KSwKPiArCQkJCQkgICAgICZlc3AzMnA0X2NsaWNfZG9tYWluX29wcywgYmFzZSk7Cj4gKwlpZiAo
IWRvbWFpbikgewo+ICsJCXJldCA9IC1FTk9NRU07Cj4gKwkJZ290byBlcnJfdW5tYXA7Cj4gKwl9
Cj4gKwo+ICsJcmV0ID0gc2V0X2hhbmRsZV9pcnEoZXNwMzJwNF9jbGljX2hhbmRsZV9pcnEpOwo+
ICsJaWYgKHJldCkKPiArCQlnb3RvIGVycl9yZW1vdmVfZG9tYWluOwo+ICsKPiArCWVzcDMycDRf
Y2xpY19pbml0X2lycShiYXNlLCBJUlFfTV9TT0ZUKTsKPiArCWVzcDMycDRfY2xpY19pbml0X2ly
cShiYXNlLCBJUlFfTV9USU1FUik7Cj4gKwlmb3IgKGh3aXJxID0gQ0xJQ19GSVJTVF9FWFRfSVJR
OyBod2lycSA8IENMSUNfTlJfSVJRUzsgaHdpcnErKykKCiAgZm9yICh1bnNpZ25lZCBpbnQgaHdp
cnEgLi4uLikKICAKPiArCQllc3AzMnA0X2NsaWNfaW5pdF9pcnEoYmFzZSwgaHdpcnEpOwo+ICsK
ClRoYW5rcywKCiAgICAgICAgdGdseAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3Rz
LmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5m
by9saW51eC1yaXNjdgo=
