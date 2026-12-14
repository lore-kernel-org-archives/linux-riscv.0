Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04FEB606A31D
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 23:40:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k3wKNVa8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YHiMS42z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=joWv6kgPXfYCVA/eMtLy2PhIIwXp+tTXfFn8qjMWYPs=; b=k3wKNVa8k8eJEh06aLlX2Blken
	7ZhhmUdi7rUJkYTSyBJvNbx/RWaOrXhuHuVE1qlBpPp8fvqJcTDSM2CHzNHZ9OiZyDHOmUNQiYBpV
	KVJSTECMzPD99oOClK9VuWdi1fmE3isCmfxmKWEhgLzyWhZVaGXRrr8bLyAQxH8mGn9P9myWakZKQ
	oqRkG9i6VA7j9MhG7LC9CXUZuiXCi2sqAeI8Bg5FSWQRKhDK/Jv3R6t1AKFrxP+Yu8vs346Tnfg13
	UoISx1WlwAPxn0xrwqv4N/QlgA0swtjiIL7xRpoU5TYXJ+9ii1GumlH7oTjfZunoJp/Qt3Qu7EhMe
	IYuuwkvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFeO-00000009E1v-09h7;
	Mon, 14 Dec 2026 23:40:12 +0000
Received: from mail-dy1-x1345.google.com ([2607:f8b0:4864:20::1345])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFeC-00000009DjW-2FDH
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 23:40:10 +0000
Received: by mail-dy1-x1345.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so110996eec.1
        for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 15:39:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291599; x=1797896399; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QjLakJH7jMujgmik/xBkXp3/eEwRKy3LgenvKi4tOzs=;
        b=YHiMS42zonuCK5cfJ9ULkrBS+55MOgpDOcAS+gGvq5pTq7PL4VDV0cIESetUcap5aM
         djgKeKQRCLSYJ778fWvWOFTidfOdsF7TrYxCCP3JJWyyFxv95vSzOlGWN4FC+nIRPGws
         yzKGPCDWmIb0stc9LWaO5GGUJVnDnC02kav2DDBxTDjIDRVCmFVV3rZrh/pkpZXoWptv
         LhK5uF87ejl87D0YrbXYtPZcSybvfy/wvzINOtlkSppsam+b0mRQTN4PNyHX/lTayJEE
         WwKg3xFYRZNTlRN737xl5x3obVZyCm5u3pD9H8+Q1UmYVGnPdUmbqDvjnIhc84d8FigG
         Vs8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291599; x=1797896399;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QjLakJH7jMujgmik/xBkXp3/eEwRKy3LgenvKi4tOzs=;
        b=b6SeBtaNlTxFOZD11qiK+1d8nrJ0cIr+o3uSeH6nOxR4quQmSQnMgY2rnAXvLz3nRM
         ec3cEqvCn+FDUm8ZJYACL6qr1bxDJ4+EyOkMJ9Yf0AY8z4yX9z8mSvcB1+yo4iwtP3PI
         +UPGXwlJ9KFgkfJgl1mPidzmSZ+EqslhtboeGIAzytHslnz1U5veTQWgO90RxjIwb6Qt
         Biblyrhs3q/7BB/7n1J0SUarMzakngphj1w4VwkUIUKfC/y9hYZUeIW5vX5uFPkrEnx8
         G3t8Zda87aPG8Ouxklq98woBtpCz05mGe2cfQIid2GdfXh4kIpDIyHORufIQ90/HiR9U
         Lk/w==
X-Forwarded-Encrypted: i=1; AL+hErG96RyYKzN0B+tSHEtN9h4cYmmynaLRqdA9h3l5+BRSRfCjA3M8Do8FkF6fnlyZh0UfWQo4z4UTAdUHxg==@lists.infradead.org
X-Gm-Message-State: APuU4Z+44CGb/irRO5Uq1qZgb7ZDD9s7zNf+GZYhWt84uV6zAW3Gwv+6
	3etjFW3OeXsrSbJJqqqetmSUEiHGOcg5BbAv/QFyC4D6AmJONWqw5W0GUa3uRSwtrch55Qmr9ZO
	bPpIy0krMtQ==
X-Received: from dloo7-n2.prod.google.com ([2002:a05:7023:a47:20b0:1b6:2cad:1916])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:cbd1:20b0:19a:20d3:a3d6
 with SMTP id a92af1059eb24-1b6250e5d46mr5296742c88.1.1797291598915; Mon, 14
 Dec 2026 15:39:58 -0800 (PST)
Date: Mon, 14 Dec 2026 15:39:28 -0800
In-Reply-To: <20261214233929.2816999-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261214233929.2816999-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214233929.2816999-11-irogers@google.com>
Subject: [RFC PATCH v2 10/11] tools/unwind: Decode DWARF CFI in target
 endianness in verify_unwind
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
X-CRM114-CacheID: sfid-20261214_154000_638352_ADA42FC3 
X-CRM114-Status: GOOD (  14.20  )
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

