Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D49A6606A31D
	for <linux-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 19:07:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Vvg/5Sf0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=Jwl4BPB7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=07vM9NLDTZlkL0pKTh1d5M0n4BQkgDAAlP/pdrIp15c=; b=Vvg/5Sf0jj8Ol6iFpZ/dxXpibX
	YoEXfvhgw5amOEC2mKUxzlv1siIxLnQ8G20eKOCCXrhH2GBTR0xya5Hounp3eaWVafnfM3PJzK5GU
	KdVyjrcKVwD/bujN6HNWCfB6bVHdSWEMvFEVp65RTwh9+aUbG+yAejrpDQYhY4hFNo0DBQZufshLX
	aLBAN52SN6QnBwTHeEAJ9gI2H6B1lRDRYQC+27IR1D5IoR8TBthZM217lgJHsT8G4fxDpR2lpP6Ie
	m6unVnUzBzZABiFsYfj9m1yQnkA0QYQXsiATMwblQG2tJa1ikdR/KxxaEOpxtQWTnN5Boh6IQ8EMf
	mggpebqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5xy-00000001kg9-1eXu;
	Fri, 11 Dec 2026 19:07:38 +0000
Received: from smtprelay0016.hostedemail.com ([216.40.44.16] helo=relay.hostedemail.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5xt-00000001kfD-3E2O;
	Fri, 11 Dec 2026 19:07:35 +0000
Received: from omf12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 9249A160B40;
	Fri, 11 Dec 2026 19:07:26 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf12.hostedemail.com (Postfix) with ESMTPA id 5D9F718;
	Fri, 11 Dec 2026 19:07:06 +0000 (UTC)
Date: Fri, 11 Dec 2026 14:07:04 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Borislav Petkov <bp@alien8.de>, Chris Down <chris@chrisdown.name>,
 Andrew Morton <akpm@linux-foundation.org>, "Liam R. Howlett"
 <liam@infradead.org>, Jeff Xu <jeffxu@google.com>, David Hildenbrand
 <david@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, Jann Horn
 <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>, Mike Rapoport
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
Message-ID: <20261211140704.755b7980@gandalf.local.home>
In-Reply-To: <axw2Y8yWLYpODdz-@gremlin>
References: <cover.1796862702.git.chris@chrisdown.name>
	<20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
	<20261209203133.6942f991@robin>
	<20261210015921.GGaxoHed-JVVbEFUVN@fat_crate.local>
	<20261210092313.78d1a4a0@gandalf.local.home>
	<axq_lF4hftlq50IK@gremlin>
	<20261211114524.5ce24fe2@gandalf.local.home>
	<axw2Y8yWLYpODdz-@gremlin>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Server: rspamout06
X-Rspamd-Queue-Id: 5D9F718
X-Stat-Signature: squz6719pzgj1u3pqa4xjkam5j91bzcf
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_2 autolearn=no autolearn_force=no version=4.0.1
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+0fGlMXllk5FM2E1NuNzdbQ2Nn2uxi9Ec=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=c0WQAzZA9Bq4G2vjilRnU6wG1Y3riqgfLry96ijZqW8=; b=Jwl4BPB7tey2/9tEPttqPN5yWyiBepJvtdpgwctqaYQ7vSWGvhYgWyoUHKcBM+xh4P0YDWgvUo63IShpH3skMTmkwScGlH5svl2qChjpBWNkyDLkUoZdCkMo3kn0QfKjDOIAhd1628f0MuGmqO/sZyIM/2c52J8toTbpDBwwzZQ=
X-HE-Tag: 1797016026-25317
X-HE-Meta: U2FsdGVkX19gg7caFpWiDwEH1V8yn1RU7vHh6umHvunRRRVh5tQJC+r0BKBlhge6rq4kxErsg3aaI8uKnPzC6Cug2H92m57J0C9aa91j8rDjGoG0I0Gua8VDI423yDPfdV/gZ/nuxaRQ2izLpfjvblharhJ5/Agh1oT2E4EtVe1ilM7sfQ1E4rbRBdIukhdxSNR++V/KBZfkH6FzF/Xd3ocsmfFqrgbX0NoAI7a1ulSXmFEbjcNyZ3nHklUGLdH+GLoVXAHLxdTuJxJ5e5ULQW9nMEyH3y/acsHLl5GV9zd+zo619h7BcFAOa/VxCEU0qN0ESzRy7eqNI5hDQnL+TetR2QGm8qYd
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_110734_032534_AE0629DE 
X-CRM114-Status: GOOD (  22.40  )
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

On Fri, 11 Dec 2026 18:19:26 +0000
"Lorenzo Stoakes (ARM)" <ljs@kernel.org> wrote:

> > Well, for me, the AI patches I get are mostly bug fixes, so Sashiko has
> > been a very good reviewer on those. Because what happens is that the bug
> > fix being sent to me can cause another bug, and Sashiko usually catches
> > that.  
> 
> Yeah that might explain some of the difference in experience
> here. Obviously get plenty of those too in mm, but also feature series as
> well.

mm is also a much bigger subsystem than tracing is so I can imagine you see
a lot more crap than I do. I've been very lucky as it's basically 3 to 1
signal to noise for me with the AI patches. The bugs they find are
legitimate bugs. That's probably because there's a lot of rarely used
tracing features that have a lot of bugs in them when used excessively.
Specifically the histogram and synthetic events (which really need a full
rewrite, and I may even use AI to do that! ;-)

I usually send Linus fixes in two or maybe three release candidates. Now I'm
sending a list of fixes *every* rc release! That has never been the case
before.

It does make my workload higher, but I actually like the fact that bugs are
being fixed. Even if they are for rarely used features. I'm working on making
them more known and using them more.


> > Please take some time off and relax. You deserve it. It really sounds like
> > this is taking a toll on you and I do care about how *you* feel.  
> 
> Thanks that's kind of you to say. Sorry if I sound irate here, I mean I am
> irate, but at the schloppers more than anything/anybody else...

Hey no problem, I fully understand your frustration.

BTW, completely off topic, but I did order your book and received the
digital copy of it, but when am I supposed to get the hard copy?

-- Steve

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
