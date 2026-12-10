Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52C13606A323
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 00:33:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LH9llEx3;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=PLGJ7G8k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Cc:To:Subject:From:
	References:In-Reply-To:Message-ID:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=FEIeE9WV8nDES0FoymflulepnefFMpJOrgLDl/5nnMQ=; b=LH9llEx3ajXFq+XJud55I/qe5x
	MMk35GlkP1FbIWZzJPov4oBCc5Wctw34oQ16v/aqUVqlvx9vXd9R0/fMY071ZeEU2kKwla1Anijpd
	bqyABI/B8MrdybFuJj0kKSoyczEoKi630qQEE+Al1KGQZTfUBxJaF1bj7eXgLLApfxYwwGSZxZSJh
	lSfW9Gvhl1/6rzixwvWpCtiNqwj+KapAzqrEsc/8sEirA2ddi8qXU1sxcc/Z71F/Pa/0RhDTff/hg
	dpjkwmYwiRcY+f92CT0gYAD6mOoZusHfp2i53yTFynclpi6iazrN8nKeW4HV5JeZHen9TZ6fE06C6
	Zomz+8Zw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbS5l-0000000DXzn-1lUu;
	Thu, 10 Dec 2026 00:33:01 +0000
Received: from mail-yw1-x112d.google.com ([2607:f8b0:4864:20::112d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbS5i-0000000DXxO-0oaP
	for linux-riscv@lists.infradead.org;
	Thu, 10 Dec 2026 00:33:00 +0000
Received: by mail-yw1-x112d.google.com with SMTP id 00721157ae682-8b4d07494b0so5022097b3.0
        for <linux-riscv@lists.infradead.org>; Wed, 09 Dec 2026 16:32:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796862777; x=1797467577; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ao+stzRqGpyzhzWbC27xJ3ajxZqrCdAtDLmxwrP+U4E=;
        b=PLGJ7G8kyfP150p53RoYt3NMz+HbgVnq2JzVK2BMGwe4O+wlwe+KDmkGrr+ZorOFOY
         g3cyt5Qeuc+Q4khuKJhjsuuh4sd79CnLk5DzhgLCVLzxw3ChMZUjamtW79e6jdfEqjr0
         fJSOpxg/J9d2XMpUrHUH3wooNd0Pd3Y6dfsPo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862777; x=1797467577;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ao+stzRqGpyzhzWbC27xJ3ajxZqrCdAtDLmxwrP+U4E=;
        b=a+EeBEOty4Kn/wiohuHTAD1Z9x12nQisoQwUl8TJ/YNMPC/NDzF+Q/R1hJy2St8nPx
         3GbQkQDPQzjNlwjC2f1/rLzNJh74Umq05Y8xnEuHUPMM8EAzDa1bGZJMx7eUB/rgwX2q
         UCMCyc2RhiyYTNUf7pwwafWVcHyi/uArVMtgsLBhAcdoaqnBdYWxwYUKnwih8ZRw+b3G
         PUmnODqsQdRhU+d0SdJMF31VI12Hh7gOqGi+wC7I2QcUHm1zu42F9tKSeU380R+Fj6bO
         FksT+4KPBTx4GcsXJMPwWy7HQHV8W00auowkzh7nMa67iii2MOa0/XCyhof0VX3nK50B
         Zg6Q==
X-Forwarded-Encrypted: i=1; AL+hErHZ3siCAIiAG056xRPjxeU92WDYs9SN5vA0craoiC+5uU7EwVaLrhsoJwUhFyEah+rDHzMHFBEz8bABzg==@lists.infradead.org
X-Gm-Message-State: APuU4Z9UIccy8uPiPLq07GOgb8AkcnhBHTQABLU4I0rOAZuq9tMh6XtS
	5t453mAdam/bSQoB8+fDYOoqRHHrQ9I4GutyWH3GEYBEI2eDatTL8C15JEaDVxmBDmM=
X-Gm-Gg: AZFdTZcskOOcH6zRylZXCRNG1h7t8bOeRruwyTVtcxR8bC7rlV23joy/suscf73PxfG
	DcobeEQKCeqJdS42Eth0XK9VSGX1kPSg71trivZElYBM+cMcLAvAIm+zzLw8SUWKBs3i/k222d7
	wYvV9qSooUStmfpfotyjELegSvF32dq+Rv7TzS0SugEKb7XYG99D3aNPm+KTCRav6tLofTrAOJb
	6Md8ZAjHdapPCvcJ4asyuwngyIHTcadkicoN9KPmrU25JwLxUQQy4thPWCR6rtk2Xif5NhGME52
	Kc1fQw+nZ/jmCrBnSqyJ3HXJz25mI+Yo/eBVtBB4ZlWmaZz/a1vxcatjnIiOgYHRCYQIxqVj+Hr
	kPPKSMBZ2KcJLr4DSXkW8U7usT/237t2ulERp/GdRE3bVi8r3UjGVB1ncwltgxey4y40p8RCidT
	/M6gfzojpqOfUd9YaR3dwo2V0nSoR6FqMc1gI9j/n0uUpEXthRc6PU3zaOz+m6ESEMQZgdGKvKd
	ybJHd7UyZOzHa1Mz4XMTxwb2TiNv4zBPO9D6HcFU8E022U+N91mlemX/FWDQ2hdGoadaejNtTe8
	kWzHEhwdvnXlLrMRVUdXzuJ3CQc5RiW6rdzqqN8embnoaHXXZwlgbib0fbOFRFsion2rLPUOFh8
	M4BeI2HWdKW6vGzL3xeNUTXnfPYAzDO6Pp7jNp/9W/4d0yeGJurti2SvbMVPZYzg08F5zXaDJZo
	t7VQ2z8ejZisHa4bynFUjK3suP9ig29vZ/QfdVndTaoCLalHJ06Wipiq0vCvzAMqq8WAoZ/5S0c
	vFvJ1FT2I7aGkPtmSw=
X-Received: by 2002:a05:690c:689:b0:8b5:9d75:1856 with SMTP id 00721157ae682-8b74866f24bmr6112767b3.11.1796862776725;
        Wed, 09 Dec 2026 16:32:56 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736676f86sm17652797b3.19.2026.12.09.16.32.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:32:56 -0800 (PST)
Date: Wed, 09 Dec 2026 19:32:54 -0500
Message-ID: <f6373a87b56071441bcae1febb9649f9a96c5da0.1796862702.git.chris@chrisdown.name>
In-Reply-To: <cover.1796862702.git.chris@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 1/4] uprobes/x86: Don't warn if the new trampoline can't be
 unmapped
To: Andrew Morton <akpm@linux-foundation.org>,
    "Liam R. Howlett" <liam@infradead.org>,
    Lorenzo Stoakes <ljs@kernel.org>
Cc: Jeff Xu <jeffxu@google.com>,
    David Hildenbrand <david@kernel.org>,
    Vlastimil Babka <vbabka@kernel.org>,
    Jann Horn <jannh@google.com>,
    Pedro Falcato <pfalcato@suse.de>,
    Mike Rapoport <rppt@kernel.org>,
    Suren Baghdasaryan <surenb@google.com>,
    Michal Hocko <mhocko@suse.com>,
    Kees Cook <kees@kernel.org>,
    Andrey Vagin <avagin@gmail.com>,
    Alexander Mikhalitsyn <alexander@mihalicyn.com>,
    Shuah Khan <shuah@kernel.org>,
    Oleg Nesterov <oleg@redhat.com>,
    Masami Hiramatsu <mhiramat@kernel.org>,
    Peter Zijlstra <peterz@infradead.org>,
    Jiri Olsa <jolsa@kernel.org>,
    Thomas Gleixner <tglx@kernel.org>,
    Ingo Molnar <mingo@redhat.com>,
    Borislav Petkov <bp@alien8.de>,
    Dave Hansen <dave.hansen@linux.intel.com>,
    "H. Peter Anvin" <hpa@zytor.com>,
    Andy Lutomirski <luto@kernel.org>,
    Catalin Marinas <catalin.marinas@arm.com>,
    Will Deacon <will@kernel.org>,
    Mark Rutland <mark.rutland@arm.com>,
    Huacai Chen <chenhuacai@kernel.org>,
    WANG Xuerui <kernel@xen0n.name>,
    Paul Walmsley <pjw@kernel.org>,
    Palmer Dabbelt <palmer@dabbelt.com>,
    Albert Ou <aou@eecs.berkeley.edu>,
    Alexandre Ghiti <alex@ghiti.fr>,
    Heiko Carstens <hca@linux.ibm.com>,
    Vasily Gorbik <gor@linux.ibm.com>,
    Alexander Gordeev <agordeev@linux.ibm.com>,
    Christian Borntraeger <borntraeger@linux.ibm.com>,
    Sven Schnelle <svens@linux.ibm.com>,
    Vincenzo Frascino <vincenzo.frascino@arm.com>,
    Paul Moore <paul@paul-moore.com>,
    James Morris <jmorris@namei.org>,
    "Serge E. Hallyn" <serge@hallyn.com>,
    Jonathan Corbet <corbet@lwn.net>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-mm@kvack.org,
    linux-hardening@vger.kernel.org,
    linux-kselftest@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-security-module@vger.kernel.org,
    linux-trace-kernel@vger.kernel.org,
    x86@kernel.org,
    linux-arm-kernel@lists.infradead.org,
    loongarch@lists.linux.dev,
    linux-riscv@lists.infradead.org,
    linux-s390@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org,
    Jiri Olsa <olsajiri@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_163258_263244_B2C7F061 
X-CRM114-Status: GOOD (  14.42  )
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If swbp_optimize() fails, __arch_uprobe_optimize() unmaps the
trampoline it has just created. The next patch seals all special
mappings when CONFIG_MSEAL_SYSTEM_MAPPINGS is enabled, which includes
uprobe trampolines, and then this do_munmap() would fail with -EPERM
and warn a second time.

Nothing is really leaked if the trampoline stays mapped, since
get_uprobe_trampoline() reuses any existing trampoline which is in
reach of the probe. The failed optimisation has already warned as
well, so let's just drop the warning on do_munmap().

Reviewed-by: Jeff Xu <jeffxu@google.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 arch/x86/kernel/uprobes.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/kernel/uprobes.c b/arch/x86/kernel/uprobes.c
index fc07bcd0f462..f3e99ec2c635 100644
--- a/arch/x86/kernel/uprobes.c
+++ b/arch/x86/kernel/uprobes.c
@@ -1184,7 +1184,7 @@ static int __arch_uprobe_optimize(struct arch_uprobe *auprobe, struct mm_struct
 		return PTR_ERR(tramp);
 	ret = swbp_optimize(auprobe, vma, vaddr, tramp->vm_start);
 	if (WARN_ON_ONCE(ret) && new_mapping)
-		WARN_ON_ONCE(do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL));
+		do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL);
 	return ret;
 }
 
-- 
2.56.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
