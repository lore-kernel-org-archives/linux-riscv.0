Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDDA1606A334
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 06:21:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gNTwQcd/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=icenowy.me header.i=@icenowy.me header.a=rsa-sha256 header.s=zmail2 header.b=acjifo4w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Cc:To:From:Subject:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=obGqSUjpJxq3RFmpruH8cfx/o8Ag+riVyEcT7I8LfOM=; b=gNTwQcd/ZMW5xDEkDExCefPtuP
	DGiiiDesZJ187DtpFP+AIwbuDEb1C8ttGrrXw4j/lFNxVizPjo36O9z1FFScfss5iZ/nF6Uu9DYgE
	zCnhjh9fYs8XIcf0u90v4qT7gh/pq+8Fzg0iYL8g92EsciMfmYHvhb+wBchWiwu6tVuGh+nhYSOp1
	Y4lBGy4iObVsPPMEAhaAWxJeB8dJXu1Oy0vcXFQmQtI+qYl0oAEE6aFeD+9DwQY9MNgnVMvsacRRf
	m/GLlbczcNRCOPuxMEkuiztb3fH0vLbnWYX6OTuPb1tSb+yqIdpSZMzsd+jf5Q++fjGxypHyaRoYl
	zUVkmqPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaS6T-00000004hSJ-3rfD;
	Mon, 07 Dec 2026 06:21:39 +0000
Received: from sender6-op-o15.zoho.com ([165.173.180.15])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaS6Q-00000004hRW-3nRe
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 06:21:36 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1796624488; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=RNk5lzva/OJK4QAOM1wt4pHfb9KoID6uvWQn7lXxz8c8/BdH2ixBphmaILVFXD+aK0u2qFl1kpfQmDtQVkgCu9jx0P+aURG5aZN6X0gHkeePQ5E5/6hgauZ8uDaSpbW4vCjkUZdV98IsJHy6250ms0GFoEcEp+1zrN0p16Sd2T4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796624488; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=k+Oye30djm6Xllwo6RUQeQcbhMnCz5uEzKqDc1kIkHQ=; 
	b=IWpj7NPiPGEeoNPLfTTua6JcvObovbvJ5o85AE7GJfCb1j+CdPdix1nIOdgmHakeTyDB+x5Tm4cNmMj2B9IaN6gPu3hLOaVHiSr3PmMm7d3Wu5z2AKkJepDiYj1KBnlPTf1+bCxRH5ow2EAuGh63/q5WVk4lymrPRiTstnx+Y28=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=icenowy.me;
	spf=pass  smtp.mailfrom=uwu@icenowy.me;
	dmarc=pass header.from=<uwu@icenowy.me>
DKIM-Signature: a=rsa-sha256; b=acjifo4wDtqs2edkvx5GnjtpI7E3KQrbIPbubesp+co6tRLnK1f/l1HJ59mchb7EpAIwA4OdUYPO4ujUWFO+8kCqQSX27N0bbOioyWncE2BosYUxJ5vyfju4phi7FCk4mvlwvFLx7ZoS7W63/ySA8wMs3hDdB5fwB7S7bnomBVfS9P2wKFhzZvpUxVkWjSGw4fWXktQf2n1LRKMtMoWK6DJVzEYXFGedzRYRhfkdK3SVc57EIlhdW5rCjkxMzMvwDfVTInuOAqEB7VUc/U5EJggr0JET9fk0b2KD+vXeLLSEQmMEWor7+OVgcs8bHNYgRn+6reK0ix0oNGu6AyVDUg==; c=relaxed/relaxed; s=zmail2; d=icenowy.me; v=1; bh=k+Oye30djm6Xllwo6RUQeQcbhMnCz5uEzKqDc1kIkHQ=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796624485750577.689708428772;
	Sun, 6 Dec 2026 22:21:25 -0800 (PST)
Message-ID: <e07e2e38c2a91e17a1c6ea76c6b3287f84356b98.camel@icenowy.me>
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
Date: Mon, 07 Dec 2026 14:21:20 +0800
In-Reply-To: <179662345195.586375.8520878504877754859.b4-reply@b4>
References: <20261204-th1520-mbox-binding-other-mboxes-v1-1-4781f2658f52@iscas.ac.cn>
	 <179662345195.586375.8520878504877754859.b4-reply@b4>
