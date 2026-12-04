Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08FE660A5BD5
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 02:20:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wg/xKMdw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XLUe+owV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UL0UP3PGwY7cOKpsZWAzs6zWQOXbXin6ox8mQwRJrEE=; b=wg/xKMdw82gC4k3NI7HdnvtrqS
	MQBIX4NDMRF1GgzCvd978jrNcVYrn8u0+2OzHSaJY21wOiK/mXN/CmCmbQEQoeqJ3zOe+3gKw/tBF
	BYRF6AEaJqVUkO46SpwEAOYtuvrcJOJPJLgsCnGEhiWjLrpgZ1FCAwoRu3ef5PyPOSlWr6v9Fg/Mz
	EmFtRIrjo+Kgh6AUzzJAyy3PT5jQxuHcsC19qFwCj4E9Vuj09wRp5FSMlcbzUp7ejLCWGEVb8JnOs
	X6ZwZ0KWXjBa9kB+Um4IgD7/+IU5imdYtXd1bkCk7P++bPpDqfpw+VlPn0+kzAsIu0MbzmMrp2KwW
	0nxG+mVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZIum-0000000GPOW-2fbL;
	Fri, 04 Dec 2026 02:20:48 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZIuk-0000000GPOE-1yHL
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 02:20:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D715D405B6
	for <linux-riscv@lists.infradead.org>; Fri,  4 Dec 2026 02:20:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD20C1F00A0A
	for <linux-riscv@lists.infradead.org>; Fri,  4 Dec 2026 02:20:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796350845;
	bh=r5HP5sxU9+k1mB+0+xXMy0CM1AIuiY1XnBhEA4/a/xM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=XLUe+owVjLg6VQ15x73FPmYOeVnc3cfqNv1xe3vzrbhiWnwqztFxz2RxcqEbaEooj
	 uEvT4YlsenwKexzyfv1ho5zfzO8C7eBDM2yHtvBTZbvd3LAI7d8bgrMWI5UPndLxLt
	 WRcZ/OjV4k7We2Q90ArPKwZOhJPBJT41KwsTsUEVlFGZgTMyIgdyEXZPGxtxalJehm
	 hAWcJVusw7OkwNsfij7zmpUkw+8T0xWmO7j1t0fTVS+qJoUaOcbSx6uJNTRZeFr50s
	 pJyj5rAxKUupObrOZ7bgSQnLMLBDYa3chQm8cL6l4zBfgmYTdvw6VSvDj3lt7kZXfr
	 6DatySFb2TY6A==
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so2571935e9.2
        for <linux-riscv@lists.infradead.org>; Thu, 03 Dec 2026 18:20:45 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGqPLkNOQwWpqpKl+OI/qbqGgQuYrMPeuYspAb67zM1bltONKa7FjUvjrcLwxcWfr+h6hHd74O61PorZQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z+361nAIRcaD5Pa+QI7ZT0S8Ul1hXFdro2JKbntV1e7egzQoljI
	kh0lEEWOcW3mllkS9nRWofYqg3zCLWLmucacYr2yj2+7ICDwlsGiRLi14VppwPqeI7l4GAttchy
	4TaFdlXZsaUwzPN/NpCSW9L2+01wdxaA=
X-Received: by 2002:a05:600c:4fc3:b0:4bb:52d8:73ef with SMTP id
 5b1f17b1804b1-4bbeb913aadmr8677065e9.34.1796350844382; Thu, 03 Dec 2026
 18:20:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260622134018.817508-1-guoren@kernel.org> <4c6c6ce1-d556-e52e-d180-e9551210f976@kernel.org>
