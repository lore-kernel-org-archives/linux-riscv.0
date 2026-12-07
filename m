Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4119606A31D
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 07:35:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YzhRLgoR;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=icenowy.me header.i=@icenowy.me header.a=rsa-sha256 header.s=zmail2 header.b=KFOWfB/k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Cc:To:From:Subject:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iNQ5qjDbDoOAO5qYhBONKLpaua2vV1pNu4gI/l3JKPc=; b=YzhRLgoRoOaMJY1Xk4iH5W5tP4
	soGoANECF5S2jriMoYi9Bl61mOclhHfapU9jol+DQcXzYpbd4UeP4n1cGzXOkrQANCh4aWUmrZFYt
	1UGPeoWKaX40jMV8gAl1VHTDnKh07HAkFHvAliuqGTYU0WH/W464Gt6IfXrJcdEU21fIK/Jd/yoM2
	3h1BIzC5wPWUNgXuEiBXydZJUBaADkyd+80/+2MgEZQn/Mnc69kEhoDCdC/e2OIWtOyuAl2A0Z+Kc
	hPA+a01I7/0eWl+Y36yWzj4iDHTlnD8YWEN3Y+oSimE4KgrAvTHukochBxSv9AvM7U2SDWJA+c5ds
	V0zn53/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTFe-00000004opO-2Vnl;
	Mon, 07 Dec 2026 07:35:10 +0000
Received: from sender6-op-o15.zoho.com ([165.173.180.15])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTFc-00000004oou-226k
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 07:35:09 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1796628902; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=CEJirSvbCnxCs05onUWCjO9oqwu2c6ehuZ0d+s8EBIObR0PPJ4FwiMhK61ZVMpiwVh1AMYt20vf7L05KKqDsPQvVl97rpv35lc+tFkhk+HmLI3PB4IHNL1mSw/E/lJG4EkGIUHrOHE9UqqUPWMPzdWiu8ySpqNTC9mCyDICSxFs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796628902; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=+btJ5JQQj7p8SeN/mjMbtZeyn7XEdm9HTRo4Gp/lEtM=; 
	b=FBa0BKe5MtvD2i0gX1zbKRwZS3AYgt9CHTTgvL/UxPzDfBQI6fSYAg3errJmjs9JSdMNonPAl9OttNm6dEBgHN9B3OTpn0l/QAUpyO6NTdR/xgI86u925fLCJ1uslnOysj3HowvlrBdMjTdiiFJaNhYbCgbYDLD1sDV8za69+J0=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=icenowy.me;
	spf=pass  smtp.mailfrom=uwu@icenowy.me;
	dmarc=pass header.from=<uwu@icenowy.me>
DKIM-Signature: a=rsa-sha256; b=KFOWfB/kwlFrabtotM80grK8IL+CXX0OPL/HyADlYBw2ajNmLCEr0WXh9BKqs4CSSpFk38iDLW4fILHjDNSKiACC/z5b4N7ii29hmmZnZHehjUIla7kpZzlFLdGwA8z/M2tgrU+NHjwZkcEv9K0siPTgsbX2ozgEMrZyor55a/jeaNXPeu2/3ujBY3fQOqkoSpwkg+CgAVKFo4orhtFdSzeLqgBtt4TG3d6F8CHT649ISrh5RL8I0n3vTisAzljdUalTcLZ6JLtoaoDEnyKVeBKkXmtAMlRVkzCQFuPpQ/u+7DfxNw+IK2X0tbfUcD55Go1HI/fjhmai5099uGB/jQ==; c=relaxed/relaxed; s=zmail2; d=icenowy.me; v=1; bh=+btJ5JQQj7p8SeN/mjMbtZeyn7XEdm9HTRo4Gp/lEtM=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796628900485406.09649160232584;
	Sun, 6 Dec 2026 23:35:00 -0800 (PST)
Message-ID: <428932fcc58d2e1af22aa8c80666ed266b69bd7d.camel@icenowy.me>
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
Date: Mon, 07 Dec 2026 15:34:54 +0800
In-Reply-To: <ed1bdbc3-0b28-4df5-b907-5bd90d3421ff@kernel.org>
References: <20261204-th1520-mbox-binding-other-mboxes-v1-1-4781f2658f52@iscas.ac.cn>
	 <179662345195.586375.8520878504877754859.b4-reply@b4>
	 <80d760386363bd5b68519484e9542538807b297b.camel@icenowy.me>
	 <21ba2ae5-743a-40c0-b047-e3e6189c9dfb@kernel.org>
	 <0d23a9f9a0cedbfce9f774c6db5517df3a83cdf8.camel@icenowy.me>
	 <ed1bdbc3-0b28-4df5-b907-5bd90d3421ff@kernel.org>
User-Agent: Evolution 3.58.3 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ZohoMailClient: External
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_233508_615598_EAAB74AE 
X-CRM114-Status: GOOD (  20.86  )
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

