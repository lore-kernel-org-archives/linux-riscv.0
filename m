Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CE65606A31D
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 23:38:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eNXc2Cyz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=O+HhCANX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=npOon3RM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=FXh9HscumWlZdSD3yu4CXCNWaeSCnCEupj+PY531yH8=; b=eNXc2CyzxDBXpLxnHaT3Gqg7ox
	h9+zbpBpZ0xSPznxep1TAJcQMW7HrFVlShtKyJSzvU9N3ktqkpisTDYByvHF5lcWc9dIQyfjOQu3H
	SIL/HOE4+qgWFWIb+EA7SVwVpwQS7wx/3ihMWelP7DEUQsL0qLxWsEAc8XY6o+xEDkS2BT6ByHPar
	yE1x/pJLfsLT5D7ijsAIFnQb/uHaqpxdFf9KXfleV/crR2Qo535wp1DuZn7noErYve5IRg2ku6CQC
	v1nBUtnouOPQnQnX1miqF71L9j4qJhieVPlbZYR+1wA0rOnU4se8sAtdVWV7uIEqF17ybKgeVtpah
	8WWYsWnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFcT-00000009CBJ-0b6I;
	Mon, 14 Dec 2026 23:38:13 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFbf-00000009Aul-3FH5
	for linux-riscv@bombadil.infradead.org;
	Mon, 14 Dec 2026 23:37:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Cc:To:From:Subject:
	Message-ID:References:Mime-Version:In-Reply-To:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=Lme5GqeQf5PYSlGbaQ0V8tTLhFkAaxy38Gz2PHtcqe4=; b=O+HhCANXvPy3ECyM5aqqpYACNZ
	knyEdu0TIqJYZvTz36gdDWfCKpdFunn1kv+fs7bA4Hh9IBSB8fQA73L++uVwD8Yy2/R4Wde9cMqVG
	A0j5fmHc3IMgwIuXhNu5Swl3JEMWBt/Jg3pgAnbRC36z5mmhl9nus3KDM2X1Cuz1QHKmsbir/B827
	2xf+WwL6yAO3i5tUx7MACKdqWp5MLQm2PflrWlX1qIyoo9m4P3/PSQpgcpqQj5uO3lVBrkEyR482t
	KVe3RKTfXv7XawfKmHf3byBhfJbCYJI6Td4JEQLqkPbDmFkuwPBKOrkii5V2WdzsyFVeSl8pdzbzc
	+Esl35iQ==;
Received: from mail-oi1-x248.google.com ([2607:f8b0:4864:20::248])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFbc-000000058ND-3i1b
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 23:37:22 +0000
Received: by mail-oi1-x248.google.com with SMTP id 5614622812f47-4cc89e86e9eso204554b6e.3
        for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 15:37:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291438; x=1797896238; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lme5GqeQf5PYSlGbaQ0V8tTLhFkAaxy38Gz2PHtcqe4=;
        b=npOon3RMnjScWCkLQXSYxC4/wlmu0/HC7qIOiVxipr/aBsSoR25sTfb/BdCQkalIB1
         sV04Qur4tabsEM5uq/2kpW7pR+Gv+GfFXJQV+quEkU+dxjoOUZMMFB5TuGVaHyYJd1Ne
         WlbHDzckA/x0Rpj3a/sZvcVpAJVYaQHaSIs+XmERx9Y6j4jTg+DFvy56ye04gML+kSMY
         gepAWY7EeuZtS70EFD7AjN68GYNcZwy2G3Eh5bUvcobBijzFe6uhE32hQGNLmSrj5HSH
         PSKwhryvr6bNOL3K43MjWS1jfvlihC8N4pMNpPokyjM90StgH6knNBBlySGhVNLipyOy
         ZOzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291438; x=1797896238;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lme5GqeQf5PYSlGbaQ0V8tTLhFkAaxy38Gz2PHtcqe4=;
        b=ai8DVHkIrYaXldQSQHnEB2u3va6/Lm/Fni3tfUWr7ZNhDVjnADGXKj+EHxfAjarFyr
         9AzXxzxA1I59aZDx7xi0kSId08IHJz0VAdTLTBJmIX6rx+fKTjPq0oUMimKJU8wrE1DG
         2YmWgn9S3r6CVfmohMmxYgpHAmmTtavq9YkWz/ocpz3MH+UmFnS8T+FXgauFaE53ycjG
         iq+0w0OMHxnuGjNzHHKI8uZilXo21w8noNK1T2+Wp/gMbqUBSKE8S8QFPOGzAqRxz0Z+
         F92+JJvs9ZElT+GgSyo06IURB5opc4Y6srL+6CJL2jnDoMiARafHxS6wK+yxJmD3YTLE
         Izjw==
