Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B86C606A31D
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 22:20:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EmlTNc8M;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d4iN8oIO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=B6gdN8jGxOQUV8qnBy0KwHa1hk02mIPdlJF3+UewC4U=; b=EmlTNc8M7LmBKFKu1mwk7GkdxJ
	8L7zDLjIXIUg7WRkBX6URjFDUeNsTnBciKVEvEq6hzL2UH08rJbAfrq5Vrv51/sZ/TMyTIZzVL0US
	QpVpXFkp3JzKACmiuSTcewsJSc5SVrEzr0rwuK5p1IqczpLp1l+UBoIrRfembwTgDgxZ6S7+BY/q3
	TLNonn7JToDHzP7mOSAjX2MW4X2ssA43khIp6MGoAUuN9fc3SlkkEHyL3yNiNgHFwaAGqBjToI/XC
	tJB0zW43IzI84LqlfkTbCqTBlTgtu0U4dcaPc9yp7NQvjyqlkSGjAqvndOxY5pTzhEYLM6Wv9sNCT
	ML8XltAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbQ1C-0000000DNh0-2pZF;
	Wed, 09 Dec 2026 22:20:10 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbQ1B-0000000DNgD-0Xn6
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 22:20:10 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so2832f8f.0
        for <linux-riscv@lists.infradead.org>; Wed, 09 Dec 2026 14:20:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796854806; x=1797459606; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oAmlijqIzLeBBhGuHUP0vuRlBAns1u8GQVgFisGzP/I=;
        b=d4iN8oIOXLVCGKfCrlhuqGFpff2SYY3F87FPvC+zQRFh40dC6dfwSIB8S6w5bBKydm
         zJH7l3uVXTgsPPRidanzGSn/97lwKeq46XnylG/ioee7iKYj0Wd1sACS/RE+Ly6FpzTp
         zBkB7uXDuEjxYf9Qx1u+tq7OyRZyVqQbkMnRITirvByPXErjG/fICrKxvySf/byPtdfC
         iaFhRBpyL0Tma4woaTy936DXiN4o2BRGItd5Lv69JNbvi+VWGO7O0e/sATZT999gWxqi
         t6eLZBHMmy30BQ825EFSaKXnMI8FuA9/BDRJzcb+7A0t6n0dU1h6xsa7hQtFU3bkLh73
         gKJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796854806; x=1797459606;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oAmlijqIzLeBBhGuHUP0vuRlBAns1u8GQVgFisGzP/I=;
        b=dWi6c6UrefAtimB2GWyJzNgqADv3VsNWc/Ccy65bDuCK0EYsgVfIqcCVD+UEbuDkIL
         ZFRxeVyCKcTrhgWHazDN0azQt6QBxjCIxFjd+xpSZyyGnIfXRO+/cxh1fA0mCHY68vGG
         OydwbTEm13I2YpzNDcxhtYIW207r6bJDL1W5hH2guiXDxfUVTuZEiIHlY/zkzqvr0ho/
         HlZmQbaRXexD0C+TCp9zTixl30FRjYFfo014IN+tcbVYTWxMNSoLfnKfpa8EHn07ql3m
         d+2ksl/h6YiKSSYoKpvpBdgdWCk73hrHPgJkxIQSeSSSp6a36nLBMCvuWwsFimKSWEHV
         U+gA==
X-Forwarded-Encrypted: i=1; AL+hErHWRMZQfJa1nhIiqjSd5fTwNQ2nN9deX2KlBipvk6p8fl5Syl5iqnU7ahQMqKZYV0qaHW919Om7ifkAqw==@lists.infradead.org
X-Gm-Message-State: AB4q+uGjAueCEifzX4NryDDAsn7kOylIHjenykcCu/rU5MRkaP1ah9h2
	dnThA9fdvkTSfcuIImCrfB8Imb7r7hKV0isBtDH0qsKuQqZ2RxhnNufC
