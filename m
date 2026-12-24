Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5048E606A321
	for <linux-riscv@archiver.kernel.org>; Thu, 24 Dec 2026 08:59:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tzc7RrR1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=ITU7O5ke
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fR1H4F56WJhVrpLTHD0kQeAegCn3JKb3TKx2jgwDImQ=; b=tzc7RrR1FaPN4qAs149Fh68Tom
	mWARYWrpVsOriNE0B4VnkfgcXJ5YHeSdf6PqX/6LS+Oc7vbKCXecQECnKAG+c9kpozhGi+EdTh+Ta
	v7e4wi7AMbrzpyWypqEccSWhSa6jJRBJLEx7mFtUGNa13eijROl1EcMyg8MPl9qXSrd6A85PrV12o
	hCCZPxi9u2rqAQkSsS9fghvAzEkF6Rcb5InuyoubAf9ZlCCiYuYgt6mmR7dkmUEcf5dxtWa9QC1yY
	UaO3jLrhvgGP/vDWcEd3/Qw+2RuXICy9iRufWCLRvA8hbo5MPoXrFIGFNybwFFV0AyAjcPzYt6mg1
	EJfH/cWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgef0-0000000EimP-0Lox;
	Thu, 24 Dec 2026 08:58:54 +0000
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgeex-0000000EilI-1HEK
	for linux-riscv@lists.infradead.org;
	Thu, 24 Dec 2026 08:58:53 +0000
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-38d1f92f073so277777eec.1
        for <linux-riscv@lists.infradead.org>; Thu, 24 Dec 2026 00:58:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1798102731; x=1798707531; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jhFBlAZVXkWdclReQ8ObhXCZpdYfVkHGvZzE3AsRTDI=;
        b=ITU7O5keIxfQN1i1XH3L4ERLrYp6gyQBeGOa9kfri+ast1fX66/Rcmcy+rAyFF42+O
         WW02QqgM3n+jhrH/FUxceYAjMQOmWXjQHYAr0wrBxIZRAmNWvGi2agnP7C6KhzVJTYOu
         qtbcsM0+nfmO0hizE2ilFcHg1s3CpIjj/K/XDTkKgQmLkKZn5t3CANw6VzMM2VCrtqva
         4pD4x3Ug1OW6W61XzxJ1Vv9scTqCZpjkUbrKNQ/NNCPr9BpP9RYlVeNNECGsuFkx8yyF
         hFDWLyAl+RXU4PuISIinU6VtRk0QiADvPQzpH9GaDDZ6NVLOGeeOHukXgUhOLB1+eGUt
         fbyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798102731; x=1798707531;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jhFBlAZVXkWdclReQ8ObhXCZpdYfVkHGvZzE3AsRTDI=;
        b=z0X48yirCwAE8qVHY8H/U5xCgFgq3MuQ5Lerd+KY0O5hI4JFpOSo3vk89ofPFImPPa
         oqVyBJ6QiFi1D6WRahceqJjxhupgAhXQdEL87ta1q/mPWaWvz5kb+oniF8+2p7wFIlYN
         /ZoZ5GxjwnPBB+SKz44TjLzMIRtgDQkg34TQ3yzJsI858CljAjL1c5/75oaPcUvO9mwW
         t3HNv3orgTYFJIJ0jsj3wqYDLN1Cvcke6H/qw1v31RJeT/PaZGrecpAANMjlX7R1XsPX
         EaI+Qj9wcbk+07n0Jwfi/Um10KW+8ceyzLNAu3zCINdOzoaWGE+g2B+qc4cM8UoM9Oz7
         UEKQ==
X-Gm-Message-State: AB4q+uH5/2V9IQTBQN5nEzHV+ovVWByOynEZSTOzOI72aK4o7sQ43ndO
	KuX3WeiR4y1f6aIDxd8H7b5OIcjssUsUYRKq4RCAWqFjq3TBpchUhDJwcSg/jwEh7qLJG87JI5q
	pQi+wrTckXA==
