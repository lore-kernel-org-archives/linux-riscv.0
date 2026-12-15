Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 949C4606A321
	for <linux-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 00:41:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Win+PQuT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mMcGMzR2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=q4psZkI5VWERwyVrslK2d/yzEb539nRGJGrRhmpLhWM=; b=Win+PQuT5LGWI9NPvw/Yu0gLvC
	env24ORkC6N37vKTp05b77jhr92wBiZpn2SVAVr40cLn+Hn+HyFSRhB4vr9z6F+u38SF498tvX4w2
	olrpB1I74xuCTa0rjaFjN/fLEkk4hNm/KFyt4hlvTn/FBHRZbF+yO7o1ReLEMaU93cnnEb7QYzq7Q
	Qy0CZhhAdFimqBE8/TbPhtSpmObHXHvYdIGLvUbYJfGttMQX4mqNJ6OKGo++YIQE00o7LVuwtb2f0
	3r9E5kdBX/DVXr1IO3AInuGpP6Q5EWvOR/alu3MqXv1WPXw4hG277fg5NrQzdjc3zZBQQFlZ55l0F
	l3cNy7sw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdGbG-00000009Ksd-04Xm;
	Tue, 15 Dec 2026 00:41:02 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdGbD-00000009KrS-1Nyy
	for linux-riscv@lists.infradead.org;
	Tue, 15 Dec 2026 00:40:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0BBEF45544
	for <linux-riscv@lists.infradead.org>; Tue, 15 Dec 2026 00:40:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE2F11F01811
	for <linux-riscv@lists.infradead.org>; Tue, 15 Dec 2026 00:40:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797295258;
	bh=WqOdyocQjKh9fDMO9nA781EbXTEH/YfBlU2+vCMuZqs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=mMcGMzR2JI9051xJoaW5MnXBVidqN3EiuNmWkKok7aIxJYDMNg9ygGqLInH+09zH8
	 Jw8JkrCuoB8s7edX4z3RlZBKWRkJ65z0UrMQVlKSVbmfy/F5kd8F9CODCsd0v3xeF8
	 Fv3Cc3x0l3sH3lskrS49VnxYfsDUi08UeYB91b0557OECzFCxk5O1irD7WZSM3dU8E
	 vL7vfWbuBBbh1zcZ+Xw/Je4YwUnMPl7iXil6mgZGeowCbzXzwwHdBKoBmeSkaohuIR
	 y64sTsTx4s5GDbkuSH2k5L6gT+GoOhdeXVVOAIU1kWKCRMkPcVqnEEArvqS8h1K7J6
	 2XD8pH77Zkf1Q==
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94965745d92so19826585a.2
        for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 16:40:58 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHtc+VsnfwCLmGM7h2a/te83Pk18lIeI7l2muKc5i1BuZpGDTwCDpxVnbpXYHtErjQgcBaJw3G/Ldqz9A==@lists.infradead.org
X-Gm-Message-State: APuU4Z++wfMUvBrWNLlf3FwDNiJeZvC0WiJSh8xjUH5AKGMyc6EndkKt
	f/MsWIDFM7NDFQXMYzhHGb2UALQa6Kqbm2CVq7/K01R5DBBZt/GWy5ktWw+q8WkUna7Z51EEqBk
	N6r7uRBoM24ulSmyZgBVd0pF+NGB33tU=
X-Received: by 2002:a05:620a:44d4:b0:949:bcc0:d05c with SMTP id
 af79cd13be357-94caea9f512mr105055085a.51.1797295257144; Mon, 14 Dec 2026
 16:40:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208212023.2149318-1-song@kernel.org> <CAPhsuW6FLmAtYBzUWWJ71UeqPR1wn4jHF88cUOvPisU++74GzA@mail.gmail.com>
 <CAPhsuW6G_AH7ShP5Q+M9p=-9vHAU0pTSkVOM4rv02sXVbDo8uQ@mail.gmail.com> <20261214152708.56270e66@gandalf.local.home>
