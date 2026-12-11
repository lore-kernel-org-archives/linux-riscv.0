Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB7C2606A334
	for <linux-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 16:29:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vRJt2GAf;
	dkim=fail reason="signature verification failed" (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=bfiQLXib
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fsk9QobOFIqfjEqIzKOGJPYqsyQwWzMe+S7YaWij+yE=; b=vRJt2GAfLRllFNwZ5ctwPp3PBi
	ZUEg2C4X/+m6qB/9kUdUNMq8v8DR2ILDZ/qy/7WHcHHOgRCXKZ1ZEKGhVpbaGlu53CUs5xTBMfSOk
	LmYSdT3rD7a6LjM1nQ5OZH/XiXa/KLOxfybBq2olW91OPltek2fzUBunlnVsqndW1x+e4perAAOsZ
	fxQfD4Q//9trblz9yJBDQkYmBHJHTaXb2F6XUeICsug+9Tls32j9LBLGIUbTkZv7ImIgWk8oMEMiH
	Qy+hJFSJEJuis0FwzxoRZ7diAt7VWdaLxvet3YFaf+lInl7E95MX1utm4lwv+DByDi5eE1YIjUjfm
	iLcrYEEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3Um-00000001KJp-0MLW;
	Fri, 11 Dec 2026 16:29:20 +0000
Received: from mail.alien8.de ([65.109.113.108])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3Uh-00000001KFs-3abM;
	Fri, 11 Dec 2026 16:29:18 +0000
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 2A24040E0277;
	Fri, 11 Dec 2026 16:29:12 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id zfQjOU6mCWLi; Fri, 11 Dec 2026 16:29:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797006548; bh=FnZrm1L6WmkDnaouquxtgPCzqe1tKyxREe06QD+w5eU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=bfiQLXibTCFNr3I1Qsn788ozasltAfNQjo59o6EO7/tSuzJKzaJE+SzJ8m2HIfeed
	 Tl7GIYrJWCtmkcrATjXOK/ql1fRy1A5qXcj+STnYprNZBKYDSMbbD8hWRCP9tBs77a
	 HqsdGzUXroLhDYKoH7w6upyfIIBXTbOzAVTyUelmOFqUulb4rfLq75PZfHP/lgUm5K
	 2y1phH0ins0BnQFo6/JjQ9KJNMHA94WEctsvfeOv2+0SquWFAtEP1UoEFS1B6n1g9S
	 AJAjHhFkp5pyRL6ZYDy/n46l3rK2+jd5WtpmRWeXm7cKYP7NP+ueE8y5Ht/4f/s04D
	 B4iYsIbOqSXXrt6yxqB5vHNBZpJsJOlhXTM10RNb1k27XF+hf6RGo/l6NKK2utdP9p
	 s2OV6BzOz8buIEsiJGM8rWpCmdlDCHPxnvuYLRu57c+9eoiQocowWF30cJJZOqR6gg
	 9Wb5AvvSV0TRjSz2Ia7nfiJ2usHxQujTrtg3d8u16MWl6RbF2qopWmuJ/CBFAiNg9K
	 AAn1Qo3FjwbuN2TbBwuJg1rMsLLXMHRqE2Y3FAdfp2F4nYTCCu6hILRq8G79HDgoOQ
	 1TuKtJCI3YQL+/6R8dcuFSiYVbbow0efbYngfEf9ocJTcHlk5Lr+25qxNJlvKntJsg
	 IGxIy0r3qDwXTs6xZid4O3J4=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id C06E640E0232;
	Fri, 11 Dec 2026 16:28:05 +0000 (UTC)
Date: Fri, 11 Dec 2026 08:28:02 -0800
From: Borislav Petkov <bp@alien8.de>
To: Mark Brown <broonie@kernel.org>
Cc: Steven Rostedt <rostedt@goodmis.org>, Chris Down <chris@chrisdown.name>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, x86@kernel.org,
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com,
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at
 boot
Message-ID: <20261211162802.GAaxwkkrgvRGKa76Ti@fat_crate.local>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
 <20261209203133.6942f991@robin>
 <20261210015921.GGaxoHed-JVVbEFUVN@fat_crate.local>
 <20261210092313.78d1a4a0@gandalf.local.home>
 <20261211041659.GIaxt5O1ddU36UjoUz@fat_crate.local>
 <64fb6b77-54c3-4b2e-a662-8aae28996e31@sirena.org.uk>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <64fb6b77-54c3-4b2e-a662-8aae28996e31@sirena.org.uk>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_082916_083933_2AA31B38 
X-CRM114-Status: GOOD (  15.86  )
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 02:12:12PM +0000, Mark Brown wrote:
> This probably varies with the typical contributor profile for each
> subsystem but I do find we often need a design gate early on in the
> process.  You see submitters wasting huge amounts of time polishing
> something that's going in completely the wrong direction which is
> frustrating for all concerned once there is actually human review.  
> 
> I do also see issues with people spending time addressing bogus Sashiko
> stuff, usually understandably so due to lack of familiarity with the
> area in one way or another.  Sometimes it's issues in the "valid but
> nobody cares" bucket (one case was polishing the UI on a debug tool like
> it was and end user tool) and people get reasosnably frustrated.

Yap, I see both issues.

If only we had some time to take a look at patches early and be able to
comment on the design decision and check the sanity of Sashiko's feedback...
oh wait, we're swamped with crap.

:-(

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
