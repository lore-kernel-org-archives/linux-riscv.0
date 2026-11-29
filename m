Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6F1A606A31C
	for <linux-riscv@archiver.kernel.org>; Sun, 29 Nov 2026 20:22:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LNtYMqtP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lpBynX5g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=GVeSuFa6m3QdWLE/zkwdoMVCVfClvrz7T7skMbxdIyo=; b=LNtYMqtPO6ivus/lN0/Kg2EnPA
	IIQfBScV/xIWgDrjgg9qDwysRp1Hx+KYlEgWbOkek5jxeCYSZJEME1ONR01sVdeP19bkMLe9213Ce
	kz1pOm2WDiYnbWJT4c3pJR+z9fiMCCYPu8M70ydpeH6XEciy0/+W3FY2hLFk9QXPTC6eFp/Ipq5G6
	BNfFcWx4t17fF/Jln4z/geUx0xXPGFZP0wK30G1jIm71gz/2t9505iM6CjP6GbM/ksGEwISRoY7lM
	d/X7/twdeMArnKn/arAZ+bjvGCLvJlvZ032pSL0r3lGO5zVCEO6vsLG5zvbSH22w4vumS6FiOW9dE
	QEaTgRZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXlPf-00000002SAQ-1tXj;
	Sun, 29 Nov 2026 20:22:19 +0000
Received: from mail-dy1-x1347.google.com ([2607:f8b0:4864:20::1347])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXlPW-00000002S77-3hpx
	for linux-riscv@lists.infradead.org;
	Sun, 29 Nov 2026 20:22:15 +0000
Received: by mail-dy1-x1347.google.com with SMTP id 5a478bee46e88-38531c1a566so8123548eec.1
        for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 12:22:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795983729; x=1796588529; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CHKBFWl9b3wYYmTM7OhHnzVQ2NjhljiITP8oBlnjhcc=;
        b=lpBynX5g+RP2OTWrhZCwXeYov6OX+R8HCpbYXMC33IsqNNRQydBvVu9Esmcip/W4Co
         EhvX4Yy5WIe2NbfmS3m78HyK4GPKNF0kFi4yAxTTqSKv47/o2lFvLzRt/VAwlRGpyoVn
         +f1cK6O9GpdEkTZGwHzP0A4RkksOoHDhjvj0WkWFaNP7OXzulA03uqlrz/nut5jR94Re
         Q0vnXFOHTtZn9fit46Is3qqP6WktVKb0+5uSrcvPW3driGeEjqxRQCy8pEtJOOof6QH7
         gqs53HhuWuDQGln2V2P32Uw7iC2tdWE0RDamROdBBBXEdJNBtTf3xprqVysMUrAf6OGa
         Jy4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795983729; x=1796588529;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CHKBFWl9b3wYYmTM7OhHnzVQ2NjhljiITP8oBlnjhcc=;
        b=DpDIk7qLrM03G6l91Ebw3cRJ7Z5+PiAIXA5Fxjz0VSoJ4lWqeXNfTJvJ1JWhOrY56J
         fkZ3kwpifDW4MLfKovwHIvnUmganWk19Qvj+dniLVYRlvnAcRO/pSjK+4Gk39Z4D2Vgo
         ANC5zpj9LZkWd3CswUPRD8bAlUi7ygm2sq9lbm9Mo8RwBn3BinQqO7IW6N1Tt6l1RvAG
         a8v2aasWxY61fZO3jiAkwkSzNDu+4IlKifzDrNVyggzm9fj/GeNhhyTMb7M22eNKU90d
         SnN1wzL0Vc7B4lJsmUKO//oOqMeoYtnlcyF2TRiaDw36vFgBF6PJge1plmqTkH9l1HkL
         NA5Q==
X-Forwarded-Encrypted: i=1; AL+hErFEuDzTFI5YDwtXx/DF9OyYXEjcr+dOQ5OWbtcFQDK6CMqLNnO5XWqIAbcjMAZFSj5++le20IhQJGOVhQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z/bSL+kE1tPIXY29/RH7chpwoX785Wl8JdUrjIndwqSJ0C2uREH
	ws5hQVywMX06AqdW8zjfF4XN9EVp4uLT/6VXvsUXlDXMaI9SfC0fSDt83i0U3YKwHQ+VzoQFTZp
	XtbI82A==
