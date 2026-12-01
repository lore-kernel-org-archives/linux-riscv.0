Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E94B606A331
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 10:24:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=frYrr/aF;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=UndJp2K3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FI0DxJEwYSddqnWtbhrZTtcX9VzYdzqf1cIVHf/rHME=; b=frYrr/aFF8sZNn/CRt/O2CtmZQ
	f8q+d14L9kQKXBdgu+1vubjMdXDLwYTncFRP48QbQ1d6zTEpvGanWyvYhuJQ7yAJriYx/t+6II1EF
	MicOUc5EIeYXOYRihk49rC2b/O+0H6vih2LZSluD4CrBk1s0E6msk09I2ONCTVWzgXcJ9mXpgo9fZ
	5/B8UhfP691bv2effzGMwD+WfQ/lhjimzuSGa+xrFWgKjYFfw+0HWNMEXwp6KK6t6PdVT9RzTocjz
	uRfzv7bOLnxvOBO0s4ympT/8oe899mUjKlPEs3l0RyN2zA47HrN0GqQcn0wLvjvZjE/BGklEPXHgG
	jUr/Yoxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYL2B-00000007MMq-2hMw;
	Tue, 01 Dec 2026 10:24:27 +0000
Received: from out28-171.mail.aliyun.com ([115.124.28.171])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYL24-00000007MJG-3VrK
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 10:24:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1796120658; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=qBlx7FNVVyLx1rHmXqg2VZ/2bFnQEPeikCLRg5TzRkM=;
	b=UndJp2K38ecaLxj3z2bg6qz7TVSIEFZ2l3BcudvHzjsddBRzynuNTJBi2YtJlyUbPpPgWbyMWZS4BsMlVARTLumi7th7r4TQei3hOs+EmD3OjjAhWeKJ4FQcIo0yPzAv5p6qDI6SzvYhdkjSnZvXtuZm/OrE3baglfLn38YwoX4=
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.04540095|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0399601-0.00240619-0.957634;FP=18366310610108016554|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037006180;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=19;RT=19;SR=0;TI=SMTPD_---.kE4ydF3_1796120656;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kE4ydF3_1796120656 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 01 Dec 2026 18:24:17 +0800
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
Subject: [RFC PATCH 3/5] vdso: Switch the sanctioned headers to vdso/types.h
Date: Tue,  1 Dec 2026 18:24:08 +0800
Message-ID: <20261201102410.44071-4-fangxy@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261201102410.44071-1-fangxy@xiaopeng.com>
References: <20261201102410.44071-1-fangxy@xiaopeng.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_022423_924342_ABB91A5A 
X-CRM114-Status: GOOD (  12.58  )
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

Now that <vdso/types.h> provides the sanitized UAPI type subset and the
x86 side no longer carries redundant includes that would clash, convert
the sanctioned include/vdso headers to take their types from it:

  datapage.h:  <linux/types.h>  -> <vdso/types.h>, drop <uapi/linux/time.h>
  gettime.h:   <linux/types.h>  -> <vdso/types.h>
  getrandom.h: <linux/types.h>  -> <vdso/types.h>
  time.h:      <uapi/linux/types.h> -> <vdso/types.h>
  auxclock.h:  <uapi/linux/time.h>, <uapi/linux/types.h> -> <vdso/types.h>

This removes the direct dependency of the sanctioned headers on
kernel-internal and UAPI type headers, so vDSO code compiled against
them no longer reaches include/asm-generic/bitsperlong.h through the
type headers.

Note the vDSO build still reaches <linux/types.h> indirectly through
unrelated kernel-header paths (e.g. asm/msr.h -> linux/percpu.h ->
linux/time64.h on x86); breaking those remaining chains is left for
follow-up work.

