Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46090606A32D
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 19:12:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=te1sqiPK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k8aPej9Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SpLgB4DLAc9s5w8UumNSHG15U1SybKlB0KR8l2PVxRU=; b=te1sqiPKIPPjfM+K93zBy3+A52
	m+UWwcdWlRxOxcSr86B5yEWwC0jMySdg4ug541zaDq4nqwPznLcpWTG/yy/sGFuDLllnQJ+/QX23G
	WPisni0i3p0QlzA2sZMoFaEEL+PPChXrUBeU2H12o6BBhIHzk6Jq9ZxVjiVEe88TktE3ldxP2jVVT
	4CAXuvtG5POnZZpEGj9XFJSHyaic38YvhQbJrhXuuY/TAjQs9uibHgrmrkSHab/QNK00BSEp8HCVZ
	9hQf4LTUryIuSl8wV/USdSg1CqaWzpoxNheWYKobbqalKOmfo+Slpin1DX/oJi9BCIBrH+5Qzz1x1
	I+7SBPgA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYpkf-0000000CbU3-2xGx;
	Wed, 02 Dec 2026 19:12:25 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYpkc-0000000CbTT-2HH9
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 19:12:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DD317457B6
	for <linux-riscv@lists.infradead.org>; Wed,  2 Dec 2026 19:12:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C39F61F0089B
	for <linux-riscv@lists.infradead.org>; Wed,  2 Dec 2026 19:12:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796238741;
	bh=MD82S1+FRuyfe5k6uZcW7ZIvveJ+CbPOBcICnpssa9I=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=k8aPej9QFRQllQ+6kusAmdsvK31cg9EaAajvtNx2kJKsexYPC2XX4J7ACL6TfP59j
	 X0IJD6JbC2e6x+NLqMaAE5WtnR3pjDxKC8nailcm86bv0fZoMXYUuujgZbVVYMKszd
	 yX+YZF7uqitxx8mfu3TuhfSM7B/vMtYritnqyE1kFX0oO1E5n6JXn8RquZVv77oIR7
	 E5mVPBvjbbrMAJZcCVPBZPHyWDEvqHu0lsKzo4rvRTl7w62WyG9cka3HNR5IcQQZb9
	 ANomHp7hBhKbXLngKShD42uznaCf0wjkvc+hu0bClDTDwG4DBPzHcaiLl7qCnqrbZY
	 OO2YXYQJcACLQ==
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-949589c1495so1205483785a.3
        for <linux-riscv@lists.infradead.org>; Wed, 02 Dec 2026 11:12:21 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFs6BRjB/riNL32eGzGfwaxpHyjBF3vUAPgXermoZW/6Bg9tJk1/6a/R9CmzSxL19fVAUGduiE4K7iqMw==@lists.infradead.org
X-Gm-Message-State: APuU4Z+W6umPj2oq+Nn1+in5fpTE2njxqRPqLVnyaYTG7VwgDdHs35Yr
	erWBwkB0JjDm2MLO/lhxHj32Uwf+04CeKl6XWUra8+X5yDpj4wRfaLosEk0a9HxBgkf981PgVeC
	VXDmKENCX+wbAx31kX/RNthg7LIgRjJk=
X-Received: by 2002:a05:620a:29c5:b0:947:7857:bb7c with SMTP id
 af79cd13be357-949ba9e257emr7316034085a.33.1796238740973; Wed, 02 Dec 2026
 11:12:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201042201.3199928-1-song@kernel.org> <undine-1796219381766788557-2cd50063816d16a4@undined.local>
