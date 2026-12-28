Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27AED606A68C
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 02:47:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q21ZTBer;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=UdVxwpeB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=w5X69rGfwsw3Fhp5v+gS+TeGLpi3VjrFJ6vLGQgfU7Y=; b=q21ZTBerNkseml9jYZ5yRT0aXC
	4Ioyq4asJ8B8zEveaR9sZ524fGeVCfMIxq0jQ//VS0INEvkfk9kldJfM/dkGZSWv/7Ndo/UXdHkxo
	WyLs0oDoG26cXTgmBsN6aTotZGF/310Ie6Q+zBTw6gSdltOgvxtPQVyTTcnffpKEwxLy2rbzKArMn
	qwaGmX4c+IQyiE9c4Krqxl2n8D7V0gYx5YEG4VDmR6SlPwX+6Kw9KTj1xTbwMQOOc6KT/yBwVZUqD
	Ef5yQE93bii/rjz4RzbfDwItNJEATh1NGokIzlkwopNLv+qHtf6yoNFr8WgbXXJfEzJpHmw/sJeaj
	vQgoa4ZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi0lL-00000001Tqv-0xzW;
	Mon, 28 Dec 2026 02:47:03 +0000
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi0lI-00000001Tp4-2TWY
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 02:47:01 +0000
Received: by mail-pl1-x62a.google.com with SMTP id d9443c01a7336-2f77259413aso24853815ad.0
        for <linux-riscv@lists.infradead.org>; Sun, 27 Dec 2026 18:47:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798426020; x=1799030820; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ejlq0FOldzvNy6N0EcDGnkGWgQEg+DE9/bgVDoV3qPU=;
        b=UdVxwpeBsokcdO4uoE7IYH23NZkNjp4H6FuxVxlSPeBP/+ITqn5wFnPNOz5dHzqXif
         OQp0ME7wD6yeAAJVasE59vBJ2LbxMB+KR3AtrNv/ZvCJpDWmU4yvdEu6oehV24ba8RI4
         z8BmL7IHYuqMCRG523wKqkVMEbyjdfXJq7j4891QxIwVrut0i6GsSr78DyCmeJpY5RFG
         kyEsUeeKR5enC5Est01BrG4XLLUmnxkuAvznV07gvvObdxgxd9wZPY7VEYRMljTdxrxO
         vHeFlkg6uaL4nRwVhkr4QNpmnZjp9vtmGoHUcC+zkGnrm8G73Nfsd4lug+JIoDSjDusF
         msXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798426020; x=1799030820;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ejlq0FOldzvNy6N0EcDGnkGWgQEg+DE9/bgVDoV3qPU=;
        b=zzxkLX53CHldRcmAZ5XCS+ve3UaqEYp/aePzqQNH9bnX0QazTLLBdxgcRveOARdU9v
         pIyCmkXpZCr4utwF8vB9x+yZDUVfo41lLpFgfuvKza+U4lMcfep5BMjU9S0XvNX2AEwB
         vdr9qr9lRoiWZmK5mYrK7LaUsGQ/0Usc4CSWmv3MhT1WkDBs6IQ8c5RW+aea6PitmRqh
         Uvok+qqmU739Cee4ZwKGVfKYlVcHDQjXcqqbi7gvpYEQXkd2pQFBgeYKiu5CAlqey+VF
         BbAXc7tALe/8gh8IkHptCrDPmu7RuIadRe3zGdHuTEAJ3yGxBWZJGL4n8A1qBGocHLzc
         M8oQ==
X-Forwarded-Encrypted: i=1; AL+hErEEFR8HsnjOU9gaNwK5sjRy4e44GJqk/2UeZAbehaEJB7k6ud4Z9yQRNyg7x2M2OBmT/zTmsr+mU20Hfg==@lists.infradead.org
X-Gm-Message-State: AB4q+uFqwDLzIm2gja3ra1w6m1PkZ31OAkcKcYf1w1gPnduDte9xQ2R3
	8q+Gmq9QJiJE0QYWvKaNI3qCPE3WFviQbGnvatdYxmI7z1rgUVagqAignj8h4Pcnrko=
X-Gm-Gg: AZFdTZdmh9IEF5WeOpDgdlah/SUp8eVZZS1hV3tUt7VoOQkVqMayT8DjkGpRJV4fUMC
	CuknxsU61f++Aa4XjpYUVaBpNzCAbLKaWOJv+1iQZDXJCe8g2tjRc2idEADDYnxeXA9HUOPYUU1
	icjXis3CzR1LfmGEsLIf7QJAdM2k7Wdbn8asCzq+DCtJygjSZ/ntx6+qkM0brjxtuzeYfYIB98d
	Zrzq5Z6ceiPvaSzeaJ3pQ5/2jA82Q8iN9PYBLqBCtLSzAu1W4bj0eoRWiRFi9Ao/jjpWkD4CbBb
	uiSlgrBUim1hlupwdmCI+bvvf8HGphv+YJDzyexOOzw/SuOrQkg9caU6YsyqI1dUnYSYFm3aKPl
	MsAuDcwORXQFOm1lQ36t8gIU3EDQ1Q2pQkk9OB/p/g5DLGkwG3uvnozNQ7PmpWfLVOtzcaAHiW9
	uvf3qYP2FGWWJUNH2zmDsI+7DnxFw2xiwhfmr99kC9HX9I/L4n8whQfAmJss7scDpaNT+neZ8DZ
	6GE/hCspYk7LeTHESXjLbW9KS294M7zjQI/BEl+lrDOIN4gKmUj3Z1bs7Pv3sUm/90K6+0KL8/5
	Wl2HnnCYH/HkWbH43mF/XovzHy3w6PDt/Mv1NqDkpQ/zbawlosMw00HL4ZiOHL4CtWjQZ263Dxz
	j+LYn6O8/spFtfA==
