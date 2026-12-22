Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EF91606A334
	for <linux-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 10:09:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y8sOZuVg;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=icenowy.me header.i=@icenowy.me header.a=rsa-sha256 header.s=zmail2 header.b=dGNYmecs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Cc:To:From:Subject:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oI3FAVN3hqWBrF+3hUIR84JHfNIDwHV3IgIhMHeAIug=; b=Y8sOZuVgkRcW151Umo4D9JJu4J
	0skFeBTm8vdzfv1lnAmdPiNeJ+DIadgzMlwB3A2fvm3krEiBZB8UL/V6gWAq1kUhw7IzOO6pJHN/C
	E6/vmfzegyE8EIiRMDyfsMzolowXuv5QHmWZ4OMC6u0Q1MXmLLo8W9zeo81QE4oUEr2Abe/rF+ima
	cQ5R35fXGmmqQbi6eVcwNkEVy2Nff/Jnie2pCWnNz+likKh05sQTRoX9NIbkt1c7MNb3yRTIIX7hj
	mB9J3fKu6dNUfKtrnpyP9LVFkdsAJfCK8U0lHR78UddHqdj6ayTqeSNl2pdoiNIm96ulZfL87Hg52
	9aW0/zww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwoF-0000000AMAS-0nal;
	Tue, 22 Dec 2026 10:09:31 +0000
Received: from sender5-op-o15.zoho.com ([165.173.182.15])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwoC-0000000AM9F-3twi
	for linux-riscv@lists.infradead.org;
	Tue, 22 Dec 2026 10:09:30 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1797934163; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=TsUhmlY7ZTT3WkXdXysu3iNKjtBeuRWTPAOnq4Z3/nzm9rpHAF08M8B4t4ZKKSi+yA5IE3Gb1sHJxv99jJYOOE57zfVCI7kl2ero84ZLLKuLEGu1NM/sO16oW0LmzTrt2madZpJ80pSDLYQpCFA+KwcWo63nRrGjPSBROCQ1BVo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797934163; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=LdhY4ty/kTNBt9lsAuhpV0w/Pp9ulmmsj9sFSJ+Y2tY=; 
	b=SiNS/lL0N9z55MjW6H6MTLJJrCQ9Oq24Q8VktsLH6JicSI6i66SFgC1hVgglrgboxSUl83afMOlvdAGgrDZqlmUSHe9ZFvQT4+8dgIL9on5E1y6tgKjXCqOOmxNL4xnu6PzIWq8hFQkG0UUaShAEp54glFOBAPuXCLWihPgH2f4=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=icenowy.me;
	spf=pass  smtp.mailfrom=uwu@icenowy.me;
	dmarc=pass header.from=<uwu@icenowy.me>
DKIM-Signature: a=rsa-sha256; b=dGNYmecs6YozKYBbFaxN/jD4izOfiZt4cvOrOH6lZVLZZkehvxTOMkxhBLHZrXHEa4lp3c5CL13qiuMGJnlzp1YKcKGe4wO6HkrMZ+bevjXK9v51HTg6usXIFWJjNc6hCbeFu10wtTE4kYo6XMFZGEyxiWKnBleUEEOBk4Fun9eMSgSdxHieUUoInOZmaQAznzsE8q4Qw0SQcKd4dPsq/zoYz4eoIpSi+IhE40qLR8phlpgD5i20OAm4tq/RIqHlrek8SqpfzgL9zdWaTqDbNNDGHmtckrjvvukGHU/fqyDCMqaUdJLWsi3y0duIn2PmfGWKzdAN2LX8BelKyhI+/Q==; c=relaxed/relaxed; s=zmail2; d=icenowy.me; v=1; bh=LdhY4ty/kTNBt9lsAuhpV0w/Pp9ulmmsj9sFSJ+Y2tY=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797934161598639.2692575048668;
	Tue, 22 Dec 2026 02:09:21 -0800 (PST)
Message-ID: <04cc85c0823856a8c5c5b3f1f770f0bacc5f43ad.camel@icenowy.me>
Subject: Re: [PATCH 01/12] dt-bindings: mailbox: th1520: add compatibles for
 other mboxes
