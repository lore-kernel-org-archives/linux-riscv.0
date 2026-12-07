Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A48BA606A682
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 21:28:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QAvKJpxF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oX1A8JPe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=GYMPAfDTMPE91pS7me2oISDlCveGvisVVpmhHGCmJR8=; b=QAvKJpxFdL+ABvpMsdcuzKHueM
	rExP3JXt+daXCnQ9YrNozDuFAAAS+SNrTV69yewVpOtiRiTStryJfjkqsx9PTZRYQ2Cg4FvBm2BS9
	P1KvLvtRTdvkwYhujvBDFQCTD7KITrlQf4MIAnLVCY7O7ZIFbCTF+hN3frs550MckVE8MOaiaiioE
	klFbPI652JrJ54fEhw/dH7BIeXLU5TOO3a3/cme/2GJyOb6nzUTV16cTJMTl/Y0eCKP9xROQsu87h
	XzA9BECXwx5G60MLiaJjn1KVYA+OVeUGD4MZpWv55d2P6qvGZRctVzGDQFQrZ+lcw4vaxu1Dtas9W
	Psx/MBSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagGA-00000007RQU-1ITT;
	Mon, 07 Dec 2026 21:28:34 +0000
Received: from mail-dy1-x1346.google.com ([2607:f8b0:4864:20::1346])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagG2-00000007RKr-2rQR
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 21:28:33 +0000
Received: by mail-dy1-x1346.google.com with SMTP id 5a478bee46e88-387568f8f14so3885385eec.1
        for <linux-riscv@lists.infradead.org>; Mon, 07 Dec 2026 13:28:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796678905; x=1797283705; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eZW4gXO4cVzMvEBc0bkYPu6JMivPORFuy8JyZwIq5E8=;
        b=oX1A8JPesHNtiyV6anh9Q8dbuPO+BG+Bosr1KFK2Na65iEkwgt2/78Oil7lWsa0jFK
         Sm/hl7WdBgQAYxytkKEkIhaPxhXZuG9nLc336s4NcDMCipy1YXC/MOvJRiygHZlRXizk
         jPOr645bq9eG/YLwKOh6QS/1tEfRSX4WG81XDq4L7obhdOaENrypumlEKD7kkRIJQ/VQ
         MDisQmfwk72I5WJUFS3ySLUopcUL/kwFjcU1bXl4bu8Q2lzu9pUQ45lX5dTnREOHeOpl
         QoXF3ivTysWJFZ38QInV5JNMsQKwn7Ij/trX9sxntFaJCCXecH3zI91hMb7ijYuhIthJ
         Fpxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678905; x=1797283705;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eZW4gXO4cVzMvEBc0bkYPu6JMivPORFuy8JyZwIq5E8=;
        b=cW+G9R/bQNeZuItslEEbHrj8DTj/NU/Qas4igNrxgyEFzGi2yu0urhIEL5ljTGWZnR
         WD1LeDxDIpikU/yNJiOGuTZuxom1UdQy8KjBvb9QymS0EQ/5ZRvI8OZuvZ/3BXrmAYMK
         dZF4g3VqSme0pXAQ3JtWuuHKIGZ/PB6YODSx2TnVZZroWJDCxzVt1o5sDBWPujpPIe4r
         FmfpGCOFsMSlh/Q3KNF/4tRC8rhqlvfDhH8Xwa65hW+PA8qq5hqGTorNzZSX5XWIHufS
         lq67a8Fevpak5fzAo90Yz04bDffI3k9+DVk1B/YZ4aTzrcqEXhOu2BJx39X6Xe4dWgV/
         7Tsg==
X-Forwarded-Encrypted: i=1; AL+hErHb2SfoF/JeORXY5bzsETOTeLoAJXkuguNo/1pqT3RyvPTI2GzpfeInYm0r66zc7F/+n6LtdDg2NwbALw==@lists.infradead.org
X-Gm-Message-State: AB4q+uFu9wzDNnHHwQAgVYQ2wkUelyY2pkCI+9oebBYuRnbfVksRJV7d
	SPG/oBhT1ZVq3b600iTssM9CeAqxVztsEi0X1y7Nv4dQFMwBQma76ER/lrmAKXZMhJYziq75u8Z
	rXNyQ9sIP2w==
X-Received: from dyeq6.prod.google.com ([2002:a05:7300:42c6:b0:387:c8d:1ab6])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:63ce:b0:386:1920:ea0c
 with SMTP id 5a478bee46e88-387521b3e38mr9923482eec.37.1796678904921; Mon, 07
 Dec 2026 13:28:24 -0800 (PST)
Date: Mon,  7 Dec 2026 13:28:08 -0800
In-Reply-To: <20261207212817.1541814-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261207212817.1541814-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207212817.1541814-2-irogers@google.com>
Subject: [RFC PATCH 1/9] tools headers: Add linux/kmsan-checks.h copy from the
 kernel sources
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org
Cc: peterz@infradead.org, jpoimboe@kernel.org, rostedt@goodmis.org, 
	mingo@redhat.com, acme@kernel.org, namhyung@kernel.org, mark.rutland@arm.com, 
	alexander.shishkin@linux.intel.com, jolsa@kernel.org, adrian.hunter@intel.com, 
	james.clark@linaro.org, nathan@kernel.org, ndesaulniers@google.com, 
	morbo@google.com, justinstitt@google.com, llvm@lists.linux.dev, 
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, jremus@linux.ibm.com, wnliu@google.com, 
	dylanbhatch@google.com, Ian Rogers <irogers@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_132826_767772_6F926B3C 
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