X-Gm-Gg: AZFdTZdH4fHLEtkUN6Kr79fjKdp4iEkiHmGMUcetkxapRxMstkxHiBvbszqMlUFisvJ
	HWC7jZgXdtiPI9Aqni7x38Ts1vQkfzQ9JNDeGolMfW08ur32SgPh/jl/euVOb4ZxcbaY4Ds/N6U
	lBAd4COz+Cq47joxTWbUrey2ENMhqdasocquFvoBBqdOfJeQaqfGwrPoalbS2yz1LutajK4T+Tc
	UgNbndxsWqndnRAHQZrD5+du8DSwRJDvhMnOsyWlI27aJW+rtblbYSnRgr6vptT+4Ji/zjV9gRY
	6PEm5v9g9LgycA/jYnuplKI4TP7VWMRjT5dBOUHDWDNqInBW+CaGO05FSYbV/HoI4LlelE2wub0
	kpq6DXUg9u50F5S6wQ3mwkP9vRVzSG4FuzuI7TuD/ZCPSci2beyXqHxlcCf00FKrWW8/2VaON/I
	wQYERsEqi4scbLs1dGWQ21NAfg8Ek+BdEjFfuyd3rZxtH1xYSjnpBB3H9BsXNnr0uw2YyNDzUlZ
	6Og2j/s8VKMx6Q/UWtmualNmqUMCvES2mjEsBOmbK9/OvGqAETq+TJm7bbMFlq92Q3joBv6sd3R
	X3zkCIaMKnkaoFA=
X-Received: by 2002:a5d:5d0f:0:b0:4d3:82e4:74b9 with SMTP id ffacd0b85a97d-4e04940be3dmr7144730f8f.39.1796854806134;
        Wed, 09 Dec 2026 14:20:06 -0800 (PST)
Received: from krava ([176.74.159.170])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c54sm9583218f8f.46.2026.12.09.14.20.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:20:05 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Wed, 9 Dec 2026 23:20:02 +0100
To: Oleg Nesterov <oleg@redhat.com>
Cc: Chris Down <chris@chrisdown.name>,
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
	Shuah Khan <shuah@kernel.org>,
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
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 1/4] uprobes/x86: Leave sealed trampolines in place on
 optimisation failure
Message-ID: <axnUEjw0j4mLts1a@krava>
References: <cover.1796692823.git.chris@chrisdown.name>
 <8b06a1f7db311994acb1e3836b5bee066bfa8db0.1796692823.git.chris@chrisdown.name>
 <axgFRnzdMGVST4G4@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <axgFRnzdMGVST4G4@redhat.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_142009_182564_7363045C 
X-CRM114-Status: GOOD (  15.46  )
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
X-Spam-Status: No, score=-5.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 02:25:26PM +0100, Oleg Nesterov wrote:
> On 12/07, Chris Down wrote:
> >
> > If swbp_optimize() fails, __arch_uprobe_optimize() unmaps the
> > trampoline it has just created. The next patch seals all special
> > mappings when CONFIG_MSEAL_SYSTEM_MAPPINGS is enabled, which includes
> > uprobe trampolines, and then this do_munmap() would fail with -EPERM
> > and warn a second time.
> 
> Well, lets remove the 2nd WARN_ON() then? Rather than add a
> not-immediately-clear VMA_SEALED_BIT check.

+1 the 2nd warn seems useless anyway

thanks,
jirka

> 
> Oleg.
> 
> --- x/arch/x86/kernel/uprobes.c
> +++ x/arch/x86/kernel/uprobes.c
> @@ -1184,7 +1184,7 @@ static int __arch_uprobe_optimize(struct
> 		return PTR_ERR(tramp);
> 	ret = swbp_optimize(auprobe, vma, vaddr, tramp->vm_start);
> 	if (WARN_ON_ONCE(ret) && new_mapping)
> -		WARN_ON_ONCE(do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL));
> +		do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL);
> 	return ret;
>  }
> 
> 

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