X-Forwarded-Encrypted: i=1; AL+hErHXd8WVWaO25y8UblvIlAvsZPI9QCZLRBDYQGANDBJtrTeqX5v66XVVe4nndPfhuZDHp4WYuSCmWJShrg==@lists.infradead.org
X-Gm-Message-State: APuU4Z9D1kHgkZGrbona3zjLkVO5UqKSafqSGTCY48BIaQStIwfcyaUl
	kwofzS6hNSEghKou1NLOaku3MDCJ+v1c9SwWQStd4LDQ4GOaqGnF0dk+G00dd+1AcSz8Ckvnt6K
	cyw259/9mIw==
X-Received: from oocjp20-n2.prod.google.com ([2002:a05:6820:a714:20b0:70b:9242:11d4])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a4a:e907:0:b0:71a:f390:ae50
 with SMTP id 006d021491bc7-71c624f5eeamr7230743eaf.84.1797291437863; Mon, 14
 Dec 2026 15:37:17 -0800 (PST)
Date: Mon, 14 Dec 2026 15:36:27 -0800
In-Reply-To: <20261214233628.2800829-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261214233628.2800829-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214233628.2800829-15-irogers@google.com>
Subject: [RFC PATCH v4 14/15] selftests/perf_events: Enable FDE-less PLT stub
 test on s390
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, acme@kernel.org, namhyung@kernel.org, 
	dylanbhatch@google.com
Cc: jpoimboe@kernel.org, rostedt@goodmis.org, peterz@infradead.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, hca@linux.ibm.com, gor@linux.ibm.com, 
	agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com, 
	linux-s390@vger.kernel.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, wnliu@google.com, 
	Ian Rogers <irogers@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_233721_083088_A7FFF51C 
X-CRM114-Status: UNSURE (   9.61  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -7.6 (-------)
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

Enable HAVE_PLT_STUB_TEST on __s390x__ in unwind_user_cfi.c by adding
synthetic canonical 64-bit s390x .plt and .plt0 stubs lacking .eh_frame
FDEs and clobbering the preferred frame pointer (r11) in
cfi_plt_caller().  This exercises signal-interrupted PLT stub recovery
via s390's unwind_user_cfi_plt_frame() hook.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 .../selftests/perf_events/unwind_user_cfi.c   | 30 +++++++++++++++++--
 1 file changed, 28 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/perf_events/unwind_user_cfi.c b/tools/testing/selftests/perf_events/unwind_user_cfi.c
index d67eea2346de..d8574eca1be6 100644
--- a/tools/testing/selftests/perf_events/unwind_user_cfi.c
+++ b/tools/testing/selftests/perf_events/unwind_user_cfi.c
@@ -4,7 +4,7 @@
  *
  * Verifies that deferred user-space stack unwinding (PERF_RECORD_CALLCHAIN_DEFERRED)
  * accurately walks user callchains compiled with -fomit-frame-pointer across:
- *   1. Standard SP-based frames with the frame-pointer register (%rbp / x29 / s0)
+ *   1. Standard SP-based frames with the frame-pointer register (%rbp / x29 / s0 / r11)
  *      explicitly clobbered to defeat FP unwinding
  *   2. Dynamic alloca()/VLA FP-based frames (DW_CFA_def_cfa_register)
  *   3. 64-byte aligned stack-realigned frames (DRAP on x86-64)
@@ -157,7 +157,7 @@ static __always_inline uintptr_t caller_return_ip(void)
 }
 
 #if defined(__x86_64__) || defined(__i386__) || defined(__aarch64__) || \
-	defined(__riscv)
+	defined(__riscv) || defined(__s390x__)
 #define HAVE_PLT_STUB_TEST 1
 
 static uintptr_t expect_ip_plt_main;
@@ -256,6 +256,30 @@ asm(
 	".option pop\n"
 	".popsection\n"
 );
+#elif defined(__s390x__)
+asm(
+	".pushsection .text\n"
+	".p2align 4\n"
+	"plt_test_ret:\n"
+	"br %r14\n"
+	".p2align 4\n"
+	"plt_test_plt0:\n"
+	"stg %r1, 56(%r15)\n"
+	"larl %r1, plt_test_got\n"
+	"mvc 48(8,%r15), 8(%r1)\n"
+	"lg %r1, 16(%r1)\n"
+	"br %r1\n"
+	".p2align 4\n"
+	"plt_test_stub:\n"
+	"larl %r1, plt_test_got\n"
+	"lg %r1, 0(%r1)\n"
+	"br %r1\n"
+	"basr %r1, %r0\n"
+	"lgf %r1, 12(%r1)\n"
+	"jg plt_test_plt0\n"
+	".long 0\n"
+	".popsection\n"
+);
 #endif
 
 static volatile sig_atomic_t plt_sigsegv_hits;
@@ -286,6 +310,8 @@ static int cfi_plt_caller(int x)
 	register long bad_fp asm("x29") = 0x2468ace0L + x;
 #elif defined(__riscv)
 	register long bad_fp asm("s0") = 0x2468ace0L + x;
+#elif defined(__s390x__)
+	register long bad_fp asm("r11") = 0x2468ace0L + x;
 #else
 	long bad_fp = 0x2468ace0L + x;
 #endif
-- 
2.56.1.987.g2ec0ab4260-goog


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
