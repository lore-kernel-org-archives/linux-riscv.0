Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6AEB606A32F
	for <linux-riscv@archiver.kernel.org>; Sun, 20 Dec 2026 16:06:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0SWZzLMs;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=cky3wMpJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xTzvOXA2+YJEz/Z5Zf/8HCYApNW+pCPdx5tFiOHN91A=; b=0SWZzLMszt6+jnhOiHF2UdVnqI
	cbqPkNa72wyb2gLY6bYuCg0qEiSJI4BvMUCOKYc4l97XzbWDEs7BVzTgIxgLLye2RxKdHy2VLffqt
	XOxXzOgzLnwGJQuCvV5E4TdzRdZlmMcFNUugOKgSc/V4VdSnzadsbndJ1RW8j22czh5wHX6r+TTDO
	5YoLxsu1nL1WReMIxuT0WAnaz+XJOHny+EAZEFzUlOxKR4Jj57Qc5H4Yy6AiyaFQCM5gwgBDUg56W
	GLv1cdXjoxI9z9X3BZpT/9sPVzRu5Y/9zFOFUcTTw2BEQXmyESRcvJPTUSSDVl1VqXB6wLPaKem51
	clJIpBhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJQX-00000006Weo-36Wo;
	Sun, 20 Dec 2026 16:06:25 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJQR-00000006WaD-49If
	for linux-riscv@lists.infradead.org;
	Sun, 20 Dec 2026 16:06:22 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so34205585e9.1
        for <linux-riscv@lists.infradead.org>; Sun, 20 Dec 2026 08:06:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782778; x=1798387578; darn=lists.infradead.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=nPzvX/4SvvZwPu3FTS+qB0tOHxjPNMY76q90fmcBli8=;
        b=cky3wMpJA2Ipd4VJ5QfEoTO83DdlWs0jn1ICL279f6FJYoIL4ObVoX40KvXv9i/jep
         9zl67CuxZCd2KAO7PuWew+KAFn90SeUqPIAEIh6/nGRwMULHg4pk/sCt+nvICUaNKS3j
         lDNf/acDDiuNcoaPMldPekVL1QD6ThOzNwULs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782778; x=1798387578;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nPzvX/4SvvZwPu3FTS+qB0tOHxjPNMY76q90fmcBli8=;
        b=g5ETeh04kSFa5yU2ib6aD9Flw1F2RteQoMnmsH2/QMtXMNw5qIVjuWQk60IoZVbMYH
         Rvh/kuzPZUGRrOs+7A4BHUvHcORafEOnf6auCyG7ze0hADlZrVxgHDeOEkHyKMhl5enG
         UKx3rxj67XlJxXVB8ShUfhMMQxhsl0uy+bYo9hpAQ04tP9Kd9vRjvCYYcIEnZZZOo5Oe
         hq30AMaxNMr8zE478kjKmTAftKEDRkEn834D51BiNW0uzymUIGcEmQUd8sleRkF80v0S
         eiJvv+GXiZpQSWIeT96S7lIrPnN4X4EkG/3URY+7Vai5mDekuorBsyPCxQAzqLrh8Us/
         fw5Q==
X-Forwarded-Encrypted: i=1; AL+hErGyOgXFjKd9XM6vjR4x3lJQqFE8VoPKkmlHzpxtYAo2y+i4jPmBGEpjvekDmlF1nfSKxv3n1XCVs5iNtg==@lists.infradead.org
X-Gm-Message-State: AB4q+uEI5sAPj0ccPL48H1tiC2wy0HZYyatRGzJfS7prcBjsnPrI61GD
	1UN7sWBbWWESDo81A5TDjeuy/CokFg29G4/Z7FaqngEuRfPkkWUPKNPfFPjIyRFQg2U=