X-Gm-Gg: AZFdTZfQf2vcaW1Oxnn85Dg4PGzqEaUAe1OssYnojTpuRmrsthEChYIq7bC6E3VfTEL
	AkPLLwRjBiRMETecMtDdYUiNAqO3DkV+eQDhwi3GyK3jy7LGef0swssb8psRbCVOuc1sCY+n6rk
	t+w7TfVJWu8gSl+Q6ZuUIbM9q8BXxbeu9/X8KNIgR117aDwnXTcFmTnYv7KX8w1xc0xs+vFph6p
	a3sO9DCt5r9m48gxdKy7RDzVfSgBUfKQB+zx8OOs4wl29kE9aC0n5E2lIsXiOk0sBJZHG13TFDF
	CBBE7oVbMBHc10CR40jWnFz/TdVv8MOlCPATQ+HXnWWlYMaipqEHUsxT3cV+uEhBMe1V13iOb3b
	jNKfPBantMSyPO5M9tgt+A8BKyy9Qu+JCjJ0JDhKU3rBdpSnakV2K28olo2MlI2sSyuEdvvfJbI
	Ada3WxAW+rVuW4qSGHai4dxgnMZgS536d9RY1L5xalgynj8OntAv2LKYuObeSKGPns6Pg3Wxjhm
	LJbl/WcbbIasuwDXJV+HqxTna+dK0U6Sr+6KXwW4tnfc84WpEpLxCXIto1DMuTy/GI1uAola1zB
	TkYwJzB4xxM0i1b/uW/iH5a5YwXZ4DT36nZDHojzAF6K0f17eGo1BZMdWj2I3S14C/M=
X-Received: by 2002:a05:7300:fd13:b0:38a:b66c:f8ef with SMTP id 5a478bee46e88-38b181e8bbbmr14377773eec.2.1798102730601;
        Thu, 24 Dec 2026 00:58:50 -0800 (PST)
Received: from sw07.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366873sm49602768eec.18.2026.12.24.00.58.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:58:50 -0800 (PST)
From: Nylon Chen <nylon.chen@sifive.com>
Date: Thu, 24 Dec 2026 00:58:45 -0800
Subject: [PATCH v3 1/3] riscv: traps: Add support for vector misalignment
 handler
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261224-riscv-vector-misaligned-v3-1-ccfa4e10bff0@sifive.com>
References: <20261224-riscv-vector-misaligned-v3-0-ccfa4e10bff0@sifive.com>
In-Reply-To: <20261224-riscv-vector-misaligned-v3-0-ccfa4e10bff0@sifive.com>
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org, 
 David Laight <david.laight.linux@gmail.com>, 
 Nylon Chen <nylon.chen@sifive.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798102729; l=19633;
 i=nylon.chen@sifive.com; s=20260310; h=from:subject:message-id;
 bh=pQAHWmrnGJxfO/xsZThk4hCVqMb2+VgilXpG5FK+6xU=;
 b=Dlv5+za+fH8Tva1XmUK0/kGLMO0MGcX3xKIb6cmBYasi1DxqPBgyMcz4HLOQqAUI+xbMy+/dt
 rvj/mMnpimIB9T2217Epc6uY2Ax6mPepSmA4iYS15pgRpCzqMEM4PYy
X-Developer-Key: i=nylon.chen@sifive.com; a=ed25519;
 pk=+xtFLLbXfGd50d5UhR9oBzLTh+JLft7T60t3u7YMZPI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_005851_373700_D10BDE3E 
X-CRM114-Status: GOOD (  29.88  )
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
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If the hardware does not support misaligned vector accesses and the
firmware delegates the exception, tasks performing such accesses are
killed with SIGBUS, while scalar accesses are emulated by the kernel.

Add RISCV_EMULATED_VECTOR_UNALIGNED_ACCESS to emulate all forms of
misaligned vector loads and stores issued by userspace. It is disabled by
default because the emulation is extremely slow, and it is independent of
the option probing the access speed.

Misaligned vector accesses issued by the kernel are not emulated, they
are bugs. The only kernel trap still handled is the one deliberately
caused by check_vector_unaligned_access_emulated().

The emulation works on the user's vector state saved in memory, without
holding the vector context, as accessing user memory may sleep. The
instruction may have changed since the trap, so all register accesses are
bounds checked.