Signed-off-by: Fang Xieyan <fangxy@xiaopeng.com>
---
Build-tested at this commit: x86_64 defconfig (CONFIG_IA32_EMULATION=y,
CONFIG_X86_X32_ABI=y) builds bzImage with 0 errors producing
vdso32.so.dbg, vdso64.so.dbg and vdsox32.so.dbg, and the arm64
defconfig cross-build (aarch64-linux-gnu-gcc) builds Image with 0
errors producing vdso.so/vdso.so.dbg.  arm, riscv, loongarch and s390
also build cleanly with the full series; the mips and powerpc vDSO
objects build cleanly too (their full-tree failures reproduce
identically on the unpatched baseline with the same clang toolchain
limitations).

A compiler -H trace confirms include/vdso/types.h is self-contained and
that the sanctioned headers no longer include <linux/types.h> or the
UAPI time headers directly. The remaining linux/types.h / asm-generic/
bitsperlong.h inclusions reach the vDSO build through unrelated
kernel-header paths (e.g. asm/msr.h -> linux/percpu.h -> linux/time64.h)
and are left for follow-up work, as noted above.

Series based on v7.4-rc5 (fe6ff8d5d675).  The per-commit build results
above were collected on v7.4-rc4; none of the fifteen files this series
touches changed between the two tags, and rebuilding the x86 vDSO on
this base yields byte-identical vdso64, vdsox32 and vdso32 objects.

 include/vdso/auxclock.h  | 3 +--
 include/vdso/datapage.h  | 3 +--
 include/vdso/getrandom.h | 2 +-
 include/vdso/gettime.h   | 2 +-
 include/vdso/time.h      | 2 +-
 5 files changed, 5 insertions(+), 7 deletions(-)

diff --git a/include/vdso/auxclock.h b/include/vdso/auxclock.h
index 6d6e74cbc400..82b675c207dd 100644
--- a/include/vdso/auxclock.h
+++ b/include/vdso/auxclock.h
@@ -2,8 +2,7 @@
 #ifndef _VDSO_AUXCLOCK_H
 #define _VDSO_AUXCLOCK_H
 
-#include <uapi/linux/time.h>
-#include <uapi/linux/types.h>
+#include <vdso/types.h>
 
 static __always_inline u64 aux_clock_resolution_ns(void)
 {
diff --git a/include/vdso/datapage.h b/include/vdso/datapage.h
index 09897f76ae07..286f625659b3 100644
--- a/include/vdso/datapage.h
+++ b/include/vdso/datapage.h
@@ -4,10 +4,9 @@
 
 #ifndef __ASSEMBLER__
 
-#include <linux/types.h>
+#include <vdso/types.h>
 
 #include <uapi/linux/bits.h>
-#include <uapi/linux/time.h>
 
 #include <vdso/align.h>
 #include <vdso/bits.h>
diff --git a/include/vdso/getrandom.h b/include/vdso/getrandom.h
index 1d9dbd4d76c1..f766cf913d74 100644
--- a/include/vdso/getrandom.h
+++ b/include/vdso/getrandom.h
@@ -6,7 +6,7 @@
 #ifndef _VDSO_GETRANDOM_H
 #define _VDSO_GETRANDOM_H
 
-#include <linux/types.h>
+#include <vdso/types.h>
 
 #define CHACHA_KEY_SIZE         32
 #define CHACHA_BLOCK_SIZE       64
diff --git a/include/vdso/gettime.h b/include/vdso/gettime.h
index 16a0a0556b86..17e08fa5936b 100644
--- a/include/vdso/gettime.h
+++ b/include/vdso/gettime.h
@@ -2,7 +2,7 @@
 #ifndef _VDSO_GETTIME_H
 #define _VDSO_GETTIME_H
 
-#include <linux/types.h>
+#include <vdso/types.h>
 
 struct __kernel_timespec;
 struct __kernel_old_timeval;
diff --git a/include/vdso/time.h b/include/vdso/time.h
index 739f53cd2949..da417a347824 100644
--- a/include/vdso/time.h
+++ b/include/vdso/time.h
@@ -2,7 +2,7 @@
 #ifndef __VDSO_TIME_H
 #define __VDSO_TIME_H
 
-#include <uapi/linux/types.h>
+#include <vdso/types.h>
 
 struct timens_offset {
 	s64	sec;
-- 
2.50.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
