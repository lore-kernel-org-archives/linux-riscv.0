Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B3A5606A31D
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 22:57:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oNU81T3m;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LMXqIHHE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=s6YTas190aEto2TKwc4ONlWkbZbEqlMsn3c/3MfAmCk=; b=oNU81T3mQqPJ1FJ+KnwL7LQ9EJ
	5il5HGDa0CD+sbX86qp/TioCxaiFoGl+En8ay6ollYcJxnhQIq2tNJ/x5rm30dScDvlntB2mM4Q7m
	ssi8dmArMff2Ndpsbrc9NXSIEhm4ohuvGlJ1CMu1mWyP4udH97AIe6WO13bMJwLqyuJ7VtiH9Kglj
	JI5xHAbCzwrvsvp1ef4DRDe8st+z0Vi1098QYyU87rgqBvn4aWJ5wG65H45UNBhAgljXpfgepwg4a
	d6rAhzLqqikw71aTxQ6RwRMRhxhTEJ5pkEL28+NY/cS8UK1e/CLHonSoVzQPoGZFFhvkRLTDlI8ud
	wBg5owXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xahdj-00000007hJj-2V5J;
	Mon, 07 Dec 2026 22:56:59 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xahdi-00000007hJR-3DJD
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 22:56:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D5DDE61940
	for <linux-riscv@lists.infradead.org>; Mon,  7 Dec 2026 22:56:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D9ED1F00A11
	for <linux-riscv@lists.infradead.org>; Mon,  7 Dec 2026 22:56:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796684217;
	bh=H9DnxuIb2FD7oEk5ToV3Bt1nsCILvKLu9WtTShx5BLs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=LMXqIHHEQXOE6JIicfRb001iR4pQpSrKF9yGj6ZbWSJcE5NaB7zBDiK2/5wKTBJxc
	 D+jMqv3Z4XoMXtX4GxhT+zTkWRYyIHNfKIivYT9Vsy/ZAoCX6X1vEA9eMiks+fBAyw
	 m8aGXvAkgV+5+FmxFq8n2C4e+QkeM3RUxRMjJDFXqs1y+gtU04QGguEVp2/iA3LJ6O
	 LcOD6hPtLaYEk7BofUuGKfK7df+NteNBb+UhJOT9PUjBBGpv9G+FVjqApzeLIgMzmG
	 3A2M7LYcHwXr58tGwhJj4qoORTXDc9rkZxVTiqpfp/8D4WOJUvO7mvGMywQl7IlqFH
	 FsNcXH+i31JDw==
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-92110499585so36098826d6.0
        for <linux-riscv@lists.infradead.org>; Mon, 07 Dec 2026 14:56:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEbITiHjdqJVM2t7Gk+q2gjVuJz9FIZ/SGAOf3dRfoy2FlFXU1gRESXEtB80OBiPKeTTSvjuEv/m8Rjxg==@lists.infradead.org
X-Gm-Message-State: AB4q+uFOqFBR+bmNQEj1b1SL4setlZJOiE181tAcohW2WGji+BWS0QIW
	4mpYMcMdGMZniHDDiVrQSNj/oi32U7N0dwvyXBmofzAUGkkVMkNAeRsspN6bURrBxHwqi4v8/rN
	wUajq/ZrFQDw2FSAjVRXvt+Hz0RQ6nf4=
X-Received: by 2002:ad4:5aac:0:b0:921:d697:9f51 with SMTP id
 6a1803df08f44-921e267fd2bmr167203346d6.48.1796684216672; Mon, 07 Dec 2026
 14:56:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201042201.3199928-1-song@kernel.org> <undine-1796219381766788557-2cd50063816d16a4@undined.local>
 <20261202121150.15e37fc8@gandalf.local.home> <undine-1796261589185057774-8ff3144da289638c@undined.local>
 <CAPhsuW44j91FSAmn99PD947Fh4EtpG3x0bH65jtxpd4aETMc8A@mail.gmail.com>
 <undine-1796351292985256604-4bff1b4983af2813@undined.local>
 <CAPhsuW5koAvvdkf7PYhos1FD3skOXUX0UMM4yeMBqwy+myWsKw@mail.gmail.com>
 <undine-1796398914565982910-3410a3bada702b0f@undined.local>
 <CAPhsuW6HLXijy2kkfmVeQwzfJ8KLc9h+VJ=TnqgEndMHiUmEQg@mail.gmail.com> <20261207150759.0c42485d@gandalf.local.home>