X-Received: from dyrp21.prod.google.com ([2002:a05:693c:69d5:b0:36a:e67:fbc2])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:c3aa:b0:385:c28b:a4d5
 with SMTP id 5a478bee46e88-385c28baffbmr32205191eec.17.1795983728731; Sun, 29
 Nov 2026 12:22:08 -0800 (PST)
Date: Sun, 29 Nov 2026 12:22:02 -0800
In-Reply-To: <20261129202203.1183277-1-surenb@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261129202203.1183277-1-surenb@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261129202203.1183277-2-surenb@google.com>
Subject: [RFC PATCH 1/2] mm: introduce should_retry_mm_fault() helper
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, willy@infradead.org, ljs@kernel.org, liam@infradead.org, 
	vbabka@kernel.org, rppt@kernel.org, jannh@google.com, ziy@nvidia.com, 
	baolin.wang@linux.alibaba.com, nico.pache@linux.dev, ryan.roberts@arm.com, 
	dev.jain@arm.com, baohua@kernel.org, lance.yang@linux.dev, 
	usama.arif@linux.dev, kas@kernel.org, muchun.song@linux.dev, 
	osalvador@suse.de, dave.hansen@linux.intel.com, luto@kernel.org, 
	peterz@infradead.org, linux@armlinux.org.uk, catalin.marinas@arm.com, 
	will@kernel.org, mark.rutland@arm.com, chenhuacai@kernel.org, 
	kernel@xen0n.name, maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, 
	chleroy@kernel.org, ritesh.list@gmail.com, sshegde@linux.ibm.com, 
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	agordeev@linux.ibm.com, gerald.schaefer@linux.ibm.com, corbet@lwn.net, 
	skhan@linuxfoundation.org, rdunlap@infradead.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
	linux-doc@vger.kernel.org, Suren Baghdasaryan <surenb@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_122210_925204_E3C99566 
X-CRM114-Status: GOOD (  14.42  )
X-Spam-Score: -9.5 (---------)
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
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Page fault handlers test VM_FAULT_RETRY in the result of handle_mm_fault()
to decide whether the fault has to be retried.  For a fault that was
handled under the per-VMA lock, this means falling back to handling it
under mmap_lock.

Introduce should_retry_mm_fault() and use it for these checks in the
per-VMA lock path of the architecture fault handlers, in
fault_signal_pending() and in mm_account_fault().  This keeps the set of
fault codes that request a retry in one place, in preparation for
splitting VM_FAULT_RETRY into separate codes.

The checks done after handling the fault under mmap_lock are left
unchanged.

No functional change intended.

Signed-off-by: Suren Baghdasaryan <surenb@google.com>
---
 arch/arm/mm/fault.c          |  4 ++--
 arch/arm64/mm/fault.c        |  4 ++--
 arch/loongarch/mm/fault.c    |  4 ++--
 arch/powerpc/mm/fault.c      |  4 ++--
 arch/riscv/mm/fault.c        |  4 ++--
 arch/s390/mm/fault.c         |  4 ++--
 arch/x86/mm/fault.c          |  4 ++--
 include/linux/mm_types.h     | 12 ++++++++++++
 include/linux/sched/signal.h |  2 +-
 mm/memory.c                  |  2 +-
 10 files changed, 28 insertions(+), 16 deletions(-)

diff --git a/arch/arm/mm/fault.c b/arch/arm/mm/fault.c
index 0a09d4ff7718..48e2aa4dbb63 100644
--- a/arch/arm/mm/fault.c
+++ b/arch/arm/mm/fault.c
@@ -407,10 +407,10 @@ do_page_fault(unsigned long addr, unsigned int fsr, struct pt_regs *regs)
 		goto bad_area;
 	}
 	fault = handle_mm_fault(vma, addr, flags | FAULT_FLAG_VMA_LOCK, regs);
-	if (!(fault & (VM_FAULT_RETRY | VM_FAULT_COMPLETED)))
+	if (!should_retry_mm_fault(fault) && !(fault & VM_FAULT_COMPLETED))
 		vma_end_read(vma);
 
