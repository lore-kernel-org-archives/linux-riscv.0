Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E6AB606A31D
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 09:40:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UWJlgr3Y;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u7X3RJvi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jwdjIkRJ8bAz5X66EWZ/LNrqpZi1h9I6uSZH2bLbO0c=; b=UWJlgr3YnTiI+Dz+TQOrhimLAX
	oLsEoOj/qXz0XRJAVn46SQdyi5ki4C1+OA4AmKAuWzEVwgfZfsDO1s4dwoVMoTgKbH5YxcF70q7Gm
	Xy1hg9jHjQxb+PPVBdn0Vdu0ij/5G+wgEA8PN8mkGjI3LjwrZjAI3K6OTvcKLAMzIgAv+HSud/b94
	Lkp4JRFsibaCO7aTRLSVFadDxUFpDOpT52kYVseWNOqIVamjllgbDVjVKR1+jFso8koTRREdzx49d
	hGsnXzRmhHrlELc956fiL0N2N9p1YZ3snq7rNh2hpGX3Xcccjx60ebMOuNsHVdgn1tA/PvHjG/7YW
	2CKQDGhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2Xs-00000006z07-3fyB;
	Mon, 14 Dec 2026 09:40:36 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2XZ-00000006yhA-3zcu
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 09:40:19 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso1726602f8f.2
        for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 01:40:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797241216; x=1797846016; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3vLBYcY7ojIJYjWsY1IZuPmHkzjQHXyv3vShLSTsO5s=;
        b=u7X3RJvi/Q6o6N6HBj4SrBC91ZxNnC04iN8olfy1mLOO6/hCbbyaCY3bNGPrgLM1HS
         HfEHg66aUxOJ3R6HX6tVoL2FlfOoG9Yob5E9raHSeY3W4FL7euORZ2sNCdO9Q31pJbpC
         79OpnwN67VOsiTm54zZxIuXwUFdqAsefq63QRiW9UnQIv/7zCqOZl/HRs4wHfSJgYciA
         a8ooCqHn6+ZawHWnZQMeJCfu0tPaDzJ7/XRWZ2Q48ku9DCp0WUpkpJeIgCmu1riWAUDW
         P1yGEoEbciJb4c8G2zkCEz/Shv8CWP+yj1taCecTqIRKYaJdv+vXumbALSYT3X/Q4L/9
         FGyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797241216; x=1797846016;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3vLBYcY7ojIJYjWsY1IZuPmHkzjQHXyv3vShLSTsO5s=;
        b=LV0PRc1Ws8sS9/BwxZLyrRg2QDpVsawXZc5/N5AXncK1ojhYsRrx4vEMX6YIxjLDRN
         xreW2lIntCQs+9+reM7taPqGpLjrQFtzezUGaaaNN7Po5EdbIw7dOhjKxaOL3XCtRZfx
         9vmSp/27i2Reatq00TMZtnCymWAjcj4eFrA4TS+bGq375QPSTaIt2J78hmXEFzwqMvNq
         aZBJ2gcimGIMaDeTg4UlMZwEQ6Td/3uwnuQdOtj3Xf1OGdVwvHojEBacpfgkkpTxaXMm
         PYDyf/g6xNiS+3kzxjbq3YkZBhnoNy6wHthLyZLxLPqUnnZdfLsdABou7Hw8kYKGbpWr
         AXow==
X-Forwarded-Encrypted: i=1; AL+hErES5uW1TP+F/I7WN+BF39gR5xn9PpZdvxtHY/2+w2Yu53IkBI2mkFr3mYucSbkEbA76eO3kWyn/hbLivQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uHfxBLCjgplR7H8+YBD/XOxdecz2D8B+K6Tpnee4V9oZoAC177Y
	FIUaeGEgTq0K5sDok3VTXdYhTtQ/O3G3F5HE9GobCuQlbGPvteSokUFa
X-Gm-Gg: AZFdTZdCQExVHh+BOWNZw6R8Nb39IjMLQRs14XHm3NHTypz6mToHjHTIoyIkjmaEwdA
	whZeGL4GrY9sOJ+yl7YJOtoUAr6H6MT21JJXL3zJT9DA9Mgl9zARJ9HOPOt/wWpKkJGRT66VQUU
	BomTD+/mIMlveFYEegpO47TyqjunFVZon8UoJKiPHjSwP35WzufPvflzg3C/x88g11uZOrlkpBN
	bViWRvRYtX/RC9ta1IN/B5ewkn7c7JsjGyWHkGocAB2/JI14bv2rqqbARhOPE7btXTNa8mzbTnm
	WIYuH/IeVcWJI3eV4HJlxvPd0CtPU2oaV4QXDbgqJNEfkTzgs2/yGLRI7mi3L+/dReSeWapl9r/
	9cRwvlPmI8Yrn8WJnqbLQVYlLo3UUrMhUMr6q5Y4FQVynOiZcZ+r3Rpu1RzwYvDR5dRHkIsoN/v
	BO2l0qMMyUN1TF4nw53PzY6xmIBqssN7r/xkjm/0DfT3RV4RRjdOjmVrPn6jAQIIoFNbTACp6ul
	AK8XT90lnLIyWFR95ss1uUqZ6TAb3GFpEmHcGCX3ZhVbrhcg1zZVmHaKkzgS7frS2SD0xkeaWZr
	mA==
