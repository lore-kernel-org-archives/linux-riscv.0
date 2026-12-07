Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B293B606A31D
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 07:24:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jlyg0Gie;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IsiY7aQW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HYHjk5dZ/Mk06znUNm7HpuN8YeROMbsmxBRjm1sQOyM=; b=jlyg0GieabB0nqGbKEcSQ+Jyr0
	Dzu7mCXgW25GcQxTyNkHURXV+dJapBsDFTFgdRmo674OThP6bA3VMIBQOA8czyrLlhIP1VEcqT5bX
	qsYBgBAUPZZ3tmI2TqO9msoCndEJVOj5CFOT2V02tvZIiGDZauDkgmPpds9OwntiuKMyV6h+6aPgk
	NmOBCwKT2gSJ/2aXi8umdiAmYE7v+tAi+Z+B3YtuZRrsLTjoLs73mox7hmaBLYzpMxOqCiM157knv
	MPKi9aPTU2A1HS7ZIedgt0GHe4/IuHpww5uDUHXhYhzYkUdSv3mjFvQC9RvcWvJ4IpcMq2W8cnd43
	exhM1xHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaT51-00000004m2b-2M9W;
	Mon, 07 Dec 2026 07:24:11 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaT50-00000004m2V-2Y80
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 07:24:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E7C2C43A7E;
	Mon,  7 Dec 2026 07:24:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F2331F00936;
	Mon,  7 Dec 2026 07:24:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796628249;
	bh=XBvy7MuLk/1RcTGrqoEvPb4THKTogROG8PNS28Ke9aM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=IsiY7aQWITGeCMdLIVhXkQfxXgH+cJbU6rjuZjoBqPILx9vCIf/qXqNnMPun1cq0Y
	 2OxIcZ1/dFc9UzZ36reITVg1SlfY9lYiiQjeWXNrJHolDsneCBRGVBqZoTifF+NzmA
	 RlNXmt6GEL09VZ/U4jKCtMmV6GWda+sxc3p1LyLJ3kmH5a0t+J4Fn0npB1PosNDoer
	 1FQ4xzyQoEzAF9JF1e5wKENyZNnQwO7rCuLd/sryCax38ZCtpHDhQV7W04MCw9093M
	 L2TtZViWviYfZUWHSMzccNkphnOXjHyawy/ouyqOrKp2TRwh3c71e2OCSigtps22Mb
	 PI0n6qV6FN6NA==
Message-ID: <21ba2ae5-743a-40c0-b047-e3e6189c9dfb@kernel.org>
Date: Mon, 7 Dec 2026 08:24:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] dt-bindings: mailbox: th1520: add compatibles for other
 mboxes
To: Icenowy Zheng <uwu@icenowy.me>
Cc: Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>,
 Fu Wei <wefu@redhat.com>, Jassi Brar <jassisinghbrar@gmail.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Michal Wilczynski <m.wilczynski@samsung.com>,
 linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, Han Gao <gaohan@iscas.ac.cn>
References: <20261204-th1520-mbox-binding-other-mboxes-v1-1-4781f2658f52@iscas.ac.cn>
 <179662345195.586375.8520878504877754859.b4-reply@b4>
 <80d760386363bd5b68519484e9542538807b297b.camel@icenowy.me>
