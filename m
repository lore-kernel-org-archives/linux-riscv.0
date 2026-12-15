Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5469606A31D
	for <linux-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 00:51:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LGjGzwxb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JF/iakXs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bMicYwfPh9g3+zW6GbfMviqjOMJn+6jHUfyLwObrp+Q=; b=LGjGzwxbjckpcyTDQoi2ExcTAC
	7U3FNmhJ9hthKnjK+j13fnEZnW1uwhZQGcT/1l3p0oMKeMFjUDPP71ZZsRbXM6qrErtcCRrYVVtLE
	EXN7puK7cDVTChWKKUcoVF2rugWY4yBNkTJ7erNUfimzDyFuuBKWeozPkLzQ27iuTmznA0ob2oD0n
	xa8JRpf6bJXJsXrREXKR0E+UOeRX2m4Ceh5RMZ+XEj62n42ljvcZxsn0Gy5hAXuGW3EnvU53SPVxd
	tIsKd22xnzYJeVogLSJHwO+1tqGgEpkM4+hJu09A9I5GXWddPq4QdG10bhLoKOdhJ5HJxYQClyi5n
	4TYhIw1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdGlY-00000009LoV-2EBw;
	Tue, 15 Dec 2026 00:51:40 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdGlV-00000009Lo6-0N9Z
	for linux-riscv@lists.infradead.org;
	Tue, 15 Dec 2026 00:51:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 83D4245515
	for <linux-riscv@lists.infradead.org>; Tue, 15 Dec 2026 00:51:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50B561F01573
	for <linux-riscv@lists.infradead.org>; Tue, 15 Dec 2026 00:51:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797295896;
	bh=Q82/pRq4NGHLxDTZAweU40boP4sw/UK/oZ3iuVuUMlI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=JF/iakXsNqK5ON0UIl8lUXq7AoAkKE9g7CDs8DudGWZzKctTIUqKsgcrBx2ZU2lt+
	 RFRRuOWP0MdfZ++QaGrv+jO/X6Te4ijBZ9xOFCeq79D4kJdbtR6so7NdNmdR2ZSU/l
	 Sy6VpAMKbur3AdGete219XTkQHdUEjMbnTwurhgZ7THobUPT4IOrLujwBEM7j6+hcL
	 /RDe6rSpaV9QyJU3hMs4C0ew9MrTre3m49G/tjDG+ESC36ggcPVD+HQzmevcThDmMq
	 B/Wt0RjQNbm0slJT0nFjOBleTu2M8zW1wNj1BWBIJ/Duupriz8+D0G+w4rUMXEI3Hc
	 DNSgQoNF9LZIg==
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94c95320a9fso24457385a.3
        for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 16:51:36 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEl3Oad+jDI+cUD/DS40xpGjYwKb0w1lbNNojpdaaybhddn29rrGtlXBhdDBOkoVqkf6P8ggDtJGRAvig==@lists.infradead.org
X-Gm-Message-State: APuU4Z9qk2whimZCmSIcNPqQPJqbiDnSB5tEFF3hAbO12tl98Zyq3W8m
	F+p/n3UNm9E3jgB12JlXMwimnb16I3q+l1sz+RYqHMUiTYMB183OsPqBmwl87qss5A9ZPI8RKZL
	WfSybo3R7NHd+88HrW9LLgBeQIxacE0c=
X-Received: by 2002:a05:620a:f04:b0:94a:73ca:671f with SMTP id
 af79cd13be357-94cae950cb8mr106202485a.38.1797295895525; Mon, 14 Dec 2026
 16:51:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208212023.2149318-1-song@kernel.org> <CAPhsuW6FLmAtYBzUWWJ71UeqPR1wn4jHF88cUOvPisU++74GzA@mail.gmail.com>
 <CAPhsuW6G_AH7ShP5Q+M9p=-9vHAU0pTSkVOM4rv02sXVbDo8uQ@mail.gmail.com> <20261214152708.56270e66@gandalf.local.home>
In-Reply-To: <20261214152708.56270e66@gandalf.local.home>
From: Song Liu <song@kernel.org>
Date: Mon, 14 Dec 2026 16:51:24 -0800
X-Gmail-Original-Message-ID: <CAPhsuW67tGOAQQn1M4_rrOFW-g96Qo+Skigo_PMg5sLmaRDp4Q@mail.gmail.com>
X-Gm-Features: Aa3M54rXRvxKqTK49oF27tMHIieTKEgGc6g5_1XsZSw7plf6g0nL-IpKR9xcWAQ
Message-ID: <CAPhsuW67tGOAQQn1M4_rrOFW-g96Qo+Skigo_PMg5sLmaRDp4Q@mail.gmail.com>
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

