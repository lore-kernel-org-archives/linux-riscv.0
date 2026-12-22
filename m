Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F4A606A31A
	for <linux-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 01:35:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f2557wGc;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LvBuFz8x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=b3+ClFxI+XoRX480wtieNtPyJ2862dzrVRlkYc+vkbU=; b=f2557wGc2Cf8Jqm5+J5B9xqHqO
	XtzuW2cjfJTqahk3gtEviFObqjB86HHi+S8P0NCINw9jJkkad0f23T0bF9Y6mnDhSl9V0wcXZ431g
	T8rBrIIfo6D3TDvlF0v8l1CcVI9BBdB0bSkAxnY1aJUHwFe12E84B+v/cjgG5mdBoYIAZu6H27VZF
	cpB+kuiu52rCpbkme/oYRQG1+f8LTrMY7QcWceZaPirZWTGyxLTIQSjWLb5DS+1ghVnHTMHUUujox
	dPFyGSTTEOeL7fBpskJX8GQVlRyt/2qhjyvTDkWy3ZgeGjQJJ1Fq9kVhJRpNHIE67MSCXAxsvUu2G
	htdWROlA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfomV-00000009RGV-3TE2;
	Tue, 22 Dec 2026 01:35:11 +0000
Received: from out-233.mta1.migadu.com ([2001:41d0:203:375::e9] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfomP-00000009RFq-3yWR
	for linux-riscv@lists.infradead.org;
	Tue, 22 Dec 2026 01:35:10 +0000
X-Envelope-To: linux-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=QATC9mk/253pWtqW+q/HH5M0bO2pllOi9+fuEGDgVv0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797903300; v=1; x=1798508100;
 b=LvBuFz8xKvmle7Gx5p22iYr8PdQhqjrg5qRdbpWy4ldfLWGEEkynrTT5pwnZC4rbgcLWcH3V
 qFrXihvUqF8ba/RPYIRQ6HEVmuQYjAls4jTTnA2YxSUvagPacptFq1g70n1U1wvkMCq0XTRWLSs
 GnlpvsAgZcb6M1bnp4ap0eDU=
X-Envelope-To: linux-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id f6d5c8536a3ca840;
	Tue, 22 Dec 2026 01:34:59 +0000
X-Mizu-Trace-ID: f6d5c8536a3ca840
X-Migadu-Flow: FLOW_OUT
Message-ID: <e9d24579-c02b-4996-a378-60bd166d5567@linux.dev>
Date: Tue, 22 Dec 2026 09:34:52 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] riscv: errata: use the T-Head cache operations on the
 C908
To: =?UTF-8?Q?Mateusz_Trzesi=C5=84ski?= <matjss3346@gmail.com>,
 guoren@kernel.org
Cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
 linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
 rabenda.cn@gmail.com, gch981213@gmail.com
References: <20261221121140.36526-1-matjss3346@gmail.com>
 <20261221132715.34498-1-rabenda.cn@gmail.com>
 <CAHuHQG3qqjXc5UXfNTsSnQtqYFM+0jFdq52ecdodj8613cXmsg@mail.gmail.com>
 <20261221150303.1428296-1-rabenda.cn@gmail.com>
 <20261221160058.4581-1-matjss3346@gmail.com>
