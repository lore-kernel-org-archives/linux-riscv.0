Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E731C606A322
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 06:49:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YJRUY1FI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zl4LxSjM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xoWBc+cQPcp9dZlPXWjCjhw+7GqmvgxChFzw9B5e8HY=; b=YJRUY1FIAEbqVAdjx7t/zjr8L8
	uWUvTtisufvaAZ974PiKNi69AkPOJqsqdHl6GCnd9XOTqqj3d21mtfoN0UdEZ9VXpKLec6xhnFG/I
	fl3JkAxPMpBOylmc0qHwi2DQ3fRfMYr1DC0Q0XVA6NY8zfFe6OZ351rkHZE27pLSBL1s9bvL7KkK6
	RUhJYw18fzRxR3FFgW3X+AlO/3tYOYHdWcF09pJnKj4XuKDmnEENvynyCRxGKSwH/MMzKiKbzdKKD
	l/JcFc5rCPA0XThB5GcloD2v9MB2vErssYdYACgMgaEDhkb885Bdzv6bxWzoK5DetpSBGbJEx2tmk
	QcIp5Nhw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ0dZ-0000000Dhih-1zHe;
	Thu, 03 Dec 2026 06:49:49 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ0dX-0000000Dhhe-3129
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 06:49:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3442E455BD
	for <linux-riscv@lists.infradead.org>; Thu,  3 Dec 2026 06:49:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A3B91F00925
	for <linux-riscv@lists.infradead.org>; Thu,  3 Dec 2026 06:49:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796280587;
	bh=2jzuaE1bWX/6j5HY/Qd80Mpre3xGAo8PM/oLCqQdDpc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Zl4LxSjM+sqt7uBGElj38ej6U4fbhItNp0ExhK/agkd9ceqHddUtdcYCjwcTrs10N
	 6zPcEBETEycoh2SnaFXknsip6bg251q1lzHoTT/6+xDQqHiXFDLrYT7Ia7FPAHhEq+
	 cWU9unAgcHiFVqVcxVnH82NvZsBfIRzjARHsk49q6YcRyL1Yuc9KwwDXKDFMKCqXYh
	 yrJ4VTRjW7RqX4S22N01MMYzOGAapoZuE9YRTfmru1LHzX//mKrZh7AuVUnWOSVmg7
	 ZH75rnveoeS4p8bIMKM6e6KPH+NVAp/I5Sgp8HrCy5SJn6OvQztzU3ArRcgnsvIIt9
	 YEpIHsBirfvBA==
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-9214032a2fdso117139596d6.0
        for <linux-riscv@lists.infradead.org>; Wed, 02 Dec 2026 22:49:46 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHEswBvdcYBg0gtIUAcGYJ81pxqX3FMcDjOD1S6WT7QgGlOXnlZEjsgQo/0KNxGROLLrHzg4mtLqZtQrw==@lists.infradead.org
X-Gm-Message-State: APuU4Z+EFJtJKXqYSP+1HU+9qMUde0qA0e3SWE1dy9IJ/ru+ntSreymX
	/t4nSs4mJagMPlghhwEja48Vij66cq+E1yoIHfRrpz7WtLB4QzGJ6cwmeV4pjL1obOJeQJrzXwc
	v/1kmMsg2ZowJ2iJegKjIWPlpKbQymiw=
X-Received: by 2002:a05:6214:495:b0:921:230d:4aeb with SMTP id
 6a1803df08f44-9213497c411mr830253406d6.3.1796280586255; Wed, 02 Dec 2026
 22:49:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201042201.3199928-1-song@kernel.org> <undine-1796219381766788557-2cd50063816d16a4@undined.local>
 <20261202121150.15e37fc8@gandalf.local.home> <undine-1796261589185057774-8ff3144da289638c@undined.local>
