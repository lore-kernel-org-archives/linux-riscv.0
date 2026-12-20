Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 975D5606A31A
	for <linux-riscv@archiver.kernel.org>; Sun, 20 Dec 2026 16:06:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C1Yi54M0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=iOaIsRtM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=F/WeYHVAFruRMlzetCFBXVIaY2vxhkStPXzEGKUerUk=; b=C1Yi54M0eQF6CcEcQIJFe6pFJ7
	5djD16TxGmdZQlj0ml//5keFPlT3Uru94FXbJp1Lloqso2fRm5de/hYpFklTexTGUNBIhlwELg94X
	6wfE9OdjVlfpwSMXhQjsK7mzNuO/skmjzGD8Btb6/OrBN+e1CHsjEZQANZ4TZeH0gK782+xn8uQ1H
	y3004dOJKGPl/iNCjJUjlzlPWSQAAMV1B90efOzXXtJ83LfvtM1wmG2rbR/JaVMzvbMpo+/fUWlCU
	vVXrkktCDnDVztrm5MG1W2MmGzgKWy9plRwS7Rk5hknpTgTM0zSqLHGM/OTf0onXFury6rRDJz/Ke
	xvk3I9bg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJQu-00000006Wyl-3djL;
	Sun, 20 Dec 2026 16:06:48 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJQe-00000006Wjq-2epW
	for linux-riscv@lists.infradead.org;
	Sun, 20 Dec 2026 16:06:34 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so26449095e9.0
        for <linux-riscv@lists.infradead.org>; Sun, 20 Dec 2026 08:06:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782791; x=1798387591; darn=lists.infradead.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=MQ4qPm6QKP96+ivZm6BY6c6NEnFJ1Ac/l+N+FDkwCkY=;
        b=iOaIsRtMDZ52KA7AkmpnCxXyX7LjztY6twnofGSsrhVVl+v8o/JyLf2R6BqUEMspGu
         eFsuiAWuipN36xyzyEOIPDsb46JsbVyOVn+xwyi6O/oMjAVoRIPJdYgHsDKYxRhY1S3h
         ykjeoPOrqA5q4tI0YDXb5u+s8DD743bUg2ltY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782791; x=1798387591;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MQ4qPm6QKP96+ivZm6BY6c6NEnFJ1Ac/l+N+FDkwCkY=;
        b=kaB4n7Y4LPXHD4DUwmc96hoB9d7dyaivGHj/7Xw9g8ntC7gdySkYmDckOQJxZOgqvJ
         vzOwDl7khrAVdqqQO6lIn9lQqbC8m0DXxDEBiUPvp/SpiRcI2ZpUA3NeSe+UfUfZo/qN
         RJUQvViAOiVSZdLi+f1B7WO30c4Awwb3BaZdtNkxyyGSJnarqMKWYsPed8d10yFSCJ9c
         Gd/O5p0muJ4UaJ9Nor0K57z7yfsowDuqwbB4dYixiORru4d96w4ByybouLdeF+0y+0FB
         mj2VFulLJfvcC44D4kvSKfOte9M3/kICJYWvmr3wsNgo/rqxULy+XsPdSGyXKng+zTzv
         zuMA==
X-Forwarded-Encrypted: i=1; AL+hErE8HgXtcXNEWDny7ZAd0DczP28X44Q1t9ZKkiA6pUSDp7fxQlCRTgCxzc9uC/qd0Zmrz9Qkc4iyTA/jUA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHoUPPuDjJicl+nzLH+KB5+F41YZNL8Tr8CK8PZ/HpZSEO8evYA
	1XyubOJWZfd0dDTIShG36WDNckGm5VPTye4AxG4xzo/LIJA6B8Q9jDNrC1EO0MmWLAg=
