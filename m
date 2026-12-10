Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E446606A681
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 13:02:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ePthLaj0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TarB4pgh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WIemeVovvDSVKSHJ4OAD8MY1uikCZDf7sVb20GER11k=; b=ePthLaj0DnTRQNJ2wREElR9AGc
	KXeOvGczb+T2L2FC+Ike6HPx1hz6OG3/zUFHoD1CTssfeUhEYa/fk7MVW7vbRZffx/PwiMAuuJ1s2
	n1tkU6cAsj+qq8mdZXWY8x3Gx4dz/4wGuEYI2ODhVFfwlIbLLlbkCpW1fdmFsJAvN1xe/pJAX6waw
	PU0E8b6aI0TT4HW8TEW18p6pw6mzWZEeNLKN/5ns3L8DzJHFkwJ/HiSF8XDCcLCmd1QOGtLY8W2b3
	L31nATjcejFOTImMaDLLiF+gPJts9G3JN/giSyAe3oYCFY7Hi6U2FnCHULQrq1/7uzGzALye0LTG1
	yTpwlVEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdmg-0000000F9RI-0wjj;
	Thu, 10 Dec 2026 13:02:06 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdmd-0000000F9Pt-1tep
	for linux-riscv@lists.infradead.org;
	Thu, 10 Dec 2026 13:02:04 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bc20334795so5496485e9.3
        for <linux-riscv@lists.infradead.org>; Thu, 10 Dec 2026 05:02:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796907722; x=1797512522; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6N/EuCmc6slBbeOdCdpkvaBPt3wmFtoFfUUQyxF8ybU=;
        b=TarB4pghLFgW0REbkJJFh9Eg23CSBue3HOdv78p0D1dL2bUSYAuTMnjd6Xt+9oLZeq
         usRrvBHD97bKTGcUUUAgs3q+HZgtpI1KzPW++rywiQQQ+Ecyr2cfvunjM8Fpb4j8+zky
         tawCc98clGWqjckes8LoXDth7gD8GTpbVWIwWIOND48PxxZJJoSy2D40PzH45zn7r+3Q
         OmhYvjmFZNj07orsSpXO8E6TIHgijpZM+no4PUQGDrje4lr9XjQ/8leEbzdSyOuGcfEa
         NbOWrdEk1S011luBheWrMcC0mN4Ah1kVVl67DN/IVXCsUyHrSKKEGFD8UoEG8a3Zz8+B
         qXYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796907722; x=1797512522;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6N/EuCmc6slBbeOdCdpkvaBPt3wmFtoFfUUQyxF8ybU=;
        b=k4Bjnw7vnADQMGu0afdFoBfrL2Rsn/CVkVVfumBW9va8IoTQmKiWG+LdVyDBHktR+c
         ec3XEYd5JBifwm8vHyhI4/I07vSdRhx+k8989+w3Lbmj5vF0mWicj/52IRdbBKsABpVE
         W4x63w9WBT3Ik3HI1fBHZXDWV9v4rnCfZFybAHRz3/x2IDtQsETpDfv8X4sYELm7tp4n
         VGlhaweLM1AQtWunad04Ug/LheO39M35CduDnsLgzvODN25LanL9BFguAPHJsEso86Kl
         kda0vUjcqlpGqSx1tiyeav0leMxJgfV4+S2nmRszd0nB1IsmrKn+FEgc2eohY/RgwSAQ
         URDA==
X-Forwarded-Encrypted: i=1; AL+hErG8oxbi6sK5VCZD3p0HdgUHgk2KHCC0JEQDBkp8rzbX6FtUmpRZQuAGxUroet+JAaIT5yM7vs7vVMLtKQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z8/+1Z7NrekL0Dy20yoy6Fbeowozs+E3qihwtDscqzfBhzYFN0s
	QLnz4MlgH6hcHa+Xc6rtzQFNf7QeDNObJu5fi/iYDAXtSd0hNwaDrRA1