SGkgU3RldmVuLAoKT24gTW9uLCBEZWMgMTQsIDIwMjYgYXQgMTI6MjfigK9QTSBTdGV2ZW4gUm9z
dGVkdCA8cm9zdGVkdEBnb29kbWlzLm9yZz4gd3JvdGU6Cj4KPiBPbiBNb24sIDE0IERlYyAyMDI2
IDEwOjQ4OjE1IC0wODAwCj4gU29uZyBMaXUgPHNvbmdAa2VybmVsLm9yZz4gd3JvdGU6Cj4KPiA+
IE9uIFdlZCwgRGVjIDksIDIwMjYgYXQgMTE6MjTigK9BTSBTb25nIExpdSA8c29uZ0BrZXJuZWwu
b3JnPiB3cm90ZToKPiA+ID4KPiA+ID4gSGkgTWFzYW1pLAo+ID4gPgo+ID4gPiBDb3VsZCB5b3Ug
cGxlYXNlIHJldmlldyB0aGlzIHZlcnNpb24/Cj4gPiA+Cj4gPiA+IEhpIFN0ZXZlbiwKPiA+ID4K
PiA+ID4gSG93IHNob3VsZCB3ZSBwcm9jZWVkIGZyb20gaGVyZT8gV2UgYXJlIGFscmVhZHkgYXQg
Ny40LXJjNi4gU2hhbGwKPiA+ID4gd2UgYWRkIHRoaXMgdG8gbGludXgtbmV4dCBzb29uPwo+ID4K
PiA+IEhpIFN0ZXZlbiBhbmQgTWFzYW1pLAo+ID4KPiA+IENvdWxkIHlvdSBwbGVhc2Ugc2hhcmUg
eW91ciB0aG91Z2h0cyBvbiB0aGUgcGxhbiBmb3IgdGhpcyB3b3JrPyBJZiB3ZQo+ID4gZGVjaWRl
IHRvIGRlbGF5IHRoZSBzZXQsIG1heWJlIHdlIHNob3VsZCBsYW5kIHNvbWUgb2YgdGhlc2UKPiA+
IHMvaW5saW5lL19fYWx3YXlzX2lubGluZS8gY2hhbmdlcyBzb29uPwo+Cj4gSSB3b3VsZCByYXRo
ZXIgaGF2ZSBlYWNoIG9mIHRoZSBzdWJzeXN0ZW0gbWFpbnRhaW5lcnMgcHVsbCBpbiB0aGVpciBv
d24KPiBjaGFuZ2VzLiBJIGNvdWxkIHRha2UgdGhlIGZ0cmFjZSBvbmVzIG5vdyB0b28uCj4KPiBJ
ZiB0aGV5IGRvIG5vdCBhbmQgdGhleSBoYXZlIG5vIG9iamVjdGlvbiwgSSBjb3VsZCBnZXQgdGhp
cyByZWFkeSBmb3IgYWZ0ZXIKPiB0aGUgbWVyZ2Ugd2luZG93IGFuZCBtYWtlIGEgcmVsZWFzZSBz
aG9ydGx5IGFmdGVyIC1yYzEgb3IgLXJjMiBjb21lcyBvdXQuCj4gVGhlbiB3ZSBjYW4gZ2l2ZSB0
aGUgbWFpbnRhaW5lcnMgdGhlIHJlc3Qgb2YgdGhlIHJlbGVhc2UgY3ljbGUgdG8gY29tcGxhaW4K
PiBhYm91dCBpdC4KClNvbWUgcGF0Y2hlcyAoMTcsIDE5LCBldGMuKSBpbiB0aGlzIHNldCBhcHBs
eSBzL2lubGluZS9fX2Fsd2F5c19pbmxpbmUvIGZvciB0aGUKdHJhY2luZyBzdWJzeXN0ZW0uIFNo
YWxsIHdlIGFwcGx5IHRoZW0gdG8gNy41PwoKVGhhbmtzLApTb25nCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QK
bGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
