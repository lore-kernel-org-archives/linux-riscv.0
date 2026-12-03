Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1EF8606A322
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 06:42:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TtsiCuLa;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AzGo0tey
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=krsyog564VFUq0NRZN/fwRPTyh01bzo3pNIGGezQ18o=; b=TtsiCuLa4KN4/5XihMoZtPCq2C
	fWh2S4jhzA2xwwlPUyjV3nfCDFmQ6TgU5tVTJLajJC7UGSXJ3fXpPIim56oekyLILFYTvYgAnFpw1
	WMezt2Zccrl4IXz1wLHENrA07bVwHuW/E8elnw95Sz6ztAXthF8iTy+yURjBxo8JecjqNn5IEZN7d
	vXuenSsWhzoOo2l7qJcNWJzCYFhgO9ABiyE+Wtab6tfArmxsj8aT9t1GYjFsCoLyLvR273aHGBryH
	9vg3vt/dyroLddtrLFuusDZtg5q9K0BuqIWz9yYheWF7N1X2IFMy8dNiC2Xs1K64K7L1MUNPa5yiW
	lB+2fsng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ0W1-0000000DgBl-3wIg;
	Thu, 03 Dec 2026 06:42:01 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ0W0-0000000DgBG-3yK0
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 06:42:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F097D618D4
	for <linux-riscv@lists.infradead.org>; Thu,  3 Dec 2026 06:41:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C49CD1F0089B
	for <linux-riscv@lists.infradead.org>; Thu,  3 Dec 2026 06:41:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796280119;
	bh=Gc9K21NLGpNHpQvg8ghxEr0IMIK29YcPJ2MyIRcSlj4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=AzGo0teykz4qz+AkljG7mg091pTO72xOwCqYZGW2cQohUkp5MU86DHr4jLLZnJm6f
	 tnSJsYp4s1pSQbFLysABHqqPq6wNXeT26L4uPTBoqB6ObaPyncRW1LwVf2S4NYXFYK
	 BSv/uOsF3nihZ8+j/WNpRhRiPgbXNnb7Q73zlB7jWPQ+3TPwVki8rTP79FtlLmhhUU
	 YXYJymVcT4wCHYmi2xuGyuGjIrSCT8sn7KZsZ7c2+alKkMoC34f3jujjU1wN3g9P/5
	 xw/9wt9DBVfk18c4t0BfueD13mj0CBETYvHRGNYTtsH1JSusaEWWsyBgfmJtiai1mt
	 nZI4iFkan0Bkw==
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-93f3c616c84so1057252285a.1
        for <linux-riscv@lists.infradead.org>; Wed, 02 Dec 2026 22:41:59 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE0uMokZqc2riMcr5JH5S2VpMy8+KCrRvpumlWf1ERDeFoU7Ari131HQzG/AU/eYcG5pD/6IR0Q4BEh/w==@lists.infradead.org
X-Gm-Message-State: APuU4Z+VrtaMxl6MW/GKpjqnepuJrIrAKw+92MT5k2G2OY8BqFPC55s2
	hIhtdFBRe56FunhhPt7LGVPHER/Gai+lknXkYvDBGJajTvFktOzwKQfLYGI5QtIA/TwNc0AglKc
	7YxnncJYlfd8vzIIcQ8yMcym/hb0Ia6w=
X-Received: by 2002:a05:620a:72c6:20b0:949:bbc8:4965 with SMTP id
 af79cd13be357-949bbc851b7mr5448041485a.60.1796280118513; Wed, 02 Dec 2026
 22:41:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201042201.3199928-1-song@kernel.org> <undine-1796219381766788557-2cd50063816d16a4@undined.local>
 <CAPhsuW6t--5o3e46-Jmmmhzo_nWQZBozXmiLjQOmvmO8ZYWFQQ@mail.gmail.com> <20261202225643.0004cfb1@pumpkin>
In-Reply-To: <20261202225643.0004cfb1@pumpkin>
From: Song Liu <song@kernel.org>
Date: Wed, 2 Dec 2026 22:41:45 -0800
X-Gmail-Original-Message-ID: <CAPhsuW4xRuQBwV6vJB3NJ9j16nkzzAQUhCc_YPVWF9GGgmD=VQ@mail.gmail.com>
X-Gm-Features: Aa3M54qw8-Bp7v8ylApu1SOGFbXPrqcjRkX3pylXqS_2-pWG_dmnqxr70LRv-Jo
Message-ID: <CAPhsuW4xRuQBwV6vJB3NJ9j16nkzzAQUhCc_YPVWF9GGgmD=VQ@mail.gmail.com>
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
To: David Laight <david.laight.linux@gmail.com>
Cc: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org, 
	linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org, 
	bpf@vger.kernel.org, rostedt@goodmis.org, mark.rutland@arm.com, 
	peterz@infradead.org, tglx@kernel.org, frederic@kernel.org, 
	paulmck@kernel.org, catalin.marinas@arm.com, will@kernel.org, 
	maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, 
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

