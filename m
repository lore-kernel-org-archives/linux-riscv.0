Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84973606A32F
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 00:33:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R2v9cTIP;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=SK3uoM4A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Cc:To:Subject:From:
	References:In-Reply-To:Message-ID:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=GvEpB7xO4Q7BaOjBg1v11VEWs7Rvh3ExYxEPn20bVm4=; b=R2v9cTIPxGKLUiPV5OImQnqikH
	p/OLqt/VcbGLY05uEkSti8YRLa8mSypQxTZfMVffIzWScxkOScX6la8SW3aoKJTiLSoUn2nb1616b
	QuR0epxIYyi4eZDiKKNDVNQD1iaOElsHLTitleE8ILJXZedlzGqydOSkRJrlpvjjtowY/eCGrzJ4F
	44rqpdiqqxC+fWoAwkaxOPTKOwSeeSSzwrCbhvMVt5PuVJ+HI9830fRygD6YAWTKLNFjsD0KFjYWm
	ckGW9s8rUHGqLye+g9TDoYeTtg5i1SY3WCG0t2VchMOSjoTP2OiFXfAO3KMQIYueg0DEvsMVs7wcx
	x8uReaLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbS5v-0000000DY6u-1MWN;
	Thu, 10 Dec 2026 00:33:11 +0000
Received: from mail-yw1-x1129.google.com ([2607:f8b0:4864:20::1129])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbS5o-0000000DY1D-3GDh
	for linux-riscv@lists.infradead.org;
	Thu, 10 Dec 2026 00:33:07 +0000
Received: by mail-yw1-x1129.google.com with SMTP id 00721157ae682-8b4f4095a7aso16135437b3.0
        for <linux-riscv@lists.infradead.org>; Wed, 09 Dec 2026 16:33:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796862783; x=1797467583; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HrwGb+2z3qiE35JPGn3FnEMoGk9xMSpVLLEICpf6evs=;
        b=SK3uoM4A/X5SKiwPAumBwKiDWZfiQMj359jlcvg40RB8IRpFnctG9TMhaIlwkNVdKh
         p7HHjZVYZ/Dp1tLxMDK7u2xgFspR6wL47qaUyowAGIcqL4oU12TmoBxnotg8mCM1cyOw
         hdyQMce1NbFq/cYzEXhiRceUMpj2yHf2+mOyA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862783; x=1797467583;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HrwGb+2z3qiE35JPGn3FnEMoGk9xMSpVLLEICpf6evs=;
        b=U5oxvshV7r1QIEMeZZV/RZhIyKcd2sYU72i3KRqKAjrLi+0pRMvpi9rLCDhUudDniE
         /xQM2Map95wMOD8ekwA36ZTjA1j01+9YoFDV/HZ9FBexQVfjQPc+BwFoGK2qPSjudA66
         PGbOaQePEoBqV6rfzmzQqo1uyB/dSBUnfgSn4YGEfVfcUL0e5CMWXSPQ/T8pBbr0xIxS
         xJlPSHRIpJBwqlTivx6ECtvY7vqBjJ5CmjX4vLtzT24roY8Mp0QWomjw3PmtX6hjLPYt
         l80M56HmvnFImZpzDU/L3qwtYulOkYXVS1d9El5MTeDXJLiEDXF+y7j9W8DDV2eXo3su
         U82w==
X-Forwarded-Encrypted: i=1; AL+hErH4QGbUANEZx6/AWyLW9qY2536dbts7XaacR9+jCQ/7VnX4iawl8A/1RL8kQs7Fqh3GiHGsfoFW7C3xlA==@lists.infradead.org
X-Gm-Message-State: APuU4Z9EQyLsamHeMUjt5J33lj+BjlLOfmbhFFPCkhlf62VrSP7ccp8h
	GgAiISDyQw1UJHiyiHEb2V94aWDEa8Sgti2on0VtA71dbRBJ5iI90xU0os5MJwb0aNQ=
