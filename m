Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 335A8606A322
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 02:29:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v1OKvfUl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPod/d05
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=74LX6KxTUniKcE2wF5jfYEko0PI+ih+suJwhO2RcyIs=; b=v1OKvfUlQlSrUWeA5y3v2xVWLO
	KqEB66LJTMSX1LpLRevzobKZ4miZLyXzwdWaxXo/2PrONOTq9q7O6fuUQKoHti4Q8Arint4H+84CZ
	JzxyWHtOPs27D5SSbXxRqZrNUMMqSzvCBw2uK2PK5Z/pikB9OlsYvVVyQC0oIufSUnf7aSYFGmpgt
	6xFG9UQyEGngROqQcQth3SW3pGpcH7hTgCNTRje+yI4JXNeQK4O7/IIh36Wgb7GwNAfJlSNwmrmtw
	UIGEGGGKL2mnJbxPle5/L1oCwTW8wQSnbKo5j+zXLF4sTIhIO7e9Ph6UnHmF6nacoCU2lNLNOWsru
	tukMpIPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJ2T-0000000GQK3-24xg;
	Fri, 04 Dec 2026 02:28:46 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJ26-0000000GQHD-1UoW;
	Fri, 04 Dec 2026 02:28:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7EBF760DB0;
	Fri,  4 Dec 2026 02:28:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D160F1F000C2;
	Fri,  4 Dec 2026 02:28:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796351301;
	bh=B2iw6l0hs9vi1yTgrvseq0o7b5tN3BDNrI9eraLPyww=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nPod/d05FCZrT7yrLhtgkINU8oMPlAOD0k4/XRLIf/6SWH6FkBD7RwNSgjdBvxkTi
	 biVOKPZKNycax4WbpdH4Lnc1Jsbiry2t2jSIIewsEhuLOjGvFfldud3l4IEdwh2Nl5
	 N6t2INrDdKCpGOXcu+LukD/tkktRc9svLlTUUtl5dReIM8UB7KA705e1j0D7GvynkJ
	 JsQGEMf2nw/7+NoWyNawdM2f4+gpRK3hmR/wRcoGQQqqtlHoyuEEQxwhMy6Vq3yyPp
	 zo/5MwNUm4C09E6Hv31Y2EyIsv3We3Mx7MbbR5QBUReGnmgJLAu9Y7FZ3DJ3eybZdg
	 Znij/7YpUEAlg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: song@kernel.org
Cc: Steven Rostedt <rostedt@goodmis.org>, linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org, linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org, bpf@vger.kernel.org, mark.rutland@arm.com, peterz@infradead.org, tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org, catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
Date: Fri, 04 Dec 2026 11:28:12 +0900
Message-ID: <undine-1796351292985256604-4bff1b4983af2813@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <CAPhsuW44j91FSAmn99PD947Fh4EtpG3x0bH65jtxpd4aETMc8A@mail.gmail.com>
References: <20261201042201.3199928-1-song@kernel.org> <undine-1796219381766788557-2cd50063816d16a4@undined.local> <20261202121150.15e37fc8@gandalf.local.home> <undine-1796261589185057774-8ff3144da289638c@undined.local> <CAPhsuW44j91FSAmn99PD947Fh4EtpG3x0bH65jtxpd4aETMc8A@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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