In-Reply-To: <20261214152708.56270e66@gandalf.local.home>
From: Song Liu <song@kernel.org>
Date: Mon, 14 Dec 2026 16:40:45 -0800
X-Gmail-Original-Message-ID: <CAPhsuW7txohrcxJchv4SR6Kioy=s13=4XBi37+9e3Jnsnif2Ag@mail.gmail.com>
X-Gm-Features: Aa3M54rbNiZCEQQQaUMllq_CYC6ksXeJZkoH3G58Izpif5TFpS3kc3YktOCgX3I
Message-ID: <CAPhsuW7txohrcxJchv4SR6Kioy=s13=4XBi37+9e3Jnsnif2Ag@mail.gmail.com>
Subject: Re: [PATCH v4 00/31] Move notrace from inline to __always_inline
To: Steven Rostedt <rostedt@goodmis.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, live-patching@vger.kernel.org, 
	mhiramat@kernel.org, mark.rutland@arm.com, peterz@infradead.org, 
	ojeda@kernel.org, david.laight.linux@gmail.com, kernel-team@meta.com, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, x86@kernel.org, 
	Juergen Gross <jgross@suse.com>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, bpf@vger.kernel.org, 
	"Paul E. McKenney" <paulmck@kernel.org>, Frederic Weisbecker <frederic@kernel.org>, rcu@vger.kernel.org, 
	Tejun Heo <tj@kernel.org>, Dennis Zhou <dennis@kernel.org>, Will Deacon <will@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	linux-arm-kernel@lists.infradead.org, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, Christophe Leroy <chleroy@kernel.org>, linuxppc-dev@lists.ozlabs.org, 
	Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>, loongarch@lists.linux.dev, 
	Russell King <linux@armlinux.org.uk>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	linux-mips@vger.kernel.org, Yoshinori Sato <ysato@users.sourceforge.jp>, 
	Rich Felker <dalias@libc.org>, John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, linux-sh@vger.kernel.org, 
	Arnd Bergmann <arnd@arndb.de>, Guo Ren <guoren@kernel.org>, linux-csky@vger.kernel.org, 
	Michal Simek <monstr@monstr.eu>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, Helge Deller <deller@gmx.de>, 
	linux-parisc@vger.kernel.org, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-riscv@lists.infradead.org, 
	Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, 
	David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, Marc Zyngier <maz@kernel.org>, 
	Anup Patel <anup@brainfault.org>, linux-pm@vger.kernel.org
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
X-Spam-Status: No, score=-5.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCBEZWMgMTQsIDIwMjYgYXQgMTI6MjfigK9QTSBTdGV2ZW4gUm9zdGVkdCA8cm9zdGVk
dEBnb29kbWlzLm9yZz4gd3JvdGU6Cj4KPiBPbiBNb24sIDE0IERlYyAyMDI2IDEwOjQ4OjE1IC0w
ODAwCj4gU29uZyBMaXUgPHNvbmdAa2VybmVsLm9yZz4gd3JvdGU6Cj4KPiA+IE9uIFdlZCwgRGVj
IDksIDIwMjYgYXQgMTE6MjTigK9BTSBTb25nIExpdSA8c29uZ0BrZXJuZWwub3JnPiB3cm90ZToK
PiA+ID4KPiA+ID4gSGkgTWFzYW1pLAo+ID4gPgo+ID4gPiBDb3VsZCB5b3UgcGxlYXNlIHJldmll
dyB0aGlzIHZlcnNpb24/Cj4gPiA+Cj4gPiA+IEhpIFN0ZXZlbiwKPiA+ID4KPiA+ID4gSG93IHNo
b3VsZCB3ZSBwcm9jZWVkIGZyb20gaGVyZT8gV2UgYXJlIGFscmVhZHkgYXQgNy40LXJjNi4gU2hh
bGwKPiA+ID4gd2UgYWRkIHRoaXMgdG8gbGludXgtbmV4dCBzb29uPwo+ID4KPiA+IEhpIFN0ZXZl
biBhbmQgTWFzYW1pLAo+ID4KPiA+IENvdWxkIHlvdSBwbGVhc2Ugc2hhcmUgeW91ciB0aG91Z2h0
cyBvbiB0aGUgcGxhbiBmb3IgdGhpcyB3b3JrPyBJZiB3ZQo+ID4gZGVjaWRlIHRvIGRlbGF5IHRo
ZSBzZXQsIG1heWJlIHdlIHNob3VsZCBsYW5kIHNvbWUgb2YgdGhlc2UKPiA+IHMvaW5saW5lL19f
YWx3YXlzX2lubGluZS8gY2hhbmdlcyBzb29uPwo+Cj4gSSB3b3VsZCByYXRoZXIgaGF2ZSBlYWNo
IG9mIHRoZSBzdWJzeXN0ZW0gbWFpbnRhaW5lcnMgcHVsbCBpbiB0aGVpciBvd24KPiBjaGFuZ2Vz
LiBJIGNvdWxkIHRha2UgdGhlIGZ0cmFjZSBvbmVzIG5vdyB0b28uCj4KPiBJZiB0aGV5IGRvIG5v
dCBhbmQgdGhleSBoYXZlIG5vIG9iamVjdGlvbiwgSSBjb3VsZCBnZXQgdGhpcyByZWFkeSBmb3Ig
YWZ0ZXIKPiB0aGUgbWVyZ2Ugd2luZG93IGFuZCBtYWtlIGEgcmVsZWFzZSBzaG9ydGx5IGFmdGVy
IC1yYzEgb3IgLXJjMiBjb21lcyBvdXQuCj4gVGhlbiB3ZSBjYW4gZ2l2ZSB0aGUgbWFpbnRhaW5l
cnMgdGhlIHJlc3Qgb2YgdGhlIHJlbGVhc2UgY3ljbGUgdG8gY29tcGxhaW4KPiBhYm91dCBpdC4K
ClNvdW5kcyBnb29kLiBMZXQncyB0cnkgdG8gbGFuZCBzb21lIGNoYW5nZXMgdmlhIHN1YnN5c3Rl
bSB0cmVlcy4KClRoYW5rcywKU29uZwoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3Rz
LmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5m
by9saW51eC1yaXNjdgo=