X-Received: by 2002:a17:902:e949:b0:2ed:1b26:2bf2 with SMTP id d9443c01a7336-2f77210b946mr141060135ad.3.1798426019365;
        Sun, 27 Dec 2026 18:46:59 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.254])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7882f4b09sm99686275ad.33.2026.12.27.18.46.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 18:46:58 -0800 (PST)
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
Subject: [PATCH 2/5] riscv: fpu: Avoid extra FS writes in kernel_fpu_begin/end()
Date: Mon, 28 Dec 2026 10:46:30 +0800
Message-Id: <20261228024633.96310-3-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261228024633.96310-1-cuiyunhui@bytedance.com>
References: <20261228024633.96310-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_184700_634851_1813AF2D 
X-CRM114-Status: UNSURE (   9.39  )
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Kernel FP use needs FS enabled between kernel_fpu_begin() and
kernel_fpu_end(). The user FP save and restore helpers each turn FS
on and off.

Enable FS before saving dirty user state and leave it enabled
through the restore at kernel_fpu_end(). This cuts FS writes from
six to two with dirty user FP state and from four to two with clean
user FP state.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/switch_to.h  |  3 +++
 arch/riscv/kernel/fpu.S             | 15 +++++++++++++++
 arch/riscv/kernel/kernel_mode_fpu.c | 18 ++++++++++++++----
 3 files changed, 32 insertions(+), 4 deletions(-)

diff --git a/arch/riscv/include/asm/switch_to.h b/arch/riscv/include/asm/switch_to.h
index 970f89935f0ee..ee3268e845581 100644
--- a/arch/riscv/include/asm/switch_to.h
+++ b/arch/riscv/include/asm/switch_to.h
@@ -19,6 +19,9 @@
 #ifdef CONFIG_FPU
 extern void __fstate_save(struct task_struct *save_to);
 extern void __fstate_restore(struct task_struct *restore_from);
+/* These two helpers expect FS to be enabled by the caller. */
+void __fstate_save_fs_on(struct task_struct *save_to);
+void __fstate_restore_fs_on(struct task_struct *restore_from);
 
 static inline void __fstate_clean(struct pt_regs *regs)
 {
diff --git a/arch/riscv/kernel/fpu.S b/arch/riscv/kernel/fpu.S
index ae82214ac7a15..9856c50a7dc39 100644
--- a/arch/riscv/kernel/fpu.S
+++ b/arch/riscv/kernel/fpu.S
@@ -117,6 +117,21 @@ SYM_FUNC_START(__fstate_restore)
 	ret
 SYM_FUNC_END(__fstate_restore)
 
+SYM_FUNC_START(__fstate_save_fs_on)
+	li  a2,  TASK_THREAD_F0
+	add a0, a0, a2
+	fstate_save_regs
+	ret
+SYM_FUNC_END(__fstate_save_fs_on)
+
+SYM_FUNC_START(__fstate_restore_fs_on)
+	li  a2,  TASK_THREAD_F0
+	add a0, a0, a2
+	lw t0, TASK_THREAD_FCSR_F0(a0)
+	fstate_restore_regs
+	ret
+SYM_FUNC_END(__fstate_restore_fs_on)
+
 #define get_f32(which) fmv.x.s a0, which; j 2f
 #define put_f32(which) fmv.s.x which, a1; j 2f
 #if __riscv_xlen == 64
diff --git a/arch/riscv/kernel/kernel_mode_fpu.c b/arch/riscv/kernel/kernel_mode_fpu.c
index 03d847fbfcf68..e47ed72677b3e 100644
--- a/arch/riscv/kernel/kernel_mode_fpu.c
+++ b/arch/riscv/kernel/kernel_mode_fpu.c
@@ -13,16 +13,26 @@
 
 void kernel_fpu_begin(void)
 {
+	struct pt_regs *regs = task_pt_regs(current);
+
 	preempt_disable();
-	fstate_save_preempt_off(current, task_pt_regs(current));
-	csr_set(CSR_SSTATUS, SR_FS);
+	csr_set(CSR_STATUS, SR_FS);
+	if ((regs->status & SR_FS) == SR_FS_DIRTY) {
+		__fstate_save_fs_on(current);
+		__fstate_clean(regs);
+	}
 }
 EXPORT_SYMBOL_GPL(kernel_fpu_begin);
 
 void kernel_fpu_end(void)
 {
-	csr_clear(CSR_SSTATUS, SR_FS);
-	fstate_restore_preempt_off(current, task_pt_regs(current));
+	struct pt_regs *regs = task_pt_regs(current);
+
+	if ((regs->status & SR_FS) != SR_FS_OFF) {
+		__fstate_restore_fs_on(current);
+		__fstate_clean(regs);
+	}
+	csr_clear(CSR_STATUS, SR_FS);
 	preempt_enable();
 }
 EXPORT_SYMBOL_GPL(kernel_fpu_end);
-- 
2.39.2 (Apple Git-143)


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