SGkgU29uZywKCk9uIFdlZCwgMiBEZWMgMjAyNiAyMjo0OTozNCAtMDgwMCwgU29uZyBMaXUgPHNv
bmdAa2VybmVsLm9yZz4gd3JvdGU6Cj4gT24gV2VkLCBEZWMgMiwgMjAyNiBhdCA2OjMz4oCvUE0g
TWFzYW1pIEhpcmFtYXRzdSAoR29vZ2xlKQo+IDxtaGlyYW1hdEBrZXJuZWwub3JnPiB3cm90ZToK
Wy4uLl0KPiA+IEFzIERhdmlkIG1lbnRpb25lZCwgZGVwZW5kcyBvbiB0aGUgb3B0aW1pemF0aW9u
IGxldmVsLCBub3JtYWwKPiA+ICJzdGF0aWMiIGZ1bmN0aW9ucyBjYW4gYmUgaW5saW5lZCBzaWxl
bnRseS4gTWF5YmUgd2hhdCBTb25nIG5lZWQgaXMKPiA+IGEgY29uZmlnIG9wdGlvbiB0byBzZXQg
Ii1mbm8taW5saW5lIi4gOigKPgo+IFN0YXRpYyBmdW5jdGlvbnMgYmVpbmcgaW5saW5lZCBzaWxl
bnRseSBpcyBub3QgYW4gaXNzdWUgZm9yIGxpdmVwYXRjaC4KPiBUaGUgYmluYXJ5IGRpZmYgYWxn
b3JpdGhtIHdpbGwgZmlndXJlIG91dCB3aGljaCBmdW5jdGlvbihzKSByZWFsbHkgbmVlZAo+IGxp
dmVwYXRjaGluZy4KPgo+IFRoZSBpc3N1ZSBpcyAiaW5saW5lIGFubm90YXRpb24iIHBsdXMgIm5v
dCBpbmxpbmVkIiAoY29tcGlsZXIgZGVjaXNpb24pCj4gbWVhbnMgbm90IGxpdmVwYXRjaC1hYmxl
LiBUaGUgcHJvcG9zZWQgZml4IGlzIHRvIG1ha2UgaW5saW5lCj4gYW5ub3RhdGlvbiBkb2VzIE5P
VCBhdXRvbWF0aWNhbGx5IGluY2x1ZGUgIm5vdHJhY2UiLgo+Cj4gRG9lcyB0aGlzIG1ha2Ugc2Vu
c2U/CgpZZXMsIEkgdW5kZXJzdGFuZCB0aGUgbGl2ZXBhdGNoIGlzc3VlIHlvdSBhcmUgZGVzY3Jp
YmluZzogd2hlbiBhIGZ1bmN0aW9uCmlzIG1hcmtlZCBgaW5saW5lYCB3aXRob3V0IGBfX2Fsd2F5
c19pbmxpbmVgIGFuZCB0aGUgY29tcGlsZXIgZ2VuZXJhdGVzCmFuIGluc3RhbmNlLCB0aGUgaW1w
bGljaXQgYG5vdHJhY2VgIG9uIGBpbmxpbmVgIHByZXZlbnRzIGZ0cmFjZSAoYW5kCnRodXMgZnRy
YWNlLWJhc2VkIGxpdmVwYXRjaGluZykgZnJvbSBwYXRjaGluZyB0aGF0IGNvcHksIHNvIHlvdSBo
YXZlIHRvCmNvbnZlcnQgaXQgdG8gYF9fYWx3YXlzX2lubGluZWAgb3IgZHJvcCBgaW5saW5lYCBm
b3Igc3VjaCBjYXNlcy4KCk15IGNvbmNlcm4gaXMgdGhhdCBtb2RpZnlpbmcgaW5saW5lIG1hY3Jv
cyBnbG9iYWxseSBjb3VsZCBsZWFkIHRvIHRoZQpleGNsdXNpb24gb2YgaW5saW5lIGZ1bmN0aW9u
IGNhbGxzLCBpbmNsdWRpbmcgdGhvc2Ugd2l0aGluIHRoZSBpbnRlcm5hbApleGVjdXRpb24gcGF0
aHMgb2YgZnRyYWNlIGFuZCBjYWxsLWdyYXBoIHRyYWNpbmcsIGZyb20gdHJhY2luZyAodmlhCmBu
b3RyYWNlYCksIHRodXMgdGhlcmUgaXMgYSByaXNrIG9mIHRoZSBsb3NzIG9mIHByb3RlY3Rpb24g
YWdhaW5zdApyZWN1cnNpdmUgY2FsbHMuCgotLS0tLQpGb3IgZXhhbXBsZSwgYHRyYWNpbmdfZ2Vu
X2N0eCgpYCAvIGB0cmFjaW5nX2dlbl9jdHhfZmxhZ3MoKWAgKGNhbGxlZCBpbgpgZnVuY3Rpb25f
dGVzdF9ldmVudHNfY2FsbCgpYCBiZWZvcmUgYHByZWVtcHRfZGlzYWJsZV9ub3RyYWNlKClgIGFu
ZCB0aGUKcmVjdXJzaW9uIGNvdW50ZXIgY2hlY2spIGNhbGwgYGFyY2hfbG9jYWxfc2F2ZV9mbGFn
cygpYCBhbmQKYGFyY2hfaXJxc19kaXNhYmxlZF9mbGFncygpYCwgYHRyYWNlX3Rlc3RfYW5kX3Nl
dF9yZWN1cnNpb24oKWAgcmVhZHMKYGN1cnJlbnRgIHZpYSBgY3VycmVudF90aHJlYWRfaW5mbygp
YCBiZWZvcmUgc2V0dGluZwpgY3VycmVudC0+dHJhY2VfcmVjdXJzaW9uYCwgYW5kIGBpc19rZXJu
ZWxfdGV4dCgpYCAoY2FsbGVkIGJ5CmBjb3JlX2tlcm5lbF90ZXh0KClgIGluIE1JUFMgYHByZXBh
cmVfZnRyYWNlX3JldHVybigpYCBiZWZvcmUKYGZ1bmN0aW9uX2dyYXBoX2VudGVyKClgKSBjYWxs
cyBgaW5fZ2F0ZV9hcmVhX25vX21tKClgLiBBY3Jvc3MKYXJjaGl0ZWN0dXJlcyB3aXRob3V0IGFu
IG9ianRvb2wtbGlrZSBzdGF0aWMgY2hlY2sgZm9yIGBub3RyYWNlYCwgYW55CnJlbWFpbmluZyBv
ciBmdXR1cmUgcGxhaW4gYHN0YXRpYyBpbmxpbmVgIGhlbHBlciBvbiB0aG9zZSBwYXRocyBjYW4K
YnJlYWsgc2lsZW50bHkuCi0tLS0tCgpBbHNvLCByZWdhcmRpbmcgeW91ciBlYXJsaWVyIHF1ZXN0
aW9uIGFib3V0IGBfX3N3aXRjaF90bygpYDoKCj4gSG1tLi4gRG8gd2UgcmVhbGx5IGhhdmUgdGhl
IHByb3RlY3Rpb24gdG9kYXk/IEZvciBleGFtcGxlLCBvbiB4ODYsCj4gX19zd2l0Y2hfdG8gaXMg
bWFya2VkIHdpdGggX19ub3RyYWNlX2Z1bmNncmFwaC4gQnV0IF9fc3dpdGNoX3RvCj4gY2FsbHMg
c3dpdGNoX3RvX2V4dHJhLCB3aGljaCBjYWxscyBfX3N3aXRjaF90b194dHJhLCBhbmQgX19zd2l0
Y2hfdG9feHRyYQo+IGlzIGFjdHVhbGx5IHRyYWNlYWJsZS4gIElzIHRoaXMgYSBwcm9ibGVtPwoK
VGhhdCBpcyBhY3R1YWxseSBmaW5lLCBiZWNhdXNlIF9fbm90cmFjZV9mdW5jZ3JhcGggb24gX19z
d2l0Y2hfdG8oKQppcyBzcGVjaWZpY2FsbHkgZm9yIGZ1bmN0aW9uX2dyYXBoJ3MgY3VycmVudC0+
cmV0X3N0YWNrIHRyYWNraW5nIGFjcm9zcwp0aGUgY3VycmVudCB0YXNrIHN3aXRjaCwgbm90IGdl
bmVyYWwgZnRyYWNlIHJlY3Vyc2lvbi4KCkluIF9fc3dpdGNoX3RvKCksIHJhd19jcHVfd3JpdGUo
Y3VycmVudF90YXNrLCBuZXh0X3ApIHVwZGF0ZXMgYGN1cnJlbnRgOgppZiBfX3N3aXRjaF90bygp
IGl0c2VsZiB3ZXJlIGdyYXBoLXRyYWNlZCwgZW50cnkgd291bGQgcHVzaCB0aGUgcmV0dXJuCmFk
ZHJlc3Mgb250byBwcmV2X3AtPnJldF9zdGFjayB3aGlsZSByZXR1cm4gd291bGQgcG9wIGZyb20K
bmV4dF9wLT5yZXRfc3RhY2suIE9uIHRoZSBvdGhlciBoYW5kLCBzd2l0Y2hfdG9fZXh0cmEoKSBp
cyBjYWxsZWQgYWZ0ZXIKY3VycmVudF90YXNrIGhhcyBhbHJlYWR5IHN3aXRjaGVkIHRvIG5leHRf
cCwgc28gYGN1cnJlbnRgIHJlbWFpbnMKbmV4dF9wIGFjcm9zcyBib3RoIGVudHJ5IGFuZCBleGl0
IG9mIF9fc3dpdGNoX3RvX3h0cmEoKS4KVGhpcyBjb25zaXN0ZW5jeSBpcyBpbXBvcnRhbnQgZm9y
IGZ1bmN0aW9uIGdyYXBoIHRyYWNlci4KCk9uIHRoZSBvdGhlciBoYW5kLCBpZiBub3RyYWNlIGlz
IHJlbW92ZWQgZnJvbSBpbmxpbmUgbWFjcm8gd2l0aG91dCBzdGF0aWMKdmVyaWZpY2F0aW9uLCBh
biB1bi1pbmxpbmVkICJpbmxpbmUiIGhlbHBlciBjYWxsZWQgZnJvbSBub3RyYWNlIG9yCmZ0cmFj
ZSBwcmUtcmVjdXJzaW9uIHBhdGhzIGhhcyBubyBzdWNoIHNhZmVndWFyZC4gVGhhdCBpcyB3aHkg
SSBiZWxpZXZlCndlIG5lZWQgY29tcGlsZS10aW1lIHZhbGlkYXRpb24gKHNpbWlsYXIgdG8gbm9p
bnN0ciBjaGVja3MpIGJlZm9yZQpjaGFuZ2luZyBpbmxpbmUgZ2xvYmFsbHkuCgpUaGFua3MsCgot
LSAKTWFzYW1pIEhpcmFtYXRzdSAoR29vZ2xlKSA8bWhpcmFtYXRAa2VybmVsLm9yZz4KCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBt
YWlsaW5nIGxpc3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMu
aW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
