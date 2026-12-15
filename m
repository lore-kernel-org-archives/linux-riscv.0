Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 489C8606A31F
	for <linux-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 05:24:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BJlA9VvV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=cBpaPhrF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=kFsOymFNikz0stlZ/ZSvGwWVXkRLVZuP249iYHiPpKE=; b=BJlA9VvVOU6iDNndNwl3a6HI3M
	wX0E0VmNYzh62vZ2jaZ9quPkggyHG9FWlL09iWRjlmUpfZG1yww8V5tWPrtTqUC9x/ZHCbjm/vIWf
	DptyXAYmv/iOn6NcWMrolHq0N+jtL+1rilyQHVx/KLYPEpHWvUrAvvXpagibRRo7L7LZ4xzGtxeI9
	fPWkR0MddXyoVWcOE7WrW9ESbwhe/B0qJJoCNIsesh1kkEwadrngaBjHuZaCSjmaY171W7NEx4cX7
	HcUHryESRMHBG9R4zDzhsmovVvYwP2GB+0MmfGx2hy08ZoDOnGA4ciw6W17TnihWBR00xNQcpgUfX
	8/ExkoeA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdL0w-00000009f7b-2Vpk;
	Tue, 15 Dec 2026 05:23:50 +0000
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdL0t-00000009f73-3CCG
	for linux-riscv@lists.infradead.org;
	Tue, 15 Dec 2026 05:23:49 +0000
Received: by mail-dy1-x132c.google.com with SMTP id 5a478bee46e88-386bd881d39so685793eec.1
        for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 21:23:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797312226; x=1797917026; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JprgQ1QO6V/NOxu/i1wQZa9Ehc3uCVIccawO2y7RoW4=;
        b=cBpaPhrFacG0vcMvXr8BVNtM0t6rGjJWud53YhOjYwfT9HxLFXSv3bzRhzx3mF8pC6
         WEJ3KFQF3hOeD0RgU7oGswuV56+5N3I/bQcGKQtbqoNvef338mxIHkzftzYrz/MkoWQ9
         wXC+eE+37Az3rlgbszwE82RkusyVkV9NAU0J3xfgrfbPoZw4tfUoIxZ6vAi6S4CG/E9h
         YelR1gck+QLQMc18YorxtdmjfhtqfD1oPVHOoYZH4rP7KJ0Wc0YHpzYKDAZFTnfv7dFL
         YvDaATKMRvn7VXYV35Rl9hX8UiCoNTg2Qvw/hTpaD5bM40/hN74xE3c4uczmK56c51zj
         EBhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797312226; x=1797917026;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=JprgQ1QO6V/NOxu/i1wQZa9Ehc3uCVIccawO2y7RoW4=;
        b=teViVgoj6eAiyWppVSvJk3uhEtycz0PwCQuIFa2JiX7z4yajuzXiigKC28n5kwYkjm
         rYu7qBERkmFSRzwD2DnfdhzW85eHmRnVnM+Oc8WpTaK1uptLiNlwa+uxiPNrC5qYZ3XL
         7qOB9dVBJso8x2dgiS6uw8I+pCE/6uOnEUfO1b5N3oNw49vPEOluzdFpgy3ZtZbWXrsG
         8hnaWbsFRbUYCAR3ywtyVg5QodSRcx+dNX4AQdBEgoG9o373bbXVNUB6mwM01HexwBGl
         xSJp6JmqCGyhWww59vyu5HrvX+CBwsYEfpaUqZieuA2tqy2u48V81lbnNWh1K58lk3Lk
         x0xg==
X-Forwarded-Encrypted: i=1; AL+hErEor+rLGRd4PJZe0JgdNQ8CYEBQpfdlUIzvVz6PpEkrSdCmWEWfbVPHYSLXuR4sV/vLQ5G4HruXVvJdzQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uEgg+RV2eUs4wgwpp1xJnbtvOiB7KRjmpZm63o+r6fOto56MUIS
	8P4vyy6qAIVL/ZjP3FX842t9r8FLwHapTMW9uu9RxYLNG8go5e68tVlPRPxGyxIwftw=
