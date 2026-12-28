Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3CF7606A68C
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 02:47:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nzzZ4r0R;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Qp3ujsv3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8N8pe2hnP2YAjBVwOw3u+NByW1vYlHUhIYUIwJi+Gqg=; b=nzzZ4r0Rlb0AWlASwzG4RumgsQ
	thO9eVdlpiCgqC9e1GkMaIZDrWpTV8bS+aRXZ718I+VRPkZ8xnn+2BzH1w6D327xiG9PclKp8A5Tv
	DnZIbXAMNk48Na7IEhc1Ttty0ls0V39Ykurc5R38HQSyP0oFD9FJTPR8W5n99y6+xxDTeVumN7TZp
	bdUyqQfYs4LwuT/Da+oRSPSW4uWid4QbLbWcNQHAHMVaEXgYRCNxZXAjR0wACm5tLTHuF8PizURKQ
	viv5cwRfVnW/O3kMnBCxdMozom30G9vH7Inx8rMaf3ctPnCjL+mZzq130fRw5Vj2I2VETZxMXRFJ6
	uTI28G2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi0lQ-00000001Tv8-1Zir;
	Mon, 28 Dec 2026 02:47:08 +0000
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi0lO-00000001TtM-0uNW
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 02:47:07 +0000
Received: by mail-pl1-x62f.google.com with SMTP id d9443c01a7336-2f47a86637fso24965125ad.1
        for <linux-riscv@lists.infradead.org>; Sun, 27 Dec 2026 18:47:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798426025; x=1799030825; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bG7X7ytf8JEm3BvHjWJ+jKaysjJHcurx/QN7w11kFfQ=;
        b=Qp3ujsv35tZ4X7kPsnCut0IGp7xQYt5nQvt7E2qekVJ9x287QSULQd5SzhhrPo5I16
         sdKHRPTf+MG/uYzCnAHB3EWiWRDNA1owQxbRwjmmtq0fhb0SL1L9TCewy+P56wa/B5YX
         t/azERrt/hfym8B3baFJxqC+X+crc9URXtSeLAuSoppTTIjowcJaTag7ztUhqTPXFJOU
         Xmu6vojkExi6XRMYDmfjDgIsqStLgYps5spHsKmqvQotjBzGZtaIgy4Vh8opWUG2huOe
         MUSiE495AfI+uRqBqy9BRKBeec5TrVXBHOoUzVfh1mPgnqnDwSm3t6ljMiC/oTWJ2A64
         qssA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798426025; x=1799030825;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bG7X7ytf8JEm3BvHjWJ+jKaysjJHcurx/QN7w11kFfQ=;
        b=SlRt9FWM7/AUF7paFQqJiZ6QvAOXmlcTUUMvtSNEzZlwYOSTfGm9Y5mW/mXa+kGw8J
         pC95rCt9Px+4Nuqz4QCWlQUuq6YUfXKTBxoJaNYNb2ds8C4NAbEtiAXVssvZ9RhMV5JI
         PR65ShgbhZOV9qLYS6FhcO7qGmZTlyLS2dlMzm9h3CQklfhc9swwrgydazmOJmrsIOqX
         1yhld72iplwRssCGcw5O8RZQgPTYas4murdA1WzAKzWmaDPgd8fVt00mZpN18b+0WydT
         A9j+RsHcOnxhYOHVa6XnDT6USgnJw26FngDA1j3HanRaU187Zwi2VRH0pmDQKmMZk1Y+
         mZrg==
X-Forwarded-Encrypted: i=1; AL+hErEtMHNnXNHzt2d9E1oIQe/BlTF+LDmij6RDSYSV1nt0wA8ubQDQ5omd+5RuKu5tt55JCkeVZy6nHm/AOQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uHaYdId1HGc/b45xyZl4XTYJHlXpe3CDwJSYq/Y468sO36hLKft
	1wCCs/F3YSPNSOzkCUgAdQU5xXl5pCzvzDjJdKfZLS2kDUC7y+tY/PEb9QWaJDK0AGs=
X-Gm-Gg: AZFdTZcb/j8jgErO3bcFFGTxDxY+3L2Gj04wI+8ap4Ybkfx9mh8j24ofrouhyUQi2q0
	qyaripAKdbHfYI8MZTF4cUwn+/ycddZEG+T5Jtr7x3Yl1vc2t7Gk4EL5LmJCrb4I/7vXZ3Vj10C
	NM8I+G4EIkM3wNbQ0zUTYcCEgKOpQ0coAvog8LvE2sy/enW8WCIsBoQlxDn5zOMjBL4oRE9XSld
	r1zXqxLA4HhLNQ92XtD8cRG5887qJpZB9Q6zpzPbCeRJGDv43dvE8PT5nQpIgxWx5iMnaAXJijL
	weM69U5uDmvLzylGcABnsOvCItiXBJgZg4DTxtR8Ehp67lG2npoWSH4HWyJE647DDZPgSgeqv4c
	Lm1llkyMMjmR1HHYWJ50NzAAoJiOTwQvF03QNsMIGcQLxMiHB8DTEpBjsJrGB5GZsrhkluSNVCM
	EZVUdzbH+TrQTG+SHinxHbKKg2vJtqzHZi8L3wB+XGP3/YU0FLPJxep1I2z9WZaDEQDPV7lmLz+
	zlVomJvzjez0wACbMsTq5qjvlm5L5S6Dnaf5dG4FCA9XaImRrlJQ3MXH2NU7H34LwcSn8SlqnDz
	QRW5SlIdudxlUWCEX9MbZUZbWPXpZS/CkD686f+0zxy0KR0dv5EDBDghiwwddsTuWkdmC9nUc0Z
	yuxM2/KQbZKie0T4=
