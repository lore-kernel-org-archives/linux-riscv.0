Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C0A5606A325
	for <linux-riscv@archiver.kernel.org>; Sun, 20 Dec 2026 16:06:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VWeBJZ78;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=f8bkh2NL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iKuELGqk/i3LCjATegx+HMqfxvT0EPQbLruewPeXmLk=; b=VWeBJZ78jOQ3+epof8kW8rCxox
	y82+SvjReqZLKJmsnm/p9AOeIGzZAk7VWt8NlnijQhVKKTBVNQdGz575cpu9TjZW7OnIS8Kk1JOYG
	MXMc4zKPtDreozGgLwrRPTy3CmpN6FrjQgeIt93Gi7cmeCsHMsM69NAc4NiKBwTx1EGn6W590NI7d
	VjIi8QArN6iJxpCyfDvlB7FukAAACOydA67kK1FMHoetJ0sKFY4AzRZO8pXU4R70GUG7deYQkvhqY
	hU3CkNXYJEbp+cel6Bk/bLErv+sj2wRRHK4kKr43dZ+1CttHepJ47GEVjVKG1FHQX4BsdyDDl0vB+
	LRx5kBoQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJQp-00000006Wti-1BJj;
	Sun, 20 Dec 2026 16:06:43 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJQb-00000006WhA-41f3
	for linux-riscv@lists.infradead.org;
	Sun, 20 Dec 2026 16:06:31 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4ed5ab3b0bfso1908056f8f.2
        for <linux-riscv@lists.infradead.org>; Sun, 20 Dec 2026 08:06:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782788; x=1798387588; darn=lists.infradead.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BEAw5b9d/Lg3wOrormyfRFpYxCISqCWTrQHi+KDidzg=;
        b=f8bkh2NLP+qclFXXO46avzGuY7y/wTOPsFzwgiwvm9FIjPvjZHr3o24TfP0kPbgJa5
         +esLPV8smMuXLWKE9HLY67VAcoSC+siQ9rRhrsIFQCroR3OojW6WAKPsW0A1dhvATRYI
         /4h3QC9EGDIGEOw5Vn3HiHHN+4B1vV2FNBsUI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782788; x=1798387588;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BEAw5b9d/Lg3wOrormyfRFpYxCISqCWTrQHi+KDidzg=;
        b=yw1SdEx8XU4zjcvM/Am+anJuhIcyfPl4p0gBQBSPcWp8jRVSPP6eTUvZSVdCR6Fb8Z
         7ga07p5KlZX6njWGOaWsnCoC1/D7h66vrcXAKJLHt3U0hb2APG1vtDiPh96bijWpVJIb
         IX9mKlD/quCQceS2NmviysXtHEHNDtiI/3odjtMLfW97Zzg4n56INdXDD6Ns8cUuG9MB
         COEM9T92vL4CgxSDPoTIbPxF192HHvZ/ZE3GDatc/YmwzAKdkhtVJa0ms9ZxsM6RPQy5
         BQpOU3Ueb7AB8AsMehuO9+RM1qS61Cm60LcuBV3LFgBD/1BCzoMtshrsyFOO7Ps3/V+T
         rsGw==
X-Forwarded-Encrypted: i=1; AL+hErE4ihqW0n97ay8LkR+3LdJHLiYEvuAhYv7MLrKMRXEw8JN+VxnlkzuKry1CDyUeD9FkiJbbiSb4UJT6Wg==@lists.infradead.org
X-Gm-Message-State: AB4q+uGXLoc5THGRcL5xHP+wNl/Gfq7y/IfRCUke/QsrWa7HrY6Ki+Aa
	jIfVE0xbsJyZB4bleETNXpG7qjOztrkavLC85lFOzO4tbf9LGDbKNHOzqekitipPlYg=
X-Gm-Gg: AZFdTZetIBVaDLJzzgNoUOw+Qjz8y2ASCo6ZUVIdoqs05Ksx3dVEG1bxz+hTqtXrIIS
	YxGl6jPruajr99VNAkOVWAL7BpzGvt3kICMi3HkptmSEvD/V7gC0fx8v+e/P8vzQdRFLiSVBxoC
	0AlafXBYmbtxC3DU17hJeF6AGstGEZjQCDLVGDr+DB8VxTa5F8JopsLLXyNGNcNhL+iwl0ZO3yR
	xGrXEM3GcAcnsgVBsGdYOnuNYmyLl34d+ir6dtjyuXS2cSiFRCO81X0MAKiHmDkn3QCl7fXeVYe
	T76kqGdEZdWCaIOOPonrvWT3ixQ3S9s1ImvmBTxuhk+HvLw1rW2AOYJRWDopvSCTsa9IunWX2R9
	Ckn5CJh0EC2t77DBVgVL0hg86mzC3Z7YiVQoqJtzkWl/Wq5nqqptMoOHnqsWUMBCogyq6ldkQwT
	XRJKL3MdTSOwP9c+lQPGikmuXKnuYClzbpF1QfE8oUH4+KQ1bHcf1aRdG3bZPpnI2pT3StzRt0S
	GJzjNoSAOUHQO0LzvU57R3aore7HIMLl71/nMi7lZ/UJBvgkHf6uhB9ysnWavsb45+NbHMBGY95
	LTsvW1nDGNjac1Wld1CcEVmDM9LFTfCMOIcBKXc5xs/otvPTqrgWwm27nJtIXzFsqYiSlUSDEga
	bYTYbMvksrMEjWPsa7xVAGpvbVrGnukGNFlIy2GvcZys+HUpvOqJ8amFqRCG85smnFvKKOdB/vP
	FBec3idKZokksJjBoECdxssBV6PtdAML6oRaOmcRJ+4TDr9o5wQWDm3Y7m2EQ1lPPMQA3JB+rfp
	K2fcbS9+ZLeemnugrtArQ2G8HCuv3FQ1+sIBl/fDcLZ93EQOOHX+3CZOO/IBVWZ
X-Received: by 2002:adf:e014:0:20b0:4ec:6361:e484 with SMTP id ffacd0b85a97d-4eee1510bd3mr5950143f8f.25.1797782787899;
        Sun, 20 Dec 2026 08:06:27 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efcbdb135asm2486205f8f.7.2026.12.20.08.06.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:27 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:24 -0800
From: Chris Down <chris@chrisdown.name>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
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
Message-ID: <ayf9AEhvYnzoRgAm@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <ac6cca360e06ffbe462ea94e26b8acd32bcef4e1.1796862702.git.chris@chrisdown.name>
 <axrjE_5ZiEKI-twA@gremlin>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <axrjE_5ZiEKI-twA@gremlin>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_080630_055009_0E4D06E8 
X-CRM114-Status: UNSURE (   7.30  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Lorenzo Stoakes (ARM) writes:
>So can we retain it, please :)

Sure, it will make a return in v5 then.

>You might want to also set !COMPILE_TEST to be explicit about this, though.

Sure, I'll add that as well.

Thanks!

Chris

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
