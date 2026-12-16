Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A43D606A32C
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 09:35:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H/B5i/yE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n1yDx9Ml
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yez8T7GzEqjv+IyBmcGydGyILpW86WDK44pT+qmfzjQ=; b=H/B5i/yEI8XL70KCPHcFyWZIJz
	s/wJcOqHST8xKTcDyjstLq/7naIjrSJmNPlycI5JXf4qU50ZZR3hBnYtJdYxatEPvjFeSVDwMXUGt
	lH0im3O7JTHL7t33ZHPONwsTPVM0HOy9iwffk6XFoBjEm6E9uEJswfnnCRb0fq4T66L2jmiJOtmlw
	SXy0ZPuGi2zB+GXh0bDxfEoeo+8HNvXGWUWpBIAVuZB0OIygPoCwti7oDcHXHlozb+XIwJVUy8HI0
	Ht4O7KNG6PUCg7OIKJ4RHktigs3cKh5edbBE4YK+fm6rAycnSdj6Wm292cZX+ev8yKi6LS86nlhq9
	SAFzSUXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlQ1-0000000DAMg-3ndY;
	Wed, 16 Dec 2026 09:35:29 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlPz-0000000DAMD-2LdN
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 09:35:28 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so11669245e9.0
        for <linux-riscv@lists.infradead.org>; Wed, 16 Dec 2026 01:35:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797413725; x=1798018525; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A5yfw2hP7w0dcTFyyd8H86BdibDzjyjtx4x37VXeIPI=;
        b=n1yDx9MlhHou2UfO32p5OPsrf/4zkPAOBUulLPA+VrHAgL9mxMUqgSw1Sjn2nSsLv9
         vQg+JqsLPTyEP2rq6zC6wBW7qLhaNq+qoE6jduc3rf9Yiuj/bTyqn4jzKa+yiD/hAwZl
         xE90mqYfMBWs16wOWc0ZarKX25TuUcYr4Tp1ho7qNN4SnR5hxpmA0kQj3G4H/Eo7+OHl
         g5BW7OFBWDSc2pZHwWNav8t1W1INIINq60v5K/SbE+9LrOkxoA55ry3Cwsqj5IWaJmx7
         v8QeVxJPha4QDZ3vZRU8aXEPrh8nkvBkCUjpj2kArWWoQWGlI7axmovduBaHTM7pAxot
         jqLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413725; x=1798018525;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A5yfw2hP7w0dcTFyyd8H86BdibDzjyjtx4x37VXeIPI=;
        b=izrHJytkrtZdFEZo2xhFYjgGzVOuG/IjzLp8aS6THXqy44l6YX8acd3+rkc8BBcaTb
         uJg6iSpLbl0ANgBf/Cc63t98xUJStimhep6B9chnlI6WxuCBW+BO+H30I8Ym+gxgVv2j
         nletHcJSjoZ0C5WBueXu1U8ah1ZtvjefeJFq/P6zkG92ErNYXJ9Z7DCUYdUv0jfD2IZx
         lAwjFxc/PW1k7Qe7olnXHrVnDW5vBTjMqCiF9uL31myRQ+Gb7VHK9syIcmhH4vt7z3fP
         Zm2KHmIya/XJaXzea5iLslV7ZLStoE+UTT/F1X2tMNnFjO6GIKLMpjpZOqrTsywkYKoA
         hBwg==
X-Forwarded-Encrypted: i=1; AL+hErGhNM4pjz71VxCgQj/9se1sa5xiTA2Pj83mnyJMVQwBP2tb7ecB9rNgUbR0O9veqhmBULANr0vL/2juJg==@lists.infradead.org
X-Gm-Message-State: AB4q+uHJgWVkkZkOEoCj4PFuM/uW8S1kQ8Zz+SBJwChPPB4UCtvmnWdj
	blleWskY5ux3HebdVa+2nWEzxlN8DE+q2sHKXs7iQErG3TRYIsknQvbp
