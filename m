Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D805606A31D
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 07:17:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Gu19Tl88;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UZInN3LE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dEGX+5hwKElX+YNEBw4mIuqeLiD3xkaQA59BaaNTVKg=; b=Gu19Tl883IfLNXoFtHaxs4WMWZ
	D6UUPATok/R3BmPMHrSUwbZRlnwuLq+FE1quuywX4oj1onfNPAfDbPW9Zq1jvJWKzEQPyfkSJDk4Z
	39KcV3LR6J6nhnLbi2ff04HxPoHUF4w2XTMQRi/PmWGVOVGEUdeT+O3QXXEjk4uj4HzaL3LkSed+l
	h3p3GhReYnWjpSWTediu7Y4xPKGCOTSdGCRDVSg1u9IEdY1KrDn4FtxMx2aV2K2VtSuIsaO/FvP/e
	IovxTQOkipUpdLimUIKAf5JZqYw3j5IdLE1EmkS+Ia2i2x+XQ2SoUItBQEIQXFKY0k7YHGXPc8UXc
	29KujUjQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaSya-00000004lCK-1Zk8;
	Mon, 07 Dec 2026 07:17:32 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaSyX-00000004lBf-17fm
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 07:17:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9DCCA60D64;
	Mon,  7 Dec 2026 07:17:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C61091F00936;
	Mon,  7 Dec 2026 07:17:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796627847;
	bh=+C8mZRQ6q2uHXLXzjy9UK2A47zwfu3UcM7yamZBZpL0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=UZInN3LE8M7g9LrGtSttEmAIVk/QuZeyFkK7ttVa/lhNMfVU/3/qq2VXTlcTdllpp
	 mEf819evCm+WCJODLnE+hveIrTi95y5P8l/+IVycTdGQo959qoxKyU/vvMvUT95hjW
	 ok61F+e2gY7wOzw0fvvjZX3IajojVvaToB3UXeW+S3VUn5co6z3ssFOkE8EdNcAcgQ
	 UKpsR72xyQjDlpSHHi7D/7ScESs81EL2pxFDb8F2Ye2j1UeDEvHBm4PdoSUgsUANh4
	 ofppRA/lf0GthLvie+1CMbWgpm4h5Iax6WsVEvo0PDq/cEhqOv8ge+IJh4zIDHgz0S
	 dJ0Q0tey4iTOA==
Message-ID: <64f39b70-c622-4222-aefe-4c8925fd21d4@kernel.org>
Date: Mon, 7 Dec 2026 08:17:20 +0100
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
 <e07e2e38c2a91e17a1c6ea76c6b3287f84356b98.camel@icenowy.me>
From: Krzysztof Kozlowski <krzk@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <e07e2e38c2a91e17a1c6ea76c6b3287f84356b98.camel@icenowy.me>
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
X-Spam-Status: No, score=-21.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMDcvMTIvMjAyNiAwNzoyMSwgSWNlbm93eSBaaGVuZyB3cm90ZToKPiDlnKggMjAyNi0xMi0w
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
dGNoZXMgaW4gRFQuCj4gCj4gU3VyZWx5IHRoZSBFOTAyL0M5MDYgbWFpbGJveGVzIGN1cnJlbnRs
eSBoYXZlIG5vIGNvbnN1bWVycyBjYXBhYmxlIG9mIERUCj4gYWN0aXZhdGlvbiwgaG93ZXZlciBP
cGVuU0JJIHdvdWxkIHRha2UgdGhlIEM5MTBSIG1haWxib3ggZm9yIGltcGxlbWVudGluZwo+IHNl
Y29uZGFyeSBjb3JlIHBvd2VyIG1hbmFnZW1lbnQgLS0gY3VycmVudGx5IHRoZSBkb3duc3RyZWFt
IE9wZW5TQkkgbWVhbnQKPiB0byBiZSB1c2VkIHdpdGggbWFpbmxpbmUgTGludXggZGV2aWNlIHRy
ZWVzIGhhcyB0aGUgaW5mb3JtYXRpb24gb2YgdGhpcwo+IG1haWxib3ggaGFyZGNvZGVkLCBzZWUg
WzFdLgo+IAo+IFsxXQo+IGh0dHBzOi8vZ2l0aHViLmNvbS9yZXZ5b3Mvb3BlbnNiaS9jb21taXQv
MWI4ZTg4M2E3MzY4Njc2YzJiYWZkNjIzNmRmZDJkZDVlZGFiZTA2NwoKV2UgbmVlZCB1cHN0cmVh
bSBvcGVuIHNvdXJjZSBwcm9qZWN0IGFzIGEgdXNlciBhbmQgd2hhdCB5b3UgbGluay9leHBsYWlu
CmFib3ZlIHN1Z2dlc3RzIGRvd25zdHJlYW0gb3IgZm9yay4gQWxzbywgY29tbWl0IG1zZyBzaG91
bGQgbWVudGlvbiB0aGlzLgoKQmVzdCByZWdhcmRzLApLcnp5c3p0b2YKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlz
dApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQu
b3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
