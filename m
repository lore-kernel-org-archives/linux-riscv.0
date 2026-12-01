Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74E06606A335
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 10:24:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y2f/heKQ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=kBJPukcI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Nnbo5SkMxfLzpohcnVw41GdRNNKTR7QgJkdIyePWFF4=; b=y2f/heKQfdAfJ3+817mthcOe/J
	pq/e5jFeAN469xVeb5gjJ5ekBGCzBN7UaLjy0d0NMJQqtJggwQGYjhEpFAcUZlLqv2QbjfBOunJCI
	RkkgO13k0w31xpgAnqwfhpDqcCkWYQHrvWPZu3QhE5r6PAFBhayJGsINQFBHbvbsntTU3iZijRkJ8
	O7GjXWrig3O/x1TsYRr3XpsZcQ/JbkNCwhk5NgO5t6yL6Ytv/oJ2FTYB79p9FQd8nnenFhhLrNQ7Q
	2LPxufSU9Xru4nWpn//N7F0b45eDE/LcRa0HzubhMMOaLFvL66H/3GMGrLF+lEj0Y1AgjCDzo9cBc
	YKaZLdEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYL2B-00000007MNC-3Hzi;
	Tue, 01 Dec 2026 10:24:27 +0000
Received: from out28-101.mail.aliyun.com ([115.124.28.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYL26-00000007MJK-1Dwk
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 10:24:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1796120659; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=oFOzqTxQoYPcFUt4qD9tifyKMV7RHaGbwhdUcbK4kUM=;
	b=kBJPukcITO6mgHrjl5YstJQ0UDUmr0CxFEWq3tXL2+XqMRWmIusddsXRv8XARjB/MuwwCqbW/paj5qKg4HTerekKhzoLqgwY/g/F7XiKAQ1aI9CPee/6gWr+bvWETijoQ/PfSoPE8xMf6mrbbHQLuHZ3DBe9FZkLPpYN338KiNg=
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.4588145|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0966345-0.0345618-0.868804;FP=13682532771564344802|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034184;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=19;RT=19;SR=0;TI=SMTPD_---.kE4ydGK_1796120657;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kE4ydGK_1796120657 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 01 Dec 2026 18:24:18 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: Andy Lutomirski <luto@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	x86@kernel.org
Cc: Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Arnd Bergmann <arnd@arndb.de>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-arch@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 4/5] riscv: Drop redundant internal header includes from the vDSO sources
Date: Tue,  1 Dec 2026 18:24:09 +0800
Message-ID: <20261201102410.44071-5-fangxy@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261201102410.44071-1-fangxy@xiaopeng.com>
References: <20261201102410.44071-1-fangxy@xiaopeng.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_022423_959899_D28CC5FB 
X-CRM114-Status: UNSURE (   8.53  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With the sanctioned headers providing all types through <vdso/types.h>,
the direct includes of internal headers in the riscv vDSO sources are
dead weight: they are the only thing keeping the <linux/types.h> ->
<asm/...> -> bitsperlong chain alive inside these vDSO translation
units.

The vDSO Makefile already force-includes the sanctioned headers
(c-gettimeofday-y / c-getrandom-y), so the same code shape as the
include-free arm64 vDSO sources can be used here.  <linux/time.h> in
vgettimeofday.c is redundant for the same reason: struct
__kernel_timespec and friends reach the file through the same chain.

hwprobe.c is left untouched: it still needs <linux/string.h> from the
internal chain, a separate cleanup.

Signed-off-by: Fang Xieyan <fangxy@xiaopeng.com>
---
Build-tested at the series tip (this patch and patch 5 both applied):
riscv64 defconfig cross-build (clang --target=riscv64-linux-gnu)
completes with 0 errors and still produces
arch/riscv/kernel/vdso/vdso.so(.dbg); the riscv sources are identical
between this commit and the tested tip.

 arch/riscv/kernel/vdso/getrandom.c     | 1 -
 arch/riscv/kernel/vdso/vgettimeofday.c | 2 --
 2 files changed, 3 deletions(-)

diff --git a/arch/riscv/kernel/vdso/getrandom.c b/arch/riscv/kernel/vdso/getrandom.c
index f21922e8cebd..6524e918c494 100644
--- a/arch/riscv/kernel/vdso/getrandom.c
+++ b/arch/riscv/kernel/vdso/getrandom.c
@@ -2,7 +2,6 @@
 /*
  * Copyright (C) 2025 Xi Ruoyao <xry111@xry111.site>. All Rights Reserved.
  */
-#include <linux/types.h>
 
 ssize_t __vdso_getrandom(void *buffer, size_t len, unsigned int flags, void *opaque_state, size_t opaque_len)
 {
diff --git a/arch/riscv/kernel/vdso/vgettimeofday.c b/arch/riscv/kernel/vdso/vgettimeofday.c
index b35057802584..57bd32c5bf2b 100644
--- a/arch/riscv/kernel/vdso/vgettimeofday.c
+++ b/arch/riscv/kernel/vdso/vgettimeofday.c
@@ -6,8 +6,6 @@
  * Copyright (C) 2020 SiFive
  */
 
-#include <linux/time.h>
-#include <linux/types.h>
 #include <vdso/gettime.h>
 
 int __vdso_clock_gettime(clockid_t clock, struct __kernel_timespec *ts)
-- 
2.50.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