X-Gm-Gg: AZFdTZd7eOqfDuOkW5BBzyvsyPf9gmoDsREpSMQ7LwXteLjoRp1utivKYILITMzI7Lj
	S6V7/fUJaVHTunT7LacE4+FdHz1XrDocsHD2CW4ad5UWRGDubIZhzox5c0ZU39+UphFtoyv6LoH
	h1IbCdwcUYa0hVUZpLIqV/hDSoKUZIjUbFL4g/DdFs6JsjMMOJBJdPtY9JYOQVXX4GPie00z55i
	Xu/5x8M1vXaj++dS26Iy1eY302po+zo7T991IlbTzwKtD6JuaRR6U7TwaPUZbU3fCa5zoX5t4Ol
	eIIoDHs4gKG6gkaw2nOIsb+75gRcINnliJFVTSol0fzfjdu13oLxgQceMibfnHG6h22Hjf9k2S4
	XGshL0WSkOSWnoXDOISIjtubJ0FsfVzEw19sZ9IIU1qTe+oGdbwCtt/E/+Cbl1BByVmMSAoUe+M
	6FMOxoJ1CkCe2P1fJIwmOezyOWzYVLGBbyI0W6xEeiKObAsL0KNOfYt0e3ChgCEgn5fkUPGPuO1
	Pk5TPwZ4OwnYSykk2bhDbZKBaq/3vHe9Lc7MEqz8UWc0uVBht4MXbZzFWu7fes+PlhgScUlQtJC
	YTtL78wWa0uVY2BzVnBbZAuHPW5+Ttedv9s9uiGdYHiTLSBiMcqfbxwZjmk79BtJpRb09O2mYe7
	r/Q47kW98tKonsGe1wPfuZOx9e+V43qtFz3jcDnDSQ3V0uuXaG/rphjZOiq5WWvdkwYSXsjDGFN
	SSrQaSzzjyskfLRRx87Bglm4h1CIfaLpiY+Q5zCQS7eGtmfRS4wpYrvGoeWwTkwXwaj/y1Upfya
	oEd85B2QSQQPyo2WbpF
X-Received: by 2002:a05:690c:a20e:10b0:8b4:c8c5:6b11 with SMTP id 00721157ae682-8b735a8a32dmr19325097b3.36.1796862783251;
        Wed, 09 Dec 2026 16:33:03 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73666793esm17524147b3.14.2026.12.09.16.33.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:33:01 -0800 (PST)
Date: Wed, 09 Dec 2026 19:32:59 -0500
Message-ID: <ac6cca360e06ffbe462ea94e26b8acd32bcef4e1.1796862702.git.chris@chrisdown.name>
In-Reply-To: <cover.1796862702.git.chris@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 4/4] mm/mseal: add no_mseal_sys_mappings boot parameter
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
    kernel-team@meta.com,
    sashiko-bot@kernel.org,
    Jiri Olsa <olsajiri@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_163305_190621_9405D168 
X-CRM114-Status: GOOD (  25.16  )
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CONFIG_MSEAL_SYSTEM_MAPPINGS seals each process' system mappings, such
as the vDSO, when they are created. These are read-only or execute-only
mappings which every process trusts, so sealing them means that a memory
corruption bug which can pass a bad pointer to mprotect(), mremap() or
munmap() can't be used to make them writable, or to move or replace
them.

However, sealing can only be chosen at build time, and it breaks
software which moves or modifies these mappings. This is not ideal,
since hosts which want sealing and hosts which run such software then
can't share a kernel.

For example, at Meta, we build sealing into the kernel for our VM hosts,
and we'd like it on as much of the rest of the fleet as possible. The
problem is that the rest of the fleet also runs things which it breaks.
As one example among many, Reverie (which our deterministic execution
tool, Hermit, is built on) patches the vDSO of the processes it traces
by injecting an mprotect() [0]. So right now the hosts which want
sealing need their own kernel image, and this option is one of the
things which forces that.

So, to improve this, let's add no_mseal_sys_mappings. That way one
kernel can be built with CONFIG_MSEAL_SYSTEM_MAPPINGS=y, keep sealing on
by default, and turn it off only on the hosts which need it. Kernels
built without the option are unchanged.

Since sealing can now be turned off at boot, MSEAL_SYSTEM_MAPPINGS also
no longer needs to depend on !CHECKPOINT_RESTORE. The option is off by
default and already documents that it breaks CRIU, so let's drop the
dependency. For the same reason, the documentation no longer needs to
say that it can't be enabled universally.

Link: https://docs.rs/reverie-core/latest/reverie/vdso/index.html [0]
Reviewed-by: Jeff Xu <jeffxu@google.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/admin-guide/kernel-parameters.txt |  7 +++++++
 Documentation/userspace-api/mseal.rst           |  9 +++++----
 mm/mseal.c                                      | 12 ++++++++++++
 mm/vma.h                                        |  5 ++++-
 security/Kconfig                                | 12 ++++++++----
 5 files changed, 36 insertions(+), 9 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 62868c746143..95f6a2eaa840 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -4606,6 +4606,13 @@ Kernel parameters
 
 	nomodule	Disable module load
 