As for scalar accesses, honor PR_UNALIGN_SIGBUS and the unaligned-trap
sysctl, and count PERF_COUNT_SW_ALIGNMENT_FAULTS.

With the new option, the per-CPU vector_misaligned_access is also used
when the access speed is selected at build time. Make hwprobe fall back to
the selected speed for CPUs which do not trap, as it did before.

Signed-off-by: Nylon Chen <nylon.chen@sifive.com>
---
 arch/riscv/Kconfig                     |  27 ++-
 arch/riscv/include/asm/vector.h        |   2 +
 arch/riscv/kernel/Makefile             |   1 +
 arch/riscv/kernel/sys_hwprobe.c        |  25 ++-
 arch/riscv/kernel/traps_misaligned.c   |  75 ++++++--
 arch/riscv/kernel/traps_v_misaligned.c | 318 +++++++++++++++++++++++++++++++++
 6 files changed, 420 insertions(+), 28 deletions(-)

diff --git a/arch/riscv/Kconfig b/arch/riscv/Kconfig
index e7891a2a89da..bf3711f575df 100644
--- a/arch/riscv/Kconfig
+++ b/arch/riscv/Kconfig
@@ -968,11 +968,13 @@ config RISCV_SBI_FWFT_DELEGATE_MISALIGNED
 	  kernel emulation of these accesses to firmware emulation.
 
 	  Unfortunately, Linux's emulation is still incomplete. Namely, it
-	  currently does not handle vector instructions and KVM guest accesses.
-	  On platforms where these accesses would have been handled by firmware,
-	  enabling this causes unexpected kernel oopses, userspaces crashes and
-	  KVM guest crashes. If you are sure that these are not a problem for
-	  your platform, you can say Y here, which may improve performance.
+	  currently does not handle KVM guest accesses, and handles vector
+	  instructions only when they are issued by userspace and
+	  RISCV_EMULATED_VECTOR_UNALIGNED_ACCESS is enabled. On platforms
+	  where these accesses would have been handled by firmware, enabling
+	  this causes unexpected kernel oopses, userspaces crashes and KVM
+	  guest crashes. If you are sure that these are not a problem for your
+	  platform, you can say Y here, which may improve performance.
 
 	  Saying N here will not worsen emulation support for unaligned accesses
 	  even in the case where the firmware also has incomplete support. It
@@ -1070,6 +1072,21 @@ config RISCV_EFFICIENT_VECTOR_UNALIGNED_ACCESS
 
 endchoice
 
+config RISCV_EMULATED_VECTOR_UNALIGNED_ACCESS
+	bool "Emulate vector unaligned access where system support is missing"
+	depends on RISCV_ISA_V
+	select RISCV_VECTOR_MISALIGNED
+	help
+	  If misaligned vector loads and stores issued by userspace trap into
+	  the kernel because neither the hardware nor the firmware handles
+	  them, emulate them in software instead of sending SIGBUS to the
+	  task. Only accesses from userspace are emulated; misaligned vector
+	  accesses made by the kernel itself are never fixed up.
+
+	  Emulation is extremely slow, userspace should not rely on it.
+
+	  If you don't know what to do here, say N.
+
 source "arch/riscv/Kconfig.vendor"
 
 endmenu # "Platform type"
diff --git a/arch/riscv/include/asm/vector.h b/arch/riscv/include/asm/vector.h
index cd09f32e1ea3..e72589416eaa 100644
--- a/arch/riscv/include/asm/vector.h
+++ b/arch/riscv/include/asm/vector.h
@@ -51,6 +51,8 @@ void put_cpu_vector_context(void);
 void riscv_v_thread_free(struct task_struct *tsk);
 void __init riscv_v_setup_ctx_cache(void);
 void riscv_v_thread_alloc(struct task_struct *tsk);
+int misaligned_v_ld_emulator(struct pt_regs *regs, unsigned long insn);
+int misaligned_v_st_emulator(struct pt_regs *regs, unsigned long insn);
 void __init update_regset_vector_info(unsigned long size);
 
 static inline u32 riscv_v_flags(void)