-	if (!(fault & VM_FAULT_RETRY)) {
+	if (!should_retry_mm_fault(fault)) {
 		count_vm_vma_lock_event(VMA_LOCK_SUCCESS);
 		goto done;
 	}
diff --git a/arch/arm64/mm/fault.c b/arch/arm64/mm/fault.c
index b22736853fcd..41165beccab0 100644
--- a/arch/arm64/mm/fault.c
+++ b/arch/arm64/mm/fault.c
@@ -718,10 +718,10 @@ static int __kprobes do_page_fault(unsigned long far, unsigned long esr,
 	}
 
 	fault = handle_mm_fault(vma, addr, mm_flags | FAULT_FLAG_VMA_LOCK, regs);
-	if (!(fault & (VM_FAULT_RETRY | VM_FAULT_COMPLETED)))
+	if (!should_retry_mm_fault(fault) && !(fault & VM_FAULT_COMPLETED))
 		vma_end_read(vma);
 
-	if (!(fault & VM_FAULT_RETRY)) {
+	if (!should_retry_mm_fault(fault)) {
 		count_vm_vma_lock_event(VMA_LOCK_SUCCESS);
 		goto done;
 	}
diff --git a/arch/loongarch/mm/fault.c b/arch/loongarch/mm/fault.c
index 2c93d33356e5..edbf700af18e 100644
--- a/arch/loongarch/mm/fault.c
+++ b/arch/loongarch/mm/fault.c
@@ -247,10 +247,10 @@ static void __kprobes __do_page_fault(struct pt_regs *regs,
 	}
 
 	fault = handle_mm_fault(vma, address, flags | FAULT_FLAG_VMA_LOCK, regs);
-	if (!(fault & (VM_FAULT_RETRY | VM_FAULT_COMPLETED)))
+	if (!should_retry_mm_fault(fault) && !(fault & VM_FAULT_COMPLETED))
 		vma_end_read(vma);
 
-	if (!(fault & VM_FAULT_RETRY)) {
+	if (!should_retry_mm_fault(fault)) {
 		count_vm_vma_lock_event(VMA_LOCK_SUCCESS);
 		goto done;
 	}
diff --git a/arch/powerpc/mm/fault.c b/arch/powerpc/mm/fault.c
index 806c74e0d5ab..eaadb8023eb2 100644
--- a/arch/powerpc/mm/fault.c
+++ b/arch/powerpc/mm/fault.c
@@ -503,10 +503,10 @@ static int ___do_page_fault(struct pt_regs *regs, unsigned long address,
 	}
 
 	fault = handle_mm_fault(vma, address, flags | FAULT_FLAG_VMA_LOCK, regs);
-	if (!(fault & (VM_FAULT_RETRY | VM_FAULT_COMPLETED)))
+	if (!should_retry_mm_fault(fault) && !(fault & VM_FAULT_COMPLETED))
 		vma_end_read(vma);
 
-	if (!(fault & VM_FAULT_RETRY)) {
+	if (!should_retry_mm_fault(fault)) {
 		count_vm_vma_lock_event(VMA_LOCK_SUCCESS);
 		goto done;
 	}
diff --git a/arch/riscv/mm/fault.c b/arch/riscv/mm/fault.c
index 04ed6f8acae4..742b2cc3b495 100644
--- a/arch/riscv/mm/fault.c
+++ b/arch/riscv/mm/fault.c
@@ -360,10 +360,10 @@ void handle_page_fault(struct pt_regs *regs)
 	}
 
 	fault = handle_mm_fault(vma, addr, flags | FAULT_FLAG_VMA_LOCK, regs);
-	if (!(fault & (VM_FAULT_RETRY | VM_FAULT_COMPLETED)))
+	if (!should_retry_mm_fault(fault) && !(fault & VM_FAULT_COMPLETED))
 		vma_end_read(vma);
 
-	if (!(fault & VM_FAULT_RETRY)) {
+	if (!should_retry_mm_fault(fault)) {
 		count_vm_vma_lock_event(VMA_LOCK_SUCCESS);
 		goto done;
 	}
diff --git a/arch/s390/mm/fault.c b/arch/s390/mm/fault.c
index 46d828926009..3056b33496ec 100644
--- a/arch/s390/mm/fault.c
+++ b/arch/s390/mm/fault.c
@@ -303,9 +303,9 @@ static void do_exception(struct pt_regs *regs, int access)
 		return handle_fault_error_nolock(regs, SEGV_ACCERR);
 	}
 	fault = handle_mm_fault(vma, address, flags | FAULT_FLAG_VMA_LOCK, regs);
-	if (!(fault & (VM_FAULT_RETRY | VM_FAULT_COMPLETED)))
+	if (!should_retry_mm_fault(fault) && !(fault & VM_FAULT_COMPLETED))
 		vma_end_read(vma);
-	if (!(fault & VM_FAULT_RETRY)) {
+	if (!should_retry_mm_fault(fault)) {
 		count_vm_vma_lock_event(VMA_LOCK_SUCCESS);
 		goto done;
 	}
diff --git a/arch/x86/mm/fault.c b/arch/x86/mm/fault.c
index aa88370ce739..23edca8f0555 100644
--- a/arch/x86/mm/fault.c
+++ b/arch/x86/mm/fault.c
@@ -1341,10 +1341,10 @@ void do_user_addr_fault(struct pt_regs *regs,
 		return;
 	}
 	fault = handle_mm_fault(vma, address, flags | FAULT_FLAG_VMA_LOCK, regs);
-	if (!(fault & (VM_FAULT_RETRY | VM_FAULT_COMPLETED)))
+	if (!should_retry_mm_fault(fault) && !(fault & VM_FAULT_COMPLETED))
 		vma_end_read(vma);
 
-	if (!(fault & VM_FAULT_RETRY)) {
+	if (!should_retry_mm_fault(fault)) {
 		count_vm_vma_lock_event(VMA_LOCK_SUCCESS);
 		goto done;
 	}
diff --git a/include/linux/mm_types.h b/include/linux/mm_types.h
index 4c576e24ce42..7a80c904eab9 100644
--- a/include/linux/mm_types.h
+++ b/include/linux/mm_types.h
@@ -1739,6 +1739,18 @@ enum vm_fault_reason {
 			VM_FAULT_SIGSEGV | VM_FAULT_HWPOISON |	\
 			VM_FAULT_HWPOISON_LARGE | VM_FAULT_FALLBACK)
 
+/**
+ * should_retry_mm_fault - Check whether a page fault has to be retried.
+ * @fault: The fault result returned by handle_mm_fault().
+ *
+ * Return: true if the fault was not handled and the caller has to retry it,
+ * false otherwise.
+ */
+static inline bool should_retry_mm_fault(vm_fault_t fault)
+{
+	return !!(fault & VM_FAULT_RETRY);
+}
+
 #define VM_FAULT_RESULT_TRACE						\
 	{ (__force u32)VM_FAULT_OOM,                 "OOM" },		\
 	{ (__force u32)VM_FAULT_SIGBUS,              "SIGBUS" },	\
diff --git a/include/linux/sched/signal.h b/include/linux/sched/signal.h
index 0adb51ab1542..9e1334379296 100644
--- a/include/linux/sched/signal.h
+++ b/include/linux/sched/signal.h
@@ -448,7 +448,7 @@ static inline int signal_pending_state(unsigned int state, struct task_struct *p
 static inline bool fault_signal_pending(vm_fault_t fault_flags,
 					struct pt_regs *regs)
 {
-	return unlikely((fault_flags & VM_FAULT_RETRY) &&
+	return unlikely(should_retry_mm_fault(fault_flags) &&
 			(fatal_signal_pending(current) ||
 			 (user_mode(regs) && signal_pending(current))));
 }
diff --git a/mm/memory.c b/mm/memory.c
index 90fc7c395124..e0f1aeed713c 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -6876,7 +6876,7 @@ static inline void mm_account_fault(struct mm_struct *mm, struct pt_regs *regs,
 	bool major;
 
 	/* Incomplete faults will be accounted upon completion. */
-	if (ret & VM_FAULT_RETRY)
+	if (should_retry_mm_fault(ret))
 		return;
 
 	/*
-- 
2.56.1.839.g22a8290db9-goog


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
