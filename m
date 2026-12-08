Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D499606A333
	for <linux-riscv@archiver.kernel.org>; Tue,  8 Dec 2026 03:45:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yQk3Ju1d;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rVaKVxaI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Cc:To:Subject:From:
	References:In-Reply-To:Message-ID:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=LQpkFma5fO+S8ZvI1W6RdF+7/THtrW0kCYwg5XM3yR0=; b=yQk3Ju1dDV7cFglVNsciIrCrPC
	3cXLb2Y1jejiurrH/63q90HfJVkys0BlEe6OLCnNOe/jY2nAtB0I2QotZD2jooROUTrkN8BGT2kxA
	lfL75Wh4FRgVbU9E0hwykm9K23ojYRCMc3T/ItO9oM8dLEayiyUYAurAivxbhPCK3E7iKutW0K7Un
	ZiSkgEGiafb8asqt7tirnk1Mqw5s1DcizmIMUYl0a/h7yTdJvfJcC2l+o08i/3J++k/zuDhxgWdkp
	IVCDlMf4iiPlEX2yTi9F1ZO20s/xxmJFnYiW7NtM6Yu2Aekvg0zS6MwXOd9DbdNWrJ29ct19tkR/y
	CuSaLqcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xam9E-000000086NV-0iX5;
	Tue, 08 Dec 2026 03:45:48 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xam9B-000000086M7-0633
	for linux-riscv@lists.infradead.org;
	Tue, 08 Dec 2026 03:45:46 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-4a9be758734so3261214f8f.1
        for <linux-riscv@lists.infradead.org>; Mon, 07 Dec 2026 19:45:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796701542; x=1797306342; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TCJ2XlNlDplYQ0pr4FvrJB1pecdDiIyZ6FGDY1MbXRo=;
        b=rVaKVxaIStivZUNOUhM+adTRXDH/ewqAeUwtAFz7w+1oRjU2mDCRDBQ8ST01FXjdd+
         1nEdMMzVHFlLeRKUAs1ucG0+IfxPuspPDe8HvBnzDkgMjTlU5fnDP3rdijTLZloa7WDU
         iSObYKANsXsJu+58epwpH6UMn/BW+Y53ceZZo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701542; x=1797306342;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TCJ2XlNlDplYQ0pr4FvrJB1pecdDiIyZ6FGDY1MbXRo=;
        b=iMPn4sKYj1ng1LPf+sxkLvpKTzg/2d8pqzCqRFKJRf5b0PE5HmilyHtUZzdpBdiiMO
         bSKtLQwfydLd1Seh0oVK7giztjuQYNZsHBkWfBATaNaqHfNeWsro4dr9hHTDRZ6Eq7mH
         +dfMOS4Nso79mcTtuSgGHjHzKu4oztbHbypeZ5gBX+fX83vFTMY5Vfwshu8kou6z2lPh
         wWNTqo5J2WftS1M2Fgry+gDsMChg0YUgoQuq275NbSO9uxI77DF6CpZ53aErOMHfOMT7
         eU8NgxR8K8bhrEe2JPEHZELoW4Icfovmg9BBBLAPPNDV2QVQvqLy8ANM77ftMv4rkEEf
         G0hg==
X-Forwarded-Encrypted: i=1; AL+hErETl4+gVDHlFQ6pKpH0xfeW9Fg61c7uWqAQrebCUyi81VW/F4SUW/Gcg0hTGLgiI/dJqj9Bghp4PuKAGw==@lists.infradead.org
X-Gm-Message-State: APuU4Z+tZEXMMvr5kTaHLzQjubZOVsRwZhDH6PRW3fGaDrt9jtIlM/EL
	m1ZGTYQsI/db0dVEsc+BRXehAFi9Z5lhtK0GEPtwbS6T+7F1fszhwhOdPUxkijaflhU=