In-Reply-To: <undine-1796219381766788557-2cd50063816d16a4@undined.local>
From: Song Liu <song@kernel.org>
Date: Wed, 2 Dec 2026 11:12:09 -0800
X-Gmail-Original-Message-ID: <CAPhsuW6t--5o3e46-Jmmmhzo_nWQZBozXmiLjQOmvmO8ZYWFQQ@mail.gmail.com>
X-Gm-Features: Aa3M54pI0o_OcGvkUgmuiuAITeRz_AxzB-OfeF7wAhHhaWl_Mkp97eXkiWBh-v0
Message-ID: <CAPhsuW6t--5o3e46-Jmmmhzo_nWQZBozXmiLjQOmvmO8ZYWFQQ@mail.gmail.com>
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	live-patching@vger.kernel.org, linux-arch@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, 
	linux-riscv@lists.infradead.org, bpf@vger.kernel.org, rostedt@goodmis.org, 
	mark.rutland@arm.com, peterz@infradead.org, tglx@kernel.org, 
	frederic@kernel.org, paulmck@kernel.org, catalin.marinas@arm.com, 
	will@kernel.org, maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, 
	chleroy@kernel.org, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, 
	alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, 
	ojeda@kernel.org, kernel-team@meta.com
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTWFzYW1pLAoKVGhhbmtzIGZvciB5b3VyIHJldmlldyEKCk9uIFdlZCwgRGVjIDIsIDIwMjYg
YXQgNjo0OeKAr0FNIE1hc2FtaSBIaXJhbWF0c3UgKEdvb2dsZSkKPG1oaXJhbWF0QGtlcm5lbC5v
cmc+IHdyb3RlOgpbLi4uXQo+Cj4gSW4gbXkgdmlldywgZnRyYWNlIG9wZXJhdGVzIG9uIHRoZSBm
b2xsb3dpbmcgYXNzdW1wdGlvbjogaXQgaXMgYWx3YXlzCj4gc2FmZSB0byBjYWxsIGEgc3RhbmRh
cmQgYHN0YXRpYyBpbmxpbmVgIGhlbHBlciBmdW5jdGlvbiBmcm9tIHdpdGhpbiBhCj4gZnVuY3Rp
b24gbWFya2VkIGBub3RyYWNlYCAob3IgZnJvbSB3aXRoaW4gdGhlIGZ0cmFjZSByZWN1cnNpb24t
Cj4gcHJvdGVjdGlvbiBwYXRoIGluIGNvZGUgY29tcGlsZWQgZm9yIGluc3RydW1lbnRhdGlvbiku
CgpIbW0uLiBEbyB3ZSByZWFsbHkgaGF2ZSB0aGUgcHJvdGVjdGlvbiB0b2RheT8gRm9yIGV4YW1w
bGUsIG9uIHg4NiwKX19zd2l0Y2hfdG8gaXMgbWFya2VkIHdpdGggX19ub3RyYWNlX2Z1bmNncmFw
aC4gQnV0IF9fc3dpdGNoX3RvCmNhbGxzIHN3aXRjaF90b19leHRyYSwgd2hpY2ggY2FsbHMgX19z
d2l0Y2hfdG9feHRyYSwgYW5kIF9fc3dpdGNoX3RvX3h0cmEKaXMgYWN0dWFsbHkgdHJhY2VhYmxl
LiAgSXMgdGhpcyBhIHByb2JsZW0/Cgo+IElmIHRoZSBgbm90cmFjZWAgZGVzaWduYXRpb24gd2Vy
ZSByZW1vdmVkIGZyb20gYW4gaW5saW5lIGZ1bmN0aW9uLCB0aGF0Cj4gZnVuY3Rpb24gLSBzaG91
bGQgaXQgYmUgZ2VuZXJhdGVkIGFzIHN0YW5kYWxvbmUgY29kZSByYXRoZXIgdGhhbiBiZWluZwo+
IGlubGluZWQgLSB3b3VsZCBiZWNvbWUgc3ViamVjdCB0byB0cmFjaW5nLiBUaGlzIGNvdWxkIHRy
aWdnZXIgcmVjdXJzaW9uCj4gd2l0aGluIGZ0cmFjZSBvciBmZ3JhcGguIElmIHRoaXMgb2NjdXJz
IGJlZm9yZSB0aGUgcmVjdXJzaW9uLXByb3RlY3Rpb24KPiBmbGFnIGlzIHNldCwgaXQgY291bGQg
ZXZlbiBsZWFkIHRvIGluZmluaXRlIHJlY3Vyc2lvbi4KPgo+IEluIHYzLCB0aGVyZSBhcmUgc3Rp
bGwgc29tZSBwcm9ibGVtcyBoZXJlOgo+Cj4gLSBQYXRjaCAxMiBtYXJrcyB0cmFjaW5nX2dlbl9j
dHgoKSBhbmQgdHJhY2luZ19nZW5fY3R4X2ZsYWdzKCkgbm90cmFjZSwKPiAgIGJ1dCBhcmNoX2xv
Y2FsX3NhdmVfZmxhZ3MoKSBhbmQgYXJjaF9pcnFzX2Rpc2FibGVkX2ZsYWdzKCkgdGhhdCB0aGV5
Cj4gICBjYWxsIHJlbWFpbiBwbGFpbiBzdGF0aWMgaW5saW5lIG9uIGFybSwgY3NreSwgbG9vbmdh
cmNoLCBtaXBzLCBhbmQKPiAgIHBhcmlzYy4KPiAtIHRyYWNlX3Rlc3RfYW5kX3NldF9yZWN1cnNp
b24oKSByZWFkcyBjdXJyZW50X3RocmVhZF9pbmZvKCkgYmVmb3JlCj4gICBzZXR0aW5nIGN1cnJl
bnQtPnRyYWNlX3JlY3Vyc2lvbiwgeWV0IGN1cnJlbnRfdGhyZWFkX2luZm8oKSBpbgo+ICAgYXJj
aC9taWNyb2JsYXplL2luY2x1ZGUvYXNtL3RocmVhZF9pbmZvLmggaXMgc3RpbGwgcGxhaW4gc3Rh
dGljIGlubGluZS4KPiAtIFBhdGNoIDE0IG1hcmtzIGlzX2tlcm5lbF90ZXh0KCkgbm90cmFjZSBm
b3IgY29yZV9rZXJuZWxfdGV4dCgpIChjYWxsZWQKPiAgIGJ5IHRoZSBNSVBTIGZ1bmN0aW9uIGdy
YXBoIHRyYWNlciksIGJ1dCBpbl9nYXRlX2FyZWFfbm9fbW0oKSB0aGF0IGl0Cj4gICBjYWxscyBy
ZW1haW5zIHBsYWluIHN0YXRpYyBpbmxpbmUuCj4KPiBNb3JlIGltcG9ydGFudGx5LCB0aGVyZSBp
cyBhIHN0cnVjdHVyYWwgbWFpbnRhaW5hYmlsaXR5IHByb2JsZW0uCj4gSXQgaXMgaW1wb3NzaWJs
ZSB0byBrbm93IGluIGFkdmFuY2Ugd2hldGhlciBhIGBzdGF0aWMgaW5saW5lYCBoZWxwZXIKPiBm
dW5jdGlvbiB3aWxsIGFjdHVhbGx5IGJlIGlubGluZWQgb3IgZ2VuZXJhdGVkIGFzIHN0YW5kYWxv
bmUgY29kZS4KPiBVbmxpa2UgYG5vaW5zdHJgIG9uIHg4NiwgdGhlcmUgaXMgbm8gY29tcGlsZS10
aW1lIGNoZWNrIHRvb2wKPiAoc3VjaCBhcyBvYmp0b29sKSBkZXRlY3RpbmcgLSBhY3Jvc3MgZGlm
ZmVyZW50IGFyY2hpdGVjdHVyZXMgLQo+IGNhbGxzIGZyb20gYSBmdW5jdGlvbiBtYXJrZWQgYG5v
dHJhY2VgIHRvIGEgZnVuY3Rpb24gdGhhdCBpcwo+IHRyYWNlYWJsZS4KClRvIGNsYXJpZnksIHRo
ZSBtb3RpdmF0aW9uIGlzIG5vdCB0byB0cmFjZSBmdW5jdGlvbnMgbWFya2VkIHdpdGgKImlubGlu
ZSIuIFdlIG9ic2VydmVkIHRoZSBpc3N1ZSB3aGVuIHdlIHdhbnQgdG8gbGl2ZXBhdGNoIGEKZnVu
Y3Rpb24gbWFya2VkIHdpdGggImlubGluZSIuIElmIHRoZSBmdW5jdGlvbiBpcyBhY3R1YWxseSBp
bmxpbmVkCmJ5IHRoZSBjb21waWxlciwgd2Ugd2lsbCBsaXZlcGF0Y2ggdGhlIGNhbGxlcnMgb2Yg
aXQsIHdoaWNoIHdvcmtzCmFzLWlzLiBIb3dldmVyLCBpZiB0aGUgY29tcGlsZXIgZGVjaWRlcyBu
b3QgdG8gaW5saW5lIHRoaXMgZnVuY3Rpb24sCndlIG5lZWQgZXh0cmEgd29yayBmb3IgdGhlIGxp
dmVwYXRjaCAoYmFzaWNhbGx5IGFwcGx5IGEgYnVuY2ggb2YKcy9pbmxpbmUvX19hbHdheXNfaW5s
aW5lLykuIFRoaXMgaXMgbm90IHRvbyBkaWZmaWN1bHQgb3IgdG9vIG11Y2gKd29yay4gSG93ZXZl
ciwgSSBzdGlsbCBkb24ndCB0aGluayAiaW5saW5lIiBtZWFucyAiaWYgbm90IGlubGluZWQsCnN0
aWxsIG5vdCB0cmFjZWFibGUvbGl2ZXBhdGNoYWJsZSIuCgpUaGFua3MsClNvbmcKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxp
bmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZy
YWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