X-Gm-Gg: AZFdTZd6+8Z3oVC2bDGZd0aPT81mc9b7aKMBJGEUW2eFF1TDfT/NRSXmNKTuMGZkQsX
	PvyppsgYkAyxaKzAi9Xcen76joeZsaD/bgbZKguiVlm7krGQn2V3ka8rxR8SNL+lzIvvexcOXg8
	k0HdECUQtUqQDzEndQA5zbmJYNOh3GWJtY3w8Q7pIXMt+MUFQHgYbhQsdJDNONTLHVbkDaqce0e
	ib+NyyIggJcC/y+pdiWCYSX3GOcsVjwFhtExBrT/W7tooKH7c3oZh4D84UOdTFT4k6u+bgrLh67
	Jf4EpTuEY3a+WqVy4TNE8eJ+sCMsr0aVaUw1IlYQuuvLS462KiQ9LLj/t8+f/+Oipdq+s7wY4Mt
	m2A3grIuBBW3azUqy5+CVxjtzVQvF4X0Qzqxfi5+gjwQVJ74wYPnlUG6Ptfuf6oomKVHRRbZ0r0
	vF+/DUhjYBNlcBafPPGWz/6hFwzCtxMGuBSYPHnGoBD9toOtvQMdt9L3xi7sARz+TSwEaKKCqdx
	bR1unmp4gf+RA0jzc0j0m+uQQxqzI9yPbOom1P/dyyzBgkyhDeefEa9pTWfBrIiK5mjUyrVa1yc
	aF4Rg0BEwFTj5OgexIgI3Jp6tYGlx/3XYO53tDkaNz8JN1DxbsqREK+xzDx5tSPZ/NRbdS4IgBQ
	SyiKIeCoomb0=
X-Received: by 2002:a05:600c:4f86:b0:4bb:e992:1ddc with SMTP id 5b1f17b1804b1-4bd936d290fmr34417905e9.31.1797413725497;
        Wed, 16 Dec 2026 01:35:25 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2b3dsm123562735e9.13.2026.12.16.01.35.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:35:25 -0800 (PST)
Date: Wed, 16 Dec 2026 09:35:24 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Nylon Chen <nylon.chen@sifive.com>
Cc: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Shuah
 Khan <shuah@kernel.org>, linux-riscv@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, Zong Li
 <zong.li@sifive.com>
Subject: Re: [PATCH 0/2] riscv: Add support for vector misaligned load/store
Message-ID: <20261216093524.01043e0a@pumpkin>
In-Reply-To: <CAHh=Yk9G-FcYkLP7RKjK9sEh=S5nsGHZHrjPTW=agMHNCXX0kQ@mail.gmail.com>
References: <20261116-riscv-vector-misaligned-v1-0-6c4d0ca905b7@sifive.com>
	<20261117131227.3919c5bd@pumpkin>
	<CAHh=Yk9G-FcYkLP7RKjK9sEh=S5nsGHZHrjPTW=agMHNCXX0kQ@mail.gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_013527_613117_CFF2072B 
