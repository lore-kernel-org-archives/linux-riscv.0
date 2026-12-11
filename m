Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A938F606A31A
	for <linux-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 01:55:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ySuYBBfu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h+xQym74
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=thDAUYiYsty6WCx1jAX0/KfAmS531EiEQnOnYDkIl5o=; b=ySuYBBfujU6IooMwWIsYjB08EL
	uJ4N5AeYYXqqRWolntsawFiB+zUQ4KcIefDsMqbITytdsjc8d7GljepMlADMMlGLll57ExrHuUPQY
	BtwGap96htOfXqVecgMuS0jqHCLOZDOxL/IXfKuPOuiS3KbFy+AX3TJPj7gE+yGjHudRPkhyS8lZL
	EoHCODeDgU/mZZzWBvScqLqxtj3eRR3e984ug1skWzQWiBy+AYWm9ulO9ZJt0Z7JhJNSKgoMRMJnb
	umx6AhpX3XUaH/sIar9R9nqtzfROxOBFMjaEOMEzZpa+Gtzrukxi3xmhyPZQm4s+jgGRhUH0ilstc
	WLNASf2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpr6-0000000H44P-00tw;
	Fri, 11 Dec 2026 01:55:28 +0000
Received: from mail-qk1-x735.google.com ([2607:f8b0:4864:20::735])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpr3-0000000H43G-1xYI
	for linux-riscv@lists.infradead.org;
	Fri, 11 Dec 2026 01:55:26 +0000
Received: by mail-qk1-x735.google.com with SMTP id af79cd13be357-949589c1495so35852185a.3
        for <linux-riscv@lists.infradead.org>; Thu, 10 Dec 2026 17:55:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796954124; x=1797558924; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BcN83Bf3SG8xbEFeIxRT+g5RRLqrw9Um3aKc+Gc0Sas=;
        b=h+xQym74Z54rchQpIkG0b/SwEMOXqCH2n/dMU3EBaQ8pLGVb75w9iP8fvT0CxllKM9
         eMcasoWOz24thpBBoRarekbQL3AXgbq6ttpsBbIJmHyn96Jf1fKHiXqbjnclwVkpgkp/
         vVI34ZDW0gmGSNzb3emRUv6hy0jy4x2OH9humGGoEJ8oUnhwl5c8pIrAxnpnPwpEOqkE
         d60zchOlq4Ieo2gAFwf5mYdBvv/J5AchYqguQ2sM9Mi9ZVvkoCuhh+pNWTwhysyORr/M
         rSWhad7PWSNWa3PNEy3vQiKww6Ys5bO/ng0Gtkx7YUAdxH+3MUfg5YlXyqrapLGcBYgG
         L8zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796954124; x=1797558924;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BcN83Bf3SG8xbEFeIxRT+g5RRLqrw9Um3aKc+Gc0Sas=;
        b=ZD58ywonM/Muz3uX865fYO2WQzwMlVmYUl7/5KobXLmHgTEA4uqGLq/ESgXCt1cz0V
         fz08pVlOrdr2Oz2MAL2dw7u279DuLI9tY8juh/nXLUTui2h5uVOYR7l/QSST0Db/zUSe
         fz1vn/lSKxJYMCSR2lOc4Nz8203wviwh+6qMt+1rbu2jVppLLH1sCq1olKR4nZN1HYpg
         GJB8F/+CUFLkgIP0mWvIoFXBcF9Owv3sD+3qfW11z4iPW+4qljH8ddzB5hyn0GIpnhny
         nl3GiEN7EpdJV/HQ6EvShL+y6yq09j7SvMbHcaknG/X+vxwI1wvRW1VTBtlO3lFkqrxM
         d3iA==
X-Forwarded-Encrypted: i=1; AL+hErFqG4DcKTkMAbtVBkHT0yWbdbAayUhiAwMY6bKownHj1SCaDPogu9ZnCgv3/03xgN/1cRfFKYSmlphSjw==@lists.infradead.org
X-Gm-Message-State: APuU4Z9X3BXwpXRloQwe4i/Io38VlsLWkbhDKaJ70ygxt86RzINwRK2w
	t/GOfBbGD8XAutgNhPY4/Goi58MXH/ZDMBt7A+1VygC5gAiVspxzMNZH
