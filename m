Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50DA3606A321
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 07:21:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AnNRDZGw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=icenowy.me header.i=@icenowy.me header.a=rsa-sha256 header.s=zmail2 header.b=ZofEJJdV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Cc:To:From:Subject:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tc5WYVXiJbF739FhyMMXt9OmLUxpHDD85KqXho78mto=; b=AnNRDZGw0NFMck/ySSvhTTPSB5
	JcitG3lxxb1xu5vKxuu4e3zHRiASsM2r3MiI0/pu/i1yUjbRy9fHmXfOHucs1FRBsYuqpawx35sRV
	X+EC1W43ECwob19DynqZJkBnLGBOfLFS+iRccBeaDC9yj8ReIq/TRTqpq2zCg7vvXvY8SJM9dDs35
	hudtm7WJZ0jyuApBNtzz7ZEuqFa4vG/F/tEd6vhDhaR+23SbmYJ3w7QgpqebmCxdBRJkEA4oay2Qn
	1SUAQvXu6wLAfnRas+A/gqkaEL2efBeR+0RMkPY6hIrRgKuOl3DLw7ePfNIrb0AAlxjNOGgjZuRaM
	8GRPkdrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaT2b-00000004ljg-0cJH;
	Mon, 07 Dec 2026 07:21:41 +0000
Received: from sender5-op-o15.zoho.com ([165.173.182.15])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaT2Y-00000004ljG-2rpY
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 07:21:39 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1796628093; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=hYacZw/WFd9sDwC/sS+NRgstbju6/6m2SqsUGVj1tMFpNzIWCj8Wlpbjzffuau0lTYsMoTzH2MJFGbApVVdjQME7asu8NmQX7u6KgKWybpLMwIKwxPZVIr5Px3Xo7J1b71mHpHZsKUaHO6U9QEt9dHzVRhRxkNwsDEfctxLSeWs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796628093; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=z0AaOYDUpTmwGGZeoKvkhyPy3HXLHizpK2eI/XzxNgM=; 
	b=XnHGcnY4vALjuo5/VB28NN5jbroO/s+LVXuKofN1ejmCJ2jF2fB9NEaaoyU5T/GFqWXuXJIAz2J1RZYxuodoqAzp7vCseYl+ulaA2o4UceU3lnVer5WGbcYpaHWv5pU8WYchnq9mVToEE/KlzyMq8SvZSYB42HJU3oFiEe+b9fA=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=icenowy.me;
	spf=pass  smtp.mailfrom=uwu@icenowy.me;
	dmarc=pass header.from=<uwu@icenowy.me>
DKIM-Signature: a=rsa-sha256; b=ZofEJJdVM/o2oNhnY8zRhM4z7Wz9DeBCAZn6yZTNzfCszu8Kll+0JNeP6Z5wHPEQM3jg97BvHxEZX1EqoYXQiT1TeQIhZJhyn/FfBDVdM0JGP3ahjJcUKQr6d/0aqpm2h4R0noeFsY/eeDODv3BoWIOvJOsWG0ZoJBqkFB7HaV3yf5Ki6PqvXrKS6Bre1QZdLJBASW4Q46GokpxYWQQSkZVAnbhsSewRay2zrYaBgqpSYZ1n/eVtjKGaH4WA/COMJmtvUwEUc3i4PJF0dvHY9hU4fhNPZcmcm/TyD/FeIAsb+f+26eXvT7jt+bFFrUlYRTM8MPdugznX4lGMkFeVBg==; c=relaxed/relaxed; s=zmail2; d=icenowy.me; v=1; bh=z0AaOYDUpTmwGGZeoKvkhyPy3HXLHizpK2eI/XzxNgM=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796628067880127.09996196947338;
	Sun, 6 Dec 2026 23:21:07 -0800 (PST)
Message-ID: <80d760386363bd5b68519484e9542538807b297b.camel@icenowy.me>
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
Date: Mon, 07 Dec 2026 15:21:02 +0800
In-Reply-To: <179662345195.586375.8520878504877754859.b4-reply@b4>
References: <20261204-th1520-mbox-binding-other-mboxes-v1-1-4781f2658f52@iscas.ac.cn>
	 <179662345195.586375.8520878504877754859.b4-reply@b4>
User-Agent: Evolution 3.58.3 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ZohoMailClient: External
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_232138_804971_1ABD6535 
X-CRM114-Status: GOOD (  15.50  )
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
c3VibWl0dGluZyBwYXRjaGVzIGluIERULgoKQlRXIEkgc2VlIG5vdGhpbmcgcmVxdWlyaW5nIGEg
bWFpbmxpbmVkIHVzZXIgd2hlbiBzdWJtaXR0aW5nIERUIGJpbmRpbmdzLAphdCBsZWFzdCBpbiBE
b2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3Mvc3VibWl0dGluZy1wYXRjaGVzLnJzdCAu
CgpUaGFua3MsCkljZW5vd3kKCj4gCj4gQmVzdCByZWdhcmRzLAo+IEtyenlzenRvZgoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFp
bGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmlu
ZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
