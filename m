Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A889606A322
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 04:44:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lNrS5sVR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SK/WBn38
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RuThclyMps5PU4ZvOzMIc5mukoZW2xztPmS+dy3dDb4=; b=lNrS5sVRcL1JUMqwZt9+Gc0TzY
	LWE3oou3F0zrQONFy9KvWpr7MB0OReP7M5dvmvEg7grypmVwJargoJ5JLPJ4tP7C6+DvsetqgBnaE
	P/GFpEugH7Dqig+tF4m+K4N2+aV9eGx5esxL5d6ZzbveRmJ0dKCgIqd2QwDqpztOKStTxiSppTyC4
	Y0SrSYxnAHSbIsdyOVinko1LflXVlMpWBUvcfBKATWPUv/59ch2+FxDKy3P54HNzBjrSoa0th8bmQ
	TwqbrXJDBKviqnBKpaJ81ZBNX3vVRv+OZXQBe/n9siJVQAzSTlP1uR5q3ydnvlV1nQdL2+SV2/077
	lQ5t7GOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZLA5-0000000Geh2-1FRX;
	Fri, 04 Dec 2026 04:44:45 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZL9r-0000000Geg4-0v5v
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 04:44:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4AEDE60D70
	for <linux-riscv@lists.infradead.org>; Fri,  4 Dec 2026 04:44:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 031DE1F00897
	for <linux-riscv@lists.infradead.org>; Fri,  4 Dec 2026 04:44:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796359470;
	bh=5PRs/i2tuPWnrnMo0DYTg62LfLn1rKNH28GRhrP+5Ck=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=SK/WBn38dqB7gOr46EKn7y1HJRBWilffH/lT7NZ6YGP4nwe7icJAX3aGFLKe7uD/M
	 BLEKztI+UrIRojKEIGjVDHAj+HkSOyAaJ3sorHF3mZOujwbeEV1TnBNaIs/CuD0a/j
	 64AcKp63wN7BdgRYuGtMbnj/09wWCrV+7GBWCbVT5lsKQPHlIl+6JCWywalsMtzHle
	 SSSKcmdkyYhIzoOsEgnfqH3HBzRGZr6mYaMUfjPgqeWRBT8e4dqG8lhXm3eJ1w1JG/
	 F4jqCvfgSYrpTmupN/l4Zq5L/AOpt64c1cf1Z+RW0yca2G3XVC2Ot2OD5Zvd2E8HRu
	 2qFI4oOzDGMvw==
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-949664ee41cso55843385a.3
        for <linux-riscv@lists.infradead.org>; Thu, 03 Dec 2026 20:44:29 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH9MNpL3JR9h+OvEGAObPS4+dpJ+JsipWeNVRWoYTKiC+iv66r8kQ8k/psmMvmBUSbalUetXlK5WxUhiQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z8I1ASeGSbW1vurfmeel8llGno5bJnCGJkYMgNZ2zgNYfEfOK4l
	y2nInRIGa2UFL0drkuKZtekx0jUA4q6zVMVUUXvZUFz4xEfMkL3M4YU9kL0VRQAAiELcTswef+A
	vXfJNUCcL0GLUQywvyWGoU57SEB8qbtM=
X-Received: by 2002:a05:620a:468f:b0:949:6d95:f63a with SMTP id
 af79cd13be357-94a82f179e3mr137129485a.78.1796359469233; Thu, 03 Dec 2026
 20:44:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201042201.3199928-1-song@kernel.org> <undine-1796219381766788557-2cd50063816d16a4@undined.local>
 <20261202121150.15e37fc8@gandalf.local.home> <undine-1796261589185057774-8ff3144da289638c@undined.local>
 <CAPhsuW44j91FSAmn99PD947Fh4EtpG3x0bH65jtxpd4aETMc8A@mail.gmail.com> <undine-1796351292985256604-4bff1b4983af2813@undined.local>
