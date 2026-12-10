Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CCD1606A329
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 00:33:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oV2GGGw8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=d/FTKE+t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:References:
	In-Reply-To:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wxCrvmIFIXkmzU4i78T7zFxXAPEapFWUYO191mVjDt8=; b=oV2GGGw8QhIrN0HgPqb8Ihvcvg
	wdAoB8pahRsZYv2m/wrJKOC6T3EnNMjIEZRzsG+PSRoMbVuIxDj88PWmMgd2wJm4yGffDSgPTacXa
	kmrQ0y81IUYStlmwlkS1Zc6Q40K+7j4P7dVsFsgiTYGJ3ghV49avsER0wxylpJm12hlGgKu+0QXpQ
	f0JBTW37mNuW25uz4t3p9jFzPfugpNK9RiBXjZfkakleSdkJID/Njw5ezIx6qxxjOubpSq87MLEOa
	Vg97o3+doIEOk1krBAcl8mSVw/vFOsSsWZ+xwEVDU4RQbm5Mb2blvoKUZSmQlvhfFNgOddZTOVHmH
	fbvTitYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbS5v-0000000DY7G-2VWl;
	Thu, 10 Dec 2026 00:33:11 +0000
Received: from mail-yx1-xb12f.google.com ([2607:f8b0:4864:20::b12f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbS5r-0000000DY2c-0vSI
	for linux-riscv@lists.infradead.org;
	Thu, 10 Dec 2026 00:33:09 +0000
Received: by mail-yx1-xb12f.google.com with SMTP id 956f58d0204a3-677bc4704cbso1541318d50.0
        for <linux-riscv@lists.infradead.org>; Wed, 09 Dec 2026 16:33:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796862786; x=1797467586; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X+ftkeJfEYWQVSJKr+DphNkIx527WV8zL4UmXzlLSuk=;
        b=d/FTKE+tXgGarLjCEXJei8iQF7uLlHnJnp/EMjgKEs3mw1Q5v8nMiO+Fd18BxI826Q
         8Hl2fjWgKkimuurUnR/hgOQcIRuqKH3PTsq+eo33tE3ooLgEJ3r22l0AtyUcq4JvlyyR
         uaEBdODcheMZHBG2LemXKgO/UdKs5LJfCiEIg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862786; x=1797467586;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X+ftkeJfEYWQVSJKr+DphNkIx527WV8zL4UmXzlLSuk=;
        b=2MZkuyzIW8yQXq0xJ2SWZIqfUFkmpVw0nrmg5+NLQcVh/uvb2McBma/3DAxldK9BV3
         +9gG/+3DJ8gLLOXHkeVImSnvctM+AVDrFVjxooSyzRKYdoXx+Ou0+bM5osTSEGNRuzWl
         pkrPEx7qLV7XrrJeKS15o/W+ezCnxZJpI9L6q7qihlcy6JhPezlaBD1VnCoXCBOJjXzX
         Bw1xXeZJcKdoJeFL1r4KRYnSwZV8kCVwRHBeAtK3kEQjHsnXlkRewGvh32PRiZ3wPjA1
         JGKo7vKR1u6IoL79rxaEvnz3uG8ASypkUu9rxh0o4xpTUrM0quc8T/7USMQqAjkI7rT9
         7yLA==
X-Forwarded-Encrypted: i=1; AL+hErGiG+HsRjJ+NxYchqCYV+78y2k/zv64sUQEyF/mzKyEz3AKV/WGPUWxsN0Hov5Wxn8e4RcB1+vzHAf8sA==@lists.infradead.org
X-Gm-Message-State: APuU4Z/NtDPULsC2IZ1oJgm9rhM0QnqlycaI+TN9joZQGm8D85L2m/ZS
	8PwrpcI3fv7lKrD6DuSov8AvHwqcDNWBaX1EaAyuaSIhAjK3wnfb+wBu/TO7DSNFXTs=
X-Gm-Gg: AZFdTZc50oJswGpIONu/ej6t37W2vtQoJhr50vKRTgTrv7e0rRHQGvQt50d4X3N0fKt
	08RWV/Mc6z6lq4XLVCM2TIn6pIMV/0P/W/yNAA1PkkAq2Mm2h6cG9Lz+5Tcm9YMICHseLaH8xFM
	i9TnVuWbpJswiCvFlFwjNo5CO0Enw9mhbUm+NQM9Y1ttDwof5ek4r/6dwm+yWvcTbBXBxsizZ0u
	yRmu9RpHvw8bpqso82/N8PL+YpP7Bkv+WKU8l5l3Ub/vaTB7UCCwkalNIRfCMW8j/wqOv6iEY+v
	VggpsLr2HrrdJ4JNdVKbJBdQ3SIV66GjsVw04IFJ4SYrQqtaFn0AX71CpNZJtKMI3Q1FsjRadGE
	x+I/Vi+9Jbc7oeyciLc4R+RkKfUlkP/zn+Fn3ClY01cMbk3LezBIJwEQfgnqXbr0+GhUJmKgOs5
	ZX0e7FipBpFm3kicfCS6Vg9CslTLCA1SZIFdqWAJDyv4UDC8P6UfvqBkyCcngyvch1FrM5aZ9vr
	b2GURh48tpxhA8H48XSwtcJJqE27g9Xhipgl9u4vW/RbflEgAcowUUdobeVsg+iIEoVrfV4TSG6
	jsiOjtTJ4Wjg9NU3KomKWCGWWT/T+S90432iWSX1A+0MOJ9EqDmpctlXSD/JlazmpLzDyCAdYWR
	fWWYmFvIKNrH03LkwgWK47ZiubIbw0YgZkBMOOxGzvApg13/d8Gxj8RXDZwaZEVj340EAGDmkfD
	eYEucfazIhekxjY+21yBmHmTmmrDFtRdpUb2BfT3+etjrzq1l3/f893ma+TPZm5kXgaaZWyUlx6
	IPp7lIlBkfaGH2KBL8=
X-Received: by 2002:a05:690e:1449:b0:67e:4603:e7c3 with SMTP id 956f58d0204a3-6802d973661mr1950151d50.3.1796862785698;
        Wed, 09 Dec 2026 16:33:05 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366ae766sm17445497b3.24.2026.12.09.16.33.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:33:05 -0800 (PST)
Date: Wed, 09 Dec 2026 19:33:02 -0500
From: Chris Down <chris@chrisdown.name>
To: Oleg Nesterov <oleg@redhat.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 "Liam R. Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
 Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Kees Cook <kees@kernel.org>, Andrey Vagin <avagin@gmail.com>,
 Alexander Mikhalitsyn <alexander@mihalicyn.com>,
 Shuah Khan <shuah@kernel.org>, Masami Hiramatsu <mhiramat@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>, Huacai Chen <chenhuacai@kernel.org>,
 WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
 Alexandre Ghiti <alex@ghiti.fr>, Heiko Carstens <hca@linux.ibm.com>,
 Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Vincenzo Frascino <vincenzo.frascino@arm.com>,
 Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
 "Serge E. Hallyn" <serge@hallyn.com>, Jonathan Corbet <corbet@lwn.net>,
 Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
 linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, x86@kernel.org,
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
 linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 1/4] uprobes/x86: Leave sealed trampolines in place on
 optimisation failure
In-Reply-To: <axgFRnzdMGVST4G4@redhat.com>
References: <cover.1796692823.git.chris@chrisdown.name>
 <8b06a1f7db311994acb1e3836b5bee066bfa8db0.1796692823.git.chris@chrisdown.name>
 <axgFRnzdMGVST4G4@redhat.com>
Message-ID: <axnzPnc58rkIiXyN@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_163307_363022_4AB02B23 
X-CRM114-Status: UNSURE (   7.22  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Oleg,

Oleg Nesterov writes:
>Well, lets remove the 2nd WARN_ON() then? Rather than add a
>not-immediately-clear VMA_SEALED_BIT check.

Sure, that's simpler. I'll do that in v4.

Thanks!

Chris

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
