Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83E87606A31D
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 07:26:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=suQ6k6us;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=icenowy.me header.i=@icenowy.me header.a=rsa-sha256 header.s=zmail2 header.b=JWqpX2Kj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Cc:To:From:Subject:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=h85QDHMTzoBz3QMVm6YzWbEZVUiPoJVrQj6wvZbc59w=; b=suQ6k6us7WFraRo6+BKhefaJdM
	+kb4FGhW59oOYKEp+A/+lkoOEFecF79VzPg8ksz7RGMSxnYtGYt9Gr70wTms/91oPn3/XCF6FwFx/
	ocip5rmeX+M+KPD9vgwBKOkzH4QqRAauRpxzD8BuGmPPbiqPxG/EUc0um47vee2z7mTmu0aYSzzh8
	3kHpnUUSsbzIx04KDZ5sqalaJp1OIunD4149+OUX0vc3DAbM694Qq/j0nMkYTsSMDXAhWPalY+q+Q
	OiHqe8g0OLICjv2cd4aM9NM+Y6W/MTugUAU27xlgrhYuB2EZDuqOWG/W+5g77eNz74yUv5l86Sqep
	auv51C5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaT7U-00000004mAS-01RO;
	Mon, 07 Dec 2026 07:26:44 +0000
Received: from sender5-op-o15.zoho.com ([165.173.182.15])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaT7R-00000004mA6-2Za3
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 07:26:42 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1796628396; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=c7E7qHDjO/WqsRstn29r+3aj36una0HlIaBZga8HNAsd0ndu/47Tv8sGY1iH4iQiN+UA4MYz9rnP+udWWdgcCVcBdcrU7/HCj3qPmtOrU/39CZIbRTD+Lr5v/K5zZcBZChJNJWUHiaoA5kAEy9kVkhSd1QEMLxrFgA3Oj9PtjMc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796628396; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=1BKVkiXVGpxc4hqAOOSxEDJt8jw+MIf1fzPQq0Fwbec=; 
	b=FVOUxyIi7c1mPYMfC/gqBS0t1ly8SEeTx1oaF0o8mBAC0Ph3Dqf1pyj9TLKj27cYb77E+Pr1g1yTQJZnf+9RkkGsB+STJSxoofLn52zlzEFOxVphuN1h4QFRQIZFnU9o8YZhMUuCRLSUHX6K9s/xgN5V7aCw3RW0pDVJyOdm36M=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=icenowy.me;
	spf=pass  smtp.mailfrom=uwu@icenowy.me;
	dmarc=pass header.from=<uwu@icenowy.me>
DKIM-Signature: a=rsa-sha256; b=JWqpX2Kj9TXXCndLKp2Eb0iV6nnYyQili2BvOlgArMJXr9fntIDm0hWyCNNJ0sMF5XTnIpmBZQz2H/CcZBbU/vgMWkSzmV4//pXXsVlkojamPaPu1hchnNnUXrNqW3seu7iwuyaYXjeTYCIE2WOAT1taN24x6TJ2dDWTvwzf9q+OFg7NynaEqp7D6riZF/tvRFCjyWeKnDcin2WEfuYjUQDLNPiU1PiJYZQWm9kmya4731lc5hkW6SeeZTssiQ2O+Vxq3XBZ2KTjxvkclFrxvEOgsHMnkLlL4Y58S8VlK72mSgS3/NPSb5VF/mEgJemD605GIceOUyxTL9NEOaUG5g==; c=relaxed/relaxed; s=zmail2; d=icenowy.me; v=1; bh=1BKVkiXVGpxc4hqAOOSxEDJt8jw+MIf1fzPQq0Fwbec=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796628392913467.41235263305657;
	Sun, 6 Dec 2026 23:26:32 -0800 (PST)
Message-ID: <0d23a9f9a0cedbfce9f774c6db5517df3a83cdf8.camel@icenowy.me>
Subject: Re: [PATCH] dt-bindings: mailbox: th1520: add compatibles for other
 mboxes
