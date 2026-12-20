Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9FA0606A333
	for <linux-riscv@archiver.kernel.org>; Sun, 20 Dec 2026 16:06:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=07BrDAYZ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ZAk0gjlC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pqv/SKtXSkcAYZQlfyeMgG0Yku7Fy1ERDd14kFSCEok=; b=07BrDAYZTJZgU0OgLYF6k9oeOw
	yo57VcWgkexSQBrPukD8ErXFVDYolssMDSEDZOzfEy9h0AIsbftmpBCHiC6theAY6H/48vx4Zz8td
	MdnvhZVsEHLrfcuvV/ba40WDP/DQS3TnOBmCDhR6UXLh3C3wtakQNSU3thc+T+jsRkGMlsUxBDE5n
	gVG/mEcxtsZcbzXQ2DgzOlfImjKe5wzZ9Yuw/IunSZp9py+e6xyLAAAhdzu7DhEwxXk8K9aFB/J3a
	Rn/lsGPO05mLsTE1Z0D6ME7FC9qWTHCKcZHTsczTgYI+iu2Im/tvEHXxr3hkCf70oJqE+E2gBQX1f
	mgwUbpIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJQc-00000006Wj3-2XPy;
	Sun, 20 Dec 2026 16:06:30 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJQZ-00000006Wen-0Fmg
	for linux-riscv@lists.infradead.org;
	Sun, 20 Dec 2026 16:06:28 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-4efce145bdbso147550f8f.0
        for <linux-riscv@lists.infradead.org>; Sun, 20 Dec 2026 08:06:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782785; x=1798387585; darn=lists.infradead.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=QNy83loTxzcXqoJwe1JBL1vxyRD35q9Tj+N/sN0+Ti0=;
        b=ZAk0gjlC0GXfLG58ouHIoh79x9ms3scItPBWptmrget6BJLKVa6fsSorKL/homCMNX
         FfRUg3Z1hb4WDaPysQIyLj5pmlgPRx59Vtzl0EBMvmzcpzhm8B9/nHlCgcU7o5SbU9WX
         cXDIKLxLIO+wjKlwG8MJ3DY2wdy4+BJmOtWyw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782785; x=1798387585;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QNy83loTxzcXqoJwe1JBL1vxyRD35q9Tj+N/sN0+Ti0=;
        b=0W+CbROrFrPzsp37bRbTf2qqHThDQpdkRgI/8HZdyqr+YEO1SGONofCY52M7TZCBmU
         Ja/ZjF9f8kN93ZoRzCDq0nmPz+5yLmISUy6Z51AprLoItv2wIp+MyDRKCsSobJgGDSS8
         VbEEaqQb1kFv0U1WtxsCMErl0pUlHXjL4rkeGjOkNqqf4iVb0vfkLoS4bY0z6Wl5ndNr
         9v9cQFKuGpV18xnNToJPf1J0QQJa0pqVr/znOdXb4TPoahpqWCSDsP7BJlLFQThzuOpi
         3LslfBJnDEDYB1wdEt+d5mTTuqZzHbUtgOuCZ4chlThTifBwI1+gb9Xbn+e5mTCVtZNK
         en+A==
X-Forwarded-Encrypted: i=1; AL+hErFt1fSnku57jDzZkuGAZOswLvhXr6EfDVItckein2waF0N3ubItuqRXjI7lNW9VmpX4ZtGFK6C08dfL3g==@lists.infradead.org
X-Gm-Message-State: AB4q+uHR2m7YVweVnQ7SSA2mqZM3bjLf6hlK0T22tlJq2y5ElVZo2Z4B
	qV7uor5JqceTxFxSkBz8Pdcauams17Jn7ttpmYZusSI2URelz3MZgrE7EQ9paEh7BPg=
X-Gm-Gg: AZFdTZc02hhRj1+15hzFElmuFKxtZUo+qphgCjEreYWjoqtayxG/NUzptvbeiD4ipG5
	eDlL1gdo5Z03r4QvI/aD6aHdg4mmM9sFBNZcRhEikHHE9f2dAcQH/RSYHZIXJVCEnsZSkoE2ztb
	pYTjVdMwKB1WxxFMDbOe80Q7Xu8RF64X10FskvF9GivJg3TwdjGB7lebj3XdaBEYL7IDulPwFzB
	qILIESMeYvgvsTsnomIRHZnf7lnfRptilNHNiC63klbVXAXaEbzzcj2epK3JoRZH3v1RF5IdtQc
	oiOJ1SdncyhM+WQX7RXFkDbS3f4g6nhQ6OGd+D5bWkJbnyuAV9mJM/CBWeOozskmEljR/iPivDT
	/vor9fm3pUtelPTbS/ZbR5XOxF8OnF/wJGl14fW25KUwh71csVx1AliFc815iy7FcAouCSbQEEt
	/sOtpVn4r87OaFzBqV0wSw4t5TWP3TUO+qJ93URjq1VpX5XdqH3y9dutH6iihbT802VMiNaerQN
	RC30fFcR9KeISEntSA0oCJMZYAyfciFj7DLtDAy0ju82BId24hGwae0uQOiXzLMDB/AKevxp4bj
	s+y72ZjogAyA+YM/7wE0iPP8R65DtUS7FF1rma023ng89Unva4lZNMwym6Ia9SBojZrnpN0xAQR
	EJCIh0C+wpoQt5wopT9RqnAsWKYzsos4VpDWJgwyUYzsiWytQRV5sMdDw4PUyNO/JQxbYIDcgVc
	H8XJ9NZZ3baC/FrM5CyDyTQNdURkrwWAkJmtlEbcTx7cdIomc3XgOpbO4QC3P9kdIDeYJrQX83t
	r+Bx8SgYjr0ZTSo6+21GKdKObbwRKs8YbqzkgWwMi4=
X-Received: by 2002:a05:600c:1f8d:b0:4bb:5c92:ce22 with SMTP id 5b1f17b1804b1-4bdb2545b0amr80963235e9.8.1797782785006;
        Sun, 20 Dec 2026 08:06:25 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40bdsm86353205e9.2.2026.12.20.08.06.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:23 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:21 -0800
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
Subject: Re: [PATCH v4 2/4] mm/mseal: seal system mappings in
 __install_special_mapping()
Message-ID: <ayf8_bweOgjTTgUG@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <3bcd461cc1ad7cf882aa639e601fa1aae878b154.1796862702.git.chris@chrisdown.name>
 <axrVWOMUjMfyyoLi@gremlin>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <axrVWOMUjMfyyoLi@gremlin>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_080627_138873_2E3BE99A 
X-CRM114-Status: UNSURE (   8.72  )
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
>Maybe worth saying instead that VM_SEALED_SYSMAP uses the legacy flags API
>and this patch avoid sthat?

That's much better, thanks.

>For x86 though,your series changes things, it removes the
>!CONFIG_CHECKPOINT_RESTORE conditional, which then makes this reachable
>dynamically via map_vdso_once(), and then you do have a problem.
>
>So you need to figure something out for this or reinstate the
>!CHECKPOINT_RESTORE requirement.

Good catch, thank you!

I'll put the dependency back in v5, so that those unwinds can still only
run when exec is failing anyway.

For the help text, I'll go back to the current wording about system
mappings and take out the part about passing the flag.

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