X-Gm-Gg: AZFdTZfBffZhClK2d4MhDQxbJGWcjLlpy7X9bUIussLhpnwR5ooUlbEN+X5mYmcqb6/
	5dF1Hd7r7QfViVNfUxk826i56Gw7mSttqGbHh6mmhu1B1ei527dqJCz1wJp+YN/GLQ76iN/1ysV
	fYrE56W7f0n2eVNYz34zSmLk7kLbqYYtdxD5hU5SzaI+51VfMk+JkhbWDOV5BQ9kLCvjrpU+z+F
	IH2EwuqVzgHQ3gOQtORQ/0xaXg++J+ijRgCrfQH83uXrtWSQDKVXh2WMfAr4zz3Hzby7mlZVeah
	iIstNXkM2N5CoRqc+QJB0cZ/dzL2AQIwTT9JTweFaPHGorAQatmQqqUSGwWiTN7ie48ftKZrjZ6
	Ovq4beB4raDITKlEZkJsvOcklfrmmDs1LVxW5HbdWypSrKVCBw7o/3vggrm0fDuZ7gDN/e5y8PM
	nwSfAyQY3XJ83bcYBvBZrEi+Ybu0kMyOEevV9jNV4bbdk6FBO6tncz9qQuu4iEmOWG2YbTxot0+
	cODl2VcZfy0XSSl8mb/9NVldQVAABJk3PWYiZroSmrbP+llBA/ME3xWuIHdlkfJuiFjmwlaCB/P
	gB96cgoiQwCEPxrsK6VSihiv40dZi0DzTHoGLRkcvsX6xzYuSftJlH4eU1ATDtWXfk7N2YmMGdA
	5SsjeZHV7V6/R9Xa46L8dotBl93pmnD5mXg==
X-Received: by 2002:a05:620a:25c6:b0:949:bba7:5708 with SMTP id af79cd13be357-94ae6deed4fmr142698085a.56.1796954124070;
        Thu, 10 Dec 2026 17:55:24 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4c01c65sm106127685a.24.2026.12.10.17.55.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 17:55:23 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	x86@kernel.org,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-riscv@lists.infradead.org,
	linux-s390@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH v3 2/2] rethook: link the node before replacing the return address