X-Gm-Gg: AZFdTZcnE9WvF2Pl/jxvMazfC6utfAUUW2SnT7q3NRpzYr241m1rOOhfm9bYbqNoduB
	MrF+xcI7cq4JTkZTeCDg20xdwa3bKqBi9/eVFyVpTINeFhAKPhqrUmwbdaX6DXUgONw1bcii8qR
	lpWQu3i237Op8YTgjR0AqK2Peq5iavLqPNf34dDkjabd52bKVBBw3Q69Q94u8QbdMd3ZvBnaog8
	nzZPn+blMwPO6g7yBKJGIaz6xiG1qvDmaEkiOiXfwGpMiFVFTJIIKmBjnVj9aOZL3wLpDEYn1eN
	hhCKzThC4V+hmfxkMtQWJjL0QD04rJkL8xsBp7zA3f5csoGU+9E5J6JolTudqL1t8z/AZUuRzPt
	ren3o4QXNGfaNtjhivLRszdk4gvbZ1/dE9X4mjMJOQ1xwre0OZt+SLIMPsm1r9ikD9K2ceRvLdW
	q2mLoKcSNKPQk4PJNbhUv9RQlEvKsTzK1C72HQWEAtH5sS63hpwZn3ecYF2ROWBQoRtr/d2JOca
	lRTZIi4Ruyjl/5HOeTs46xJuT9+/Gk3XhKk2Ys8/5QNBhdgSjwA4heCn/y3rQB7He57LNwDT7PK
	rC75lhIAg8lqo2RiYYciVD67s627kfHyDnYcXYhCG6Nou4obibjBkJyqBiORSfYdvqOWjCE=
X-Received: by 2002:a05:7300:2d07:b0:386:a915:8b97 with SMTP id 5a478bee46e88-389fc953553mr10654417eec.27.1797312226347;
        Mon, 14 Dec 2026 21:23:46 -0800 (PST)
Received: from sw07.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3a2d9sm2064379eec.19.2026.12.14.21.23.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 21:23:45 -0800 (PST)
From: Yong-Xuan Wang <yongxuan.wang@sifive.com>
Date: Mon, 14 Dec 2026 21:23:43 -0800
Subject: [PATCH] riscv: use Zawrs to implement TIF_POLLING_NRFLAG for idle
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261214-zawrs-idle-v1-1-d242983a42ff@sifive.com>
X-B4-Tracking: v=1; b=H4sIAN7OIGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0MT3arE8qJioGBOqm6ahVFKmmlyaqqFsZkSUENBUWpaZgXYsOhYCL+
 4NCkrNbkEZIJSbS0AMxOG4W4AAAA=
X-Change-ID: 20261214-zawrs-idle-f82df5cee836
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Anup Patel <anup@brainfault.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Christian Loehle <christian.loehle@arm.com>
Cc: greentime.hu@sifive.com, vincent.chen@sifive.com, zong.li@sifive.com, 
 linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, Yong-Xuan Wang <yongxuan.wang@sifive.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797312225; l=3900;
 i=yongxuan.wang@sifive.com; s=20260424; h=from:subject:message-id;
 bh=hFg0N/yt5n4hEAyBXUHtsI21vuDxjXjeg4FDEdMHUFQ=;
 b=i0uAKgfDqFLBFO8gy35WCChxCa/cu9DLkExQLedkGo04wN8mzShfV5nNpahOJjxzYHrYQoNu2
 XMRSTd3Q7u0CZsp6+X7Qc8LRHnVJk77i1afHX8jYk9tIi6P+eXlafEx
X-Developer-Key: i=yongxuan.wang@sifive.com; a=ed25519;
 pk=+8NCHB1ZJvZthQAmZspOAaqjo+/snaW8mFSiDx45HxY=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_212347_822526_771F47D8 
X-CRM114-Status: GOOD (  14.02  )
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A CPU sitting in cpu_do_idle() currently always needs a real IPI to be
woken up for rescheduling, even when the only thing that changed is
TIF_NEED_RESCHED being set by a remote CPU.

Use Zawrs (LR + WRS.NTO) as a MONITOR/MWAIT-like primitive: take a
reservation on thread_info->flags and sleep on WRS.NTO until it is
invalidated by a write or a pending interrupt. Combined with
TIF_POLLING_NRFLAG, this lets set_nr_if_polling() skip the IPI and
just set TIF_NEED_RESCHED directly.

Falls back to plain WFI when Zawrs isn't available, either because
CONFIG_RISCV_ISA_ZAWRS is disabled or the hart doesn't implement it.

Signed-off-by: Yong-Xuan Wang <yongxuan.wang@sifive.com>
---
base-commit: 52318cf0fa6e095371c3a93715fb7634ce71ac46
---
 arch/riscv/include/asm/cpuidle.h     | 49 +++++++++++++++++++++++++++++++++++-
 arch/riscv/include/asm/thread_info.h |  3 +++
 drivers/cpuidle/cpuidle-riscv-sbi.c  | 11 ++++++--
 3 files changed, 60 insertions(+), 3 deletions(-)

