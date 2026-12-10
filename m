Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A41CA606A33B
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 01:07:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kgFlwdLf;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=WCRJ8b8E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:References:
	In-Reply-To:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7SM2XUttWLNVxqxt4mxu/yj+Grr41ihvoOnOxCdlQ1I=; b=kgFlwdLfgOvss0/yC3Yxl2dYZ2
	sBNVCMul7j+nSpRGclGDwLall8rg4GbRXNnMRoiZIitZVSGKJD8QK9pJnTiUPDdmlno0kK1KJuPTe
	aRS5pPz6VRoQPNAf72L7grNQxOgzSL1CynUufxSqc20H2ublmKMHXSZCRCdOEPfyrgg+1yU6nPDhq
	04oZi5b7Ofk4m03INn1OgdmkxZi6OGnagDCi3EAzSZV+WoD2QB9Z2Kfuil6SnzsXB5fE9kGiRxRU0
	gbF5nCnUQIxNXaZXAXZYu8DLimvS+anw9n2nCLjwfXiiZ4qrkRjdl0xrZKBuY8r1RL0MGsG4eu2dk
	H7eH64Lw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbScW-0000000Dbre-0EK8;
	Thu, 10 Dec 2026 01:06:52 +0000
Received: from mail-yx1-xb133.google.com ([2607:f8b0:4864:20::b133])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbScT-0000000Dbpx-0hHi
	for linux-riscv@lists.infradead.org;
	Thu, 10 Dec 2026 01:06:50 +0000
Received: by mail-yx1-xb133.google.com with SMTP id 956f58d0204a3-67dabd38cdfso1631531d50.2
        for <linux-riscv@lists.infradead.org>; Wed, 09 Dec 2026 17:06:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796864808; x=1797469608; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5WC3qmtWrMBS1m3YSi9IUmEHY1VmaVh1zvVHECa1quk=;
        b=WCRJ8b8E08SODWNtDO87TRElJuPsY52gXqB+1U9Usd3uj3kGp/EXPff0N7kciqJVna
         K1HhK5zegfpeAUzKPxbzt9cXjM33iq65g9C1PBrOI+Pf3S/D6BsFTS3s6B/1Y9gr4SJc
         fHinWtNTvSULWITpqZ5gjYRtT6R7wGROYnzVc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796864808; x=1797469608;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5WC3qmtWrMBS1m3YSi9IUmEHY1VmaVh1zvVHECa1quk=;
        b=dW+rDSodXIhdlJxCCM3I5kBLYYtezwW2P243gvhX2MGqZCVu0EcJAa/X9IWr7qLQe0
         PAspo3HsLmC3SfhD0rdNaOqfVJMfKL2uZVWUmVZUJBoKPRvn3nFCqiZ1XxuIL3tDwiHu
         fJmuchOT5UWdBhogvdOfzyPavvNytACELgN7S1xWdrNdslS7NFQjNRmB6EOc5kYmoIR0
         kz7NtKQ+bWkDQMMRS7IqZ7aq/e/Ha2LnssA1/ghr4wKTBq+s0Ow/YoP///RgjKyJkHDs
         9ns55r0IwqA0R/sNOYiAf1ePslqMtOQ4zm7c5GtLBrb2ugzyE08EIbPHd+ZGZ7UyQV+h
         KYqg==
X-Forwarded-Encrypted: i=1; AL+hErG+OuPcSifoHqClOdbh4alxl80Ih9+k7cohHowxBIyqWBPJfQi0XuvvhP3/MvHpepNhNugKxYyrKzAO4w==@lists.infradead.org
X-Gm-Message-State: APuU4Z8/PfjXK6aKF9xwvR7cncqZl5j+RQgLTbCa5NJSn7D6E3gNUd8q
	k797Hi1Vx9SdmzENH6qzGXkwQoW5QbfK3w5HfhmNonrH97ytdYeQsMvDxq28K6wK4l4=
X-Gm-Gg: AZFdTZfFD9zT1th8McFBdF5GyTcE3HOVGy9jwsNMEBToX+zuJRFJTsVvVQPKyMy6Qit
	AJu9KZWfC1BZDztoZmbIKWvK4GWPwsg8kuYmtPyF7kCxZ3l0cJflevgpJ6AFj1Pc0OG/wSojn+8
	49aA+UsA+LZ87Ds4D+9CsBxlqLTwSB5aKJoZ47P/BgukVXlmDaz8r1FxWJi8HYmQCyNWoeXHy58
	D1MHpgjfcDB1TJ2jvoZm1MlrO6R36J+rtqjd7/mCU6raqglH9eFxpsHPWXSp3ljS5EK1AT5qwwq
	m3cJohTjmrAv8B9qu5sGJOpl0vkpDnRRUcrcmk8qT6l0VbvckV1l8b7pgvT8SPuEkCBExN9PkPQ
	8CLr8dz7b3nvJuXn40GPMpyfLOgfWfwt17QWLkx2A6s3Grew7kID0Y2eqbJ3lRcoIpEl54lRijP
	EIisehv0AzDxM0rzscaTLjjZiao32U9sluV5lCnFEzcknFLwBdHzdJs+k97PD00ChIHuuOkUMnV
	igSA9mG2QSjDwSERS3jF7RLJlphJWS64265BEMenABlvGYFTYfSrJXcM1lH8g+GWs9Okzdtsp21
	4pnfEAO8zO8pKr7mXU/P3mog+W6CDbMo/7hA7UBFfGYendo5cClLgvbfVcZjK7vjKkFoOJWD/4+
	25Ku7Y4UoNtjVvAJy7l+LQcTK2Bv5qY5q+gSVUUvPBSC5k7G05/J99X9Gj49WrWnMRDkw+Iqk1P
	OkCYk7xrYkkKd/NaOdge6RhL5+V6YV07Gw7EAERx1XyR7de9AYv9SfcLl8fsu/TDq79/j9lhdup
	CnhVHpltPsXP+m9OpYaM9b7TI4BaoAYDjK1JWur
X-Received: by 2002:a05:690e:408b:b0:67d:d7ec:57f with SMTP id 956f58d0204a3-6802d926e7emr2251137d50.6.1796864807646;
        Wed, 09 Dec 2026 17:06:47 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736674a9dsm17392557b3.17.2026.12.09.17.06.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 17:06:46 -0800 (PST)
Date: Wed, 09 Dec 2026 20:06:45 -0500
From: Chris Down <chris@chrisdown.name>
To: Borislav Petkov <bp@alien8.de>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 "Liam R. Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
 Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Kees Cook <kees@kernel.org>, Andrey Vagin <avagin@gmail.com>,
 Alexander Mikhalitsyn <alexander@mihalicyn.com>,
 Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
 Masami Hiramatsu <mhiramat@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>,
 Andy Lutomirski <luto@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>,
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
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
 linux-kernel@vger.kernel.org, kernel-team@meta.com, sashiko-bot@kernel.org,
 Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at
 boot
In-Reply-To: <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
Message-ID: <axn7JSK4riZF-vUz@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_170649_222895_E9A42F67 
X-CRM114-Status: UNSURE (   7.29  )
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

Hi Boris,

Borislav Petkov writes:
>Please stop spamming!

Fair enough, sorry about that. v4 only changed one line in patch 1 after
Oleg's review, and I should have held it back until v3 had been out for
a week instead of resending two days later.

I'll leave v4 alone now and won't send anything else for this series
until it has had at least a week of review.

Thanks,
Chris

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
