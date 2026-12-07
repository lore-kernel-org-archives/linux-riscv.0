Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D089F606A31D
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 18:47:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zm+XrxtQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g09wD2dr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=c9iVyZxSBNgj25/mSXYerhIjZNef1H7AtSSHtTShIGc=; b=zm+XrxtQcEvL8NUOsU1A7tkMbf
	0P+VTnb1w+TwCJ12oD4T+h0eoGpH6XhnfUPfNaUtLBLxK3fZ10rGI2XrFG0OoTLyd3MlkhIQty6VY
	in7F7pQyL7k7a9Y49zVZTW/ont4GTYYLn0sBmOGIGiGEx5/BiWZ5MA+vSJ6Cp74CDPo96cmkpfWJA
	ecEb07/zxnofm/lwL8yUfjthDiHGxeMre/FR6qEDP7Jj5HJfhBQURso8GuK8xtelf038uA6Uq6JUr
	20vfH3yupaq+6mvjIB+Y7kZQZ0Iyy02crfz8msdkbrsSe7WhYEryMajONasflmr3YBtkHYhFvmHdu
	R3uz9siA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadkK-00000006wdC-0WhJ;
	Mon, 07 Dec 2026 18:47:32 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadkI-00000006wce-23fw
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 18:47:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EC98045583
	for <linux-riscv@lists.infradead.org>; Mon,  7 Dec 2026 18:47:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C684B1F00A21
	for <linux-riscv@lists.infradead.org>; Mon,  7 Dec 2026 18:47:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669249;
	bh=cFyZ7tahYf9EiwJb8eKt4atd7ZyZbruIbTnuk9Z2ONA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=g09wD2drTYhTqcFGvBzUuBEw91dUt2VjyKHWLY6qBJNPo7JMWa3tBntFQLrhDUKml
	 OK9PZWNkMro4JGD6JB40PW0c9gZznXUGSWafiQVIJXaTjkQIRkEkHJc9RmmeHJ/2lt
	 2wFyOKDqM9LOtV3e0a8CpqzonkY8nvWBbldXH+zM2MmOwOmFYLoJNIGth6oL1egu+6
	 rCMLHVMng+JYRVDNWzSlaEf8lq6L89oI53iO71gfqjYHgJ1A7IXXX2Oe9xgP+Sgdin
	 ibVeoK5Xj5e5+0u+mqNjQCZhYOOV1AMg5v9tBhV5Ik4MR9VYItOmnG/qPTVDNN6oTe
	 oFLrkIGFIJ8Zg==
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-921d1820958so1456356d6.1
        for <linux-riscv@lists.infradead.org>; Mon, 07 Dec 2026 10:47:29 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFzOC55n1dbEbEy1/TMYQ5AgbQY/sSPijD9qkr80vbuYVpbrpRtTdrKuj+DC4uLbDB2k5slHoyrovOZVw==@lists.infradead.org
X-Gm-Message-State: AB4q+uHvVCBXqj99J5awILpVZ+a/q34niHicdpbI+cINgBN09PVdFNCu
	2KbShUE1H7L8tNuMY1E4sxOW0kEYqqc2ZVLS/SXcxYa9Y48Y6YJSpS7Wuzk47KEViCjSjm3pAzX
	yp8U6l4bwv+bpDYNYn1QeUpYKoEG+prE=
X-Received: by 2002:a05:6214:21a4:b0:921:7c22:8187 with SMTP id
 6a1803df08f44-923b47b1b40mr6443296d6.2.1796669248978; Mon, 07 Dec 2026
 10:47:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201042201.3199928-1-song@kernel.org> <undine-1796219381766788557-2cd50063816d16a4@undined.local>
 <20261202121150.15e37fc8@gandalf.local.home> <undine-1796261589185057774-8ff3144da289638c@undined.local>
 <CAPhsuW44j91FSAmn99PD947Fh4EtpG3x0bH65jtxpd4aETMc8A@mail.gmail.com>
 <undine-1796351292985256604-4bff1b4983af2813@undined.local>
 <CAPhsuW5koAvvdkf7PYhos1FD3skOXUX0UMM4yeMBqwy+myWsKw@mail.gmail.com> <undine-1796398914565982910-3410a3bada702b0f@undined.local>
In-Reply-To: <undine-1796398914565982910-3410a3bada702b0f@undined.local>
From: Song Liu <song@kernel.org>
Date: Mon, 7 Dec 2026 10:47:16 -0800
X-Gmail-Original-Message-ID: <CAPhsuW6HLXijy2kkfmVeQwzfJ8KLc9h+VJ=TnqgEndMHiUmEQg@mail.gmail.com>
X-Gm-Features: Aa3M54oezBwpJIIr_hWUgj-vKbff3FolV4PwI8-1ds9UTOFT_h4tW64dyEBCyHU
Message-ID: <CAPhsuW6HLXijy2kkfmVeQwzfJ8KLc9h+VJ=TnqgEndMHiUmEQg@mail.gmail.com>
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Steven Rostedt <rostedt@goodmis.org>, linux-kernel@vger.kernel.org, 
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