User-Agent: Evolution 3.58.3 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ZohoMailClient: External
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_222135_039224_270FC820 
X-CRM114-Status: GOOD (  16.55  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

5ZyoIDIwMjYtMTItMDfkuIDnmoQgMDc6MDQgKzAxMDDvvIxLcnp5c3p0b2YgS296bG93c2tp5YaZ
6YGT77yaCj4gT24gMjAyNi0xMi0wNCAxNzozMiArMDgwMCwgSWNlbm93eSBaaGVuZyB3cm90ZToK
PiA+IFRoZSBUSDE1MjAgbWFpbGJveCBoYXMgYSB3ZWlyZCBkZXNpZ246IGZvciB0aGUgTnRoIG1h
aWxib3gsIHRoZSBvdmVyYWxsCj4gPiBpbnRlcnJ1cHQgY29udHJvbCByZWdpc3RlcnMgaXMgaW4g
dGhlIE50aCA0SyBwYWdlLCBhbmQgdGhlIG90aGVyIDRLCj4gPiBwYWdlcyBhcmUgMyBpbmRpdmlk
dWFsIGNoYW5uZWxzLCBzbyBtYWlsYm94ZXMgd2l0aCBkaWZmZXJlbnQgSUQgYmVoYXZlCj4gPiBk
aWZmZXJlbnRseS4KPiA+IAo+ID4gQXMgdGhlIHVzZXIgbWFudWFsIGFzc2lnbmVkIG5hbWVzIGZv
ciBhbGwgaW5kaXZpZHVhbCBtYWlsYm94ZXMsIGFkZAo+ID4gY29tcGF0aWJsZSBzdHJpbmdzIGZv
ciB0aGUgcHJldmlvdXNseSB1bnN1cHBvcnRlZCBtYWlsYm94IHdpdGggdGhlaXIKPiA+IG5hbWUg
YXQgdGhlIGVuZCBvZiB0aGUgY29tcGF0aWJsZSBzdHJpbmcuIFRoZSBjdXJyZW50bHkgc3VwcG9y
dGVkIGZpcnN0Cj4gPiBtYWlsYm94LCBjYWxsZWQgQzkxMFQsIGhhcyBpdHMgY29tcGF0aWJsZSBz
dHJpbmcga2VwdCB1bmNoYW5nZWQgZm9yCj4gPiBjb21wYXRpYmlsaXR5Lgo+ID4gCj4gPiBTaWdu
ZWQtb2ZmLWJ5OiBJY2Vub3d5IFpoZW5nIDx6aGVuZ3hpbmdkYUBpc2Nhcy5hYy5jbj4KPiA+IC0t
LQo+ID4gIERvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9tYWlsYm94L3RoZWFkLHRo
MTUyMC1tYm94LnlhbWwgfCA2ICsrKysrLQo+ID4gIDEgZmlsZSBjaGFuZ2VkLCA1IGluc2VydGlv
bnMoKyksIDEgZGVsZXRpb24oLSkKPiA+IAo+ID4gZGlmZiAtLWdpdCBhL0RvY3VtZW50YXRpb24v
ZGV2aWNldHJlZS9iaW5kaW5ncy9tYWlsYm94L3RoZWFkLHRoMTUyMC1tYm94LnlhbWwgYi9Eb2N1
bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvbWFpbGJveC90aGVhZCx0aDE1MjAtbWJveC55
YW1sCj4gPiBpbmRleCAwOTcxZmI5Nzg5NmVmLi4yZDU0OGFiZThmZDZmIDEwMDY0NAo+ID4gLS0t
IGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL21haWxib3gvdGhlYWQsdGgxNTIw
LW1ib3gueWFtbAo+ID4gKysrIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL21h
aWxib3gvdGhlYWQsdGgxNTIwLW1ib3gueWFtbAo+ID4gQEAgLTE3LDcgKzE3LDExIEBAIG1haW50
YWluZXJzOgo+ID4gIAo+ID4gIHByb3BlcnRpZXM6Cj4gPiAgICBjb21wYXRpYmxlOgo+ID4gLSAg
ICBjb25zdDogdGhlYWQsdGgxNTIwLW1ib3gKPiA+ICsgICAgZW51bToKPiA+ICsgICAgICAtIHRo
ZWFkLHRoMTUyMC1tYm94ICMgQzkxMFQKPiA+ICsgICAgICAtIHRoZWFkLHRoMTUyMC1tYm94LWU5
MDIKPiA+ICsgICAgICAtIHRoZWFkLHRoMTUyMC1tYm94LWM5MDYKPiA+ICsgICAgICAtIHRoZWFk
LHRoMTUyMC1tYm94LWM5MTByCj4gCj4gTWlzc2luZyB1c2Vycywgc28gdGhpcyBwYXRjaCBpcyBy
ZWR1bmRhbnQvcG9pbnRsZXNzLiBTZWUgYWxzbwo+IHJlcXVpcmVtZW50cyBtZW50aW9uZWQgaW4g
c3VibWl0dGluZyBwYXRjaGVzIGluIERULgoKU3VyZWx5IHRoZSBFOTAyL0M5MDYgbWFpbGJveGVz
IGN1cnJlbnRseSBoYXZlIG5vIGNvbnN1bWVycyBjYXBhYmxlIG9mIERUCmFjdGl2YXRpb24sIGhv
d2V2ZXIgT3BlblNCSSB3b3VsZCB0YWtlIHRoZSBDOTEwUiBtYWlsYm94IGZvciBpbXBsZW1lbnRp
bmcKc2Vjb25kYXJ5IGNvcmUgcG93ZXIgbWFuYWdlbWVudCAtLSBjdXJyZW50bHkgdGhlIGRvd25z
dHJlYW0gT3BlblNCSSBtZWFudAp0byBiZSB1c2VkIHdpdGggbWFpbmxpbmUgTGludXggZGV2aWNl
IHRyZWVzIGhhcyB0aGUgaW5mb3JtYXRpb24gb2YgdGhpcwptYWlsYm94IGhhcmRjb2RlZCwgc2Vl
IFsxXS4KClsxXQpodHRwczovL2dpdGh1Yi5jb20vcmV2eW9zL29wZW5zYmkvY29tbWl0LzFiOGU4
ODNhNzM2ODY3NmMyYmFmZDYyMzZkZmQyZGQ1ZWRhYmUwNjcKCj4gCj4gQmVzdCByZWdhcmRzLAo+
IEtyenlzenRvZgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5v
cmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNj
dgo=