X-Gm-Gg: AZFdTZfL6qqnaGkOHRpHWgvaRjZB1Hpkyw/vm2lFTOVNJHomz/HFpyxjZsnWIadEHal
	ZeX+sYYXWS9yiWL8PDT0qvgdPvxnOV7INPe74ErvBjLWmNs83JJmZ2Id1mpegR1/ovtbj6TtQgZ
	FWZc39rXOriBnPdjGpxZ0JjSLrzHKn1ZrRSVoPv2mSuB+6vZsM2jFyuSxGjfh913MWRbZcVHyc3
	pMo89EXEm6wKDZRqSnJonSlwOclZnBvXs+06Vu4zdnbKxjoZA5gIY9Xroq9NRBO3+O/SzIOMbwc
	OX9/OBAJWigBCtfZzSu4R/8yj47+nywhYLpwcISSFVG9Hk8oKiI0Q11BueybKUp716sXLfHSeFy
	PtUWBRM0wh021VTe9McRegbWl/J2fHjcfeZqEqi/oO31Ek/Ypzzk4XMc/m01HurF6ZgZKsVY7eZ
	09eqrEupuTtMHL687fcHYfET0y6AX7OIUHNL7nNX3+Cmr5JTJkE5oOyUiYcDOoxMdjo5EEQNwf4
	HgjnY7gLDUbY0AN75Deibtuq1HU/Hsf/hmFqm56ov9sbw1RbPMzJjJzIDN3roazAgZ8B+LWqsmU
	cjAGD4/5OUuDnNcQbwnTkl+Ljf3V2dp7O2RiHW20FImExTqLWpNV96Ugyt2MELvmHL4o8LCOHmi
	mWOK59izuwSFJfDivjqs/Ttgtz7v1o2RZ7dS6/vDPzYzoqyK4ui3Qw/pfh60bULPPV15b/AP9Ee
	0yLmD0V8j97jtyDKbA5+qy1ahBrQ6sOQnkTEP1itSAzGiGikHLlPhxFphwZKPj39WY8VkrMTGOG
	SvUfbtoBg==
X-Received: by 2002:a05:600c:4505:b0:4af:83ad:8f70 with SMTP id 5b1f17b1804b1-4bbeb8f8339mr250521535e9.35.1796701542423;
        Mon, 07 Dec 2026 19:45:42 -0800 (PST)
Received: from [172.18.0.2] ([37.120.207.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07bf4971sm19432125e9.1.2026.12.07.19.45.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:45:41 -0800 (PST)
Date: Mon, 07 Dec 2026 19:45:30 -0800
Message-ID: <8b06a1f7db311994acb1e3836b5bee066bfa8db0.1796692823.git.chris@chrisdown.name>
In-Reply-To: <cover.1796692823.git.chris@chrisdown.name>
References: <cover.1796692823.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 1/4] uprobes/x86: Leave sealed trampolines in place on
 optimisation failure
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
    kernel-team@meta.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_194545_082046_807C6BD9 
X-CRM114-Status: GOOD (  15.25  )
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Nothing is really leaked if we leave the trampoline mapped in that
case, since get_uprobe_trampoline() reuses any existing trampoline
which is in reach of the probe. So let's just leave it in place when
it's sealed.

Reviewed-by: Jeff Xu <jeffxu@google.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 arch/x86/kernel/uprobes.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/kernel/uprobes.c b/arch/x86/kernel/uprobes.c
index fc07bcd0f462..5427cc37c72c 100644
--- a/arch/x86/kernel/uprobes.c
+++ b/arch/x86/kernel/uprobes.c
@@ -1183,7 +1183,7 @@ static int __arch_uprobe_optimize(struct arch_uprobe *auprobe, struct mm_struct
 	if (IS_ERR(tramp))
 		return PTR_ERR(tramp);
 	ret = swbp_optimize(auprobe, vma, vaddr, tramp->vm_start);
-	if (WARN_ON_ONCE(ret) && new_mapping)
+	if (WARN_ON_ONCE(ret) && new_mapping && !vma_test(tramp, VMA_SEALED_BIT))
 		WARN_ON_ONCE(do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL));
 	return ret;
 }
-- 
2.56.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