X-Received: by 2002:a17:902:f789:b0:2e9:9522:ed3a with SMTP id d9443c01a7336-2f772325c26mr151848475ad.22.1798426025367;
        Sun, 27 Dec 2026 18:47:05 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.254])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7882f4b09sm99686275ad.33.2026.12.27.18.47.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 18:47:05 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu
Cc: alex@ghiti.fr,
	anup@brainfault.org,
	atish.patra@linux.dev,
	oleg@redhat.com,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	Yunhui Cui <cuiyunhui@bytedance.com>
Subject: [PATCH 3/5] riscv: fpu: Avoid extra FS writes in __switch_to_fpu()
Date: Mon, 28 Dec 2026 10:46:31 +0800
Message-Id: <20261228024633.96310-4-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261228024633.96310-1-cuiyunhui@bytedance.com>
References: <20261228024633.96310-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_184706_270596_4E19E8CC 
X-CRM114-Status: GOOD (  10.66  )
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A switch from a task with dirty FP state to one with FP enabled
saves the old state and restores the new one. Keep FS enabled
between the save and restore, reducing FS writes from four to two.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/switch_to.h | 18 ++++++++++++++----
 arch/riscv/kernel/fpu.S            | 13 +++++++++++++
 2 files changed, 27 insertions(+), 4 deletions(-)

diff --git a/arch/riscv/include/asm/switch_to.h b/arch/riscv/include/asm/switch_to.h
index ee3268e845581..9130dd02956f0 100644
--- a/arch/riscv/include/asm/switch_to.h
+++ b/arch/riscv/include/asm/switch_to.h
@@ -22,6 +22,8 @@ extern void __fstate_restore(struct task_struct *restore_from);
 /* These two helpers expect FS to be enabled by the caller. */
 void __fstate_save_fs_on(struct task_struct *save_to);
 void __fstate_restore_fs_on(struct task_struct *restore_from);
+void __fstate_save_restore(struct task_struct *prev,
+			   struct task_struct *next);
 
 static inline void __fstate_clean(struct pt_regs *regs)
 {
@@ -73,11 +75,19 @@ static inline void fstate_restore(struct task_struct *task,
 static inline void __switch_to_fpu(struct task_struct *prev,
 				   struct task_struct *next)
 {
-	struct pt_regs *regs;
+	struct pt_regs *prev_regs = task_pt_regs(prev);
+	struct pt_regs *next_regs = task_pt_regs(next);
+
+	if ((prev_regs->status & SR_FS) == SR_FS_DIRTY &&
+	    (next_regs->status & SR_FS) != SR_FS_OFF) {
+		__fstate_save_restore(prev, next);
+		__fstate_clean(prev_regs);
+		__fstate_clean(next_regs);
+		return;
+	}
 
-	regs = task_pt_regs(prev);
-	fstate_save_preempt_off(prev, regs);
-	fstate_restore_preempt_off(next, task_pt_regs(next));
+	fstate_save_preempt_off(prev, prev_regs);
+	fstate_restore_preempt_off(next, next_regs);
 }
 
 static __always_inline bool has_fpu(void)
diff --git a/arch/riscv/kernel/fpu.S b/arch/riscv/kernel/fpu.S
index 9856c50a7dc39..bf859e2907f41 100644
--- a/arch/riscv/kernel/fpu.S
+++ b/arch/riscv/kernel/fpu.S
@@ -132,6 +132,19 @@ SYM_FUNC_START(__fstate_restore_fs_on)
 	ret
 SYM_FUNC_END(__fstate_restore_fs_on)
 
+SYM_FUNC_START(__fstate_save_restore)
+	li  a2,  TASK_THREAD_F0
+	add a0, a0, a2
+	li t1, SR_FS
+	csrs CSR_STATUS, t1
+	fstate_save_regs
+	add a0, a1, a2
+	lw t0, TASK_THREAD_FCSR_F0(a0)
+	fstate_restore_regs
+	csrc CSR_STATUS, t1
+	ret
+SYM_FUNC_END(__fstate_save_restore)
+
 #define get_f32(which) fmv.x.s a0, which; j 2f
 #define put_f32(which) fmv.s.x which, a1; j 2f
 #if __riscv_xlen == 64
-- 
2.39.2 (Apple Git-143)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