From: Icenowy Zheng <uwu@icenowy.me>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, Fu Wei	
 <wefu@redhat.com>, Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring	
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley	
 <conor+dt@kernel.org>, Michal Wilczynski <m.wilczynski@samsung.com>, Paul
 Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou
 <aou@eecs.berkeley.edu>,  Alexandre Ghiti	 <alex@ghiti.fr>, Han Gao
 <gaohan@iscas.ac.cn>, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
Date: Tue, 22 Dec 2026 18:09:16 +0800
In-Reply-To: <20261222-vague-black-urchin-de6250@quoll>
References: <20261214-mailbox-th1520-add-a210-v1-0-248d1d2eb083@iscas.ac.cn>
	 <20261214-mailbox-th1520-add-a210-v1-1-248d1d2eb083@iscas.ac.cn>
	 <20261222-vague-black-urchin-de6250@quoll>
User-Agent: Evolution 3.58.3 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ZohoMailClient: External
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_020929_038594_3126B700 
X-CRM114-Status: GOOD (  21.36  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

5ZyoIDIwMjYtMTItMjLkuoznmoQgMTE6MDUgKzAxMDDvvIxLcnp5c3p0b2YgS296bG93c2tp5YaZ
6YGT77yaCj4gT24gTW9uLCBEZWMgMTQsIDIwMjYgYXQgMDI6MzE6MTNQTSArMDgwMCwgSWNlbm93
eSBaaGVuZyB3cm90ZToKPiA+IFRoZSBUSDE1MjAgbWFpbGJveCBoYXMgYSB3ZWlyZCBkZXNpZ246
IGZvciB0aGUgTnRoIG1haWxib3gsIHRoZSBvdmVyYWxsCj4gPiBpbnRlcnJ1cHQgY29udHJvbCBy
ZWdpc3RlcnMgaXMgaW4gdGhlIE50aCA0SyBwYWdlLCBhbmQgdGhlIG90aGVyIDRLCj4gPiBwYWdl
cyBhcmUgMyBpbmRpdmlkdWFsIGNoYW5uZWxzLCBzbyBtYWlsYm94ZXMgd2l0aCBkaWZmZXJlbnQg
SUQgYmVoYXZlCj4gPiBkaWZmZXJlbnRseS4gRmlndXJlIDEwLTEgb2YgdGhlIHVzZXIgbWFudWFs
WzFdIGlzIGV4cGxhaW5pbmcgdGhpcwo+ID4gZGVzaWduLgo+ID4gCj4gPiBBcyB0aGUgdXNlciBt
YW51YWwgYXNzaWduZWQgbmFtZXMgZm9yIGFsbCBpbmRpdmlkdWFsIG1haWxib3hlcywgYWRkCj4g
PiBjb21wYXRpYmxlIHN0cmluZ3MgZm9yIHRoZSBwcmV2aW91c2x5IHVuc3VwcG9ydGVkIG1haWxi
b3ggd2l0aCB0aGVpcgo+ID4gbmFtZSBhdCB0aGUgZW5kIG9mIHRoZSBjb21wYXRpYmxlIHN0cmlu
Zy4gVGhlIGN1cnJlbnRseSBzdXBwb3J0ZWQgZmlyc3QKPiA+IG1haWxib3gsIGNhbGxlZCBDOTEw
VCwgaGFzIGl0cyBjb21wYXRpYmxlIHN0cmluZyBrZXB0IHVuY2hhbmdlZCBmb3IKPiA+IGNvbXBh
dGliaWxpdHkuCj4gPiAKPiA+IExpbms6IGh0dHBzOi8vZ2l0LmJlYWdsZWJvYXJkLm9yZy9iZWFn
bGV2LWFoZWFkL2JlYWdsZXYtYWhlYWQvLS9yYXcvbWFpbi9kb2NzL1RIMTUyMCUyMFN5c3RlbSUy
MFVzZXIlMjBNYW51YWwucGRmIFsxXQo+ID4gU2lnbmVkLW9mZi1ieTogSWNlbm93eSBaaGVuZyA8
emhlbmd4aW5nZGFAaXNjYXMuYWMuY24+Cj4gPiAtLS0KPiAKPiBTbyB0aGF0IGlzIGEgdjIuIEFs
d2F5cyB2ZXJzaW9uIHlvdXIgcGF0Y2hlcy4KCkNvbnNpZGVyaW5nIHRoaXMgaXMgb25seSBvbmUg
cGF0Y2gsIEkgZG9uJ3QgdGhpbmsgaXQgcXVhbGlmaWVzIHRvIHJhaXNlIHRoZQp3aG9sZSBwYXRj
aHNldCB0byB2MiwgY29uc2lkZXJpbmcgbW9zdCBvZiBpdCBpcyBuZXcuCgo+IAo+IAo+ID4gIERv
Y3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9tYWlsYm94L3RoZWFkLHRoMTUyMC1tYm94
LnlhbWwgfCA2ICsrKysrLQo+ID4gIDEgZmlsZSBjaGFuZ2VkLCA1IGluc2VydGlvbnMoKyksIDEg
ZGVsZXRpb24oLSkKPiA+IAo+ID4gZGlmZiAtLWdpdCBhL0RvY3VtZW50YXRpb24vZGV2aWNldHJl
ZS9iaW5kaW5ncy9tYWlsYm94L3RoZWFkLHRoMTUyMC1tYm94LnlhbWwgYi9Eb2N1bWVudGF0aW9u
L2RldmljZXRyZWUvYmluZGluZ3MvbWFpbGJveC90aGVhZCx0aDE1MjAtbWJveC55YW1sCj4gPiBp
bmRleCAwOTcxZmI5Nzg5NmVmLi4yZDU0OGFiZThmZDZmIDEwMDY0NAo+ID4gLS0tIGEvRG9jdW1l
bnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL21haWxib3gvdGhlYWQsdGgxNTIwLW1ib3gueWFt
bAo+ID4gKysrIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL21haWxib3gvdGhl
YWQsdGgxNTIwLW1ib3gueWFtbAo+ID4gQEAgLTE3LDcgKzE3LDExIEBAIG1haW50YWluZXJzOgo+
ID4gIAo+ID4gIHByb3BlcnRpZXM6Cj4gPiAgICBjb21wYXRpYmxlOgo+ID4gLSAgICBjb25zdDog
dGhlYWQsdGgxNTIwLW1ib3gKPiA+ICsgICAgZW51bToKPiA+ICsgICAgICAtIHRoZWFkLHRoMTUy
MC1tYm94ICMgQzkxMFQKPiA+ICsgICAgICAtIHRoZWFkLHRoMTUyMC1tYm94LWU5MDIKPiA+ICsg
ICAgICAtIHRoZWFkLHRoMTUyMC1tYm94LWM5MDYKPiA+ICsgICAgICAtIHRoZWFkLHRoMTUyMC1t
Ym94LWM5MTByCj4gCj4gTXkgcHJldmlvdXMgY29tbWVudHMgc3RhbmQgLSBJIHNlZSBubyB1c2Vy
cyBvZiBpdCwgdW5sZXNzIEkgbWlzc2VkIHNvbWUKPiBjb2RlIGluIHRoaXMgcGF0Y2hzZXQgKEkg
c2tpbW1lZCBicmllZmx5KS4gV2hpY2ggcGF0Y2ggaXMgdGhlIHVzZXI/CgpXZWxsIEknbSBva2F5
IHRvIGp1c3QgZHJvcCBpdCwgaG93ZXZlciBJIHRoaW5rIG90aGVyIHByb2plY3RzIGFyZSBvbmx5
CmFjY2VwdGluZyBEVCB1c2FnZXMgaWYgdGhlIGtlcm5lbCBEVCBiaW5kaW5nIGFjY2VwdGVkIHRo
ZW0sIGFuZCB3ZSBkbyBoYXZlCkRUIGJpbmRpbmdzIHRoYXQgdGFyZ2V0IHB1cmVseSBvdXQtb2Yt
dHJlZSB1c2FnZXMgKGUuZy4KbmV0L3dpcmVsZXNzL2VzcCxlc3A4MDg5LnlhbWwgKSwgc28gbGFj
ayBvZiBtYWlubGluZWQgdXNhZ2Ugc2VlbXMgdG8gYmUgbm90CmVub3VnaCBhIHJlYXNvbiB0byBk
cm9wIGNvbXBhdGlibGUgc3RyaW5ncy4KClRoYW5rcywKSWNlbm93eQoKPiAKPiAKPiBCZXN0IHJl
Z2FyZHMsCj4gS3J6eXN6dG9mCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5m
cmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xp
bnV4LXJpc2N2Cg==