+	no_mseal_sys_mappings
+			[KNL,EARLY] With CONFIG_MSEAL_SYSTEM_MAPPINGS, don't
+			seal system mappings such as the vDSO. Sealing them
+			breaks software which moves, unmaps or modifies them,
+			such as CHECKPOINT_RESTORE (CRIU), UML, gVisor and rr.
+			See Documentation/userspace-api/mseal.rst.
+
 	nonmi_ipi	[X86] Disable using NMI IPIs during panic/reboot to
 			shutdown the other cpus.  Instead use the REBOOT_VECTOR
 			irq.
diff --git a/Documentation/userspace-api/mseal.rst b/Documentation/userspace-api/mseal.rst
index 060c9829306b..0efdc5469085 100644
--- a/Documentation/userspace-api/mseal.rst
+++ b/Documentation/userspace-api/mseal.rst
@@ -143,12 +143,13 @@ Use cases
 
   If supported by an architecture (CONFIG_ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS),
   the CONFIG_MSEAL_SYSTEM_MAPPINGS seals all system mappings of this
-  architecture.
+  architecture. The ``no_mseal_sys_mappings`` kernel command line parameter
+  turns this off.
 
   WARNING: This feature breaks programs which rely on relocating
-  or unmapping system mappings. Known broken software at the time
-  of writing includes CHECKPOINT_RESTORE, UML, gVisor, rr. Therefore
-  this config can't be enabled universally.
+  or unmapping system mappings. Software known to break with it
+  at the time of writing includes CHECKPOINT_RESTORE, UML, gVisor
+  and rr.
 
 When not to use mseal
 =====================
diff --git a/mm/mseal.c b/mm/mseal.c
index 7a8ac66dc215..271b44e628c5 100644
--- a/mm/mseal.c
+++ b/mm/mseal.c
@@ -7,6 +7,7 @@
  *  Author: Jeff Xu <jeffxu@chromium.org>
  */
 
+#include <linux/init.h>
 #include <linux/mempolicy.h>
 #include <linux/minmax.h>
 #include <linux/mman.h>
@@ -16,6 +17,17 @@
 #include <linux/sched.h>
 #include "internal.h"
 
+#ifdef CONFIG_MSEAL_SYSTEM_MAPPINGS
+bool mseal_system_mappings_disabled __ro_after_init;
+
+static int __init early_no_mseal_sys_mappings(char *buf)
+{
+	mseal_system_mappings_disabled = true;
+	return 0;
+}
+early_param("no_mseal_sys_mappings", early_no_mseal_sys_mappings);
+#endif
+
 static bool range_contains_unmapped(unsigned long start, unsigned long end)
 {
 	VMA_ITERATOR(vmi, current->mm, start);
diff --git a/mm/vma.h b/mm/vma.h
index 5107c29e92e8..bcd7fa5e2b21 100644
--- a/mm/vma.h
+++ b/mm/vma.h
@@ -799,9 +799,12 @@ static inline bool vma_is_sealed(struct vm_area_struct *vma)
 }
 #endif
 
+extern bool mseal_system_mappings_disabled;
+
 static inline bool mseal_system_mappings(void)
 {
-	return IS_ENABLED(CONFIG_MSEAL_SYSTEM_MAPPINGS);
+	return IS_ENABLED(CONFIG_MSEAL_SYSTEM_MAPPINGS) &&
+	       !mseal_system_mappings_disabled;
 }
 
 #if defined(CONFIG_STACK_GROWSUP)
diff --git a/security/Kconfig b/security/Kconfig
index a773985726a3..3af1b94665fb 100644
--- a/security/Kconfig
+++ b/security/Kconfig
@@ -53,7 +53,6 @@ config MSEAL_SYSTEM_MAPPINGS
 	bool "mseal system mappings"
 	depends on 64BIT
 	depends on ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS
-	depends on !CHECKPOINT_RESTORE
 	help
 	  Apply mseal on system mappings.
 	  The system mappings includes vdso, vvar, vvar_vclock,
@@ -64,13 +63,18 @@ config MSEAL_SYSTEM_MAPPINGS
 	  No specific hardware features from the CPU are needed.
 
 	  WARNING: This feature breaks programs which rely on relocating
-	  or unmapping system mappings. Known broken software at the time
-	  of writing includes CHECKPOINT_RESTORE, UML, gVisor, rr. Therefore
-	  this config can't be enabled universally.
+	  or unmapping system mappings. Software known to break with it
+	  at the time of writing includes CHECKPOINT_RESTORE, UML, gVisor
+	  and rr.
+
+	  With this configuration option set, the feature can be disabled
+	  with the no_mseal_sys_mappings boot parameter.
 
 	  For complete descriptions of memory sealing, please see
 	  Documentation/userspace-api/mseal.rst
 
+	  If unsure, say N.
+
 config SECURITY
 	bool "Enable different security models"
 	depends on SYSFS
-- 
2.56.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
