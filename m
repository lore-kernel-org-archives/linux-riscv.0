Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7627E606A329
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 18:48:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kArAc9pq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gmmybB1X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/rRaMhI1M05VB5Dk+YekhI++r63e6P/ME5sfIkzcrA8=; b=kArAc9pqhtUbPGS7d/3efRyJli
	n4qftqvocr/4OgB23m+0MMYbbZmTioyZay+taw/CDJth7WeEs8iUl+N+hRiDt7DSmgXWlcrUvEu6h
	72FXsUN+ufczIYPfB982M0BmnReaJghaBDgLIhqrU7HHDg/UPQVU+Wzx78gZ4baM62yPGrsZZhPce
	zYWh1tZxkL6Rz5U4idGQqpWQEYHo8vJENv51DClnqd/KGak9qPiCD6gI7EK6zElW/8K1hzfvF4RyI
	601DSKB3WzqrwQOgd9fWHNyqc6Bhq9H7LhcWmN85eRbqlgXENOX+piaXauLN7YGiz53Lb1jzxnk8t
	0+JL2Dow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdB65-00000008eMh-3x9J;
	Mon, 14 Dec 2026 18:48:29 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdB65-00000008eMU-0iuQ
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 18:48:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8B59B45609
	for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 18:48:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BFBB1F01566
	for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 18:48:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274108;
	bh=D5S/UeaOWwdAJeC3+Ib1QHXQ92ugkIZdM6m+WU9NnDM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=gmmybB1XdjO8iN7NedPhLNa8MkV/62DgO4ytyCVpLqxd42Gixcw7xTemjoTQjDABX
	 EnCKPRMT7MvM18sGB3EDaFIWrAnixn+OyWvYSSoZeu1VRFMwrwmIwct66/lmdS4dmG
	 O382uUqMb7Bf5S191KVsKjs3zbb/LWDT5YAf8h4EpFZGBCZpH0ljJBzLFPuhTkJ4jh
	 Ci8LH3+Df78NuQgA7Q7BCuZ9Q+SesXcEG3YXT2NuVk33JkAXaHm7HV9AumX/x53Vs/
	 rZqDSidEnpazVWMtB8IZD7M7FgZ7kj6He95C4GrLprfduQWp7en4AWjCD0MkdLKx/u
	 OGFaHfPMpO7Ig==
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-93f22a8515eso305215485a.2
        for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 10:48:28 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFZwQwFJVfYns0d79a9zMubIXbmvOXatxrUw5MwiLnnjWGU6VYHBBryZ6+dC1yWVmeLoF1l0ZwfUjU6Ng==@lists.infradead.org
X-Gm-Message-State: APuU4Z+00rGG4xwLLDL6F7ZydPgSt1GGt5dwaFgvlsK7DQ7YJe2hF0Jz
	21f523CRLCUJJXHoTMNegHkWZsIAjbqj9cDDUAFY3/N2ujYTn7MLny+UKNzqXXGbrqwM5/4TMww
	YiHt5ssAeu+iNheNtXOxMFtuIuN0mXqI=
X-Received: by 2002:a05:620a:470d:b0:944:dbd:8253 with SMTP id
 af79cd13be357-94afdeb2f9dmr1534340785a.59.1797274107442; Mon, 14 Dec 2026
 10:48:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208212023.2149318-1-song@kernel.org> <CAPhsuW6FLmAtYBzUWWJ71UeqPR1wn4jHF88cUOvPisU++74GzA@mail.gmail.com>
In-Reply-To: <CAPhsuW6FLmAtYBzUWWJ71UeqPR1wn4jHF88cUOvPisU++74GzA@mail.gmail.com>
From: Song Liu <song@kernel.org>
Date: Mon, 14 Dec 2026 10:48:15 -0800
X-Gmail-Original-Message-ID: <CAPhsuW6G_AH7ShP5Q+M9p=-9vHAU0pTSkVOM4rv02sXVbDo8uQ@mail.gmail.com>
X-Gm-Features: Aa3M54ox9IkJoEbD2MuokoXFheEUfWjK0Ri2gVGrjvuR0lQMuXEWo_VUAoc42pM
Message-ID: <CAPhsuW6G_AH7ShP5Q+M9p=-9vHAU0pTSkVOM4rv02sXVbDo8uQ@mail.gmail.com>
Subject: Re: [PATCH v4 00/31] Move notrace from inline to __always_inline
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, live-patching@vger.kernel.org, 
	mhiramat@kernel.org, rostedt@goodmis.org
Cc: mark.rutland@arm.com, peterz@infradead.org, ojeda@kernel.org, 
	david.laight.linux@gmail.com, kernel-team@meta.com, 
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBEZWMgOSwgMjAyNiBhdCAxMToyNOKAr0FNIFNvbmcgTGl1IDxzb25nQGtlcm5lbC5v
cmc+IHdyb3RlOgo+Cj4gSGkgTWFzYW1pLAo+Cj4gQ291bGQgeW91IHBsZWFzZSByZXZpZXcgdGhp
cyB2ZXJzaW9uPwo+Cj4gSGkgU3RldmVuLAo+Cj4gSG93IHNob3VsZCB3ZSBwcm9jZWVkIGZyb20g
aGVyZT8gV2UgYXJlIGFscmVhZHkgYXQgNy40LXJjNi4gU2hhbGwKPiB3ZSBhZGQgdGhpcyB0byBs
aW51eC1uZXh0IHNvb24/CgpIaSBTdGV2ZW4gYW5kIE1hc2FtaSwKCkNvdWxkIHlvdSBwbGVhc2Ug
c2hhcmUgeW91ciB0aG91Z2h0cyBvbiB0aGUgcGxhbiBmb3IgdGhpcyB3b3JrPyBJZiB3ZQpkZWNp
ZGUgdG8gZGVsYXkgdGhlIHNldCwgbWF5YmUgd2Ugc2hvdWxkIGxhbmQgc29tZSBvZiB0aGVzZQpz
L2lubGluZS9fX2Fsd2F5c19pbmxpbmUvIGNoYW5nZXMgc29vbj8KClRoYW5rcywKU29uZwoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3Yg
bWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3Rz
LmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