From: Qingfang Deng <qingfang.deng@linux.dev>
In-Reply-To: <20261221160058.4581-1-matjss3346@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_173508_069041_BD51C8FF 
X-CRM114-Status: GOOD (  14.71  )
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgYWxsLAoKT24gMjAyNi8xMi8yMiAwOjAwLCBNYXRldXN6IFRyemVzacWEc2tpIHdyb3RlOgo+
IE9uIE1vbiwgMjEgRGVjIDIwMjYgMjM6MDM6MDEgKzA4MDAgSGFuIEdhbyA8cmFiZW5kYS5jbkBn
bWFpbC5jb20+IHdyb3RlOgo+PiBJdCB3b3VsZCBiZSBiZXN0IHRvIHByZXBhcmUgYSBtaW5pbWFs
IHRlc3QgY2FzZSBzbyB0aGF0IEkgY2FuIHJlLXRlc3QgaXQuCj4gSGVyZSBpcyBvbmUsIHdpdGhv
dXQgSVBzZWMuIFRoZSBib2FyZCBzZW5kcyBVRFAgcGFja2V0cyBpbiB3aGljaCBldmVyeQo+IHdv
cmQgaXMgdGhlIG51bWJlciBvZiB0aGUgcGFja2V0LCBhbmQgYW5vdGhlciBtYWNoaW5lIGxvb2tz
IGZvciBwYWNrZXRzCj4gd2l0aCB0d28gZGlmZmVyZW50IG51bWJlcnMgaW4gdGhlbS4gQW4gQUkg
YXNzaXN0YW50IChDbGF1ZGUpIHdyb3RlIGl0Lgo+Cj4gT24gdGhlIFNGMjFIODg5OCAoNCBjb3Jl
cyksIDIwMC1ieXRlIHBhY2tldHMsIDYuMTguNjg6Cj4KPiAgICBwcm9jZXNzZXMgIGtlcm5lbCAg
ICAgICAgICAgICAgIGJhZCBwYWNrZXRzCj4gICAgNCAgICAgICAgICB3aXRob3V0IHRoZSBwYXRj
aCAgICA1NyBvZiA2LjkgbWlsbGlvbgo+ICAgIDIgICAgICAgICAgd2l0aG91dCB0aGUgcGF0Y2gg
ICAgIDUgb2YgNi45IG1pbGxpb24KPiAgICAxICAgICAgICAgIHdpdGhvdXQgdGhlIHBhdGNoICAg
ICAwIG9mIDQuMiBtaWxsaW9uCj4gICAgNCAgICAgICAgICBvbmx5IHRoLnN5bmMucyBhZGRlZCAg
MCBvZiA3LjAgbWlsbGlvbgo+ICAgIDQgICAgICAgICAgd2l0aCB0aGUgcGF0Y2ggICAgICAgIDAg
b2YgOS4yIG1pbGxpb24KPgo+IEl0IGxvb2tzIGxpa2UgdGhpcy4gVGhlIHdvcmRzIG9mIHRoZSBv
bGRlciBwYWNrZXQgYXJlIHRoZSBzdGFsZSBvbmVzLAo+IGFuZCB0aGUgYm9yZGVyIGJldHdlZW4g
b2xkIGFuZCBuZXcgaXMgYWx3YXlzIGF0IGEgbXVsdGlwbGUgb2YgMTYgYnl0ZXM6Cj4KPiAgICBi
YWQ6IHdvcmRzIDAtMzYgb2YgNTAgYXJlIGZyb20gcGFja2V0IDUzNjk0NTQ0Nywgd29yZCAzNyBp
cyBmcm9tIHBhY2tldCA1MzY5NDU0ODAKPiAgICBiYWQ6IHdvcmRzIDAtMTIgb2YgNTAgYXJlIGZy
b20gcGFja2V0IDI1NzExLCB3b3JkIDEzIGlzIGZyb20gcGFja2V0IDI1NzEwCj4KPiBTbyBpdCBu
ZWVkcyBzZXZlcmFsIGNvcmVzIHRoYXQgc2VuZCBhdCBvbmNlLiBPbiB0aGUgQTIxMCBwbGVhc2Ug
a2VlcCBpdAo+IG9uIHRoZSBDOTA4IGNvcmVzOgo+Cj4gICAgb3RoZXIgbWFjaGluZTogIC4vY21v
dGVzdCAtcgo+ICAgIEEyMTA6ICAgICAgICAgICB0YXNrc2V0IC1jIDAtMyAuL2Ntb3Rlc3QgPElQ
djQgb2YgdGhlIG90aGVyIG1hY2hpbmU+IDYwIDIwMCA0Cj4KPiBUaGUgSzIzMCBoYXMgb25seSBv
bmUgc3VjaCBjb3JlLCBzbyBubyBiYWQgcGFja2V0cyB0aGVyZSBtYXkgbm90IG1lYW4KPiBtdWNo
LiBBbmQgaWYgdGhlIG5ldHdvcmsgY2FyZCBzbm9vcHMgdGhlIGNhY2hlcyAoZG1hLWNvaGVyZW50
KSwgdGhlIHRlc3QKPiBjYW4gbm90IHNob3cgYW55dGhpbmcuCj4KPj4gSzIzMDogbWltcGlkIDB4
NTAwMDAKPj4gQTIxMDogbWltcGlkIDB4MTAwZDAwMCAoYzkwOHYpCj4gVGhhbmtzLiBTbyBhbGwg
dGhyZWUgZGlmZmVyLCBhbmQgdGhlIHBhdGNoIGNvdWxkIGJlIGxpbWl0ZWQgdG8gMHg4YTAwMAo+
IGlmIEd1byBSZW4gY2FuIGNvbmZpcm0gdGhhdCB0aGUgb3RoZXIgdHdvIGRvIG5vdCBuZWVkIGl0
LgoKRllJLCBTRjIxIHVzZXMgYW4gZWFybGllciByZXZpc2lvbiBvZiBDOTA4IChDOTA4UjBTMiks
IHdoaWNoIG1heSBjb250YWluIApidWdzIHRoYXQgdGhlIGxhdGVzdCByZXZpc2lvbiBmaXhlcy4g
SXQgYWxzbyBkb2VzIG5vdCBoYXZlIHRoZSBzdGFuZGFyZCAKU3Njb2ZwbWYgZXh0ZW5zaW9uIGZv
ciBQTVUgSVJRLCBhbmQgcmVxdWlyZXMgRVJSQVRBX1RIRUFEX1BNVS4KClh1YW5UaWXCoEM5MDhS
MFMywqB1c2VyIG1hbnVhbCBkb2VzIG5vdCBkb2N1bWVudCB0aGUgZXhhY3QgdmFsdWUgb2YgCm1p
bXBpZCwgaW5zdGVhZCBpdCBvbmx5IG1lbnRpb25zIGEgbm9uLXplcm8gdmFsdWUuCgpLaW5kIHJl
Z2FyZHMsCgpRaW5nZmFuZwoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZy
YWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGlu
dXgtcmlzY3YK