X-Gm-Gg: AZFdTZcrAiMvdc657ozAlPAKQ2KtKE0fF289JgaDzoK7vfI24/t4wkvabktN0FWPSCA
	BoY0bWqUY9XAH/4wgkDqJinpGuwPgriB5Tg2IkJ10SOKAs3+BGlQWDXL/Wsb8pk4oRFJZrn7ZCB
	3SACiG5s+CPYmT9ZEzS99RPMwY0uE9UvcETP6qXryIC63kQMVcWN5yW7PXHRJgIt1xL9I/dco78
	IF5RO0xpICFBkWTgQO0Wqc0vl1fSgGup36imfB6Z+Vy/xfsEj81cBW75NbiltsZxvs+EBp1sZpc
	56keAtpTaoCe/ntWAjIBf7oz06u+a6hgaoo5DBM54o4m8uGg+kMydsv1mFhYvj6TagQNivGba5w
	wbQaYDpcCW+ZjS0cxSgC+IHDwHpF20+DcLw/OwXiwoSWB9roDQxUTcCi3toGuqy62buERzWvQk9
	zIR+IwSd7XBkyTXSSS5yv5VUmjyrCsnfHp4qEMhzSkObWV0H+DZHA9gurBn/F/uGlF4SuzzTqOj
	i5a/j98Qo7UFZOYssusfVSGVfkFW5bU1P0wscrdloDhi+684t4QOb1kQ/y55Cd9l4U+2a1u5MWX
	gjpzMj/vsGdQYbxra0s1SkpXrr44Ai5OUW21A8X8hRO8UGa9YjvPOTIaervVIyzZIB/KQwuyhed
	11Kjx4AbfZb01pfSzwXdq9TSQX412CT2FdUIoYGNQ5nV1CRaqGblOAqTJGYFaFp5GxUiEqr2XMp
	vwKOXj4Ny91d0VGSXtvwqY+tF1vS/F52sg74pyDiQn/BAvCn/G6Q8+SFkGLvsLny/OGJlo2MPEv
	sKMbsam4JRQ3qFl8heBN/74q8zgTLvklkGGbILcjl8=
X-Received: by 2002:a05:600c:6290:b0:4bd:8917:2e1f with SMTP id 5b1f17b1804b1-4bdb28c28e4mr82823415e9.22.1797782790704;
        Sun, 20 Dec 2026 08:06:30 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419c5dsm11897858f8f.26.2026.12.20.08.06.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:30 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:27 -0800
From: Chris Down <chris@chrisdown.name>
To: Andrei Vagin <avagin@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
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
Subject: Re: [PATCH v4 4/4] mm/mseal: add no_mseal_sys_mappings boot parameter
Message-ID: <ayf9A_FuQW7nn3Lc@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <ac6cca360e06ffbe462ea94e26b8acd32bcef4e1.1796862702.git.chris@chrisdown.name>
 <CANaxB-wLb6LLNz6rhTRVdr6bSVCNX6uxfyzsydOqyQ_MA-jLMA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CANaxB-wLb6LLNz6rhTRVdr6bSVCNX6uxfyzsydOqyQ_MA-jLMA@mail.gmail.com>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_080632_706355_821EC30D 
X-CRM114-Status: GOOD (  13.34  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andrei,

Andrei Vagin writes:
>If CONFIG_MSEAL_SYSTEM_MAPPINGS=y defaults to enabled at boot (with only
>an opt-out via no_mseal_sys_mappings), major distributions will not be
>able to enable it in their kernels, because they can't break existing
>userspace tools (CRIU, gVisor, UML, rr, etc.).

The last paragraph of that commit message (dropping !CHECKPOINT_RESTORE)
will be gone in v5 per Lorenzo's mail [0].

>I think you need to add another config option to specify whether sysmap
>sealing is enabled or disabled by default. The default value of this
>option should be 'n'. In that case, we could even change the default for
>CONFIG_MSEAL_SYSTEM_MAPPINGS to y or remove it completely.
>
>no_mseal_sys_mapping should be converted to a boolean option
>mseal_sys_mapping=[yn].

That's more or less what v1 had, with mseal_system_mappings= and
MSEAL_SYSTEM_MAPPINGS_DEFAULT_ON [1]. Lorenzo found the second option too
complex [2] and asked for the parameter to be negated [3]. An opt-out is
enough for what we need, so the series has had that since v2.

I agree that the series doesn't get a distro kernel any closer to turning
sealing on. But for that, sealing has to be allowed with
CHECKPOINT_RESTORE=y first, which means fixing the map_vdso() unwind, so I
let's please look at that separately instead of as part of this series.

Thanks!

Chris

[0]: https://lore.kernel.org/r/axrjE_5ZiEKI-twA@gremlin
[1]: https://lore.kernel.org/r/7ff59c2ab6c234ca4d799f862eb7c3f22d671f99.1793094611.git.chris@chrisdown.name
[2]: https://lore.kernel.org/r/auC7SFhV_qj-agQp@gremlin
[3]: https://lore.kernel.org/r/auCxjbvY3qPv1sV6@gremlin

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