In-Reply-To: <20261207150759.0c42485d@gandalf.local.home>
From: Song Liu <song@kernel.org>
Date: Mon, 7 Dec 2026 14:56:45 -0800
X-Gmail-Original-Message-ID: <CAPhsuW4C2LuYhgx49xxc8simnX9tU8H_khE8c77rjEDQ5KEP0w@mail.gmail.com>
X-Gm-Features: Aa3M54oUNi3y-EbRvpXI653lfcq5z1PL9fs4LNShBwGBy6AUA93cHi4GfiEMbhc
Message-ID: <CAPhsuW4C2LuYhgx49xxc8simnX9tU8H_khE8c77rjEDQ5KEP0w@mail.gmail.com>
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
To: Steven Rostedt <rostedt@goodmis.org>
Cc: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org, 
	linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org, 
	bpf@vger.kernel.org, mark.rutland@arm.com, peterz@infradead.org, 
	tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org, 
	catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com, 
	mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org, 
	kernel-team@meta.com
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgU3RldmVuLAoKT24gTW9uLCBEZWMgNywgMjAyNiBhdCAxMjowOOKAr1BNIFN0ZXZlbiBSb3N0
ZWR0IDxyb3N0ZWR0QGdvb2RtaXMub3JnPiB3cm90ZToKWy4uLl0KPiBOb3RlLCBhbGwgb2Yga2Vy
bmVsL3RyYWNlIGhhcyBub3RyYWNlIGJ5IGRlZmF1bHQsIHVubGVzcyB5b3UgZW5hYmxlIHRoZSBu
ZXcKPiBjb25maWcgQ09ORklHX0ZVTkNUSU9OX1NFTEZfVFJBQ0lORywgd2hpY2ggZG9lcyBzZWxl
Y3RpdmUgZW5hYmxpbmcgb2YgZmlsZXMKPiBpbiB0aGUgZGlyZWN0b3J5IGFuZCBtYWtlcyBzdXJl
IGFsbCBmdW5jdGlvbnMgdGhhdCBzaG91bGQgbm90IGJlIHRyYWNlZCBhcmUKPiBtYXJrZWQgd2l0
aCBub3RyYWNlLgo+Cj4gVGhlcmUgYXJlIGxpa2VseSBhIGZldyBwbGFjZXMgaW4gZnRyYWNlLmgg
dGhhdCBuZWVkcyBubyB0cmFjZSB0aGF0Cj4gY3VycmVudGx5IGhhcyBpbmxpbmUgKGxpa2UgZnVu
Y3Rpb25fZ3JhcGhfZW50ZXIoKSkuCj4KPiA+ID4gWWVzLCBJIHRoaW5rIHRoYXQgYXBwcm9hY2gg
c2hvdWxkIHdvcmsuIEluIGFueSBjYXNlLCBJIGJlbGlldmUgaXQgd291bGQKPiA+ID4gYmUgYmV0
dGVyIHRvIGludHJvZHVjZSBhIHBvc3QtYnVpbGQgdG9vbCB0aGF0IHBlcmZvcm1zIHN0YXRpYyBh
bmFseXNpcy4KPiA+ID4gU3RldmUsIHdoYXQgZG8geW91IHRoaW5rPwo+ID4KPiA+IFRoYW5rcyBN
YXNhbWkhCj4gPgo+ID4gVG8gZW5zdXJlIHdlIGFyZSBvbiB0aGUgc2FtZSBwYWdlLCB0aGUgbmV4
dCBzdGVwIHdvdWxkIGJlOgo+ID4KPiA+IDEuIFRob3JvdWdobHkgcmV2aWV3IGFsbCBpbnN0YW5j
ZXMgb2YgImlubGluZSIgaW4gdGhlIHRyYWNpbmcgc3Vic3lzdGVtLgo+ID4gICAgQWRkIG5lY2Vz
c2FyeSAibm90cmFjZSIgdG8gZnVuY3Rpb25zIHRoYXQgc2hvdWxkIG5vdCBiZSB0cmFjZWQuCj4K
PiBZb3Ugc2hvdWxkbid0IG5lZWQgdG8gbG9vayBhdCB0aGUga2VybmVsL3RyYWNlIGRpcmVjdG9y
eSwgYXMgdGhhdCdzCj4gc29tZXRoaW5nIHRoYXQgc2hvdWxkbid0IGJlIGJvdGhlcmVkIHdpdGgg
aXQuCgpUbyBjb25maXJtLCB3ZSBtb3N0bHkgbmVlZCB0byBsb29rIGF0IGZ0cmFjZS5oIGFuZCB0
cmFjZSBmdW5jdGlvbnMgaW4KYXJjaC8qLiBJcyB0aGlzIGNvcnJlY3Q/Cgo+ID4gMi4gTW92ZSBu
b3RyYWNlIGZyb20gImlubGluZSIgdG8gIl9fYWx3YXlzX2lubGluZSIuIFRoaXMgaXMganVzdCBs
aWtlIHRoZQo+ID4gICAgc2V0IGRvZXMgbm93Lgo+Cj4gV2VsbCwgbm90cmFjZSBzaG91bGRuJ3Qg
bmVlZCB0byBiZSBwYXJ0IG9mIF9fYWx3YXlzX2lubGluZSBhcyBhbiBpbmxpbmVkCj4gZnVuY3Rp
b24gaXMgbmV2ZXIgdHJhY2VkIDstKQoKSXQgYXBwZWFycyB0byBtZSB0aGF0IF9fYWx3YXlzX2lu
bGluZSBkb2Vzbid0IGd1YXJhbnRlZSB0aGVyZSBpcyBubwpvdXQtb2YtbGluZSB2ZXJzaW9uIG9m
IHRoZSBmdW5jdGlvbi4gVGhlcmUgYXJlIG11bHRpcGxlIHJlYXNvbnMgZm9yIHRoaXM6CjEuIEFu
IF9fYWx3YXlzX2lubGluZSBmdW5jdGlvbiBjYW4gYmUgY2FsbGVkIHZpYSBhIGZ1bmN0aW9uIHBv
aW50ZXIsIGZvcgogICBleGFtcGxlLCB0Y3A2X2dyb19yZWNlaXZlLgoyLiBBbiBfX2Fsd2F5c19p
bmxpbmUgZnVuY3Rpb24gZGVmaW5lZCBpbiAuYyBmaWxlIGNhbiBiZSBjYWxsZWQgZnJvbSBhbm90
aGVyCiAgIGZpbGUsIGZvciBleGFtcGxlLCBjdXJyZW50X29ial9jZ3JvdXAuCgpUaGVyZWZvcmUs
IEkgdGhpbmsgd2Ugc3RpbGwgbmVlZCBub3RyYWNlIGluIF9fYWx3YXlzX2lubGluZS4gMjIvMjIg
b2YgdjIgaGVyZQphY3R1YWxseSBpbmNsdWRlcyB0aGlzIGNoYW5nZS4gV0RZVD8KClRoYW5rcywK
U29uZwoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGlu
dXgtcmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0
cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