5ZyoIDIwMjYtMTItMDfkuIDnmoQgMDg6MjggKzAxMDDvvIxLcnp5c3p0b2YgS296bG93c2tp5YaZ
6YGT77yaCj4gT24gMDcvMTIvMjAyNiAwODoyNiwgSWNlbm93eSBaaGVuZyB3cm90ZToKPiA+IOWc
qCAyMDI2LTEyLTA35LiA55qEIDA4OjI0ICswMTAw77yMS3J6eXN6dG9mIEtvemxvd3NraeWGmemB
k++8mgo+ID4gPiBPbiAwNy8xMi8yMDI2IDA4OjIxLCBJY2Vub3d5IFpoZW5nIHdyb3RlOgo+ID4g
PiA+IOWcqCAyMDI2LTEyLTA35LiA55qEIDA3OjA0ICswMTAw77yMS3J6eXN6dG9mIEtvemxvd3Nr
aeWGmemBk++8mgo+ID4gPiA+ID4gT24gMjAyNi0xMi0wNCAxNzozMiArMDgwMCwgSWNlbm93eSBa
aGVuZyB3cm90ZToKPiA+ID4gPiA+ID4gVGhlIFRIMTUyMCBtYWlsYm94IGhhcyBhIHdlaXJkIGRl
c2lnbjogZm9yIHRoZSBOdGggbWFpbGJveCwgdGhlIG92ZXJhbGwKPiA+ID4gPiA+ID4gaW50ZXJy
dXB0IGNvbnRyb2wgcmVnaXN0ZXJzIGlzIGluIHRoZSBOdGggNEsgcGFnZSwgYW5kIHRoZSBvdGhl
ciA0Swo+ID4gPiA+ID4gPiBwYWdlcyBhcmUgMyBpbmRpdmlkdWFsIGNoYW5uZWxzLCBzbyBtYWls
Ym94ZXMgd2l0aCBkaWZmZXJlbnQgSUQgYmVoYXZlCj4gPiA+ID4gPiA+IGRpZmZlcmVudGx5Lgo+
ID4gPiA+ID4gPiAKPiA+ID4gPiA+ID4gQXMgdGhlIHVzZXIgbWFudWFsIGFzc2lnbmVkIG5hbWVz
IGZvciBhbGwgaW5kaXZpZHVhbCBtYWlsYm94ZXMsIGFkZAo+ID4gPiA+ID4gPiBjb21wYXRpYmxl
IHN0cmluZ3MgZm9yIHRoZSBwcmV2aW91c2x5IHVuc3VwcG9ydGVkIG1haWxib3ggd2l0aCB0aGVp
cgo+ID4gPiA+ID4gPiBuYW1lIGF0IHRoZSBlbmQgb2YgdGhlIGNvbXBhdGlibGUgc3RyaW5nLiBU
aGUgY3VycmVudGx5IHN1cHBvcnRlZCBmaXJzdAo+ID4gPiA+ID4gPiBtYWlsYm94LCBjYWxsZWQg
QzkxMFQsIGhhcyBpdHMgY29tcGF0aWJsZSBzdHJpbmcga2VwdCB1bmNoYW5nZWQgZm9yCj4gPiA+
ID4gPiA+IGNvbXBhdGliaWxpdHkuCj4gPiA+ID4gPiA+IAo+ID4gPiA+ID4gPiBTaWduZWQtb2Zm
LWJ5OiBJY2Vub3d5IFpoZW5nIDx6aGVuZ3hpbmdkYUBpc2Nhcy5hYy5jbj4KPiA+ID4gPiA+ID4g
LS0tCj4gPiA+ID4gPiA+ICBEb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvbWFpbGJv
eC90aGVhZCx0aDE1MjAtbWJveC55YW1sIHwgNiArKysrKy0KPiA+ID4gPiA+ID4gIDEgZmlsZSBj
aGFuZ2VkLCA1IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKPiA+ID4gPiA+ID4gCj4gPiA+
ID4gPiA+IGRpZmYgLS1naXQgYS9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvbWFp
bGJveC90aGVhZCx0aDE1MjAtbWJveC55YW1sIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2Jp
bmRpbmdzL21haWxib3gvdGhlYWQsdGgxNTIwLW1ib3gueWFtbAo+ID4gPiA+ID4gPiBpbmRleCAw
OTcxZmI5Nzg5NmVmLi4yZDU0OGFiZThmZDZmIDEwMDY0NAo+ID4gPiA+ID4gPiAtLS0gYS9Eb2N1
bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvbWFpbGJveC90aGVhZCx0aDE1MjAtbWJveC55
YW1sCj4gPiA+ID4gPiA+ICsrKyBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9t
YWlsYm94L3RoZWFkLHRoMTUyMC1tYm94LnlhbWwKPiA+ID4gPiA+ID4gQEAgLTE3LDcgKzE3LDEx
IEBAIG1haW50YWluZXJzOgo+ID4gPiA+ID4gPiAgCj4gPiA+ID4gPiA+ICBwcm9wZXJ0aWVzOgo+
ID4gPiA+ID4gPiAgICBjb21wYXRpYmxlOgo+ID4gPiA+ID4gPiAtICAgIGNvbnN0OiB0aGVhZCx0
aDE1MjAtbWJveAo+ID4gPiA+ID4gPiArICAgIGVudW06Cj4gPiA+ID4gPiA+ICsgICAgICAtIHRo
ZWFkLHRoMTUyMC1tYm94ICMgQzkxMFQKPiA+ID4gPiA+ID4gKyAgICAgIC0gdGhlYWQsdGgxNTIw
LW1ib3gtZTkwMgo+ID4gPiA+ID4gPiArICAgICAgLSB0aGVhZCx0aDE1MjAtbWJveC1jOTA2Cj4g
PiA+ID4gPiA+ICsgICAgICAtIHRoZWFkLHRoMTUyMC1tYm94LWM5MTByCj4gPiA+ID4gPiAKPiA+
ID4gPiA+IE1pc3NpbmcgdXNlcnMsIHNvIHRoaXMgcGF0Y2ggaXMgcmVkdW5kYW50L3BvaW50bGVz
cy4gU2VlIGFsc28KPiA+ID4gPiA+IHJlcXVpcmVtZW50cyBtZW50aW9uZWQgaW4gc3VibWl0dGlu
ZyBwYXRjaGVzIGluIERULgo+ID4gPiA+IAo+ID4gPiA+IEJUVyBJIHNlZSBub3RoaW5nIHJlcXVp
cmluZyBhIG1haW5saW5lZCB1c2VyIHdoZW4gc3VibWl0dGluZyBEVCBiaW5kaW5ncywKPiA+ID4g
PiBhdCBsZWFzdCBpbiBEb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3Mvc3VibWl0dGlu
Zy1wYXRjaGVzLnJzdCAuCj4gPiA+IAo+ID4gPiBIbT8gVGhlcmUgaXMgZXhhY3QgcGFyYWdyYXBo
IC0gcG9pbnQgOC4KPiA+IAo+ID4gV2VsbCwgInRoZWFkLHRoMTUyMC1tYm94IiBpcyBtYXRjaGVk
IGJ5IGRyaXZlcnMvbWFpbGJveC9tYWlsYm94LXRoMTUyMC5jIC4KPiA+IAo+ID4gSSdtIGRvY3Vt
ZW50aW5nIG90aGVyIG1haWxib3hlcyB0aGF0IGlzIHByYWN0aWNhbGx5IGluY29tcGF0aWJsZSB3
aXRoIHRoaXMKPiA+IG9uZSBpbiB0aGlzIHBhdGNoLgo+IHRoMTUyMC1tYm94IGRvZXMgbm90IG1h
dHRlciBoZXJlLCBiZWNhdXNlIGl0IGlzIGRpZmZlcmVudCBkZXZpY2UuIFRvCj4gbWFrZSBpdCBl
YXNpZXIgZm9yIHlvdTogc3BsaXQgaXQgdG8gc2VwYXJhdGUgYmluZGluZyBmaWxlLi4uCgpIb3dl
dmVyLCB0aGUgNCBtYWlsYm94ZXMgYXJlIDQgaW5zdGFuY2VzIG9mIHRoZSBzYW1lIElQIHdpdGgg
c2xpZ2h0bHkKZGlmZmVyZW50IHBhcmFtZXRlcnMgdGhhdCBtYWtlcyB0aGVtIGluY29tcGF0aWJs
ZSAodGhlIHBsYWNlbWVudCBvZiB0aGUKb3ZlcmFsbCBpbnRlcnJ1cHQgY29udHJvbCBibG9jayk7
IHRoZSByZWdpc3RlcnMgaW4gaW5kaXZpZHVhbCBibG9ja3MgYXJlCnN0aWxsIGNvbXBhdGlibGUg
YW5kIGFsbCBvdGhlciBwcm9wZXJ0aWVzIGFyZSB0aGUgc2FtZS4KClRoZSB2ZW5kb3IgdXNlcyBh
IGBpY3VfY3B1X2lkYCBwcm9wZXJ0eSB0byBpbmRpY2F0ZSB3aGljaCBtYWlsYm94IGlzIHRvIGJl
CnVzZWQsIHRoZXNlIGNvbXBhdGlibGUgc3RyaW5ncyBhcmUganVzdCBjb3JyZXNwb25kaW5nIHRv
IGEgYGljdV9jcHVfaWRgIG9mCjAgKHRoZSBvcmlnaW5hbCB0aGVhZCx0aDE1MjAtbWJveCksIDEs
IDIgYW5kIDMuCgpUaGFua3MsCkljZW5vd3kKCj4gCj4gCj4gQmVzdCByZWdhcmRzLAo+IEtyenlz
enRvZgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGlu
dXgtcmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0
cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