From: Icenowy Zheng <uwu@icenowy.me>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, Fu Wei
	 <wefu@redhat.com>, Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring
	 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	 <conor+dt@kernel.org>, Michal Wilczynski <m.wilczynski@samsung.com>, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, Han Gao <gaohan@iscas.ac.cn>
Date: Mon, 07 Dec 2026 15:26:28 +0800
In-Reply-To: <21ba2ae5-743a-40c0-b047-e3e6189c9dfb@kernel.org>
References: <20261204-th1520-mbox-binding-other-mboxes-v1-1-4781f2658f52@iscas.ac.cn>
	 <179662345195.586375.8520878504877754859.b4-reply@b4>
	 <80d760386363bd5b68519484e9542538807b297b.camel@icenowy.me>
	 <21ba2ae5-743a-40c0-b047-e3e6189c9dfb@kernel.org>
User-Agent: Evolution 3.58.3 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ZohoMailClient: External
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_232641_734780_67C6E603 
X-CRM114-Status: GOOD (  17.66  )
X-Spam-Score: -2.1 (--)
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

5ZyoIDIwMjYtMTItMDfkuIDnmoQgMDg6MjQgKzAxMDDvvIxLcnp5c3p0b2YgS296bG93c2tp5YaZ
6YGT77yaCj4gT24gMDcvMTIvMjAyNiAwODoyMSwgSWNlbm93eSBaaGVuZyB3cm90ZToKPiA+IOWc
qCAyMDI2LTEyLTA35LiA55qEIDA3OjA0ICswMTAw77yMS3J6eXN6dG9mIEtvemxvd3NraeWGmemB
k++8mgo+ID4gPiBPbiAyMDI2LTEyLTA0IDE3OjMyICswODAwLCBJY2Vub3d5IFpoZW5nIHdyb3Rl
Ogo+ID4gPiA+IFRoZSBUSDE1MjAgbWFpbGJveCBoYXMgYSB3ZWlyZCBkZXNpZ246IGZvciB0aGUg
TnRoIG1haWxib3gsIHRoZSBvdmVyYWxsCj4gPiA+ID4gaW50ZXJydXB0IGNvbnRyb2wgcmVnaXN0
ZXJzIGlzIGluIHRoZSBOdGggNEsgcGFnZSwgYW5kIHRoZSBvdGhlciA0Swo+ID4gPiA+IHBhZ2Vz
IGFyZSAzIGluZGl2aWR1YWwgY2hhbm5lbHMsIHNvIG1haWxib3hlcyB3aXRoIGRpZmZlcmVudCBJ
RCBiZWhhdmUKPiA+ID4gPiBkaWZmZXJlbnRseS4KPiA+ID4gPiAKPiA+ID4gPiBBcyB0aGUgdXNl
ciBtYW51YWwgYXNzaWduZWQgbmFtZXMgZm9yIGFsbCBpbmRpdmlkdWFsIG1haWxib3hlcywgYWRk
Cj4gPiA+ID4gY29tcGF0aWJsZSBzdHJpbmdzIGZvciB0aGUgcHJldmlvdXNseSB1bnN1cHBvcnRl
ZCBtYWlsYm94IHdpdGggdGhlaXIKPiA+ID4gPiBuYW1lIGF0IHRoZSBlbmQgb2YgdGhlIGNvbXBh
dGlibGUgc3RyaW5nLiBUaGUgY3VycmVudGx5IHN1cHBvcnRlZCBmaXJzdAo+ID4gPiA+IG1haWxi
b3gsIGNhbGxlZCBDOTEwVCwgaGFzIGl0cyBjb21wYXRpYmxlIHN0cmluZyBrZXB0IHVuY2hhbmdl
ZCBmb3IKPiA+ID4gPiBjb21wYXRpYmlsaXR5Lgo+ID4gPiA+IAo+ID4gPiA+IFNpZ25lZC1vZmYt
Ynk6IEljZW5vd3kgWmhlbmcgPHpoZW5neGluZ2RhQGlzY2FzLmFjLmNuPgo+ID4gPiA+IC0tLQo+
ID4gPiA+ICBEb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvbWFpbGJveC90aGVhZCx0
aDE1MjAtbWJveC55YW1sIHwgNiArKysrKy0KPiA+ID4gPiAgMSBmaWxlIGNoYW5nZWQsIDUgaW5z
ZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQo+ID4gPiA+IAo+ID4gPiA+IGRpZmYgLS1naXQgYS9E
b2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvbWFpbGJveC90aGVhZCx0aDE1MjAtbWJv
eC55YW1sIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL21haWxib3gvdGhlYWQs
dGgxNTIwLW1ib3gueWFtbAo+ID4gPiA+IGluZGV4IDA5NzFmYjk3ODk2ZWYuLjJkNTQ4YWJlOGZk
NmYgMTAwNjQ0Cj4gPiA+ID4gLS0tIGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdz
L21haWxib3gvdGhlYWQsdGgxNTIwLW1ib3gueWFtbAo+ID4gPiA+ICsrKyBiL0RvY3VtZW50YXRp
b24vZGV2aWNldHJlZS9iaW5kaW5ncy9tYWlsYm94L3RoZWFkLHRoMTUyMC1tYm94LnlhbWwKPiA+
ID4gPiBAQCAtMTcsNyArMTcsMTEgQEAgbWFpbnRhaW5lcnM6Cj4gPiA+ID4gIAo+ID4gPiA+ICBw
cm9wZXJ0aWVzOgo+ID4gPiA+ICAgIGNvbXBhdGlibGU6Cj4gPiA+ID4gLSAgICBjb25zdDogdGhl
YWQsdGgxNTIwLW1ib3gKPiA+ID4gPiArICAgIGVudW06Cj4gPiA+ID4gKyAgICAgIC0gdGhlYWQs
dGgxNTIwLW1ib3ggIyBDOTEwVAo+ID4gPiA+ICsgICAgICAtIHRoZWFkLHRoMTUyMC1tYm94LWU5
MDIKPiA+ID4gPiArICAgICAgLSB0aGVhZCx0aDE1MjAtbWJveC1jOTA2Cj4gPiA+ID4gKyAgICAg
IC0gdGhlYWQsdGgxNTIwLW1ib3gtYzkxMHIKPiA+ID4gCj4gPiA+IE1pc3NpbmcgdXNlcnMsIHNv
IHRoaXMgcGF0Y2ggaXMgcmVkdW5kYW50L3BvaW50bGVzcy4gU2VlIGFsc28KPiA+ID4gcmVxdWly
ZW1lbnRzIG1lbnRpb25lZCBpbiBzdWJtaXR0aW5nIHBhdGNoZXMgaW4gRFQuCj4gPiAKPiA+IEJU
VyBJIHNlZSBub3RoaW5nIHJlcXVpcmluZyBhIG1haW5saW5lZCB1c2VyIHdoZW4gc3VibWl0dGlu
ZyBEVCBiaW5kaW5ncywKPiA+IGF0IGxlYXN0IGluIERvY3VtZW50YXRpb24vZGV2aWNldHJlZS9i
aW5kaW5ncy9zdWJtaXR0aW5nLXBhdGNoZXMucnN0IC4KPiAKPiBIbT8gVGhlcmUgaXMgZXhhY3Qg
cGFyYWdyYXBoIC0gcG9pbnQgOC4KCldlbGwsICJ0aGVhZCx0aDE1MjAtbWJveCIgaXMgbWF0Y2hl
ZCBieSBkcml2ZXJzL21haWxib3gvbWFpbGJveC10aDE1MjAuYyAuCgpJJ20gZG9jdW1lbnRpbmcg
b3RoZXIgbWFpbGJveGVzIHRoYXQgaXMgcHJhY3RpY2FsbHkgaW5jb21wYXRpYmxlIHdpdGggdGhp
cwpvbmUgaW4gdGhpcyBwYXRjaC4KClRoYW5rcywKSWNlbm93eQoKPiAKPiBCZXN0IHJlZ2FyZHMs
Cj4gS3J6eXN6dG9mCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFk
Lm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJp
c2N2Cg==