From: Krzysztof Kozlowski <krzk@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <80d760386363bd5b68519484e9542538807b297b.camel@icenowy.me>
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMDcvMTIvMjAyNiAwODoyMSwgSWNlbm93eSBaaGVuZyB3cm90ZToKPiDlnKggMjAyNi0xMi0w
N+S4gOeahCAwNzowNCArMDEwMO+8jEtyenlzenRvZiBLb3psb3dza2nlhpnpgZPvvJoKPj4gT24g
MjAyNi0xMi0wNCAxNzozMiArMDgwMCwgSWNlbm93eSBaaGVuZyB3cm90ZToKPj4+IFRoZSBUSDE1
MjAgbWFpbGJveCBoYXMgYSB3ZWlyZCBkZXNpZ246IGZvciB0aGUgTnRoIG1haWxib3gsIHRoZSBv
dmVyYWxsCj4+PiBpbnRlcnJ1cHQgY29udHJvbCByZWdpc3RlcnMgaXMgaW4gdGhlIE50aCA0SyBw
YWdlLCBhbmQgdGhlIG90aGVyIDRLCj4+PiBwYWdlcyBhcmUgMyBpbmRpdmlkdWFsIGNoYW5uZWxz
LCBzbyBtYWlsYm94ZXMgd2l0aCBkaWZmZXJlbnQgSUQgYmVoYXZlCj4+PiBkaWZmZXJlbnRseS4K
Pj4+Cj4+PiBBcyB0aGUgdXNlciBtYW51YWwgYXNzaWduZWQgbmFtZXMgZm9yIGFsbCBpbmRpdmlk
dWFsIG1haWxib3hlcywgYWRkCj4+PiBjb21wYXRpYmxlIHN0cmluZ3MgZm9yIHRoZSBwcmV2aW91
c2x5IHVuc3VwcG9ydGVkIG1haWxib3ggd2l0aCB0aGVpcgo+Pj4gbmFtZSBhdCB0aGUgZW5kIG9m
IHRoZSBjb21wYXRpYmxlIHN0cmluZy4gVGhlIGN1cnJlbnRseSBzdXBwb3J0ZWQgZmlyc3QKPj4+
IG1haWxib3gsIGNhbGxlZCBDOTEwVCwgaGFzIGl0cyBjb21wYXRpYmxlIHN0cmluZyBrZXB0IHVu
Y2hhbmdlZCBmb3IKPj4+IGNvbXBhdGliaWxpdHkuCj4+Pgo+Pj4gU2lnbmVkLW9mZi1ieTogSWNl
bm93eSBaaGVuZyA8emhlbmd4aW5nZGFAaXNjYXMuYWMuY24+Cj4+PiAtLS0KPj4+ICBEb2N1bWVu
dGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvbWFpbGJveC90aGVhZCx0aDE1MjAtbWJveC55YW1s
IHwgNiArKysrKy0KPj4+ICAxIGZpbGUgY2hhbmdlZCwgNSBpbnNlcnRpb25zKCspLCAxIGRlbGV0
aW9uKC0pCj4+Pgo+Pj4gZGlmZiAtLWdpdCBhL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5k
aW5ncy9tYWlsYm94L3RoZWFkLHRoMTUyMC1tYm94LnlhbWwgYi9Eb2N1bWVudGF0aW9uL2Rldmlj
ZXRyZWUvYmluZGluZ3MvbWFpbGJveC90aGVhZCx0aDE1MjAtbWJveC55YW1sCj4+PiBpbmRleCAw
OTcxZmI5Nzg5NmVmLi4yZDU0OGFiZThmZDZmIDEwMDY0NAo+Pj4gLS0tIGEvRG9jdW1lbnRhdGlv
bi9kZXZpY2V0cmVlL2JpbmRpbmdzL21haWxib3gvdGhlYWQsdGgxNTIwLW1ib3gueWFtbAo+Pj4g
KysrIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL21haWxib3gvdGhlYWQsdGgx
NTIwLW1ib3gueWFtbAo+Pj4gQEAgLTE3LDcgKzE3LDExIEBAIG1haW50YWluZXJzOgo+Pj4gIAo+
Pj4gIHByb3BlcnRpZXM6Cj4+PiAgICBjb21wYXRpYmxlOgo+Pj4gLSAgICBjb25zdDogdGhlYWQs
dGgxNTIwLW1ib3gKPj4+ICsgICAgZW51bToKPj4+ICsgICAgICAtIHRoZWFkLHRoMTUyMC1tYm94
ICMgQzkxMFQKPj4+ICsgICAgICAtIHRoZWFkLHRoMTUyMC1tYm94LWU5MDIKPj4+ICsgICAgICAt
IHRoZWFkLHRoMTUyMC1tYm94LWM5MDYKPj4+ICsgICAgICAtIHRoZWFkLHRoMTUyMC1tYm94LWM5
MTByCj4+Cj4+IE1pc3NpbmcgdXNlcnMsIHNvIHRoaXMgcGF0Y2ggaXMgcmVkdW5kYW50L3BvaW50
bGVzcy4gU2VlIGFsc28KPj4gcmVxdWlyZW1lbnRzIG1lbnRpb25lZCBpbiBzdWJtaXR0aW5nIHBh
dGNoZXMgaW4gRFQuCj4gCj4gQlRXIEkgc2VlIG5vdGhpbmcgcmVxdWlyaW5nIGEgbWFpbmxpbmVk
IHVzZXIgd2hlbiBzdWJtaXR0aW5nIERUIGJpbmRpbmdzLAo+IGF0IGxlYXN0IGluIERvY3VtZW50
YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9zdWJtaXR0aW5nLXBhdGNoZXMucnN0IC4KCkhtPyBU
aGVyZSBpcyBleGFjdCBwYXJhZ3JhcGggLSBwb2ludCA4LgoKQmVzdCByZWdhcmRzLApLcnp5c3p0
b2YKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4
LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6
Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
