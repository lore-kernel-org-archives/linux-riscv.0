Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D448A606A325
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 07:02:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YsLLy16r;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=UiWF2k7p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aI0Yw7Hvvsy2d0Idx2vhV1FOyDnsrqNm7gzzDnc/5ts=; b=YsLLy16rNAQ0VsB1SYJq0yDaLM
	qbBp7XZ3TQ4t+PIKq/glcF9taV8kinsOh9QWzVEKLdgXmbQVXqOHOZ5lByFsj1Ks14JQkMOv+INZX
	YBZA56TMvIbpN82Z5+FU1Wu8Asu3J6zxR/umACRQwZQzUfu9DGEdIzcNfLXPBWZcVazgRL+d456zu
	suToG1rOf2bG5ervCd97ktaBa4bmvkcd+fT38wNuoVGBby9cULdFSRrp2rDjD2zyZnCAzGsMfh+Ts
	AKEgcYlMtl4aeKUYYity/04nB7yvCbVToWmgdLQQzQjDAaD6zdUaVP0NlCYwQodn0etJ0nX1s7de+
	a5vxf+Gg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYeMK-0000000AT7c-3p0T;
	Wed, 02 Dec 2026 07:02:33 +0000
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYeMI-0000000AT6G-1p47
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 07:02:31 +0000
Received: by mail-dy1-x132f.google.com with SMTP id 5a478bee46e88-38699cf08dfso17735854eec.1
        for <linux-riscv@lists.infradead.org>; Tue, 01 Dec 2026 23:02:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796194949; x=1796799749; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IMQKgMzK5koXpzwpAGfuvI2X9uFekTM0Brh0o9wzQHI=;
        b=UiWF2k7pDzS1Sxl74+nDOdFgQAB6PW6AbrMF9JmYIm943Os71F5PStyA/kqx6PbxOW
         w0Zp64slPEpi0qmYTUPNHOS4/jHwSFjTsfFFudasEfT6UA8WhwaCJSQ43QNa+/RuZI37
         1/9aFbvhUevK6Pp0/0vDM4nIL0eeTO1w4vji8jUNSLtQzX79dMB5RAqENqlyKMeF5/Y/
         nKMbrHj8KOPwV7a7esqzbu/8RnKRDmiIKSsd8Il3/d9n8OyJk/B8b8CQsSJFVvEa+ID1
         UG0pXuJOfSA+7V2qs7xhWQVo4uKAs0UW5aC3Q25Km5lXx6bydVnChjmzwoBJ4tcrYA1Z
         gnaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796194949; x=1796799749;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IMQKgMzK5koXpzwpAGfuvI2X9uFekTM0Brh0o9wzQHI=;
        b=G5dhLWci+xUcaKAKOePam7DZeqSoS2fLINX+K3P3RzZOwEB7pMT9jqeO39idjcINur
         IgB5lESPAQ2Nx7sJB9Y3R6HSDiKUlUP7IuLdR3N4dGUK4IjlR8Ep9NlGqQiJF4d/Uuqt
         sCFBe8i/Ys3Q93Mch9EPP6WjneY+InWYdEKFr/TFHWWY8pI3RwoKMxLIDOdbBnwit6hk
         8joxEUvT7/xDc6WKyQ57OPfKqdtnoAIQTwnhuSVDZQEVE8eL2kftgGwdlDytM8McHVRh
         k9BWIqgi5EyQ7bsYQ7oFhCftXkZ3QnlyvMfAA2X5JSodamktLYLPYcztVBdJ9ptazoHO
         vyhw==
X-Forwarded-Encrypted: i=1; AL+hErGTP9ZKgadNwRWxir8dL438jYTf7JiqzpuPxw5UsIJplhsFA8vWB7xTbsshrUUkQujRaoPATA2X76UysQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z8shfT4kh/aKLkr6lP+OjOl9HwVFd8v/16uMIe9Q+o9Zi5qai3w
	NXRAmEizR/fvinlDqX+DXJVDYtCdeuc3SFcth1oZl7aPrF85vEkbqAm3/t0/R7Zz3Ko=
X-Gm-Gg: AZFdTZeqCJnMcV5NOeILVJjbjcLEzUMT6bqZ0i5vyXwYh3enYqNKgBLLeSaw+jx9vqi
	3OtAS1r8msYsJvXZNo5aYhFHL/lF/3OiDkuRESyTfVnOFpCg6JYno0IkyQGRVHe8BiVbu2hYM4k
	G+Wzf4gk3ACvNV1CSA5WKwgrq3p3gV1Qfxey3IVxJauhYlPJ4nlRjAIajM/aBvrvsE+JqFNkLlQ
	w0q5ZkJfMRAcyvw2Mn40eKp/vywcqtwJ1KOpgmHRLBv419TsxxPw+iHVkev5uPZsri09gj6DjBb
	lPbJjWPD3Rfy3OFDWh0US39JxExg6LqN1ZUHI2Jcs/sqDczvyIki0JJieMk57NUEtlbJyUzJJGS
	QHwQeLoxHECo+o7R4JIxyHBk/gAAAwSguS1uPQKS3lRJ7KfVtWkKmEiFDRSWUR4rCTqTAzJvnJd
	wuPLihU+xrtNV/uanWoM9pR23NHnB7cIpk78m/RJFxwb5umssFKfu602wqrgCJmCmifKNZQkRRE
	3oCxDeKIzL2puhOZyKpGxBdMnYCVzvt5ba18hMMsSIkEW9SlMunW2rNiHNU/Bh2qmaFKLSuOIaA
	S2AnfbLiWxXgcLVgddAx58zx7nybWrJEULMq690/OIcea+GPkrDtMoDd9z/JHlicIj74LZ4yA2O
	w9LCelg==