In-Reply-To: <undine-1796261589185057774-8ff3144da289638c@undined.local>
From: Song Liu <song@kernel.org>
Date: Wed, 2 Dec 2026 22:49:34 -0800
X-Gmail-Original-Message-ID: <CAPhsuW44j91FSAmn99PD947Fh4EtpG3x0bH65jtxpd4aETMc8A@mail.gmail.com>
X-Gm-Features: Aa3M54q6jR9x-lACfgwhVAjFNHY_u_nV6eO9coevV2Uavf09HAZDX2CQkuA5pPc
Message-ID: <CAPhsuW44j91FSAmn99PD947Fh4EtpG3x0bH65jtxpd4aETMc8A@mail.gmail.com>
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBEZWMgMiwgMjAyNiBhdCA2OjMz4oCvUE0gTWFzYW1pIEhpcmFtYXRzdSAoR29vZ2xl
KQo8bWhpcmFtYXRAa2VybmVsLm9yZz4gd3JvdGU6Cj4KPiBPbiBXZWQsIDIgRGVjIDIwMjYgMTI6
MTE6NTAgLTA1MDAsIFN0ZXZlbiBSb3N0ZWR0IDxyb3N0ZWR0QGdvb2RtaXMub3JnPiB3cm90ZToK
PiA+IE9uIFdlZCwgMDIgRGVjIDIwMjYgMjI6NDk6NDEgKzA5MDAKPiA+ICJNYXNhbWkgSGlyYW1h
dHN1IChHb29nbGUpIiA8bWhpcmFtYXRAa2VybmVsLm9yZz4gd3JvdGU6Cj4gPgo+ID4gPiBNb3Jl
IGltcG9ydGFudGx5LCB0aGVyZSBpcyBhIHN0cnVjdHVyYWwgbWFpbnRhaW5hYmlsaXR5IHByb2Js
ZW0uCj4gPiA+IEl0IGlzIGltcG9zc2libGUgdG8ga25vdyBpbiBhZHZhbmNlIHdoZXRoZXIgYSBg
c3RhdGljIGlubGluZWAgaGVscGVyCj4gPiA+IGZ1bmN0aW9uIHdpbGwgYWN0dWFsbHkgYmUgaW5s
aW5lZCBvciBnZW5lcmF0ZWQgYXMgc3RhbmRhbG9uZSBjb2RlLgo+ID4gPiBVbmxpa2UgYG5vaW5z
dHJgIG9uIHg4NiwgdGhlcmUgaXMgbm8gY29tcGlsZS10aW1lIGNoZWNrIHRvb2wKPiA+ID4gKHN1
Y2ggYXMgb2JqdG9vbCkgZGV0ZWN0aW5nIC0gYWNyb3NzIGRpZmZlcmVudCBhcmNoaXRlY3R1cmVz
IC0KPiA+ID4gY2FsbHMgZnJvbSBhIGZ1bmN0aW9uIG1hcmtlZCBgbm90cmFjZWAgdG8gYSBmdW5j
dGlvbiB0aGF0IGlzCj4gPiA+IHRyYWNlYWJsZS4KPiA+ID4KPiA+ID4gU28sIEkgYW0gb3Bwb3Nl
ZCB0byBtYWtpbmcgZ2xvYmFsIHNlbWFudGljIGNoYW5nZXMgYmVmb3JlIHN1Y2ggdG9vbHMKPiA+
ID4gYXJlIGluIHBsYWNlLgo+ID4KPiA+IENvdWxkIHNpbXBseSBhZGQgYSBjb25maWcgdG8gbWFr
ZSBhbGwgaW5saW5lIG5vcHMuIElmIHlvdSByZWFsbHkgbmVlZAo+ID4gc29tZXRoaW5nIGlubGlu
ZWQsIHlvdSB1c2UgX19hbHdheXNfaW5saW5lLgo+Cj4gQXMgRGF2aWQgbWVudGlvbmVkLCBkZXBl
bmRzIG9uIHRoZSBvcHRpbWl6YXRpb24gbGV2ZWwsIG5vcm1hbAo+ICJzdGF0aWMiIGZ1bmN0aW9u
cyBjYW4gYmUgaW5saW5lZCBzaWxlbnRseS4gTWF5YmUgd2hhdCBTb25nIG5lZWQgaXMKPiBhIGNv
bmZpZyBvcHRpb24gdG8gc2V0ICItZm5vLWlubGluZSIuIDooCgpTdGF0aWMgZnVuY3Rpb25zIGJl
aW5nIGlubGluZWQgc2lsZW50bHkgaXMgbm90IGFuIGlzc3VlIGZvciBsaXZlcGF0Y2guClRoZSBi
aW5hcnkgZGlmZiBhbGdvcml0aG0gd2lsbCBmaWd1cmUgb3V0IHdoaWNoIGZ1bmN0aW9uKHMpIHJl
YWxseSBuZWVkCmxpdmVwYXRjaGluZy4KClRoZSBpc3N1ZSBpcyAiaW5saW5lIGFubm90YXRpb24i
IHBsdXMgIm5vdCBpbmxpbmVkIiAoY29tcGlsZXIgZGVjaXNpb24pCm1lYW5zIG5vdCBsaXZlcGF0
Y2gtYWJsZS4gVGhlIHByb3Bvc2VkIGZpeCBpcyB0byBtYWtlIGlubGluZQphbm5vdGF0aW9uIGRv
ZXMgTk9UIGF1dG9tYXRpY2FsbHkgaW5jbHVkZSAibm90cmFjZSIuCgpEb2VzIHRoaXMgbWFrZSBz
ZW5zZT8KClRoYW5rcywKU29uZwoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmlu
ZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9s
aW51eC1yaXNjdgo=