In-Reply-To: <undine-1796351292985256604-4bff1b4983af2813@undined.local>
From: Song Liu <song@kernel.org>
Date: Thu, 3 Dec 2026 20:44:17 -0800
X-Gmail-Original-Message-ID: <CAPhsuW5koAvvdkf7PYhos1FD3skOXUX0UMM4yeMBqwy+myWsKw@mail.gmail.com>
X-Gm-Features: Aa3M54qzHdML2ey9EJpKWSmcRDb7YjeeKZ4J0JhPJ36NEj4bYZhLLWKkE5YU6NM
Message-ID: <CAPhsuW5koAvvdkf7PYhos1FD3skOXUX0UMM4yeMBqwy+myWsKw@mail.gmail.com>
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
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTWFzYW1pLAoKT24gVGh1LCBEZWMgMywgMjAyNiBhdCA2OjI44oCvUE0gTWFzYW1pIEhpcmFt
YXRzdSAoR29vZ2xlKQo8bWhpcmFtYXRAa2VybmVsLm9yZz4gd3JvdGU6ClsuLi5dCj4gPgo+ID4g
RG9lcyB0aGlzIG1ha2Ugc2Vuc2U/Cj4KPiBZZXMsIEkgdW5kZXJzdGFuZCB0aGUgbGl2ZXBhdGNo
IGlzc3VlIHlvdSBhcmUgZGVzY3JpYmluZzogd2hlbiBhIGZ1bmN0aW9uCj4gaXMgbWFya2VkIGBp
bmxpbmVgIHdpdGhvdXQgYF9fYWx3YXlzX2lubGluZWAgYW5kIHRoZSBjb21waWxlciBnZW5lcmF0
ZXMKPiBhbiBpbnN0YW5jZSwgdGhlIGltcGxpY2l0IGBub3RyYWNlYCBvbiBgaW5saW5lYCBwcmV2
ZW50cyBmdHJhY2UgKGFuZAo+IHRodXMgZnRyYWNlLWJhc2VkIGxpdmVwYXRjaGluZykgZnJvbSBw
YXRjaGluZyB0aGF0IGNvcHksIHNvIHlvdSBoYXZlIHRvCj4gY29udmVydCBpdCB0byBgX19hbHdh
eXNfaW5saW5lYCBvciBkcm9wIGBpbmxpbmVgIGZvciBzdWNoIGNhc2VzLgo+Cj4gTXkgY29uY2Vy
biBpcyB0aGF0IG1vZGlmeWluZyBpbmxpbmUgbWFjcm9zIGdsb2JhbGx5IGNvdWxkIGxlYWQgdG8g
dGhlCj4gZXhjbHVzaW9uIG9mIGlubGluZSBmdW5jdGlvbiBjYWxscywgaW5jbHVkaW5nIHRob3Nl
IHdpdGhpbiB0aGUgaW50ZXJuYWwKPiBleGVjdXRpb24gcGF0aHMgb2YgZnRyYWNlIGFuZCBjYWxs
LWdyYXBoIHRyYWNpbmcsIGZyb20gdHJhY2luZyAodmlhCj4gYG5vdHJhY2VgKSwgdGh1cyB0aGVy
ZSBpcyBhIHJpc2sgb2YgdGhlIGxvc3Mgb2YgcHJvdGVjdGlvbiBhZ2FpbnN0Cj4gcmVjdXJzaXZl
IGNhbGxzLgo+Cj4gLS0tLS0KPiBGb3IgZXhhbXBsZSwgYHRyYWNpbmdfZ2VuX2N0eCgpYCAvIGB0
cmFjaW5nX2dlbl9jdHhfZmxhZ3MoKWAgKGNhbGxlZCBpbgo+IGBmdW5jdGlvbl90ZXN0X2V2ZW50
c19jYWxsKClgIGJlZm9yZSBgcHJlZW1wdF9kaXNhYmxlX25vdHJhY2UoKWAgYW5kIHRoZQo+IHJl
Y3Vyc2lvbiBjb3VudGVyIGNoZWNrKSBjYWxsIGBhcmNoX2xvY2FsX3NhdmVfZmxhZ3MoKWAgYW5k
Cj4gYGFyY2hfaXJxc19kaXNhYmxlZF9mbGFncygpYCwgYHRyYWNlX3Rlc3RfYW5kX3NldF9yZWN1
cnNpb24oKWAgcmVhZHMKPiBgY3VycmVudGAgdmlhIGBjdXJyZW50X3RocmVhZF9pbmZvKClgIGJl
Zm9yZSBzZXR0aW5nCj4gYGN1cnJlbnQtPnRyYWNlX3JlY3Vyc2lvbmAsIGFuZCBgaXNfa2VybmVs
X3RleHQoKWAgKGNhbGxlZCBieQo+IGBjb3JlX2tlcm5lbF90ZXh0KClgIGluIE1JUFMgYHByZXBh
cmVfZnRyYWNlX3JldHVybigpYCBiZWZvcmUKPiBgZnVuY3Rpb25fZ3JhcGhfZW50ZXIoKWApIGNh
bGxzIGBpbl9nYXRlX2FyZWFfbm9fbW0oKWAuIEFjcm9zcwo+IGFyY2hpdGVjdHVyZXMgd2l0aG91
dCBhbiBvYmp0b29sLWxpa2Ugc3RhdGljIGNoZWNrIGZvciBgbm90cmFjZWAsIGFueQo+IHJlbWFp
bmluZyBvciBmdXR1cmUgcGxhaW4gYHN0YXRpYyBpbmxpbmVgIGhlbHBlciBvbiB0aG9zZSBwYXRo
cyBjYW4KPiBicmVhayBzaWxlbnRseS4KPiAtLS0tLQo+Cj4gQWxzbywgcmVnYXJkaW5nIHlvdXIg
ZWFybGllciBxdWVzdGlvbiBhYm91dCBgX19zd2l0Y2hfdG8oKWA6Cj4KPiA+IEhtbS4uIERvIHdl
IHJlYWxseSBoYXZlIHRoZSBwcm90ZWN0aW9uIHRvZGF5PyBGb3IgZXhhbXBsZSwgb24geDg2LAo+
ID4gX19zd2l0Y2hfdG8gaXMgbWFya2VkIHdpdGggX19ub3RyYWNlX2Z1bmNncmFwaC4gQnV0IF9f
c3dpdGNoX3RvCj4gPiBjYWxscyBzd2l0Y2hfdG9fZXh0cmEsIHdoaWNoIGNhbGxzIF9fc3dpdGNo
X3RvX3h0cmEsIGFuZCBfX3N3aXRjaF90b194dHJhCj4gPiBpcyBhY3R1YWxseSB0cmFjZWFibGUu
ICBJcyB0aGlzIGEgcHJvYmxlbT8KPgo+IFRoYXQgaXMgYWN0dWFsbHkgZmluZSwgYmVjYXVzZSBf
X25vdHJhY2VfZnVuY2dyYXBoIG9uIF9fc3dpdGNoX3RvKCkKPiBpcyBzcGVjaWZpY2FsbHkgZm9y
IGZ1bmN0aW9uX2dyYXBoJ3MgY3VycmVudC0+cmV0X3N0YWNrIHRyYWNraW5nIGFjcm9zcwo+IHRo
ZSBjdXJyZW50IHRhc2sgc3dpdGNoLCBub3QgZ2VuZXJhbCBmdHJhY2UgcmVjdXJzaW9uLgo+Cj4g
SW4gX19zd2l0Y2hfdG8oKSwgcmF3X2NwdV93cml0ZShjdXJyZW50X3Rhc2ssIG5leHRfcCkgdXBk
YXRlcyBgY3VycmVudGA6Cj4gaWYgX19zd2l0Y2hfdG8oKSBpdHNlbGYgd2VyZSBncmFwaC10cmFj
ZWQsIGVudHJ5IHdvdWxkIHB1c2ggdGhlIHJldHVybgo+IGFkZHJlc3Mgb250byBwcmV2X3AtPnJl
dF9zdGFjayB3aGlsZSByZXR1cm4gd291bGQgcG9wIGZyb20KPiBuZXh0X3AtPnJldF9zdGFjay4g
T24gdGhlIG90aGVyIGhhbmQsIHN3aXRjaF90b19leHRyYSgpIGlzIGNhbGxlZCBhZnRlcgo+IGN1
cnJlbnRfdGFzayBoYXMgYWxyZWFkeSBzd2l0Y2hlZCB0byBuZXh0X3AsIHNvIGBjdXJyZW50YCBy
ZW1haW5zCj4gbmV4dF9wIGFjcm9zcyBib3RoIGVudHJ5IGFuZCBleGl0IG9mIF9fc3dpdGNoX3Rv
X3h0cmEoKS4KPiBUaGlzIGNvbnNpc3RlbmN5IGlzIGltcG9ydGFudCBmb3IgZnVuY3Rpb24gZ3Jh
cGggdHJhY2VyLgoKVGhhbmtzIGZvciB0aGUgZXhwbGFuYXRpb24hIEkgY2FuIHVuZGVyc3RhbmQg
dGhlIGNvbmNlcm4gaGVyZS4KCj4gT24gdGhlIG90aGVyIGhhbmQsIGlmIG5vdHJhY2UgaXMgcmVt
b3ZlZCBmcm9tIGlubGluZSBtYWNybyB3aXRob3V0IHN0YXRpYwo+IHZlcmlmaWNhdGlvbiwgYW4g
dW4taW5saW5lZCAiaW5saW5lIiBoZWxwZXIgY2FsbGVkIGZyb20gbm90cmFjZSBvcgo+IGZ0cmFj
ZSBwcmUtcmVjdXJzaW9uIHBhdGhzIGhhcyBubyBzdWNoIHNhZmVndWFyZC4gVGhhdCBpcyB3aHkg
SSBiZWxpZXZlCj4gd2UgbmVlZCBjb21waWxlLXRpbWUgdmFsaWRhdGlvbiAoc2ltaWxhciB0byBu
b2luc3RyIGNoZWNrcykgYmVmb3JlCj4gY2hhbmdpbmcgaW5saW5lIGdsb2JhbGx5LgoKSG93ZXZl
ciwgaXQgYXBwZWFycyB0aGF0IHdlIGFyZSB1c2luZyAiaW5saW5lIiBhcyAibm90cmFjZSIsIHdo
aWNoCnNlZW1zIHdyb25nLiBJSVVDLCByZWN1cnNpb24gYXZvaWRhbmNlIGlzIHRoZSByZXF1aXJl
bWVudCBmb3IgdGhlCnRyYWNpbmcgc3Vic3lzdGVtLCBidXQgImlubGluZSBtZWFucyBub3RyYWNl
IiBhcHBsaWVzIHRvIHRoZSB3aG9sZQprZXJuZWwuCgpTaGFsbCB3ZSByZXZpZXcgYWxsIHRoZSAi
aW5saW5lIiB1c2VzIGluIHRoZSB0cmFjaW5nIHN1YnN5c3RlbSwgYW5kCmFkZCAibm90cmFjZSIg
dG8gZnVuY3Rpb25zIHRoYXQgY2Fubm90IGJlIHRyYWNlZC4gVGhlbiwgd2UgY2FuCnJlbW92ZSBu
b3RyYWNlIGZyb20gImlubGluZSIuIFdvdWxkIHRoaXMgd29yaz8gQUZBSUNULCB3ZSBtYXkKb3Ig
bWF5IG5vdCBuZWVkIGEgc3RhdGljIGFuYWx5c2lzIHRvb2wgZm9yIHRoaXMuCgpUaGFua3MsClNv
bmcKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4
LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6
Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
