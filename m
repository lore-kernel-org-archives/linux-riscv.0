Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2482F606A696
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 23:39:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YHxCNMSI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qLcWz3sV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=GYMPAfDTMPE91pS7me2oISDlCveGvisVVpmhHGCmJR8=; b=YHxCNMSIzBbFtAubHAux5Kp6FF
	hQqoDVAm+YXuPvjAjE0LT2tfekmeVdntG5h8AJz0aWkWug42f+QIS8bRJwVgDhAIVnjgwQ/Ogw5Cs
	OSfZTYI7tl7XlKdUrW5042dyzd3Mth3BmWfmBzR28fB/yIGQEhWBSxCQh18aBc5fn1ndRrfG15HQ/
	dW1D68kx+6Z3EHBRAxXAaTHh9abU3F99CEKfJ+Cyn0SlY8rEkfAc3pIq4XVWIwi+Okr/Qxl0OaGfV
	WMgjXJb8Ixwyr2ehB44t+yp0UyfbbkhsyiDTmI4SbUMgXJlYBNuD8EIqON+Zqq9HtJjo8SlXl47FP
	xPSi08Ig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFdv-00000009DPu-3wjA;
	Mon, 14 Dec 2026 23:39:45 +0000
Received: from mail-ot1-x345.google.com ([2607:f8b0:4864:20::345])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFdr-00000009DNM-3DUH
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 23:39:41 +0000
Received: by mail-ot1-x345.google.com with SMTP id 46e09a7af769-847e2926d94so117973a34.0
        for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 15:39:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291578; x=1797896378; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eZW4gXO4cVzMvEBc0bkYPu6JMivPORFuy8JyZwIq5E8=;
        b=qLcWz3sVQZl/4zv0F4aHa3ZIMDWYDoSmDCFLIZJR3oBTYk7/jA+lxoQvLKML7c9vEm
         YjIQiNGTLFA3C8N3apokYsYV/aSdbppfBYlfqvVHdPMSEqzKvBmqYHlzh7CtbPW9m26p
         DlR/VGu4+9VhglS0admf4cXDmX/x4YAZHu14U0ZyGPBQQtqisVxPsYvj17jkJA1TNgV+
         Gfug6iFxbfOWDWQi+NcIBR6OXJOpSpc2aPghoRlIAv3s73LEknCYv7Zi5IMBiiEFTAR5
         x93KKEZYC9ZcVtsTQrLGC6h+ZTeqU7S405pMBFMKY9nnRvkMeb4jXdhiKargBQskRcrR
         oJtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291578; x=1797896378;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eZW4gXO4cVzMvEBc0bkYPu6JMivPORFuy8JyZwIq5E8=;
        b=zVoLpeDhhZgYdPBXdk8JN3IMZ0zx73bn9prXItG3QfhRVVvrH9pehJD3D9Dh0o0ycY
         rApBXGwTpFensvG6QQ1vyAicwb+UKyQA/0wK3VAiL7bCjLpyDwoLNssXWcSRlPq2OiX4
         Ew4eQBAd7hVryjuAx+8T5ZvuL/o+9R6OIrlqt/0chaM6VEBKo6aRQBMKNCeL29AW85Zl
         OgCmzZHDNyoOk2ycA/D7TTbCHxyuV+rFRbDw+30bIjd0f8dxIPrZSvkq4yCOE5y7rgTm
         +Mh+zEAQ7EpehE77I6MkEApCPJJmZ/KAM/FYRp04c9GCeM57tRCD6jJobVrNixT9t+9m
         v5Hw==
X-Forwarded-Encrypted: i=1; AL+hErFZ6THezqyN7m37OkHB4tyQ2nzcDw+XVjwuEfaEEQdgG6e4mPdPDt1ExsGfpyiIGQMmnGgAvHgqxtu/uQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z/rU+VGC2BwauygaXNccrLw780dLQ6ENidLVdkC0DWqUj391xT4
	Rm9+zaeR805I9niQ+KLnHHyhSt9gG+t22IHWlw7yNaL5N2NDF8QD6ifEZfbTILtxRvX8XrFXGrv
	PiiwjLwA3FA==
X-Received: from otbu10.prod.google.com ([2002:a05:6830:6dca:b0:864:8d6c:3c6c])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6830:2309:b0:862:acfe:9281
 with SMTP id 46e09a7af769-8657990d0d8mr459427a34.15.1797291577838; Mon, 14
 Dec 2026 15:39:37 -0800 (PST)
Date: Mon, 14 Dec 2026 15:39:19 -0800
In-Reply-To: <20261214233929.2816999-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261214233929.2816999-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214233929.2816999-2-irogers@google.com>
Subject: [RFC PATCH v2 01/11] tools headers: Add linux/kmsan-checks.h copy
 from the kernel sources
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, dylanbhatch@google.com
Cc: linux-perf-users@vger.kernel.org, peterz@infradead.org, 
	jpoimboe@kernel.org, rostedt@goodmis.org, mingo@redhat.com, acme@kernel.org, 
	namhyung@kernel.org, mark.rutland@arm.com, alexander.shishkin@linux.intel.com, 
	jolsa@kernel.org, adrian.hunter@intel.com, james.clark@linaro.org, 
	nathan@kernel.org, ndesaulniers@google.com, morbo@google.com, 
	justinstitt@google.com, llvm@lists.linux.dev, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, hca@linux.ibm.com, gor@linux.ibm.com, 
	agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com, 
	linux-s390@vger.kernel.org, wnliu@google.com, Ian Rogers <irogers@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_153940_078133_DA356F17 