X-CRM114-Status: GOOD (  25.90  )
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
X-Spam-Status: No, score=-2.6 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCAxNiBEZWMgMjAyNiAxMToyNDozOCArMDgwMApOeWxvbiBDaGVuIDxueWxvbi5jaGVu
QHNpZml2ZS5jb20+IHdyb3RlOgoKPiBEYXZpZCBMYWlnaHQgPGRhdmlkLmxhaWdodC5saW51eEBn
bWFpbC5jb20+IOaWvCAyMDI25bm0MTHmnIgxN+aXpemAseS6jCDkuIvljYg5OjEy5a+r6YGT77ya
Cj4gPgo+ID4gT24gTW9uLCAxNiBOb3YgMjAyNiAyMzozODozNiAtMDgwMAo+ID4gTnlsb24gQ2hl
biA8bnlsb24uY2hlbkBzaWZpdmUuY29tPiB3cm90ZToKPiA+ICAKPiA+ID4gVGhpcyBzZXJpZXMg
YWRkcyBlbXVsYXRpb24gc3VwcG9ydCBmb3IgbWlzYWxpZ25lZCBSSVNDLVYgdmVjdG9yCj4gPiA+
IGxvYWQvc3RvcmUgaW5zdHJ1Y3Rpb25zLCB3aGljaCBtYXkgY3VycmVudGx5IGZhdWx0L3RyYXAg
d2l0aG91dCBiZWluZwo+ID4gPiBoYW5kbGVkIG9uIGhhcmR3YXJlIHRoYXQgZG9lcyBub3QgcHJv
dmlkZSBtaXNhbGlnbmVkIHZlY3RvciBtZW1vcnkKPiA+ID4gYWNjZXNzIHN1cHBvcnQuCj4gPiA+
Cj4gPiA+IFBhdGNoIDEgaW1wbGVtZW50cyB0aGUgdHJhcCBoYW5kbGVyLCB3aXRoIGVtdWxhdG9y
cyBmb3IgdmVjdG9yCj4gPiA+IGxvYWQvc3RvcmUgY292ZXJpbmcgdW5pdC1zdHJpZGUsIHN0cmlk
ZWQsIGluZGV4ZWQgKG9yZGVyZWQgYW5kCj4gPiA+IHVub3JkZXJlZCksIHNlZ21lbnQsIHdob2xl
LXJlZ2lzdGVyLCBhbmQgZmF1bHQtb25seS1maXJzdCBmb3JtcywgZm9yCj4gPiA+IGJvdGggdXNl
ciBhbmQga2VybmVsIG1vZGUgdHJhcHMuICAKPiA+Cj4gPiBJJ2QgaGF2ZSB0aG91Z2h0IHRoYXQg
dGhlIGNvc3Qgb2YgZW11bGF0aW9uIHdvdWxkIHNvIGhpZ2ggdGhhdCB5b3UKPiA+IHJlYWxseSBk
b24ndCB3YW50IHRvIGJlIGRvaW5nIGl0IGF0IGFsbC4KPiA+IEkgZ3Vlc3MgeW91IGNhbid0IHN0
b3AgdXNlcnNwYWNlICh0aGV5J2xsIGp1c3Qgd29uZGVyIHdoeSB0aGVpciBvcHRpbWlzZWQKPiA+
IHZlY3RvciBmdW5jdGlvbnMgcGVyZm9ybSBzbyBiYWRseSksIGJ1dCBJIGNhbnQgc2VlIGFueSBy
ZWFzb24gZm9yIGZpeGluZwo+ID4gdXAgZmF1bHRzIGluIGtlcm5lbCBzcGFjZS4KPiA+Cj4gPiBE
YXZpZCAgCj4gSGkgRGF2aWQsCj4gCj4gRmFpciBwb2ludC4gSSdsbCByZW1vdmUgZ2VuZXJhbCBr
ZXJuZWwtbW9kZSBlbXVsYXRpb24gaW4gdGhlIG5leHQKPiByZXZpc2lvbiBhbmQgcmVzdHJpY3Qg
Zml4dXBzIHRvIHRyYXBzIG9yaWdpbmF0aW5nIGZyb20gdXNlcnNwYWNlLgo+IFRoZSBib290LXRp
bWUgdmVjdG9yIG1pc2FsaWdubWVudCBwcm9iZSdzIHNwZWNpYWwga2VybmVsIHRyYXAgcGF0aCB3
aWxsIHJlbWFpbi4KPiAKPiBXaXRob3V0IHRoaXMgcGF0Y2gsIGlmIGhhcmR3YXJlIGRvZXMgbm90
IGhhbmRsZSB2ZWN0b3IgbWlzYWxpZ25lZAo+IGFjY2Vzc2VzIGFuZCBmaXJtd2FyZSBkZWxlZ2F0
ZXMgdGhlIHRyYXAgdG8gUy1tb2RlIHJhdGhlciB0aGFuCj4gZW11bGF0aW5nIGl0LCBMaW51eCBo
YXMgbm8gdmVjdG9yIGZpeHVwIHBhdGggYW5kIHRoZSB0YXNrIG1heSByZWNlaXZlCj4gU0lHQlVT
LiBUaGUgUy1tb2RlIGhhbmRsZXIgd291bGQgYmUgYW4gb3B0LWluIGZhbGxiYWNrLgo+IAo+IEkn
bGwgYWRkIGEgdXNlci12aXNpYmxlIEtjb25maWcgb3B0aW9uLCBzZXBhcmF0ZSBmcm9tIHNwZWVk
IHByb2JpbmcKPiBhbmQgZGlzYWJsZWQgYnkgZGVmYXVsdC4KPiBJJ2xsIGludmVzdGlnYXRlIHdo
ZXRoZXIgUFJfU0VUX1VOQUxJR04oUFJfVU5BTElHTl9TSUdCVVMpIHNob3VsZAo+IGFwcGx5IHRv
IHZlY3RvciBmYXVsdHM7IHRvZGF5IHRoZXNlIGNvbnRyb2xzIGFyZSBhdmFpbGFibGUgb25seSB3
aGVuCj4gc2NhbGFyIG1pc2FsaWduZWQgYWNjZXNzZXMgYXJlIGVtdWxhdGVkIG9uIGFsbCBDUFVz
LCBzbyBJJ2xsIGNoZWNrCj4gd2hldGhlciB2ZWN0b3Igc3VwcG9ydCBzaG91bGQgYmUgZ2VuZXJh
bGl6ZWQgb3IgZG9jdW1lbnRlZCBhcyBhCj4gbGltaXRhdGlvbi4KPiAKPiBPbmUgS2NvbmZpZyBx
dWVzdGlvbjogc2hvdWxkIHRoaXMgb3B0aW9uIHJlbWFpbiBhdmFpbGFibGUgd2l0aAo+IFJJU0NW
X01fTU9ERT8gSW4gTS1tb2RlL25vLU1NVSBjb25maWd1cmF0aW9ucywgTGludXggbWF5IGJlIHRo
ZSBmaXJzdAo+IHNvZnR3YXJlIGxheWVyIHRvIHJlY2VpdmUgdGhlIHRyYXAgcmF0aGVyIHRoYW4g
cmVseWluZyBvbiBhbiBNLW1vZGUKPiBmaXJtd2FyZSBoYW5kbGVyLiBJIGhhdmUgbm90IHRlc3Rl
ZCB0aGF0IGNvbmZpZ3VyYXRpb24uIFNob3VsZCB0aGUKPiBvcHRpb24gcmVtYWluIGF2YWlsYWJs
ZSB0aGVyZSwgb3Igc2hvdWxkIHRoZSBpbml0aWFsIHNlcmllcyB0YXJnZXQKPiBTLW1vZGUgb25s
eT8KCk5vIGlkZWEsIEkga25vdyBub3RoaW5nIGFib3V0IHJpc2N2IC4uLgoKRGF2aWQKCj4gPiAg
Cj4gPiA+Cj4gPiA+IFBhdGNoIDIgYWRkcyBhIGtzZWxmdGVzdCBleGVyY2lzaW5nIHRoZXNlIGNv
ZGUgcGF0aHMgYWNyb3NzIHRoZQo+ID4gPiB2YXJpb3VzIHZlY3RvciBpbnN0cnVjdGlvbiBmb3Jt
cyBhbmQgZWxlbWVudCB3aWR0aHMuICAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlz
dHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2xpbnV4LXJpc2N2Cg==