diff --git a/arch/riscv/kernel/Makefile b/arch/riscv/kernel/Makefile
index f54c336bf547..01615ae21742 100644
--- a/arch/riscv/kernel/Makefile
+++ b/arch/riscv/kernel/Makefile
@@ -76,6 +76,7 @@ obj-$(CONFIG_MMU) += vdso.o vdso/
 obj-$(CONFIG_RISCV_USER_CFI) += vdso_cfi/
 
 obj-$(CONFIG_RISCV_MISALIGNED)	+= traps_misaligned.o
+obj-$(CONFIG_RISCV_EMULATED_VECTOR_UNALIGNED_ACCESS)	+= traps_v_misaligned.o
 obj-$(CONFIG_RISCV_MISALIGNED)	+= unaligned_access_speed.o
 obj-$(CONFIG_RISCV_PROBE_UNALIGNED_ACCESS)		+= copy-unaligned.o
 obj-$(CONFIG_RISCV_PROBE_VECTOR_UNALIGNED_ACCESS)	+= vec-copy-unaligned.o
diff --git a/arch/riscv/kernel/sys_hwprobe.c b/arch/riscv/kernel/sys_hwprobe.c
index cd7cf272e6e1..b95daf7af362 100644
--- a/arch/riscv/kernel/sys_hwprobe.c
+++ b/arch/riscv/kernel/sys_hwprobe.c
@@ -259,6 +259,18 @@ static u64 hwprobe_misaligned(const struct cpumask *cpus)
 }
 #endif
 