X-CRM114-Status: GOOD (  16.96  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Copy include/linux/kmsan-checks.h to tools/include/linux/kmsan-checks.h
so host tools in tools/ can compile kernel sources using
kmsan_unpoison_memory() without referencing ../../include/linux
directly, and register it in tools/perf/check-headers.sh.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/include/linux/kmsan-checks.h | 98 ++++++++++++++++++++++++++++++
 tools/perf/check-headers.sh        |  1 +
 2 files changed, 99 insertions(+)
 create mode 100644 tools/include/linux/kmsan-checks.h

diff --git a/tools/include/linux/kmsan-checks.h b/tools/include/linux/kmsan-checks.h
new file mode 100644
index 000000000000..e1082dc40abc
--- /dev/null
+++ b/tools/include/linux/kmsan-checks.h
@@ -0,0 +1,98 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * KMSAN checks to be used for one-off annotations in subsystems.
+ *
+ * Copyright (C) 2017-2022 Google LLC
+ * Author: Alexander Potapenko <glider@google.com>
+ *
+ */
+
+#ifndef _LINUX_KMSAN_CHECKS_H
+#define _LINUX_KMSAN_CHECKS_H
+
+#include <linux/types.h>
+
+#ifdef CONFIG_KMSAN
+
+/**
+ * kmsan_poison_memory() - Mark the memory range as uninitialized.
+ * @address: address to start with.
+ * @size:    size of buffer to poison.
+ * @flags:   GFP flags for allocations done by this function.
+ *
+ * Until other data is written to this range, KMSAN will treat it as
+ * uninitialized. Error reports for this memory will reference the call site of
+ * kmsan_poison_memory() as origin.
+ */
+void kmsan_poison_memory(const void *address, size_t size, gfp_t flags);
+
+/**
+ * kmsan_unpoison_memory() -  Mark the memory range as initialized.
+ * @address: address to start with.
+ * @size:    size of buffer to unpoison.
+ *
+ * Until other data is written to this range, KMSAN will treat it as
+ * initialized.
+ */
+void kmsan_unpoison_memory(const void *address, size_t size);
+
+/**
+ * kmsan_check_memory() - Check the memory range for being initialized.
+ * @address: address to start with.
+ * @size:    size of buffer to check.
+ *
+ * If any piece of the given range is marked as uninitialized, KMSAN will report
+ * an error.
+ */
+void kmsan_check_memory(const void *address, size_t size);
+
+/**
+ * kmsan_copy_to_user() - Notify KMSAN about a data transfer to userspace.
+ * @to:      destination address in the userspace.
+ * @from:    source address in the kernel.
+ * @to_copy: number of bytes to copy.
+ * @left:    number of bytes not copied.
+ *
+ * If this is a real userspace data transfer, KMSAN checks the bytes that were
+ * actually copied to ensure there was no information leak. If @to belongs to
+ * the kernel space (which is possible for compat syscalls), KMSAN just copies
+ * the metadata.
+ */
+void kmsan_copy_to_user(void __user *to, const void *from, size_t to_copy,
+			size_t left);
+
+/**
+ * kmsan_memmove() - Notify KMSAN about a data copy within kernel.
+ * @to:   destination address in the kernel.
+ * @from: source address in the kernel.
+ * @size: number of bytes to copy.
+ *
+ * Invoked after non-instrumented version (e.g. implemented using assembly
+ * code) of memmove()/memcpy() is called, in order to copy KMSAN's metadata.
+ */
+void kmsan_memmove(void *to, const void *from, size_t to_copy);
+
+#else
+
+static inline void kmsan_poison_memory(const void *address, size_t size,
+				       gfp_t flags)
+{
+}
+static inline void kmsan_unpoison_memory(const void *address, size_t size)
+{
+}
+static inline void kmsan_check_memory(const void *address, size_t size)
+{
+}
+static inline void kmsan_copy_to_user(void __user *to, const void *from,
+				      size_t to_copy, size_t left)
+{
+}
+
+static inline void kmsan_memmove(void *to, const void *from, size_t to_copy)
+{
+}
+
+#endif
+
+#endif /* _LINUX_KMSAN_CHECKS_H */
diff --git a/tools/perf/check-headers.sh b/tools/perf/check-headers.sh
index 531c0e0e84df..76fc6e20096c 100755
--- a/tools/perf/check-headers.sh
+++ b/tools/perf/check-headers.sh
@@ -28,6 +28,7 @@ declare -a FILES=(
   "include/vdso/unaligned.h"
   "include/linux/gfp_types.h"
   "include/linux/hash.h"
+  "include/linux/kmsan-checks.h"
   "include/linux/list-sort.h"
   "include/uapi/linux/hw_breakpoint.h"
   "arch/x86/include/asm/cpufeatures.h"
-- 
2.56.1.987.g2ec0ab4260-goog


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