Date: Thu, 10 Dec 2026 17:55:02 -0800
Message-Id: <20261211015502.55084-3-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261211015502.55084-1-evanfengff@gmail.com>
References: <20261211015502.55084-1-evanfengff@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_175525_527399_7A054B8F 
X-CRM114-Status: GOOD (  17.24  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

rethook_hook() replaces the return address of the probed function with
arch_rethook_trampoline, and only then adds the node to
current->rethooks.

A stack unwinder that runs in between, from an interrupt or an NMI,
finds the trampoline address on the stack but no node for it.
rethook_find_ret_addr() returns 0 and the stack trace ends at the
probed function.

arch_rethook_prepare() does two things: it saves the return address and
the frame of the probed function in the node, and it replaces the
return address.  Move the second step into a new function,
arch_rethook_set_return(), on the five architectures that have rethook,
and let it store the trampoline address with WRITE_ONCE().

rethook_hook() now fills the node in, adds it to the list with
__llist_add_local(), and only then replaces the return address.  An
unwinder asks for the node only when it finds the trampoline address,
and by then the node is on the list.

__rethook_find_ret_addr() walks the list for the unwinders.  Let it
read the list pointers with READ_ONCE(), which __llist_add_local()
requires from a reader that interrupts the writer.

Fixes: 54ecbe6f1ed5 ("rethook: Add a generic return hook")
Suggested-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
 arch/loongarch/kernel/rethook.c    |  8 ++++++--
 arch/powerpc/kernel/rethook.c      |  8 ++++++--
 arch/riscv/kernel/probes/rethook.c |  9 +++++++--
 arch/s390/kernel/rethook.c         |  8 ++++++--
 arch/x86/kernel/rethook.c          | 10 ++++++++--
 include/linux/rethook.h            |  1 +
 kernel/trace/rethook.c             |  9 +++++----
 7 files changed, 39 insertions(+), 14 deletions(-)

diff --git a/arch/loongarch/kernel/rethook.c b/arch/loongarch/kernel/rethook.c
index db1c5f5024fd..0ae0714d2f46 100644
--- a/arch/loongarch/kernel/rethook.c
+++ b/arch/loongarch/kernel/rethook.c
@@ -18,11 +18,15 @@ void arch_rethook_prepare(struct rethook_node *rhn, struct pt_regs *regs, bool m
 {
 	rhn->frame = 0;
 	rhn->ret_addr = regs->regs[1];
+}
+NOKPROBE_SYMBOL(arch_rethook_prepare);
 
+void arch_rethook_set_return(struct pt_regs *regs, bool mcount)
+{
 	/* replace return addr with trampoline */
-	regs->regs[1] = (unsigned long)arch_rethook_trampoline;
+	WRITE_ONCE(regs->regs[1], (unsigned long)arch_rethook_trampoline);
 }
-NOKPROBE_SYMBOL(arch_rethook_prepare);
+NOKPROBE_SYMBOL(arch_rethook_set_return);
 
 /* ASM function that handles the rethook must not be probed itself */
 NOKPROBE_SYMBOL(arch_rethook_trampoline);
diff --git a/arch/powerpc/kernel/rethook.c b/arch/powerpc/kernel/rethook.c
index 5f5f47ae82cf..70bbdf055549 100644
--- a/arch/powerpc/kernel/rethook.c
+++ b/arch/powerpc/kernel/rethook.c
@@ -32,11 +32,15 @@ void arch_rethook_prepare(struct rethook_node *rh, struct pt_regs *regs, bool mc
 {
 	rh->ret_addr = regs->link;
 	rh->frame = regs->gpr[1];
+}
+NOKPROBE_SYMBOL(arch_rethook_prepare);
 
+void arch_rethook_set_return(struct pt_regs *regs, bool mcount)
+{
 	/* Replace the return addr with trampoline addr */
-	regs->link = (unsigned long)arch_rethook_trampoline;
+	WRITE_ONCE(regs->link, (unsigned long)arch_rethook_trampoline);
 }
-NOKPROBE_SYMBOL(arch_rethook_prepare);
+NOKPROBE_SYMBOL(arch_rethook_set_return);
 
 /* This is called from rethook_trampoline_handler(). */
 void arch_rethook_fixup_return(struct pt_regs *regs, unsigned long orig_ret_address)
diff --git a/arch/riscv/kernel/probes/rethook.c b/arch/riscv/kernel/probes/rethook.c
index 5c27c1f50989..b69c0dbf4242 100644
--- a/arch/riscv/kernel/probes/rethook.c
+++ b/arch/riscv/kernel/probes/rethook.c
@@ -19,9 +19,14 @@ void arch_rethook_prepare(struct rethook_node *rhn, struct pt_regs *regs, bool m
 {
 	rhn->ret_addr = regs->ra;
 	rhn->frame = regs->s0;
+}
+
+NOKPROBE_SYMBOL(arch_rethook_prepare);
 
+void arch_rethook_set_return(struct pt_regs *regs, bool mcount)
+{
 	/* replace return addr with trampoline */
-	regs->ra = (unsigned long)arch_rethook_trampoline;
+	WRITE_ONCE(regs->ra, (unsigned long)arch_rethook_trampoline);
 }
 
-NOKPROBE_SYMBOL(arch_rethook_prepare);
+NOKPROBE_SYMBOL(arch_rethook_set_return);
diff --git a/arch/s390/kernel/rethook.c b/arch/s390/kernel/rethook.c
index af10e6bdd34e..ce651b66eb4a 100644
--- a/arch/s390/kernel/rethook.c
+++ b/arch/s390/kernel/rethook.c
@@ -7,11 +7,15 @@ void arch_rethook_prepare(struct rethook_node *rh, struct pt_regs *regs, bool mc
 {
 	rh->ret_addr = regs->gprs[14];
 	rh->frame = regs->gprs[15];
+}
+NOKPROBE_SYMBOL(arch_rethook_prepare);
 
+void arch_rethook_set_return(struct pt_regs *regs, bool mcount)
+{
 	/* Replace the return addr with trampoline addr */
-	regs->gprs[14] = (unsigned long)&arch_rethook_trampoline;
+	WRITE_ONCE(regs->gprs[14], (unsigned long)&arch_rethook_trampoline);
 }
-NOKPROBE_SYMBOL(arch_rethook_prepare);
+NOKPROBE_SYMBOL(arch_rethook_set_return);
 
 void arch_rethook_fixup_return(struct pt_regs *regs,
 			       unsigned long correct_ret_addr)
diff --git a/arch/x86/kernel/rethook.c b/arch/x86/kernel/rethook.c
index 85e2f2d16a90..15ec718d4bea 100644
--- a/arch/x86/kernel/rethook.c
+++ b/arch/x86/kernel/rethook.c
@@ -120,8 +120,14 @@ void arch_rethook_prepare(struct rethook_node *rh, struct pt_regs *regs, bool mc
 
 	rh->ret_addr = stack[0];
 	rh->frame = regs->sp;
+}
+NOKPROBE_SYMBOL(arch_rethook_prepare);
+
+void arch_rethook_set_return(struct pt_regs *regs, bool mcount)
+{
+	unsigned long *stack = (unsigned long *)regs->sp;
 
 	/* Replace the return addr with trampoline addr */
-	stack[0] = (unsigned long) arch_rethook_trampoline;
+	WRITE_ONCE(stack[0], (unsigned long)arch_rethook_trampoline);
 }
-NOKPROBE_SYMBOL(arch_rethook_prepare);
+NOKPROBE_SYMBOL(arch_rethook_set_return);
diff --git a/include/linux/rethook.h b/include/linux/rethook.h
index ba60962805f6..bf2f8e38c4ae 100644
--- a/include/linux/rethook.h
+++ b/include/linux/rethook.h
@@ -68,6 +68,7 @@ unsigned long rethook_find_ret_addr(struct task_struct *tsk, unsigned long frame
 
 /* Arch dependent code must implement arch_* and trampoline code */
 void arch_rethook_prepare(struct rethook_node *node, struct pt_regs *regs, bool mcount);
+void arch_rethook_set_return(struct pt_regs *regs, bool mcount);
 void arch_rethook_trampoline(void);
 
 /**
diff --git a/kernel/trace/rethook.c b/kernel/trace/rethook.c
index 87a27f3aa4a6..b1cba17c2b40 100644
--- a/kernel/trace/rethook.c
+++ b/kernel/trace/rethook.c
@@ -197,7 +197,8 @@ NOKPROBE_SYMBOL(rethook_try_get);
 void rethook_hook(struct rethook_node *node, struct pt_regs *regs, bool mcount)
 {
 	arch_rethook_prepare(node, regs, mcount);
-	__llist_add(&node->llist, &current->rethooks);
+	__llist_add_local(&node->llist, &current->rethooks);
+	arch_rethook_set_return(regs, mcount);
 }
 NOKPROBE_SYMBOL(rethook_hook);
 
@@ -209,9 +210,9 @@ static unsigned long __rethook_find_ret_addr(struct task_struct *tsk,
 	struct llist_node *node = *cur;
 
 	if (!node)
-		node = tsk->rethooks.first;
+		node = READ_ONCE(tsk->rethooks.first);
 	else
-		node = node->next;
+		node = READ_ONCE(node->next);
 
 	while (node) {
 		rh = container_of(node, struct rethook_node, llist);
@@ -219,7 +220,7 @@ static unsigned long __rethook_find_ret_addr(struct task_struct *tsk,
 			*cur = node;
 			return rh->ret_addr;
 		}
-		node = node->next;
+		node = READ_ONCE(node->next);
 	}
 	return 0;
 }
-- 
2.39.3 (Apple Git-146)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
