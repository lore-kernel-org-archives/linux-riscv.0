Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51CF9606A686
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 12:02:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MCw02jUf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bm4wUmi9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bvHtvf7oXlqxX2w6ZtZAKqmj2k+4B9FOt4LzIvSeGvg=; b=MCw02jUfmc8Hb0rCoqTtKkmUOC
	hY+W2ihAtoQrInBLhJB1WZ+MitNMfd1alFT96efb3JOQHmv5ECEIUsa9Rb44RTADPruE7TeKGcIoX
	DfCR/4DmWCCUcypaO27ehcBEAhOlghv1/WIVyruKBeqjvFaBU6vb1TrVakpQ5/RkBfrGLqSx/P4el
	nobDpfSBvzh0Krf9AjyaEiGmT0dxfXrNEf8YSJYwRycfvBAxJZFMjNqKfRvrfrcTjcMKZT66OkINr
	fJn/AEiQ1z8upIaomGm09d3kZgzcWf1TNUVFMA3RJHyiSxYs1KqIrnjPO6eZZzvUYrsmPGM1Yfb26
	WukinFTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcqq-0000000EuQT-0M3v;
	Thu, 10 Dec 2026 12:02:20 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcqn-0000000EuPl-20fR;
	Thu, 10 Dec 2026 12:02:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CA81B43C25;
	Thu, 10 Dec 2026 12:02:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 944481F00A07;
	Thu, 10 Dec 2026 12:02:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904136;
	bh=yKfJ5kxTgoU/kzuvw5kLSWt90qFql8urgys3QxrQaKo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bm4wUmi93AnvUuvApfDufnYdETDVlgPSMb7wqPT5f3MDBUiWLHovjjwDwatOcsKVw
	 M0BrcTMC8YJ1d3PjLAvUuXN4OOQgJYuuoADcSpFAY4Ez5Mnc4nfLVfOCPQ2vK2COFH
	 MCvqPNqNjrrdwpDIAdGVjNS+U6r0FDL6YfYBu7LnRVI+MxxmCXOBLjzs3cXuwdAs3R
	 CsDi0ptyQGs6MHWay9dyv3ZnIgL9K5KNZ5VJ+6eRSQWBChcxvh1nGoWEwOaIwTR7PL
	 KuzONXqsv5k1vSeSw7AwMhw7mEZGAN0JA9Yhtvafa4i902Igkm2gVwke+QM+a9TLXt
	 kdFuaN5BTD34Q==
Date: Thu, 10 Dec 2026 12:01:59 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Borislav Petkov <bp@alien8.de>, Chris Down <chris@chrisdown.name>, 
	Steven Rostedt <rostedt@goodmis.org>, Andrew Morton <akpm@linux-foundation.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Jeff Xu <jeffxu@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>, 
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
Message-ID: <axqUSAgGO8BFUKu3@gremlin>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
 <20261209203133.6942f991@robin>
 <axoVBuk0ugHqkcgv@chrisdown.name>
 <20261210030614.GHaxoXJoH2ETOekCxf@fat_crate.local>
 <a54444b6-e156-4ff4-947e-3eadd78dffe6@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <a54444b6-e156-4ff4-947e-3eadd78dffe6@kernel.org>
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 12:49:45PM +0100, David Hildenbrand (Arm) wrote:
> On 12/10/26 04:06, Borislav Petkov wrote:
> > On Wed, Dec 09, 2026 at 09:57:10PM -0500, Chris Down wrote:
> >> Anyway I think I've found my first kata, and it mostly involves sitting on
> >> my hands for a week and staying away from the send button :-P
> >
> > Oh, look, someone is sitting on his hands. How about you do some code review?
> >
> > Just find a patchset on lkml - there's no shortage of them.
> >
> > Good code review is the rarest thing to get in the community, the most valued
> > one by maintainers who are drowning in patches and the most unthankful and
> > most important work at the same time.
> >
> > But maintainers appreciate it a lot and reviewers learn a lot while doing so.
> >
> > I wonder why no one wants to do it but they all send patches and constantly
> > ping when the handful of drowning maintainers will review theirs.
> >
> > Now imagine if all submitters would review too...
> >
> > One can dream...
> >
>
> Amen

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

But to be fair, Chris has been doing review :)

He's also been gracious when I've told him to calm it down, and he took my
feedback on this series well.

So I think sitting on hands re: the send button is the behaviour change we
wanted, and please continue the rest Chris, it's appreciated :)

--
Cheers, Lorenzo

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