X-Received: by 2002:a5d:5c81:0:b0:492:20e0:f200 with SMTP id ffacd0b85a97d-4e4e472a57fmr9512794f8f.14.1797241215436;
        Mon, 14 Dec 2026 01:40:15 -0800 (PST)
Received: from krava ([2a02:8308:a00c:e200::25dc])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261772sm9237747f8f.51.2026.12.14.01.40.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 01:40:15 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Mon, 14 Dec 2026 10:40:11 +0100
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Chris Down <chris@chrisdown.name>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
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
Subject: Re: [PATCH v4 1/4] uprobes/x86: Don't warn if the new trampoline
 can't be unmapped
Message-ID: <ax-5e60hEViZVZSn@krava>
References: <cover.1796862702.git.chris@chrisdown.name>
 <f6373a87b56071441bcae1febb9649f9a96c5da0.1796862702.git.chris@chrisdown.name>
 <axrwVvcMM0ROzTFG@gremlin>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <axrwVvcMM0ROzTFG@gremlin>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_014018_052617_AAE9031C 
X-CRM114-Status: GOOD (  33.06  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 06:39:47PM +0000, Lorenzo Stoakes (ARM) wrote:
> On Wed, Dec 09, 2026 at 07:32:54PM -0500, Chris Down wrote:
> > If swbp_optimize() fails, __arch_uprobe_optimize() unmaps the
> > trampoline it has just created. The next patch seals all special
> > mappings when CONFIG_MSEAL_SYSTEM_MAPPINGS is enabled, which includes
> > uprobe trampolines, and then this do_munmap() would fail with -EPERM
> > and warn a second time.
> >
> > Nothing is really leaked if the trampoline stays mapped, since
> 
> Really? The commit that established the WARN_ON_ONCE() is commit 07c308eb2bcf
> ("uprobes/x86: Do not leak trampoline vma mapping on optimization failure")
> whose whole raison d'etre was to eliminate a leak.
> 
> And this seems contradictory to the documented requirement of mseal sysmap (even
> though it's already incorrect in practice) that you're not allowed to remap or
> unmap special mappings over their lifetime, but here you now are in fact doing
> that and just hiding the error?
> 
> That seems broken?
> 
> > get_uprobe_trampoline() reuses any existing trampoline which is in
> > reach of the probe. The failed optimisation has already warned as
> > well, so let's just drop the warning on do_munmap().
> 
> But the warning is now a direct product of this not being sealed?
> 
> This feels like a lazy fix - honestly I think the series must actually establish
> the invariant that mseal sysmaps was supposed to have, i.e. figure out a way not
> to unmap if you really want something sealed, or if it's sensible to unmap, then
> don't seal.

ok, I think it's better to keep unmapping the trampoline when the
optimization fails.. is there a way we could seal the mapping only
after the optimization succeeds? from that point on it needs to
stay mapped anyway

jirka


> 
> >
> > Reviewed-by: Jeff Xu <jeffxu@google.com>
> > Signed-off-by: Chris Down <chris@chrisdown.name>
> > ---
> >  arch/x86/kernel/uprobes.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/arch/x86/kernel/uprobes.c b/arch/x86/kernel/uprobes.c
> > index fc07bcd0f462..f3e99ec2c635 100644
> > --- a/arch/x86/kernel/uprobes.c
> > +++ b/arch/x86/kernel/uprobes.c
> > @@ -1184,7 +1184,7 @@ static int __arch_uprobe_optimize(struct arch_uprobe *auprobe, struct mm_struct
> >  		return PTR_ERR(tramp);
> >  	ret = swbp_optimize(auprobe, vma, vaddr, tramp->vm_start);
> >  	if (WARN_ON_ONCE(ret) && new_mapping)
> > -		WARN_ON_ONCE(do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL));
> > +		do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL);
> >  	return ret;
> >  }
> >
> > --
> > 2.56.1
> >
> 
> --
> Cheers, Lorenzo

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