From: Jens Remus <jremus@linux.ibm.com>

kernel/unwind/dwarf_cfi.c defines native-endian cfi_get_u16/u32/u64
using __builtin_memcpy (guarded with #ifndef).  When tools/unwind
compiles dwarf_cfi.c verbatim into verify_unwind, running on a host
whose byte order differs from the target ELF under inspection (such as
an s390 host verifying an x86_64, aarch64, or riscv64 ELF, or an x86_64
host verifying an s390x ELF) causes dwarf_cfi.c to decode multi-byte
fields in host byte order instead of target byte order.

In tools/unwind, introduce host_set_target_endianness() and provide
overriding cfi_get_u16/u32/u64 helpers that load the value with memcpy()
and convert it from little- or big-endian, selected at run time.  Set
the byte order per file from the ELF in verify_unwind.cpp.

Signed-off-by: Jens Remus <jremus@linux.ibm.com>
[irogers: moved the kernel/unwind/dwarf_cfi.c #ifndef guards into the
 core interpreter series]
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/unwind/dwarf_cfi_host.c  | 38 ++++++++++++++++++++++++++++++++++
 tools/unwind/dwarf_cfi_host.h  |  8 +++++++
 tools/unwind/verify_unwind.cpp |  1 +
 3 files changed, 47 insertions(+)

diff --git a/tools/unwind/dwarf_cfi_host.c b/tools/unwind/dwarf_cfi_host.c
index abcda641a14d..25e87e8e6310 100644
--- a/tools/unwind/dwarf_cfi_host.c
+++ b/tools/unwind/dwarf_cfi_host.c
@@ -6,6 +6,7 @@
  * direct kmem noinstr path.
  */
 
+#include <endian.h>
 #include <stdbool.h>
 #include <stddef.h>
 #include <stdint.h>
@@ -16,6 +17,43 @@
 
 static const struct host_vma_seg *g_segs;
 static size_t g_nsegs;
+static bool g_target_le = true;
+
+void host_set_target_endianness(bool le)
+{
+	g_target_le = le;
+}
+
+/*
+ * The inspected ELF's byte order may differ from the host's, so override the
+ * native accessors of kernel/unwind/dwarf_cfi.c.
+ */
+static inline u16 cfi_get_u16(const u8 *p)
+{
+	u16 val;
+
+	memcpy(&val, p, sizeof(val));
+	return g_target_le ? le16toh(val) : be16toh(val);
+}
+#define cfi_get_u16 cfi_get_u16
+
+static inline u32 cfi_get_u32(const u8 *p)
+{
+	u32 val;
+
+	memcpy(&val, p, sizeof(val));
+	return g_target_le ? le32toh(val) : be32toh(val);
+}
+#define cfi_get_u32 cfi_get_u32
+
+static inline u64 cfi_get_u64(const u8 *p)
+{
+	u64 val;
+
+	memcpy(&val, p, sizeof(val));
+	return g_target_le ? le64toh(val) : be64toh(val);
+}
+#define cfi_get_u64 cfi_get_u64
 
 void host_set_vma_segs(const struct host_vma_seg *segs, size_t nsegs)
 {
diff --git a/tools/unwind/dwarf_cfi_host.h b/tools/unwind/dwarf_cfi_host.h
index 55676bc880b1..718be7093ab7 100644
--- a/tools/unwind/dwarf_cfi_host.h
+++ b/tools/unwind/dwarf_cfi_host.h
@@ -34,6 +34,14 @@ struct host_vma_seg {
 
 void host_set_vma_segs(const struct host_vma_seg *segs, size_t nsegs);
 
+/**
+ * host_set_target_endianness() - Select the byte order used to decode CFI data
+ * @le: True when the inspected ELF is little-endian, false for big-endian.
+ *
+ * The ELF under inspection may differ in byte order from the host.
+ */
+void host_set_target_endianness(bool le);
+
 #ifdef __cplusplus
 }
 #endif
diff --git a/tools/unwind/verify_unwind.cpp b/tools/unwind/verify_unwind.cpp
index 5bdfe0e04b14..0cc8d364e5b7 100644
--- a/tools/unwind/verify_unwind.cpp
+++ b/tools/unwind/verify_unwind.cpp
@@ -600,6 +600,7 @@ static int verifyFile(const char *path, const VerifyOptions &opts)
 		errs() << "Unsupported architecture in " << path << "\n";
 		return 1;
 	}
+	host_set_target_endianness(Obj.isLittleEndian());
 
 	StringRef eh_bytes, eh_hdr_bytes, orc_bytes, orc_ip_bytes;
 	uint64_t eh_vma = 0, eh_hdr_vma = 0, orc_ip_vma = 0;
-- 
2.56.1.987.g2ec0ab4260-goog


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
