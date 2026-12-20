Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D386C606A325
	for <linux-riscv@archiver.kernel.org>; Sun, 20 Dec 2026 16:06:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=owE4GUOt;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=RBjOr6QO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BkL71z7/jgWAbzxiYpiavXyb6NQ2Kn1YqIF18O+b6ag=; b=owE4GUOt+eAYcyy0WWG/Bd0LTN
	kR6U8slWOd2Ovf94Jei91erHd78c22YoVejajLY5xUFbENufCdoW0Szc0SiwEeOji0Cgb/q47QQwL
	sb8y/tS/vLvvMjfd+p7M7nCJQ+Podk7iM1zCSDNPtu7q+pO9P/pJjVarXb11uB+IlaJ8/ILGXBokk
	+yyNSEePAz2f6DSpaSs8diDMXq4qS9f//WSdC8UTSP4ewv6Qh7ShOz28SIx2jDgjtpqMfoa8vpSxw
	NazFShTcepNZm2K89F07MmL+FNDKgsHX4bHNSJXGal1BJvyhcT4NOuPyz/AVUHlX5PAjQc3aEOxz6
	5csvGVeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJQY-00000006Wf8-0atw;
	Sun, 20 Dec 2026 16:06:26 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJQV-00000006WcZ-1r57
	for linux-riscv@lists.infradead.org;
	Sun, 20 Dec 2026 16:06:24 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so25541035e9.1
        for <linux-riscv@lists.infradead.org>; Sun, 20 Dec 2026 08:06:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782782; x=1798387582; darn=lists.infradead.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yUyee8igo/0T6j1wU43O3K1IptZKt5k2U9c4h6FRezQ=;
        b=RBjOr6QOfO+Q5OAsZzUqulCcY6vC4anX0cC6ZGhQh0V5qBvWwT1QhTbXmkQCz+z44c
         TNHUmrDaorA/l/jhpnk7+YLQTb+ae4DEdD7254A+5wSRv+0Xx3rf3U1SAdfAZdWoVeV0
         QsyK5cY7uQ7gFRXZN3040v59LxUk+RTyzGBIc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782782; x=1798387582;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yUyee8igo/0T6j1wU43O3K1IptZKt5k2U9c4h6FRezQ=;
        b=HBApLl61dhHhCwNyIpuH5PYdniy+RZ5Gy+YA/T7ydSttNWWUxyWFKdmVBkyCG93V2w
         00RJcRB8F1Zz0gZouj65TzIdfcz5nFODo5gd7D6ij3KPRb7gbXCqjLNZq7wUBzyxDv1+
         Ef3jBQ8tpZII5YpgLQUHXWuGpNeM6+N1K7dD6XsxE/7mPWJhjrBVseeFTmMaLEMh9F3A
         8SzedqLF5iF0m+aj4tsLDp8fVM7J0e55y/FjomO1mJU/qGgIg8kuC8joxEAh60tHDeAA
         OoZjx52dn6ELsk1LXJ00yduTor280nfC4SqLV905n32ovOMO0WnNSPrliVnEj4gitLci
         qxiA==
X-Forwarded-Encrypted: i=1; AL+hErGjAE5I44zC3CTwSdCsDalVUnYjq8hTq+qLKq0Br0peBkHLxLGMPXRKIx023TkVZo6k6fKj6+HWoChUEA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGA2olO2A+RBSAtlw7CxdfI15b3G4Yy7ORQ8An8R8H0UC7Bwp7a
	fHw5QtDLo1ovnKlwu6Tf5clJW/bXGehOLftdl9Glxk4Wp/wc8WFIgxNKVOgWJbdf8Og=
X-Gm-Gg: AZFdTZdXM2b9bvJYTmoJqJMeTvMygEtNfzhRO0KTw/Pb+ffIXS2OKJZR8LxEVyZBL3j
	n0nfBCMTC/LsTABeNzSaNW5C+S/h5Yx6AH/NPe8jOUkMc1/yrz6XoXxm+CVVCAC3nzDxx+KN3z/
	N9KpuEyFQ5iZMgvva1+QNgQpvodrcWZV7NGdbhePdd1ufbK/8iBonIzCWW2VRttByG8fBm16B9Y
	/DCSTWH2tsFS9Q1MXEO30sU0SYjxfjy1M3CON6GHdcqBOtKs9a1p/EqfHMWeobyGrJRMHn02Z2L
	ZOhkByjVhLPqTXFIkRJOieJhoyEEbXi4cyOHI2ZeMebNIUQ8S12QRtEfKURIoln0VA9i5VlELrv
	cd75vyvRbcaV60Yi+FSXCKD2ol8tOU+qgvygRVgc1/uzCZJjb0MOY5yZc65At0hbYI+q62oQNrf
	VyeeuFhNLKUCg8sRGGipbNVuhAiJ5k0vGvJlN+UhSLysVgg705lvbsnPA1clekqSG8ZY517Qv6M
	xp0cuak2XSGS5B27dLtUywJv49HiO6cOmHJ+yabmBkRPLjiTo5YKZHZHspncnVsy7+N68KLBoHh
	RxAyO3RNvheITUkjSawFtYBEaDXrciAO6viCPDGdOddI6PbICs18t7UavZajW/EtAdvsd826+/W
	vLjBXsghOuooGT2rryp8g9QudHJj9ssogHke2Pbt+1gRCW44Ul3pI3Vhi1uhw9o6EjyYn2Z3Mqy
	geoCKW3HlBx+N96R6iBsD/eMVVZ2IC+7CE9qC9/kiaFq0k/xlpkLHjxJTvnzqKJuLSM8QkdQlSh
	U3GvnvTX47O9i+8jqZt9QGe30TsRwTfCPNOl7pckds=
X-Received: by 2002:a05:600c:3b8c:b0:4bd:90cb:d5b6 with SMTP id 5b1f17b1804b1-4bdb25557eemr75968545e9.26.1797782781344;
        Sun, 20 Dec 2026 08:06:21 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f45f82sm12583395f8f.15.2026.12.20.08.06.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:20 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:17 -0800
From: Chris Down <chris@chrisdown.name>
To: Jiri Olsa <olsajiri@gmail.com>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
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
	sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/4] uprobes/x86: Don't warn if the new trampoline
 can't be unmapped
Message-ID: <ayf8-VP1Y2Upjag5@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <f6373a87b56071441bcae1febb9649f9a96c5da0.1796862702.git.chris@chrisdown.name>
 <axrwVvcMM0ROzTFG@gremlin>
 <ax-5e60hEViZVZSn@krava>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ax-5e60hEViZVZSn@krava>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_080623_554651_275E8C4D 
X-CRM114-Status: GOOD (  11.62  )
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

Jiri Olsa writes:
>ok, I think it's better to keep unmapping the trampoline when the
>optimization fails.. is there a way we could seal the mapping only
>after the optimization succeeds? from that point on it needs to
>stay mapped anyway

Agreed on keeping the unmap. v5 will leave the trampoline unsealed, as it
is today, so this patch can just go away.

From a quick hacked up version on top of that, sealing it once
swbp_optimize() has succeeded works, since we still hold mmap_lock for
writes there.

It needs a small helper in mm to seal a special mapping which is already
installed, and trampolines aren't sealed today, so I'd rather look at that
separately afterwards than add it to this series.

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
