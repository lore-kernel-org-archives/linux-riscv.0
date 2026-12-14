Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C06CC606A31D
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 10:03:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4dtKLF+l;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NbtfANcs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=x2NsoZTz4uymV0EvBoadx2RDCKRGWprqJQtUlTuAa9s=; b=4dtKLF+lyo5BSh4J03U1ZtFDB5
	FHuZbMryYeCApxQEft5q8bRS8cak5sfZGVZlBciO376jtCnnDgylWUHbp0nqZZRLq90vysJaJ2BX3
	yY3py46qFDu9pSkc5teHgQgihceC0/aCQ1KNdGB0CgU6jLlF1Vv1X5io8vFZGc6waWM0c2JWqReCp
	KynJe7f35EfQ5ZZFqHv5Rxuxba4vG1vF7bCz4lpJCUQTP9TQt+WyxBRiYr60wGNxUMYDMMSVwI6cF
	8bYKjy+pqYFyBnMquRxvFdbxAiIWLDaUNbgsIg8i3YP8kyVrcKI7LyDvxy8TGv0pa64WY3irqpOpY
	oUS2G2HQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2tz-000000073Df-3GhW;
	Mon, 14 Dec 2026 10:03:27 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2tx-000000073DR-25UG;
	Mon, 14 Dec 2026 10:03:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A84AE61F00;
	Mon, 14 Dec 2026 10:03:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67D641F00936;
	Mon, 14 Dec 2026 10:03:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242604;
	bh=mOFkMU2iZ0yZZyiLugjCTPzx9xyxeg3kIGJ1It0bGuw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NbtfANcs23Fdh1zoZDm3DCLZp3BiPqe6B7v3KtndH0ykqJ+7DGWBS+2+pKc73FYMB
	 Rk1MPDoB1pFDAHIAtkBHa9dCZaxvqgup6t8BcH7vYSA7g4YEBxsO5O2ZXqJtQtByBp
	 VyI2+zAIzEB9nz1+CkBkS6au5eR0QK/9N+WF8hu5so/qSXTG3qdv+cFvmcyzAxNDff
	 TQhpGqkdR77ebCAprZGvFHzdma3NpeRmz/xynqmNHMwA0ce7iM13o9855qjIiRgIb+
	 X5iL8j3S9AaQskd0SPRZEeOyRS2Os0dsekdYDf2BqHZirDBzi9SAPiNz5Lv39sQcX9
	 9/YhU+8hBmzCg==
Date: Mon, 14 Dec 2026 10:03:08 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Borislav Petkov <bp@alien8.de>, Chris Down <chris@chrisdown.name>, 
	Andrew Morton <akpm@linux-foundation.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>, Andrey Vagin <avagin@gmail.com>, 
	Alexander Mikhalitsyn <alexander@mihalicyn.com>, Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Jiri Olsa <jolsa@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Huacai Chen <chenhuacai@kernel.org>, 
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Heiko Carstens <hca@linux.ibm.com>, 
	Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Paul Moore <paul@paul-moore.com>, 
	James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>, 
	Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org, 
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-security-module@vger.kernel.org, linux-trace-kernel@vger.kernel.org, x86@kernel.org, 
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev, linux-riscv@lists.infradead.org, 
	linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org, kernel-team@meta.com, 
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at
 boot
Message-ID: <ax-7G6j0FSo5NoCF@gremlin>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
 <20261209203133.6942f991@robin>
 <20261210015921.GGaxoHed-JVVbEFUVN@fat_crate.local>
 <20261210092313.78d1a4a0@gandalf.local.home>
 <axq_lF4hftlq50IK@gremlin>
 <20261211114524.5ce24fe2@gandalf.local.home>
 <axw2Y8yWLYpODdz-@gremlin>
 <20261211140704.755b7980@gandalf.local.home>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261211140704.755b7980@gandalf.local.home>
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 02:07:04PM -0500, Steven Rostedt wrote:
> On Fri, 11 Dec 2026 18:19:26 +0000
> "Lorenzo Stoakes (ARM)" <ljs@kernel.org> wrote:
>
> > > Well, for me, the AI patches I get are mostly bug fixes, so Sashiko has
> > > been a very good reviewer on those. Because what happens is that the bug
> > > fix being sent to me can cause another bug, and Sashiko usually catches
> > > that.
> >
> > Yeah that might explain some of the difference in experience
> > here. Obviously get plenty of those too in mm, but also feature series as
> > well.
>
> mm is also a much bigger subsystem than tracing is so I can imagine you see
> a lot more crap than I do. I've been very lucky as it's basically 3 to 1

Yeah, I think people seem to target mm for some reason for a lot of this stuff
too :)

> signal to noise for me with the AI patches. The bugs they find are
> legitimate bugs. That's probably because there's a lot of rarely used
> tracing features that have a lot of bugs in them when used excessively.
> Specifically the histogram and synthetic events (which really need a full
> rewrite, and I may even use AI to do that! ;-)

Yup we're seeing 'certain' areas of mm we knew were iffy getting actually very
valid fixes, so alongside the slop there's some good being done there.

>
> I usually send Linus fixes in two or maybe three release candidates. Now I'm
> sending a list of fixes *every* rc release! That has never been the case
> before.
>
> It does make my workload higher, but I actually like the fact that bugs are
> being fixed. Even if they are for rarely used features. I'm working on making
> them more known and using them more.

One hopes the fix wave will calm down, time will tell...

But valid AI stuff != slop.

>
>
> > > Please take some time off and relax. You deserve it. It really sounds like
> > > this is taking a toll on you and I do care about how *you* feel.
> >
> > Thanks that's kind of you to say. Sorry if I sound irate here, I mean I am
> > irate, but at the schloppers more than anything/anybody else...
>
> Hey no problem, I fully understand your frustration.

Thanks :) Will buy you a pint at $NEXT_CONF :)

>
> BTW, completely off topic, but I did order your book and received the
> digital copy of it, but when am I supposed to get the hard copy?

Ah well yeah :) Let me say that I am as eager as anybody to get the hardback,
and sorry to everybody who pre-ordered and is still waiting.

So we're currently still in the edit (though making good progress), and hope to
get things sorted early next year.

Hopefully you should have access to the early access PDF which has the full
text, albeit unedited.

Thanks for buying the book :)

--
Cheers, Lorenzo

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