diff --git a/arch/riscv/include/asm/cpuidle.h b/arch/riscv/include/asm/cpuidle.h
index 71fdc607d4bc..f4b64f51930c 100644
--- a/arch/riscv/include/asm/cpuidle.h
+++ b/arch/riscv/include/asm/cpuidle.h
@@ -10,7 +10,43 @@
 #include <asm/barrier.h>
 #include <asm/processor.h>
 
-static inline void cpu_do_idle(void)
+static inline void riscv_zawrs_idle(void)
+{
+	if (!current_set_polling_and_test()) {
+		unsigned long *flags = &current_thread_info()->flags;
+		unsigned long tmp;
+		/*
+		 * Add mb() here to ensure that all
+		 * IO/MEM accesses are completed prior
+		 * to entering idle state.
+		 */
+		mb();
+
+#ifdef CONFIG_32BIT
+		asm volatile(
+		"	lr.w	%0, %1\n"
+		"	and	%0, %0, %2\n"
+		"	bnez	%0, 1f\n"
+			ZAWRS_WRS_NTO "\n"
+		"1:"
+		: "=&r" (tmp), "+A" (*(u32 *)flags)
+		: "r" (_TIF_NEED_RESCHED)
+		: "memory");
+#else
+		asm volatile(
+		"	lr.d	%0, %1\n"
+		"	and	%0, %0, %2\n"
+		"	bnez	%0, 1f\n"
+			ZAWRS_WRS_NTO "\n"
+		"1:"
+		: "=&r" (tmp), "+A" (*(u64 *)flags)
+		: "r" (_TIF_NEED_RESCHED)
+		: "memory");
+#endif
+	}
+}
+
+static inline void riscv_wfi_idle(void)
 {
 	/*
 	 * Add mb() here to ensure that all
@@ -21,4 +57,15 @@ static inline void cpu_do_idle(void)
 	wait_for_interrupt();
 }
 
+static inline void cpu_do_idle(void)
+{
+	if (IS_ENABLED(CONFIG_RISCV_ISA_ZAWRS) &&
+	    riscv_has_extension_likely(RISCV_ISA_EXT_ZAWRS)) {
+		riscv_zawrs_idle();
+		return;
+	}
+
+	riscv_wfi_idle();
+}
+
 #endif
diff --git a/arch/riscv/include/asm/thread_info.h b/arch/riscv/include/asm/thread_info.h
index 55019fdfa9ec..21551379a9db 100644
--- a/arch/riscv/include/asm/thread_info.h
+++ b/arch/riscv/include/asm/thread_info.h
@@ -116,6 +116,9 @@ int arch_dup_task_struct(struct task_struct *dst, struct task_struct *src);
  */
 #define HAVE_TIF_NEED_RESCHED_LAZY
 #define HAVE_TIF_RESTORE_SIGMASK
+#ifdef CONFIG_RISCV_ISA_ZAWRS
+#define HAVE_TIF_POLLING_NRFLAG
+#endif
 
 #include <asm-generic/thread_info_tif.h>
 
diff --git a/drivers/cpuidle/cpuidle-riscv-sbi.c b/drivers/cpuidle/cpuidle-riscv-sbi.c
index a13e90bb43bd..6574007a0bec 100644
--- a/drivers/cpuidle/cpuidle-riscv-sbi.c
+++ b/drivers/cpuidle/cpuidle-riscv-sbi.c
@@ -304,8 +304,15 @@ static int sbi_cpuidle_init_cpu(struct device *dev, int cpu)
 	drv->states[0].exit_latency = 1;
 	drv->states[0].target_residency = 1;
 	drv->states[0].power_usage = UINT_MAX;
-	strscpy(drv->states[0].name, "WFI");
-	strscpy(drv->states[0].desc, "RISC-V WFI");
+
+	if (IS_ENABLED(CONFIG_RISCV_ISA_ZAWRS) &&
+	    riscv_has_extension_likely(RISCV_ISA_EXT_ZAWRS)) {
+		strscpy(drv->states[0].name, "WRS.NTO");
+		strscpy(drv->states[0].desc, "RISC-V ZAWRS idle");
+	} else {
+		strscpy(drv->states[0].name, "WFI");
+		strscpy(drv->states[0].desc, "RISC-V WFI");
+	}
 
 	/*
 	 * If no DT idle states are detected (ret == 0) let the driver




_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