+/* Speed selected at build time, for CPUs whose speed was not measured. */
+static u64 hwprobe_vec_misaligned_default(void)
+{
+	if (IS_ENABLED(CONFIG_RISCV_EFFICIENT_VECTOR_UNALIGNED_ACCESS))
+		return RISCV_HWPROBE_MISALIGNED_VECTOR_FAST;
+
+	if (IS_ENABLED(CONFIG_RISCV_SLOW_VECTOR_UNALIGNED_ACCESS))
+		return RISCV_HWPROBE_MISALIGNED_VECTOR_SLOW;
+
+	return RISCV_HWPROBE_MISALIGNED_VECTOR_UNKNOWN;
+}
+
 #ifdef CONFIG_RISCV_VECTOR_MISALIGNED
 static u64 hwprobe_vec_misaligned(const struct cpumask *cpus)
 {
@@ -267,7 +279,10 @@ static u64 hwprobe_vec_misaligned(const struct cpumask *cpus)
 
 	/* Return if supported or not even if speed wasn't probed */
 	for_each_cpu(cpu, cpus) {
-		int this_perf = per_cpu(vector_misaligned_access, cpu);
+		u64 this_perf = per_cpu(vector_misaligned_access, cpu);
+
+		if (this_perf == RISCV_HWPROBE_MISALIGNED_VECTOR_UNKNOWN)
+			this_perf = hwprobe_vec_misaligned_default();
 
 		if (perf == -1ULL)
 			perf = this_perf;
@@ -286,13 +301,7 @@ static u64 hwprobe_vec_misaligned(const struct cpumask *cpus)
 #else
 static u64 hwprobe_vec_misaligned(const struct cpumask *cpus)
 {
-	if (IS_ENABLED(CONFIG_RISCV_EFFICIENT_VECTOR_UNALIGNED_ACCESS))
-		return RISCV_HWPROBE_MISALIGNED_VECTOR_FAST;
-
-	if (IS_ENABLED(CONFIG_RISCV_SLOW_VECTOR_UNALIGNED_ACCESS))
-		return RISCV_HWPROBE_MISALIGNED_VECTOR_SLOW;
-
-	return RISCV_HWPROBE_MISALIGNED_VECTOR_UNKNOWN;
+	return hwprobe_vec_misaligned_default();
 }
 #endif
 
diff --git a/arch/riscv/kernel/traps_misaligned.c b/arch/riscv/kernel/traps_misaligned.c
index 6e8ae6c66322..656c44ac2436 100644
--- a/arch/riscv/kernel/traps_misaligned.c
+++ b/arch/riscv/kernel/traps_misaligned.c
@@ -191,27 +191,61 @@ union reg_data {
 int unaligned_enabled __read_mostly = 1;	/* Enabled by default */
 
 #ifdef CONFIG_RISCV_VECTOR_MISALIGNED
-static int handle_vector_misaligned_load(struct pt_regs *regs)
+/*
+ * check_vector_unaligned_access_emulated() deliberately issues a misaligned
+ * vector load from the kernel while the state of this CPU is still UNKNOWN.
+ * Record that the access trapped and skip the instruction.
+ */
+static bool handle_vector_misaligned_probe(struct pt_regs *regs, unsigned long insn)
 {
-	unsigned long epc = regs->epc;
-	unsigned long insn;
+	long *mas_ptr = this_cpu_ptr(&vector_misaligned_access);
 
-	if (get_insn(regs, epc, &insn))
-		return -1;
+	if (*mas_ptr != RISCV_HWPROBE_MISALIGNED_VECTOR_UNKNOWN)
+		return false;
+
+	*mas_ptr = RISCV_HWPROBE_MISALIGNED_VECTOR_UNSUPPORTED;
+	regs->epc += INSN_LEN(insn);
 
-	/* Only return 0 when in check_vector_unaligned_access_emulated */
-	if (*this_cpu_ptr(&vector_misaligned_access) == RISCV_HWPROBE_MISALIGNED_VECTOR_UNKNOWN) {
-		*this_cpu_ptr(&vector_misaligned_access) = RISCV_HWPROBE_MISALIGNED_VECTOR_UNSUPPORTED;
-		regs->epc = epc + INSN_LEN(insn);
+	return true;
+}
+
+/* Only misaligned vector accesses from userspace are emulated. */
+static bool vector_misaligned_can_emulate(struct pt_regs *regs)
+{
+	return IS_ENABLED(CONFIG_RISCV_EMULATED_VECTOR_UNALIGNED_ACCESS) &&
+	       has_vector() && user_mode(regs) && unaligned_enabled &&
+	       !(current->thread.align_ctl & PR_UNALIGN_SIGBUS);
+}
+
+static int handle_vector_misaligned_load(struct pt_regs *regs, unsigned long insn)
+{
+	if (!user_mode(regs) && handle_vector_misaligned_probe(regs, insn))
 		return 0;
-	}
 
-	/* If vector instruction we don't emulate it yet */
-	regs->epc = epc;
-	return -1;
+	perf_sw_event(PERF_COUNT_SW_ALIGNMENT_FAULTS, 1, regs, regs->badaddr);
+
+	if (!vector_misaligned_can_emulate(regs))
+		return -1;
+
+	return misaligned_v_ld_emulator(regs, insn);
+}
+
+static int handle_vector_misaligned_store(struct pt_regs *regs, unsigned long insn)
+{
+	perf_sw_event(PERF_COUNT_SW_ALIGNMENT_FAULTS, 1, regs, regs->badaddr);
+
+	if (!vector_misaligned_can_emulate(regs))
+		return -1;
+
+	return misaligned_v_st_emulator(regs, insn);
 }
 #else
-static int handle_vector_misaligned_load(struct pt_regs *regs)
+static int handle_vector_misaligned_load(struct pt_regs *regs, unsigned long insn)
+{
+	return -1;
+}
+
+static int handle_vector_misaligned_store(struct pt_regs *regs, unsigned long insn)
 {
 	return -1;
 }
@@ -434,7 +468,7 @@ int handle_misaligned_load(struct pt_regs *regs)
 			return -1;
 
 		if (insn_is_vector(insn))
-			return handle_vector_misaligned_load(regs);
+			return handle_vector_misaligned_load(regs, insn);
 	}
 
 	if (IS_ENABLED(CONFIG_RISCV_SCALAR_MISALIGNED))
@@ -445,6 +479,17 @@ int handle_misaligned_load(struct pt_regs *regs)
 
 int handle_misaligned_store(struct pt_regs *regs)
 {
+	unsigned long epc = regs->epc;
+	unsigned long insn;
+
+	if (IS_ENABLED(CONFIG_RISCV_VECTOR_MISALIGNED)) {
+		if (get_insn(regs, epc, &insn))
+			return -1;
+
+		if (insn_is_vector(insn))
+			return handle_vector_misaligned_store(regs, insn);
+	}
+
 	if (IS_ENABLED(CONFIG_RISCV_SCALAR_MISALIGNED))
 		return handle_scalar_misaligned_store(regs);
 
diff --git a/arch/riscv/kernel/traps_v_misaligned.c b/arch/riscv/kernel/traps_v_misaligned.c
new file mode 100644
index 000000000000..85e6eb3c90c9
--- /dev/null
+++ b/arch/riscv/kernel/traps_v_misaligned.c
@@ -0,0 +1,318 @@
+// SPDX-License-Identifier: BSD-2-Clause
+/*
+ *
+ * Copyright (c) 2025 SiFive Inc.
+ *
+ * Authors:
+ *   Nylon Chen <nylon.chen@sifive.com>
+ *   Zong Li <zong.li@sifive.com>
+ */
+
+#include <linux/bitfield.h>
+#include <linux/errno.h>
+#include <linux/log2.h>
+#include <linux/sched.h>
+#include <linux/string.h>
+#include <linux/uaccess.h>
+
+#include <asm/csr.h>
+#include <asm/insn.h>
+#include <asm/ptrace.h>
+#include <asm/vector.h>
+
+/* Fields of the vector load/store instructions */
+#define V_VD(insn)		RV_X(insn, 7, 5)
+#define V_WIDTH(insn)		RV_X(insn, 12, 3)
+#define V_RS1(insn)		RV_X(insn, 15, 5)
+#define V_RS2(insn)		RV_X(insn, 20, 5)
+#define V_VS2(insn)		RV_X(insn, 20, 5)
+#define V_UMOP(insn)		RV_X(insn, 20, 5)
+#define V_VM(insn)		RV_X(insn, 25, 1)
+#define V_MOP(insn)		RV_X(insn, 26, 2)
+#define V_MEW(insn)		RV_X(insn, 28, 1)
+#define V_NF(insn)		RV_X(insn, 29, 3)
+
+#define V_MOP_UNIT_STRIDE	0
+#define V_MOP_INDEXED_UNORDERED	1
+#define V_MOP_STRIDED		2
+#define V_MOP_INDEXED_ORDERED	3
+
+/* lumop/sumop, only for V_MOP_UNIT_STRIDE */
+#define V_UMOP_NORMAL		0
+#define V_UMOP_WHOLE_REG	8
+#define V_UMOP_FAULT_ONLY_FIRST	16
+
+/*
+ * VLEN_MAX defines the maximum vector length supported by the emulator.
+ * The mask array size must be at least VLEN_MAX / 8 bytes to hold v0 mask.
+ * Current hardware implementations typically have VLEN of 128-1024 bits.
+ * We use 4096 bits (512 bytes) as a reasonable upper bound that covers
+ * known implementations while keeping stack usage manageable.
+ */
+#define VLEN_MAX 4096
+
+struct v_ldst {
+	ulong base;		/* rs1 */
+	ulong stride;		/* bytes between elements, unless indexed */
+	ulong vl;		/* number of elements */
+	ulong vlenb;
+	ulong vd;		/* first data register */
+	ulong vs2;		/* first index register, if indexed */
+	ulong len;		/* bytes per data element */
+	ulong index_len;	/* bytes per index element, if indexed */
+	ulong nf;		/* fields per segment */
+	ulong emul;		/* registers per field */
+	bool indexed;
+	bool fault_only_first;
+	bool masked;
+	u8 mask[VLEN_MAX / 8];
+};
+
+/* The slot of x0 in pt_regs holds epc, so x0 must be special-cased. */
+static ulong get_gpr(struct pt_regs *regs, ulong reg)
+{
+	return reg ? ((ulong *)regs)[reg] : 0;
+}
+
+/*
+ * save_user_vstate - Move the user's vector state from hardware to memory.
+ *
+ * The emulators only work on the saved state, which is loaded back to hardware
+ * on return to userspace. Do not hold on to the vector context meanwhile, as
+ * accessing user memory may sleep.
+ */
+static void save_user_vstate(struct pt_regs *regs)
+{
+	get_cpu_vector_context();
+	riscv_v_vstate_save(&current->thread.vstate, regs);
+	riscv_v_vstate_set_restore(current, regs);
+	put_cpu_vector_context();
+}
+
+/*
+ * vreg_ptr - Locate bytes of a vector register in the saved user context.
+ *
+ * Registers are accessed in current->thread.vstate.datap, see
+ * save_user_vstate().
+ *
+ * The instruction is read back from user memory after the trap, so it may not
+ * be the one the hardware decoded. Never trust it to stay within v0-v31.
+ */
+static u8 *vreg_ptr(ulong vlenb, ulong which, ulong pos, ulong size)
+{
+	u8 *vdata = current->thread.vstate.datap;
+	ulong offset = which * vlenb + pos;
+
+	if (!vdata || offset + size > 32 * vlenb)
+		return NULL;
+
+	return vdata + offset;
+}
+
+/* set_vreg - Write bytes into a vector register at a specific position. */
+static bool set_vreg(ulong vlenb, ulong which, ulong pos, ulong size,
+		     const u8 *bytes)
+{
+	u8 *reg = vreg_ptr(vlenb, which, pos, size);
+
+	if (!reg)
+		return false;
+
+	memcpy(reg, bytes, size);
+	return true;
+}
+
+/* get_vreg - Read bytes from a vector register at a specific position. */
+static bool get_vreg(ulong vlenb, ulong which, ulong pos, ulong size, void *bytes)
+{
+	const u8 *reg = vreg_ptr(vlenb, which, pos, size);
+
+	if (!reg)
+		return false;
+
+	memcpy(bytes, reg, size);
+	return true;
+}
+
+/*
+ * decode_v_ldst - Decode a vector load/store and fetch its operands.
+ *
+ * Return false if @insn is not a valid vector memory access with major opcode
+ * @opcode, or cannot be emulated.
+ */
+static bool decode_v_ldst(struct pt_regs *regs, ulong insn, ulong opcode,
+			  struct v_ldst *op)
+{
+	struct __riscv_v_ext_state *vstate = &current->thread.vstate;
+	ulong vsew = FIELD_GET(VTYPE_VSEW, vstate->vtype);
+	ulong vlmul = FIELD_GET(VTYPE_VLMUL, vstate->vtype);
+	ulong eew = V_WIDTH(insn) & 3;		/* log2 of the encoded bytes */
+
+	if ((insn & __INSN_OPCODE_MASK) != opcode || V_MEW(insn))
+		return false;
+
+	/* Elements are at most 64 bits, the callers size their buffers for that */
+	if (vsew > 3)
+		return false;
+
+	op->base = get_gpr(regs, V_RS1(insn));
+	op->vl = vstate->vl;
+	op->vlenb = vstate->vlenb;
+	op->vd = V_VD(insn);
+	op->vs2 = V_VS2(insn);
+	op->len = 1UL << eew;
+	op->nf = V_NF(insn) + 1;
+	op->masked = !V_VM(insn);
+	op->indexed = false;
+	op->fault_only_first = false;
+
+	/* EMUL = EEW / SEW * LMUL, a fractional EMUL takes a full register */
+	vlmul = (vlmul + eew - vsew) & 7;
+
+	switch (V_MOP(insn)) {
+	case V_MOP_UNIT_STRIDE:
+		switch (V_UMOP(insn)) {
+		case V_UMOP_NORMAL:
+			break;
+		case V_UMOP_FAULT_ONLY_FIRST:
+			if (opcode != RVV_OPCODE_VL)
+				return false;
+			op->fault_only_first = true;
+			break;
+		case V_UMOP_WHOLE_REG:
+			/* nf is the number of registers, vl is ignored */
+			if (op->masked || !is_power_of_2(op->nf))
+				return false;
+			op->vl = (op->nf * op->vlenb) >> eew;
+			op->nf = 1;
+			break;
+		default:
+			return false;
+		}
+		op->stride = op->nf * op->len;
+		break;
+	case V_MOP_STRIDED:
+		op->stride = get_gpr(regs, V_RS2(insn));
+		break;
+	case V_MOP_INDEXED_UNORDERED:
+	case V_MOP_INDEXED_ORDERED:
+		/* The encoded width is that of the index, data uses SEW and LMUL */
+		op->indexed = true;
+		op->index_len = op->len;
+		op->len = 1UL << vsew;
+		vlmul = FIELD_GET(VTYPE_VLMUL, vstate->vtype);
+		break;
+	}
+
+	op->emul = vlmul & 4 ? 1 : 1UL << vlmul;
+
+	/* No instruction operates on more than 8 * vlenb elements. */
+	if (op->vlenb > sizeof(op->mask) || op->vl > 8 * op->vlenb)
+		return false;
+
+	return !op->masked || get_vreg(op->vlenb, 0, 0, op->vlenb, op->mask);
+}
+
+static bool element_is_active(const struct v_ldst *op, ulong i)
+{
+	return !op->masked || ((op->mask[i / 8] >> (i % 8)) & 1);
+}
+
+static bool element_addr(const struct v_ldst *op, ulong i, ulong *addr)
+{
+	u64 index = 0;
+
+	if (!op->indexed) {
+		*addr = op->base + i * op->stride;
+		return true;
+	}
+
+	if (!get_vreg(op->vlenb, op->vs2, i * op->index_len, op->index_len, &index))
+		return false;
+
+	*addr = op->base + index;
+	return true;
+}
+
+int misaligned_v_ld_emulator(struct pt_regs *regs, unsigned long insn)
+{
+	struct __riscv_v_ext_state *vstate = &current->thread.vstate;
+	u8 bytes[8 * sizeof(u64)];
+	struct v_ldst op;
+	ulong addr;
+
+	save_user_vstate(regs);
+
+	if (!decode_v_ldst(regs, insn, RVV_OPCODE_VL, &op))
+		return -EINVAL;
+
+	for (ulong i = vstate->vstart; i < op.vl; i++) {
+		if (!element_is_active(&op, i))
+			continue;
+
+		if (!element_addr(&op, i, &addr))
+			return -EINVAL;
+
+		vstate->vstart = i;
+
+		if (copy_from_user(bytes, (u8 __user *)addr, op.nf * op.len)) {
+			/*
+			 * Past element 0, a fault-only-first load trims vl to
+			 * the elements loaded so far instead of raising the
+			 * fault.
+			 */
+			if (!op.fault_only_first || i == 0)
+				return -EFAULT;
+			vstate->vl = i;
+			break;
+		}
+
+		for (ulong seg = 0; seg < op.nf; seg++) {
+			if (!set_vreg(op.vlenb, op.vd + seg * op.emul, i * op.len,
+				      op.len, &bytes[seg * op.len]))
+				return -EINVAL;
+		}
+	}
+
+	vstate->vstart = 0;
+	regs->epc += INSN_LEN(insn);
+
+	return 0;
+}
+
+int misaligned_v_st_emulator(struct pt_regs *regs, unsigned long insn)
+{
+	struct __riscv_v_ext_state *vstate = &current->thread.vstate;
+	u8 bytes[8 * sizeof(u64)];
+	struct v_ldst op;
+	ulong addr;
+
+	save_user_vstate(regs);
+
+	if (!decode_v_ldst(regs, insn, RVV_OPCODE_VS, &op))
+		return -EINVAL;
+
+	for (ulong i = vstate->vstart; i < op.vl; i++) {
+		if (!element_is_active(&op, i))
+			continue;
+
+		if (!element_addr(&op, i, &addr))
+			return -EINVAL;
+
+		for (ulong seg = 0; seg < op.nf; seg++) {
+			if (!get_vreg(op.vlenb, op.vd + seg * op.emul, i * op.len,
+				      op.len, &bytes[seg * op.len]))
+				return -EINVAL;
+		}
+
+		vstate->vstart = i;
+
+		if (copy_to_user((u8 __user *)addr, bytes, op.nf * op.len))
+			return -EFAULT;
+	}
+
+	vstate->vstart = 0;
+	regs->epc += INSN_LEN(insn);
+
+	return 0;
+}

-- 
2.43.7


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