X-Gm-Gg: AZFdTZeWLvcJxsYz4Uywo0AoEYIGGyYmEYcMsPU0zsgYa4CVcEiftIkzxCtYRuP2Twh
	tXt5iVd9tdhS9sSzBKM6oXCgCzsJm0d1oYW49qBUjRSNeRYcA6BL9JUqgkBoD8uU0Ef5TT9Tq37
	DxyordjC51+3V1Rtx9ySV7gan3uDL7IwCGmmPMU/cbEgJ1BfBur6f44yE5LNjU9kiafSWJkCr1w
	JUVei7qjZbPgXaxOccJ6QkTDvS+qVGUdG0DR8yRoAVyyxs6SNPscdQPvuWdoryuRS4OtBFfXbQS
	rDJT+xpyvu6IMzbVRoxmcBc4SWUwu2aAL6XscEqC9XlHMMUJVYmEvy4zp534rBrqGSyypkV7cF6
	4+0pgpcWMPchnbkyrbGM/07Z37f9m6LfUu9Eva0TUPHYIMnboV4HVbZL0ggk045g8tU7JVNZXlI
	vGyZgN0CJq8Z4SDRCm8uH2FkufjDfaK/St+tAyWDCNsH6+rVninRQbPimHqyWrHGTSsJ1jvVKBb
	E7BT9muYCDNHJ3UijBLJQYXoOrIfyaPbOGQ+w//7sigbawRET5GBbGe7J4uGsNxdbJCCCKRfA7i
	zNr0PnSSjMU/tZCtMjEt3iYmxDGn2no4UxRwIq/9n2mPylRyjfwGVHy5TZatbRj55MWk5kksDoV
	QfnNQg2Oeq1GGBwUSJmJVNo9NaqsRt3lwvc776Hnb9RxWzhIKW2TgL2rtptjwzr97/cBaPFtjJY
	qBfWKDjxtHO0iayWPcGx3XnKrcuBJ6lISnVsFeib0BS0uSgvgqXjiRjl1nNRbU6MQhHRTuny+z4
	WbPAd8TnuDegajy0XcEsR2iGjputHaNtWjEtUyiV+KPFl0l+JwtkZbTcKRpbHXI
X-Received: by 2002:a05:600c:3b95:b0:4bc:155d:bf55 with SMTP id 5b1f17b1804b1-4bdb28d2bd5mr74693415e9.26.1797782777845;
        Sun, 20 Dec 2026 08:06:17 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419f78sm11317806f8f.31.2026.12.20.08.06.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:17 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:14 -0800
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
Subject: Re: [PATCH v4 1/4] uprobes/x86: Don't warn if the new trampoline
 can't be unmapped
Message-ID: <ayf89obmuvTrW33B@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <f6373a87b56071441bcae1febb9649f9a96c5da0.1796862702.git.chris@chrisdown.name>
 <axrwVvcMM0ROzTFG@gremlin>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <axrwVvcMM0ROzTFG@gremlin>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_080620_082569_E29307C4 
X-CRM114-Status: GOOD (  11.04  )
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

Hi Lorenzo,

Thanks for the review!

Lorenzo Stoakes (ARM) writes:
>Really? The commit that established the WARN_ON_ONCE() is commit 07c308eb2bcf
>("uprobes/x86: Do not leak trampoline vma mapping on optimization failure")
>whose whole raison d'etre was to eliminate a leak.

Hmm, what I meant was that the next probe in reach would pick it up again,
but yes, I agree with you that it's not ideal.

>This feels like a lazy fix - honestly I think the series must actually establish
>the invariant that mseal sysmaps was supposed to have, i.e. figure out a way not
>to unmap if you really want something sealed, or if it's sensible to unmap, then
>don't seal.

That's fair. Unmapping it is the sensible thing to do there, so for v5 I'll
leave the trampoline unsealed. It isn't sealed today anyway, so.

That does mean __install_special_mapping() needs a way to skip a mapping,
so I guess I'll add something like a no_seal flag in struct
vm_special_mapping.

(Oleg, Jiri, thanks for the acks, and sorry for the back and forth on
this one.)

Chris

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