SGkgRGF2aWQsCgpPbiBXZWQsIERlYyAyLCAyMDI2IGF0IDM6NTbigK9QTSBEYXZpZCBMYWlnaHQK
PGRhdmlkLmxhaWdodC5saW51eEBnbWFpbC5jb20+IHdyb3RlOgo+Cj4gT24gV2VkLCAyIERlYyAy
MDI2IDExOjEyOjA5IC0wODAwCj4gU29uZyBMaXUgPHNvbmdAa2VybmVsLm9yZz4gd3JvdGU6Clsu
Li5dCj4gPiBUbyBjbGFyaWZ5LCB0aGUgbW90aXZhdGlvbiBpcyBub3QgdG8gdHJhY2UgZnVuY3Rp
b25zIG1hcmtlZCB3aXRoCj4gPiAiaW5saW5lIi4gV2Ugb2JzZXJ2ZWQgdGhlIGlzc3VlIHdoZW4g
d2Ugd2FudCB0byBsaXZlcGF0Y2ggYQo+ID4gZnVuY3Rpb24gbWFya2VkIHdpdGggImlubGluZSIu
IElmIHRoZSBmdW5jdGlvbiBpcyBhY3R1YWxseSBpbmxpbmVkCj4gPiBieSB0aGUgY29tcGlsZXIs
IHdlIHdpbGwgbGl2ZXBhdGNoIHRoZSBjYWxsZXJzIG9mIGl0LCB3aGljaCB3b3Jrcwo+ID4gYXMt
aXMuIEhvd2V2ZXIsIGlmIHRoZSBjb21waWxlciBkZWNpZGVzIG5vdCB0byBpbmxpbmUgdGhpcyBm
dW5jdGlvbiwKPiA+IHdlIG5lZWQgZXh0cmEgd29yayBmb3IgdGhlIGxpdmVwYXRjaCAoYmFzaWNh
bGx5IGFwcGx5IGEgYnVuY2ggb2YKPiA+IHMvaW5saW5lL19fYWx3YXlzX2lubGluZS8pLiBUaGlz
IGlzIG5vdCB0b28gZGlmZmljdWx0IG9yIHRvbyBtdWNoCj4gPiB3b3JrLiBIb3dldmVyLCBJIHN0
aWxsIGRvbid0IHRoaW5rICJpbmxpbmUiIG1lYW5zICJpZiBub3QgaW5saW5lZCwKPiA+IHN0aWxs
IG5vdCB0cmFjZWFibGUvbGl2ZXBhdGNoYWJsZSIuCj4KPiBXZWxsLCB0aGUgY29tcGlsZXIgY2Fu
IGlubGluZSBzb21lIChidXQgbm90IGFsbCkgY2FsbHMgdG8gYSBzdGF0aWMKPiBmdW5jdGlvbiBh
bmQgYWxzbyBpbmxpbmUgY2FsbHMgdG8gYSBub24tc3RhdGljIGZ1bmN0aW9uLgo+IFNvIHVubGVz
cyB5b3UgZm9yY2UgZXZlcnl0aGluZyBlaXRoZXIgbm9pbmxpbmUgb3IgYWx3YXlzX2lubGluZQo+
IHlvdSdsbCBhbHdheXMgZ2V0IG11bHRpcGxlIGNvcGllcy4KPiBOb3QgdG8gbWVudGlvbiB0aGUg
J2NvbnN0cHJvcCcgYWx0ZXJuYXRpdmVzIGl0IGNhbiBnZW5lcmF0ZSB3aGVuIG9uZQo+IGFyZ3Vt
ZW50IGlzIGNvbnN0YW50LgoKWWVzLCBpdCBpcyBwb3NzaWJsZSB0aGF0IGEgZnVuY3Rpb24gY2Fu
IGJlIGlubGluZWQgYXQgc29tZSBjYWxsIHNpdGVzLApidXQgbm90IGF0IG90aGVyIGNhbGxzaXRl
cy4gVGhpcyBpcyB2ZXJ5IGNvbmZ1c2luZyBmb3IgdHJhY2luZy4gQnV0CnRoaXMgaXMgbm90IGFu
IGlzc3VlIGZvciBsaXZlcGF0Y2ggYXQgYWxsLiBUaGUgYmluYXJ5IGRpZmYgYWxnb3JpdGhtLAp1
c2VkIGJ5IGtwYXRjaC1idWlsZCBhbmQga2xwLWJ1aWxkLCBjYW4gZWFzaWx5IGZpZ3VyZSBvdXQg
d2hpY2gKZnVuY3Rpb25zIG5lZWQgcGF0Y2hpbmcuIEZvciBleGFtcGxlLCB3ZSBoYXZlIGZ1bmNf
YSBjYWxsZWQgYnkKZnVuY19iIGFuZCBmdW5jX2MsIGFuZCBpdCBpcyBpbmxpbmVkIGluIGZ1bmNf
YiwgYnV0IG5vdCBpbiBmdW5jX2MuCldoZW4gd2UgbGl2ZXBhdGNoIGZ1bmNfYSwgdGhlIGFsZ29y
aXRobSBrbm93cyB3ZSBuZWVkIHRvCnBhdGNoIGJvdGggZnVuY19hIGFuZCBmdW5jX2IuCgpXaXRo
IGN1cnJlbnQgY29kZSwgaWYgZnVuY19hIGlzIE5PVCBtYXJrZWQgYXMgImlubGluZSIsIHRoaXMK
bGl2ZXBhdGNoIHdvcmtzIGZpbmUuICBIb3dldmVyLCBpZiBmdW5jX2EgaXMgbWFya2VkIGFzICJp
bmxpbmUiLAp0aGUgbm90IGlubGluZWQgdmVyc2lvbiBmdW5jX2EgaXMgbm90IGZ0cmFjZWFibGUs
IGFuZCB0aHVzIG5vdApsaXZlcGF0Y2gtYWJsZS4gVGhpcyBpcyB0aGUgaXNzdWUgd2Ugd2FudCB0
byBhZGRyZXNzIGluIHRoaXMgc2V0LgoKSU9XLCB3aXRoIGN1cnJlbnQgY29kZSwgdGhlIGZvbGxv
d2luZyBsaXZlcGF0Y2ggd29ya3M6CgpzdGF0aWMgaW50IGZ1bmNfYSgpIHsgLi4uIH0gLyogd2Ug
bGl2ZXBhdGNoIGZ1bmNfYSAqLwppbnQgZnVuY19iKCkgeyBmdW5jX2EoKTsgfSAvKiBpbmxpbmVk
IGJ5IGNvbXBpbGVyICovCmludCBmdW5jX2MoKSB7IGZ1bmNfYSgpOyB9IC8qIE5PVCBpbmxpbmVk
IGJ5IGNvbXBpbGVyICovCgpCdXQgdGhlIGZvbGxvd2luZyBsaXZlcGF0Y2ggZG9lcyBOT1Qgd29y
azoKCnN0YXRpYyBpbnQgaW5saW5lIGZ1bmNfYSgpIHsgLi4uIH0gLyogd2UgbGl2ZXBhdGNoIGZ1
bmNfYSAqLwppbnQgZnVuY19iKCkgeyBmdW5jX2EoKTsgfSAvKiBpbmxpbmVkIGJ5IGNvbXBpbGVy
ICovCmludCBmdW5jX2MoKSB7IGZ1bmNfYSgpOyB9IC8qIE5PVCBpbmxpbmVkIGJ5IGNvbXBpbGVy
ICovCgpUaGUgY29tcGlsZXIgbWFrZXMgdGhlIHNhbWUgaW5saW5pbmcgZGVjaXNpb25zIGZvciBi
b3RoCmNhc2VzLCBidXQgdGhlICJpbmxpbmUiIGFubm90YXRpb24gbWFrZXMgb3V0IG9mIGxpbmUg
ZnVuY19hCm5vdCBsaXZlcGF0Y2gtYWJsZSwgYmVjYXVzZSAiaW5saW5lIiBpbmNsdWRlcyAibm90
cmFjZSIgYXQKdGhlIG1vbWVudC4KCkRvZXMgdGhpcyBtYWtlIHNlbnNlPwoKVGhhbmtzLApTb25n
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1y
aXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8v
bGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
