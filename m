Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77719606A325
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 14:24:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VlZJdT//;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=fLI0k7RJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iNX7EqqckUEjKERrkvkScBNcJD1DpRnALBtXQKrwW2w=; b=VlZJdT//cwQiJ8f4/o8bLHV3AW
	8vVfTXdRCVYTY9c0Wyza+ouvu1hU/8kpNLyZ2NVfxe4X2euMP/a3Aopx0NnxM9mf7qQifRvPLCku2
	+mvRtCJrUb4UY0uPp0D+EqiCOsnI8Y57DoMDYQb46ZI3gAEqlzqcNPIEhUaKA1Iw9uJQG6GMc9KWk
	vnwav7zk6LREMdPdXWHdwr17vN1Dz3qawCQIBLaUL5zT4igMuPn57s7UUg0Czy+lscSQOBQSokqHW
	EVY9uDeISAxCZOGiCVx8nlmmJSdioyKOGn0gXWOmePLyw+HL4fB7GJhZYtOgo2Odfa5ypJbQgkB5/
	SHaAKH0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf3q-0000000FUn7-1UQJ;
	Thu, 10 Dec 2026 14:23:54 +0000
Received: from smtprelay0013.hostedemail.com ([216.40.44.13] helo=relay.hostedemail.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf3e-0000000FUhO-3udm;
	Thu, 10 Dec 2026 14:23:44 +0000
Received: from omf20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id CB712120703;
	Thu, 10 Dec 2026 14:23:34 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf20.hostedemail.com (Postfix) with ESMTPA id 08F8820026;
	Thu, 10 Dec 2026 14:23:14 +0000 (UTC)
Date: Thu, 10 Dec 2026 09:23:13 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Borislav Petkov <bp@alien8.de>
Cc: Chris Down <chris@chrisdown.name>, Andrew Morton
 <akpm@linux-foundation.org>, "Liam R. Howlett" <liam@infradead.org>,
 Lorenzo Stoakes <ljs@kernel.org>, Jeff Xu <jeffxu@google.com>, David
 Hildenbrand <david@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, Jann
 Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>, Mike Rapoport
 <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko
 <mhocko@suse.com>, Kees Cook <kees@kernel.org>, Andrey Vagin
 <avagin@gmail.com>, Alexander Mikhalitsyn <alexander@mihalicyn.com>, Shuah
 Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>, Masami Hiramatsu
 <mhiramat@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Jiri Olsa
 <jolsa@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar
 <mingo@redhat.com>, Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter
 Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>, Catalin Marinas
 <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Mark Rutland
 <mark.rutland@arm.com>, Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui
 <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt
 <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti
 <alex@ghiti.fr>, Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik
 <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, Christian
 Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle
 <svens@linux.ibm.com>, Vincenzo Frascino <vincenzo.frascino@arm.com>, Paul
 Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, "Serge E.
 Hallyn" <serge@hallyn.com>, Jonathan Corbet <corbet@lwn.net>, Randy Dunlap
 <rdunlap@infradead.org>, linux-mm@kvack.org,
 linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, x86@kernel.org,
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
 linux-kernel@vger.kernel.org, kernel-team@meta.com, sashiko-bot@kernel.org,
 Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at
 boot
Message-ID: <20261210092313.78d1a4a0@gandalf.local.home>
In-Reply-To: <20261210015921.GGaxoHed-JVVbEFUVN@fat_crate.local>
References: <cover.1796862702.git.chris@chrisdown.name>
	<20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
	<20261209203133.6942f991@robin>
	<20261210015921.GGaxoHed-JVVbEFUVN@fat_crate.local>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Server: rspamout07
X-Rspamd-Queue-Id: 08F8820026
X-Stat-Signature: y7x3at1few65zwmtr1iq5sngtww7qd7t
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_2 autolearn=no autolearn_force=no version=4.0.1
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX19LjxoRi/kQwDFzjFi3fhR/xd4Anlxik7w=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=/fj/iu+jELi/xzuJ8E+37o7ArpZCwWGRvm9D0N4Deqk=; b=fLI0k7RJAcDueK5/d24Ybf9vp+dZGdyay5zoRa6cs0/bHchWTCXKHQoHdkb8vr2DbulkPkpmVOjUSTPc9Z64oxJ9KFV2T5l8ZRFgu9yK41/fxUP8/I4ifOejLaVGhHuepI9641L+tHSKiUUh0+lPKDmd7Ic2HkZJ1/o4Ax4zDnY=
X-HE-Tag: 1796912594-31325
X-HE-Meta: U2FsdGVkX1/kvnAFk0ZbgnaJkZFHDaMQ+ajfMq+1K6joi4ryR28OJk17mlPm7k5PIzssBgDW67wU/V8bPaMnySMdeLJArtHcBqec70oHARggCrwyxVPhS27MM7H0cFxa4nk09ShHQ6yz7HdyX/XhkNa/xPa18bOES5W9S8nrn3SNFu2f7jACBMpvgqdYeODzHBRVwjHgRjRobvPfEXMItkT02bt0Gz33e0GicRFZmoNozhmtA9ck1MPPTGg82uXrZ5MND7z16cJ2xwQsXt1ddE6T4erjqmYgbQSw1MUavWnVgjFVbNMSEsGD5vBBVoBX
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_062343_226934_85FDC96B 
X-CRM114-Status: GOOD (  26.57  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 9 Dec 2026 17:59:21 -0800
Borislav Petkov <bp@alien8.de> wrote:

> People have gone nuts with that LLM gunk and trust it almost blindly. Yeah,
> yeah, it does find a lot of sh*t but sometimes it is just way off.

Yep. But it does help in the review workload for me. When I see sashiko
responses to new patches, I'll read them before reading the patch to make
sure that sashiko's reviews are not bogus, and let the author know if they
are. But if sashiko's reviews are fine, I just wait for another version
before even looking at the patches. I'll read the change log to see if the
work is useful or not, so the author doesn't do too much work fixing
sashiko issues when I'll nak it anyway ;-)

> 
> No matter what, the only thing that holds true is that a human needs to look
> over. So yeah, it sure does help with review but at the end, one needs to
> review the review. I am sorry but this is the experience I'm making in recent
> months.

Agreed, but I've been of the mind set that the human looks at the code
*after* AI has finished the review. A human should look at the AI comments
to make sure they are not bogus, but when the AI has comments, that patch
falls to the bottom of my priority list until those comments are addressed.

> 
> Because even if it says "all good", it still doesn't have the creative
> thinking to actually even question a patch and say: why are you even doing
> this?!? This is a totally stupid thing to do, you should do it this way
> instead, or, no, don't bother doing this at all, this is not going to happen.

Agreed. But I have stopped having to tell people to fix the stupid things,
which AI has been good at telling them about. But at the end, it is a human
that makes the final decision.

> 
> Unless we decide to relinquish control and we all can go shopping and let AI
> do everything. I pity the humans who would do that...

One thing I've started noticing is the AI code tends to be harder to
maintain. One specific thing it loves to do is to duplicate code all over
the place. I guess it could be taught not to do that, but for AI, duplicate
code is not an issue. But for us humans, if we make a change, we need to
know where those duplicates are. Having helper functions is much better.

That is just one example. I'm sure there's more where AI's code generation
is great for the current environment, but it may not be best for adapting
for later changes (unless a human tells it to).

-- Steve

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