In-Reply-To: <4c6c6ce1-d556-e52e-d180-e9551210f976@kernel.org>
From: Guo Ren <guoren@kernel.org>
Date: Fri, 4 Dec 2026 10:20:31 +0800
X-Gmail-Original-Message-ID: <CAJF2gTS2F8h6YdSZd2dyDUS4o-i+V43Qc5zy2fcmVhEucyoi5w@mail.gmail.com>
X-Gm-Features: Aa3M54r91tx5RPRG0LJ78hdTMfSSWm_0jdR9PhEBUK52muHjT8pjgtkwlX5iBOI
Message-ID: <CAJF2gTS2F8h6YdSZd2dyDUS4o-i+V43Qc5zy2fcmVhEucyoi5w@mail.gmail.com>
Subject: Re: [PATCH] riscv: Report dying CPU to RCU in IPI_CPU_STOP
To: Paul Walmsley <pjw@kernel.org>
Cc: palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	samuel.holland@sifive.com, tglx@kernel.org, bigeasy@linutronix.de, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, Huacai Chen <chenhuacai@loongson.cn>, 
	Jonas Jelonek <jelonek.jonas@gmail.com>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	Steven Rostedt <rostedt@goodmis.org>, Jiayuan Chen <jiayuan.chen@linux.dev>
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
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgUGF1bCwKCk9uIFR1ZSwgRGVjIDEsIDIwMjYgYXQgOTo0MuKAr0FNIFBhdWwgV2FsbXNsZXkg
PHBqd0BrZXJuZWwub3JnPiB3cm90ZToKPgo+IE9uIE1vbiwgMjIgSnVuIDIwMjYsIEd1byBSZW4g
d3JvdGU6Cj4KPiA+IEZyb206ICJHdW8gUmVuIChBbGliYWJhIERBTU8gQWNhZGVteSkiIDxndW9y
ZW5Aa2VybmVsLm9yZz4KPiA+Cj4gPiBUaGlzIGlzIGEgcG9ydCBvZiBNSVBTIGNvbW1pdCA5ZjNm
M2JkYzZkOWRhYzEgKCJNSVBTOiBzbXA6IHJlcG9ydAo+ID4gZHlpbmcgQ1BVIHRvIFJDVSBpbiBz
dG9wX3RoaXNfY3B1KCkiKSBpbnNwaXJlZCBieSB0aGUgTG9vbmdhcmNoCj4gPiBtYWlsaW5nIHRo
cmVhZC4KPiA+Cj4gPiBUaGUgc21wX3NlbmRfc3RvcCgpIHBhcmtzIGFsbCBzZWNvbmRhcnkgQ1BV
cyBpbiBJUElfQ1BVX1NUT1AsIHdoaWNoCj4gPiBtYXJrcyB0aGUgQ1BVIG9mZmxpbmUgZm9yIHRo
ZSBzY2hlZHVsZXIgdmlhIHNldF9jcHVfb25saW5lKGZhbHNlKSwKPiA+IGJ1dCBuZXZlciBpbmZv
cm1zIFJDVSwgc28gUkNVIGtlZXBzIGV4cGVjdGluZyBhIHF1aWVzY2VudCBzdGF0ZQo+ID4gZnJv
bSBDUFVzIHRoYXQgYXJlIG5vdyBzcGlubmluZyBmb3JldmVyIHdpdGggaW50ZXJydXB0cyBkaXNh
YmxlZC4KPiA+Cj4gPiBQbGVhc2UgcmVhZCB0aGUgTUlQUyBjb21taXQgbWVudGlvbmVkIGJlZm9y
ZSBmb3IgZGV0YWlscy4KPgo+IFRoZSBNSVBTIGNvbW1pdCBtZXNzYWdlIGltcGxpZXMgdGhhdCB0
aGlzIGlzIGEgY29uY2VybiB3aGVuCj4gYXJjaF9pcnFfd29ya19oYXNfaW50ZXJydXB0KCkgcmV0
dXJucyBmYWxzZS4gIFRoaXMgb25seSBoYXBwZW5zIG9uIFJJU0MtVgo+IHdoZW4gIUNPTkZJR19T
TVAuICBTbyBJJ20gY3VyaW91cyAtIHdlcmUgeW91IGFibGUgdG8gb2JzZXJ2ZSB0aGUKPiBmYWls
dXJlIG9uIFJJU0MtViB0aGF0IHdhcyBvYnNlcnZlZCBvbiBNSVBTPwoKVGhhbmtzIGZvciBwb2lu
dGluZyB0aGlzIG91dC4gVGhlIHBhdGNoIHdhcyBtb3RpdmF0ZWQgYnkgdGhlIE1JUFMgYW5kCkxv
b25nQXJjaCBmaXhlcywgcmF0aGVyIHRoYW4gYW4gb2JzZXJ2ZWQgZmFpbHVyZSBvbiBSSVNDLVYu
CgpNeSBjb25jZXJuIHdhcyB0aGUgY29uc2lzdGVuY3kgYmV0d2VlbiB0aGUgQ1BVJ3Mgb25saW5l
IHN0YXRlIGFuZApSQ1UncyBDUFUtdHJhY2tpbmcgc3RhdGUgd2hlbiBhIENQVSBpcyBwZXJtYW5l
bnRseSBzdG9wcGVkLgoKLS0KQmVzdCBSZWdhcmRzCiBHVU8gUmVuCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QK
bGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
