Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F610606A33E
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 23:38:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WZjRGUCG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=J8a/JOpE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=glndqCpnbhq+a4dbMExMu7RnLbiSjBd1m2jPnAla9Ww=; b=WZjRGUCGLCx1Hp3uzxPOyV3ovU
	/LJTuYd17pB+2FtyFlVMPJodugxRAHPmDLTjmAne4ktxYFv7Ateowz3Z9ZDzXHWLJw5ADeCPt6Rg2
	keZ6j5ehqKSzkF42vxEE6CUXWJD3A/L+3/JU33jyBW1aGWKb7lelywCaZxFphdImqNsmqcXLv4Bl7
	bu8OUF50+O2IIlTvdZq0Fts+VGyLtrdP7UcdfRXmxCfkIHAG4uL6IstKSOtrYPKAgxTQNGDDyY1sh
	JYv60dN5VC1j0wpSttW420GmRFKa8NPtRyiCGOteT51HsmVTfUOdtsV3g2MN0upy/LlAm7AkvikHE
	3TvKAakQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFcJ-00000009Bw2-18n5;
	Mon, 14 Dec 2026 23:38:03 +0000
Received: from mail-oo1-xc45.google.com ([2607:f8b0:4864:20::c45])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFbX-00000009AjO-45Xf
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 23:37:19 +0000
Received: by mail-oo1-xc45.google.com with SMTP id 006d021491bc7-71b16539e0dso334342eaf.0
        for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 15:37:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291434; x=1797896234; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QaZM27MAIjQEVQamGHsqmp1tfSzNd6tBL3xOB45B+jM=;
        b=J8a/JOpEcdXUFakQUBIXYGd+QlS7A0diOClf5S41PLXyjCq3pWDtzLBNi7OwoO9a05
         EzuHTC5VTtSLVyVEj4+0SX/13kP8G6QiX+pxZ/8CwP//xJWw9mh0f41T9RmVyTF/VsZQ
         wpiFELSsDQeyv/JDcUxKv38PGO/XnnJ164f98ZBWmC9SK8Z+5Flt9EgVZl7i2zlCxvEM
         TO+ezBHiM3FzJWyOjvS85NizO9/qB38XgFxvh4xOz+WNYFuJq/o2JyQWydp6B7ywEP6O
         t09LPAberUQRqLzFLErUBdxOmXphDHo/TUwNQNismMKcsalAthVpApQfV+g1UEc2vRh4
         1MzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291434; x=1797896234;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QaZM27MAIjQEVQamGHsqmp1tfSzNd6tBL3xOB45B+jM=;
        b=Yht2Ul0NCDYOVcJVlhJkWpBvIk9LMFnumUVNTPh/q5uZ1ANpiwhZevP7WtyjAJQogf
         1GALtuRR+CQxDiHi6aMMz08QjKivjF5SKaXeggl4phS0XvrnmoGP66fklf9S4iu3nu/A
         ussNFZAv1F/VwfFNVHSJD98pR2PKR146v+10Bb9mVtIFX/7/RIxZVh45U28IuX85MquU
         QnFlJaZonAgrTq1ps+LAq+Abe/gfkCerwtrkF0uKEmFl8tQZ7q1ZIiFaenJOwCwe4YN4
         w0+NJHaLFoUAQT+Zxe7ybKdvc4Ki104kqPGau2qjhzg+yp+vSN7ZKJAVxPvFQWStNwhL
         7nPA==
X-Forwarded-Encrypted: i=1; AL+hErHDLoUCY00n3fIeYwg4qqF4GMYBbmUEdsUtMbdHuxgIHJPWpeZs8Xq48oMcCh3Qew8R5PwHXXm/O0NXyg==@lists.infradead.org
X-Gm-Message-State: APuU4Z+G/9baspQJgljPha+MjgOi+LPZTujLNOCP0a8tkwE23Z6NU7Tu
	n+w7ac8FPlop9r958AC7dhvW5K1o8nJ7DQSnTQ7bVk+JPRb/HZHdOtFQBrUofbivp21izyqy9lR
	0yljsU2bLXQ==
X-Received: from oobbr21.prod.google.com ([2002:a05:6820:1a55:b0:702:d6d6:74d9])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:1396:b0:71a:ec65:1cbf
 with SMTP id 006d021491bc7-71c623935cfmr7266644eaf.24.1797291433872; Mon, 14
 Dec 2026 15:37:13 -0800 (PST)
Date: Mon, 14 Dec 2026 15:36:26 -0800
In-Reply-To: <20261214233628.2800829-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261214233628.2800829-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214233628.2800829-14-irogers@google.com>
Subject: [RFC PATCH v4 13/15] selftests/perf_events: Support s390 in
 unwind_user_cfi test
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
X-CRM114-CacheID: sfid-20261214_153716_039080_00042AE3 
X-CRM114-Status: UNSURE (   9.18  )
X-CRM114-Notice: Please train this message.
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

Enable the Minimal DWARF CFI deferred user unwinding selftest on s390.
The s390 64-bit (s390x) ELF ABI only designates r11 as "preferred" frame
pointer, so clobber r11 in cfi_clobber_fp().

The JIT frame-pointer stub sub-test is not applicable, since it relies
on a standard frame-pointer record, which s390 does not have.

Signed-off-by: Jens Remus <jremus@linux.ibm.com>
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/testing/selftests/perf_events/unwind_user_cfi.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/perf_events/unwind_user_cfi.c b/tools/testing/selftests/perf_events/unwind_user_cfi.c
index 0a6ccdf29683..d67eea2346de 100644
--- a/tools/testing/selftests/perf_events/unwind_user_cfi.c
+++ b/tools/testing/selftests/perf_events/unwind_user_cfi.c
@@ -457,6 +457,8 @@ static int cfi_clobber_fp(int x)
 	register long bad_fp asm("x29") = 0x13579bdfL + x;
 #elif defined(__riscv)
 	register long bad_fp asm("s0") = 0x13579bdfL + x;
+#elif defined(__s390x__)
+	register long bad_fp asm("r11") = 0x13579bdfL + x;
 #else
 	long bad_fp = 0x13579bdfL + x;
 #endif
@@ -510,7 +512,7 @@ int main(void)
 	ksft_print_header();
 
 #if !defined(__x86_64__) && !defined(__i386__) && !defined(__aarch64__) && \
-	!defined(__arm__) && !defined(__riscv)
+	!defined(__arm__) && !defined(__riscv) && !defined(__s390x__)
 	ksft_exit_skip("Architecture lacks Minimal DWARF CFI user unwind support\n");
 #endif
 
-- 
2.56.1.987.g2ec0ab4260-goog


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