X-Received: by 2002:a05:7300:7c08:b0:384:3123:a0cb with SMTP id 5a478bee46e88-3856ff5b880mr59838862eec.27.1796194949042;
        Tue, 01 Dec 2026 23:02:29 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([122.224.103.72])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566fdce48sm122961153eec.14.2026.12.01.23.02.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 23:02:28 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	himanshu.chauhan@oss.qualcomm.com,
	conor@kernel.org,
	anup.patel@oss.qualcomm.com
Cc: clement.leger@linux.dev,
	cuiyunhui@bytedance.com,
	atish.patra@linux.dev,
	peterz@infradead.org,
	mingo@redhat.com,
	acme@kernel.org,
	namhyung@kernel.org,
	mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com,
	jolsa@kernel.org,
	irogers@google.com,
	adrian.hunter@intel.com,
	james.clark@linaro.org,
	will@kernel.org,
	tglx@kernel.org,
	corbet@lwn.net,
	rdunlap@infradead.org,
	shuah@kernel.org,
	yuanzhu@bytedance.com,
	yang.susheng@zte.com.cn,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	zhangzhanpeng.jasper@bytedance.com
Subject: [PATCH v14 05/10] riscv: mm: avoid enabling interrupts for nofault page faults
Date: Wed,  2 Dec 2026 15:00:09 +0800
Message-ID: <20261202070003.42491-17-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261202070003.42491-12-zhangzhanpeng.jasper@bytedance.com>
References: <20261202070003.42491-12-zhangzhanpeng.jasper@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_230230_476228_2973C8A8 
X-CRM114-Status: GOOD (  15.85  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RISC-V enables interrupts in handle_page_fault() before checking whether
the fault occurred with fault handling disabled. A nofault access from an
atomic context can therefore run tracepoints and open an interrupt window
before reaching the exception-table fixup.

Handle an exception-table entry before entering the generic fault path when
fault handling is disabled. Also keep interrupts disabled until such a
fault has been resolved.

On 32-bit RISC-V the vmalloc mapping must still be synchronised into the
current page table before that fixup runs: otherwise a nofault access to a
not-yet-synced vmalloc address would take the exception-table fixup and
fail spuriously instead of being resolved. Order the vmalloc
synchronisation ahead of the nofault fixup. That synchronisation only
copies an already-established kernel mapping, takes no locks and waits for
no I/O, so it is safe in the nofault path; if the mapping does not exist it
falls through to the existing no_context() error handling. This early
return skips the page-fault tracepoints, as before.

This makes RISC-V consistent with the expectation that an in-atomic
nofault access does not enter the normal fault-handling path. It also
removes one source of re-entry when perf sampling is delivered through an
SBI Supervisor Software Event (SSE).

Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 arch/riscv/mm/fault.c | 32 ++++++++++++++++++++++++--------
 1 file changed, 24 insertions(+), 8 deletions(-)

diff --git a/arch/riscv/mm/fault.c b/arch/riscv/mm/fault.c
index 04ed6f8acae4..3934248f7a27 100644
--- a/arch/riscv/mm/fault.c
+++ b/arch/riscv/mm/fault.c
@@ -294,19 +294,23 @@ void handle_page_fault(struct pt_regs *regs)
 	if (kprobe_page_fault(regs, cause))
 		return;
 
-	if (user_mode(regs))
-		trace_page_fault_user(addr, regs, cause);
-	else
-		trace_page_fault_kernel(addr, regs, cause);
-
 	/*
 	 * Fault-in kernel-space virtual memory on-demand.
 	 * The 'reference' page table is init_mm.pgd.
 	 *
+	 * This only synchronises an already-established kernel vmalloc mapping
+	 * into the current page table; it neither allocates memory nor waits for
+	 * I/O, so it is safe in the nofault path. It must run before the
+	 * exception-table fixup below: otherwise a nofault access to a
+	 * not-yet-synced vmalloc address would take the fixup and fail
+	 * spuriously instead of being resolved. If the mapping does not exist,
+	 * vmalloc_fault() falls through to no_context() error handling.
+	 *
 	 * NOTE! We MUST NOT take any locks for this case. We may
 	 * be in an interrupt or a critical region, and should
 	 * only copy the information from the master page table,
-	 * nothing more.
+	 * nothing more. This path returns early and therefore skips the
+	 * trace_page_fault_*() tracepoints below.
 	 */
 	if ((!IS_ENABLED(CONFIG_MMU) || !IS_ENABLED(CONFIG_64BIT)) &&
 	    unlikely(addr >= VMALLOC_START && addr < VMALLOC_END)) {
@@ -314,8 +318,20 @@ void handle_page_fault(struct pt_regs *regs)
 		return;
 	}
 
-	/* Enable interrupts if they were enabled in the parent context. */
-	if (!regs_irqs_disabled(regs))
+	/*
+	 * Nofault accesses must be resolved through the exception table before
+	 * entering the generic fault path or enabling interrupts.
+	 */
+	if (unlikely(faulthandler_disabled()) && fixup_exception(regs))
+		return;
+
+	if (user_mode(regs))
+		trace_page_fault_user(addr, regs, cause);
+	else
+		trace_page_fault_kernel(addr, regs, cause);
+
+	/* Do not open an interrupt window before a nofault fixup completes. */
+	if (!regs_irqs_disabled(regs) && !faulthandler_disabled())
 		local_irq_enable();
 
 	/*
-- 
2.50.1 (Apple Git-155)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
