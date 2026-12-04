Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9883C606A6A4
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 15:43:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S43FiiAa;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jf2pWH9k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kqTffgwNNrIfGFRFKl+JeTtGWpZTpcmvgz+qP/ciEaA=; b=S43FiiAaAzybH5/g+XvbRyJ4cS
	x0OeVAr5aCzKBk3PWGECdbx4ll4DGnK8fIIY6ANCyFH28zsWJlGcn4bF4KWYRqF/JfBH+k/VUpYut
	ydaUYoHInsoI+BqqcgFNUNvnmMynKou4dpZz7S9b5lfBT5zlGYo0v3p2r0HekyO3WFaVNCu2z1ecN
	Xlo2iLakq3j/RhKZuumMNjcxhfSYIvZrFrtQAdbUIUBePt6BWNb4yceDrXAyBvnzOqKiD47YgFYqv
	6cj1HKXbaXFvxH90IZEyvskc6tpi1QO/mAVLb/3CNtN5kgB1dffOVwfsrldG3Orlo3qcAkP5Zbjn3
	Le5c+StQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVR1-00000000o6k-0EH9;
	Fri, 04 Dec 2026 15:42:55 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVQB-00000000o3h-1HOa;
	Fri, 04 Dec 2026 15:42:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A8D9140A13;
	Fri,  4 Dec 2026 15:42:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 427951F00897;
	Fri,  4 Dec 2026 15:41:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796398922;
	bh=Ju4RNZqBtpACv8P+jAiHJx+xECSlns6LMVoqOff0Ikc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Jf2pWH9kNaoW0rVGOFBwu/oJwDiAsjusp/p45IUUQtIW8JmyUKP+KEoSkOcOQw0vZ
	 QH3jzU4DEA1A8rnxRmSFikhrOxXfXCbTGiN1CkqYc8RHw9S1TFfyahPCuWAU+4tZPz
	 dRWeFhQpeoPO3yTYjg7Z+3rFtLHiJHYy/gLNceW9MYJaxH/1QufhJH/lBrsALBJyv1
	 P73mKGKbVGjOWuTiODbyn8K5F0EipbBlL91H07nqmuMZkGRAg6JpPeNC5h+3TGBhVx
	 t0fy4BrMgHdW9nNlZf+JIGVuiZihyorMUZjLbN23qAg6eGlDP7a/qjA3nyGzLRhAtM
	 5M7wrI+m0XmLg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Song Liu <song@kernel.org>
Cc: Steven Rostedt <rostedt@goodmis.org>, linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org, linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org, bpf@vger.kernel.org, mark.rutland@arm.com, peterz@infradead.org, tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org, catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
Date: Sat, 05 Dec 2026 00:41:54 +0900
Message-ID: <undine-1796398914565982910-3410a3bada702b0f@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <CAPhsuW5koAvvdkf7PYhos1FD3skOXUX0UMM4yeMBqwy+myWsKw@mail.gmail.com>
References: <20261201042201.3199928-1-song@kernel.org> <undine-1796219381766788557-2cd50063816d16a4@undined.local> <20261202121150.15e37fc8@gandalf.local.home> <undine-1796261589185057774-8ff3144da289638c@undined.local> <CAPhsuW44j91FSAmn99PD947Fh4EtpG3x0bH65jtxpd4aETMc8A@mail.gmail.com> <undine-1796351292985256604-4bff1b4983af2813@undined.local> <CAPhsuW5koAvvdkf7PYhos1FD3skOXUX0UMM4yeMBqwy+myWsKw@mail.gmail.com>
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

T24gVGh1LCAzIERlYyAyMDI2IDIwOjQ0OjE3IC0wODAwLCBTb25nIExpdSA8c29uZ0BrZXJuZWwu
b3JnPiB3cm90ZToKPiBIaSBNYXNhbWksCj4gCj4gT24gVGh1LCBEZWMgMywgMjAyNiBhdCA2OjI4
4oCvUE0gTWFzYW1pIEhpcmFtYXRzdSAoR29vZ2xlKQo+IDxtaGlyYW1hdEBrZXJuZWwub3JnPiB3
cm90ZToKWy4uLl0KPiA+IE9uIHRoZSBvdGhlciBoYW5kLCBpZiBub3RyYWNlIGlzIHJlbW92ZWQg
ZnJvbSBpbmxpbmUgbWFjcm8gd2l0aG91dCBzdGF0aWMKPiA+IHZlcmlmaWNhdGlvbiwgYW4gdW4t
aW5saW5lZCAiaW5saW5lIiBoZWxwZXIgY2FsbGVkIGZyb20gbm90cmFjZSBvcgo+ID4gZnRyYWNl
IHByZS1yZWN1cnNpb24gcGF0aHMgaGFzIG5vIHN1Y2ggc2FmZWd1YXJkLiBUaGF0IGlzIHdoeSBJ
IGJlbGlldmUKPiA+IHdlIG5lZWQgY29tcGlsZS10aW1lIHZhbGlkYXRpb24gKHNpbWlsYXIgdG8g
bm9pbnN0ciBjaGVja3MpIGJlZm9yZQo+ID4gY2hhbmdpbmcgaW5saW5lIGdsb2JhbGx5Lgo+IAo+
IEhvd2V2ZXIsIGl0IGFwcGVhcnMgdGhhdCB3ZSBhcmUgdXNpbmcgImlubGluZSIgYXMgIm5vdHJh
Y2UiLCB3aGljaAo+IHNlZW1zIHdyb25nLiBJSVVDLCByZWN1cnNpb24gYXZvaWRhbmNlIGlzIHRo
ZSByZXF1aXJlbWVudCBmb3IgdGhlCj4gdHJhY2luZyBzdWJzeXN0ZW0sIGJ1dCAiaW5saW5lIG1l
YW5zIG5vdHJhY2UiIGFwcGxpZXMgdG8gdGhlIHdob2xlCj4ga2VybmVsLgo+IAo+IFNoYWxsIHdl
IHJldmlldyBhbGwgdGhlICJpbmxpbmUiIHVzZXMgaW4gdGhlIHRyYWNpbmcgc3Vic3lzdGVtLCBh
bmQKPiBhZGQgIm5vdHJhY2UiIHRvIGZ1bmN0aW9ucyB0aGF0IGNhbm5vdCBiZSB0cmFjZWQuIFRo
ZW4sIHdlIGNhbgo+IHJlbW92ZSBub3RyYWNlIGZyb20gImlubGluZSIuIFdvdWxkIHRoaXMgd29y
az8gQUZBSUNULCB3ZSBtYXkKPiBvciBtYXkgbm90IG5lZWQgYSBzdGF0aWMgYW5hbHlzaXMgdG9v
bCBmb3IgdGhpcy4KClllcywgSSB0aGluayB0aGF0IGFwcHJvYWNoIHNob3VsZCB3b3JrLiBJbiBh
bnkgY2FzZSwgSSBiZWxpZXZlIGl0IHdvdWxkCmJlIGJldHRlciB0byBpbnRyb2R1Y2UgYSBwb3N0
LWJ1aWxkIHRvb2wgdGhhdCBwZXJmb3JtcyBzdGF0aWMgYW5hbHlzaXMuClN0ZXZlLCB3aGF0IGRv
IHlvdSB0aGluaz8KClRoYW5rIHlvdSwKCi0tIApNYXNhbWkgSGlyYW1hdHN1IChHb29nbGUpIDxt
aGlyYW1hdEBrZXJuZWwub3JnPgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmlu
ZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9s
aW51eC1yaXNjdgo=