T24gRnJpLCBEZWMgNCwgMjAyNiBhdCA3OjQy4oCvQU0gTWFzYW1pIEhpcmFtYXRzdSAoR29vZ2xl
KQo8bWhpcmFtYXRAa2VybmVsLm9yZz4gd3JvdGU6Cj4KPiBPbiBUaHUsIDMgRGVjIDIwMjYgMjA6
NDQ6MTcgLTA4MDAsIFNvbmcgTGl1IDxzb25nQGtlcm5lbC5vcmc+IHdyb3RlOgo+ID4gSGkgTWFz
YW1pLAo+ID4KPiA+IE9uIFRodSwgRGVjIDMsIDIwMjYgYXQgNjoyOOKAr1BNIE1hc2FtaSBIaXJh
bWF0c3UgKEdvb2dsZSkKPiA+IDxtaGlyYW1hdEBrZXJuZWwub3JnPiB3cm90ZToKPiBbLi4uXQo+
ID4gPiBPbiB0aGUgb3RoZXIgaGFuZCwgaWYgbm90cmFjZSBpcyByZW1vdmVkIGZyb20gaW5saW5l
IG1hY3JvIHdpdGhvdXQgc3RhdGljCj4gPiA+IHZlcmlmaWNhdGlvbiwgYW4gdW4taW5saW5lZCAi
aW5saW5lIiBoZWxwZXIgY2FsbGVkIGZyb20gbm90cmFjZSBvcgo+ID4gPiBmdHJhY2UgcHJlLXJl
Y3Vyc2lvbiBwYXRocyBoYXMgbm8gc3VjaCBzYWZlZ3VhcmQuIFRoYXQgaXMgd2h5IEkgYmVsaWV2
ZQo+ID4gPiB3ZSBuZWVkIGNvbXBpbGUtdGltZSB2YWxpZGF0aW9uIChzaW1pbGFyIHRvIG5vaW5z
dHIgY2hlY2tzKSBiZWZvcmUKPiA+ID4gY2hhbmdpbmcgaW5saW5lIGdsb2JhbGx5Lgo+ID4KPiA+
IEhvd2V2ZXIsIGl0IGFwcGVhcnMgdGhhdCB3ZSBhcmUgdXNpbmcgImlubGluZSIgYXMgIm5vdHJh
Y2UiLCB3aGljaAo+ID4gc2VlbXMgd3JvbmcuIElJVUMsIHJlY3Vyc2lvbiBhdm9pZGFuY2UgaXMg
dGhlIHJlcXVpcmVtZW50IGZvciB0aGUKPiA+IHRyYWNpbmcgc3Vic3lzdGVtLCBidXQgImlubGlu
ZSBtZWFucyBub3RyYWNlIiBhcHBsaWVzIHRvIHRoZSB3aG9sZQo+ID4ga2VybmVsLgo+ID4KPiA+
IFNoYWxsIHdlIHJldmlldyBhbGwgdGhlICJpbmxpbmUiIHVzZXMgaW4gdGhlIHRyYWNpbmcgc3Vi
c3lzdGVtLCBhbmQKPiA+IGFkZCAibm90cmFjZSIgdG8gZnVuY3Rpb25zIHRoYXQgY2Fubm90IGJl
IHRyYWNlZC4gVGhlbiwgd2UgY2FuCj4gPiByZW1vdmUgbm90cmFjZSBmcm9tICJpbmxpbmUiLiBX
b3VsZCB0aGlzIHdvcms/IEFGQUlDVCwgd2UgbWF5Cj4gPiBvciBtYXkgbm90IG5lZWQgYSBzdGF0
aWMgYW5hbHlzaXMgdG9vbCBmb3IgdGhpcy4KPgo+IFllcywgSSB0aGluayB0aGF0IGFwcHJvYWNo
IHNob3VsZCB3b3JrLiBJbiBhbnkgY2FzZSwgSSBiZWxpZXZlIGl0IHdvdWxkCj4gYmUgYmV0dGVy
IHRvIGludHJvZHVjZSBhIHBvc3QtYnVpbGQgdG9vbCB0aGF0IHBlcmZvcm1zIHN0YXRpYyBhbmFs
eXNpcy4KPiBTdGV2ZSwgd2hhdCBkbyB5b3UgdGhpbms/CgpUaGFua3MgTWFzYW1pIQoKVG8gZW5z
dXJlIHdlIGFyZSBvbiB0aGUgc2FtZSBwYWdlLCB0aGUgbmV4dCBzdGVwIHdvdWxkIGJlOgoKMS4g
VGhvcm91Z2hseSByZXZpZXcgYWxsIGluc3RhbmNlcyBvZiAiaW5saW5lIiBpbiB0aGUgdHJhY2lu
ZyBzdWJzeXN0ZW0uCiAgIEFkZCBuZWNlc3NhcnkgIm5vdHJhY2UiIHRvIGZ1bmN0aW9ucyB0aGF0
IHNob3VsZCBub3QgYmUgdHJhY2VkLgoyLiBNb3ZlIG5vdHJhY2UgZnJvbSAiaW5saW5lIiB0byAi
X19hbHdheXNfaW5saW5lIi4gVGhpcyBpcyBqdXN0IGxpa2UgdGhlCiAgIHNldCBkb2VzIG5vdy4K
CkRpZCBJIG1pc3NpbmcgYW55dGhpbmc/CgpTdGV2ZW4sCgpEb2VzIHRoaXMgcGxhbiBsb29rIGdv
b2QgdG8geW91PwoKVGhhbmtzLApTb25nCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlz
dHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2xpbnV4LXJpc2N2Cg==