X-Gm-Gg: AZFdTZcGfm8ufUYWCJWNdml8UzaO6dcVEu9JD1VXCQWteIOS8ZzbuH652kqZkTA9IUL
	s4iCkZKtnk0e5qIGeWdXVOmyhw76h4sfM82x6gprt29EKNXfYOuf6epayTHao+ilOqfOGncZawM
	HKvRTwlezdLlLQk8qsGlOuKZec2qNGcijeoWWFttMskFJTbYXYmedHwIPe+Lk5dX0uoUvf9bEls
	ivwvHpZ7/QLYgug+D5mFjzjTvkd+QkEEfwWhdgebktWlF09fFY1TEQDN+wmCkJ4wS5wfjgLXVkv
	lNjtKX8DFY/+rjwtRD1WI0Zhcc0MTF+p4dr8Egw84sjiut74RP71o24B33QCMKHy9uamoirRxoP
	EUWBXmjoozGoGCMVmPRDcJkK/EVSJIX1H9yzxlAmr2ZlI3TqUf6uFHZ3OUO+ZMRfV8O7szN9syK
	HffHkJkoOg+gJJ/L1sVd/OICi9WHG7ESkdnErjL4KVU192aJEjUwJvNV9M8b6Ap9RZac+cnkUXj
	djC4aW+8eGvUseAg6u1VX4gcTl95hX0P9KBthq3SLsN0BJzCKOrhZkEBWqc1+Lwpzv4O26csOIx
	8mlYOi9qtlb9ThTgKbv15dU=
X-Received: by 2002:a05:600c:4514:b0:4bc:1d27:6912 with SMTP id 5b1f17b1804b1-4bc1d2769a3mr32977505e9.34.1796907721325;
        Thu, 10 Dec 2026 05:02:01 -0800 (PST)
Received: from krava ([2a00:102a:506c:e195:4fed:efc3:8a2b:e871])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a02567esm58921815e9.9.2026.12.10.05.01.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:02:00 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Thu, 10 Dec 2026 14:01:55 +0100
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>,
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
Message-ID: <axqiwxCKHKxgT8ns@krava>
References: <cover.1796862702.git.chris@chrisdown.name>
 <f6373a87b56071441bcae1febb9649f9a96c5da0.1796862702.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <f6373a87b56071441bcae1febb9649f9a96c5da0.1796862702.git.chris@chrisdown.name>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_050203_509397_A57B0498 
X-CRM114-Status: GOOD (  20.84  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 07:32:54PM -0500, Chris Down wrote:
> If swbp_optimize() fails, __arch_uprobe_optimize() unmaps the
> trampoline it has just created. The next patch seals all special
> mappings when CONFIG_MSEAL_SYSTEM_MAPPINGS is enabled, which includes
> uprobe trampolines, and then this do_munmap() would fail with -EPERM
> and warn a second time.
> 
> Nothing is really leaked if the trampoline stays mapped, since
> get_uprobe_trampoline() reuses any existing trampoline which is in
> reach of the probe. The failed optimisation has already warned as
> well, so let's just drop the warning on do_munmap().
> 
> Reviewed-by: Jeff Xu <jeffxu@google.com>
> Signed-off-by: Chris Down <chris@chrisdown.name>

Acked-by: Jiri Olsa <jolsa@kernel.org>

thanks,
jirka


> ---
>  arch/x86/kernel/uprobes.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/arch/x86/kernel/uprobes.c b/arch/x86/kernel/uprobes.c
> index fc07bcd0f462..f3e99ec2c635 100644
> --- a/arch/x86/kernel/uprobes.c
> +++ b/arch/x86/kernel/uprobes.c
> @@ -1184,7 +1184,7 @@ static int __arch_uprobe_optimize(struct arch_uprobe *auprobe, struct mm_struct
>  		return PTR_ERR(tramp);
>  	ret = swbp_optimize(auprobe, vma, vaddr, tramp->vm_start);
>  	if (WARN_ON_ONCE(ret) && new_mapping)
> -		WARN_ON_ONCE(do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL));
> +		do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL);
>  	return ret;
>  }
>  
> -- 
> 2.56.1
> 

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
