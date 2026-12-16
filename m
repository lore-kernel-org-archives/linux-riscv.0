Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10963606A31D
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 05:33:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E53hpxfz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=vCDAtqXv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BBznU8ip
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=RMPaRSCvll/bCX5l7b/9d25pgcPcWBvy2S+ydqXOrx0=; b=E53hpxfz+jADYMPz6oVqmLtyax
	2MyebLKk/AoQUMaky3YpxpFP1ziDeQt9dY5luX3uL21MIfQ39Z95vY82VShVrnAT0H7oMAlWQdJjc
	uW+z3sRxhqbAakvKkeN/shJoyYE1zjTUunwEoVxr/NyipbRxqnQFMB60YRfy1hzFKa39WwCNCqSUs
	V/ha0UeI+V5cTCAnSp+ZwPdYdDc8sXudFA+2+X1PHL1u2KdFP2oVAH4DEX3YSY7SRojo5o7NQ6o+r
	owjS91sEHvs/zJkiCujZ7lm+CcX3EOKh/ki8avxExiz27O9EUAqxHBoelIUlAJWPYyxrBbQQ8MdWM
	+fvwz2hw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhe4-0000000CWcj-1dOo;
	Wed, 16 Dec 2026 05:33:44 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhdm-0000000CVvm-1FPs
	for linux-riscv@bombadil.infradead.org;
	Wed, 16 Dec 2026 05:33:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Type:Cc:To:From:Subject:
	Message-ID:References:Mime-Version:In-Reply-To:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=HwLRvj2D1VE6GxfrE0QUQFQUPgdstVVMn+UNdxgX+C0=; b=vCDAtqXvEUz5tocwgd6KE+Msws
	eMjhGEer8Tg83r8a7T3OW6YYqvAadNA17u1P68CQq2x8b0F7DQoYcmNCWOW64uiG77WpqLojSqBSj
	+nBnt6qV5JvoYq0GroizIZPsr5MOhCCSccaTQe2VYUMPK72H1sQAwPCznc+YBKQN9X+PgpO7unT2H
	yQ19VqFqFDPv7cNYKbqc5P0u96NEJ4qw2ca+mQ9C52NSktbmAZPC7tFNV3i+YZ/rSATKjAVjBVroH
	JC6gdtCQdFUcbcMthp/rg/E3Sa2oUBBWIWOYiKLLfuF1YSJUP7PC9WDAojaTjgmPO9RxgqgM1XwBf
	Lds7EIUA==;
Received: from mail-dy1-x1346.google.com ([2607:f8b0:4864:20::1346])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhdZ-00000006TvJ-1TKt
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 05:33:25 +0000
Received: by mail-dy1-x1346.google.com with SMTP id 5a478bee46e88-386a0f79047so1940073eec.1
        for <linux-riscv@lists.infradead.org>; Tue, 15 Dec 2026 21:33:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797399191; x=1798003991; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HwLRvj2D1VE6GxfrE0QUQFQUPgdstVVMn+UNdxgX+C0=;
        b=BBznU8ipynYO5nQVxxR8FYDb3+sSRT2ODPq1oko9QSgXfbU3q0dnlkbQaQSrecTdvy
         Z4gf4w8Yp08TkiaQR1bbFH+Ov1EWaRDvodqgMHWxXP7iL1kdfb2aUmn8Ol65CIzsHLv9
         1F4/4cLE7uZbePwDRopPyXRe0oGPTYzBX4WEpPsPx57gxJg3czaOIT3q46oQXZkjgKN/
         /AKT4fAEZWuzAk9rZzUsCnObDlDeCCJwl18SrrBfIbCJKPVPinrlfDtOUqLI0hnsSzf7
         n7ITwTOXZpHUWnL/HpFuIBZfoCAeziDDwkIj6FX7oq4Cs0nk1iesCKAUf2hP7WOIfUto
         A07Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797399191; x=1798003991;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HwLRvj2D1VE6GxfrE0QUQFQUPgdstVVMn+UNdxgX+C0=;
        b=kI500AQajF1OOeNXnIYX+limg/MXZprsBb+C2sYuzahbprtl5A5PKGMnXvc8DxxxvR
         +bAsAvpRWUBUgn/vUzDtePq3ggtbZ/xPZxbZLTX2RwrNMLL8DtYOLGDF+l+MvkG2iMjA
         eBdfYAtdP/lymfMbz7zmQIUDqFqFJHYRxySf/JDxxQXfoHK7EpON3mcz6Qbd/4+P6zI2
         0MfGi1M6VBxaCC2KKDdAmGdjO4CpmA8y6KdN2O62Mns+wtg4XFpllA8HyaVYawRCGCDT
         DG9KObsVqQXqUH9bCuROVqIkr+LGHj4CC+53manrHeUyxLUNPwR/Y/FWDLFodlI+lTD3
         yFWw==
X-Forwarded-Encrypted: i=1; AL+hErEMkd3yo/VDHB0lU4j+ankjsoQfWY7q54ye8qVocsUsNDB0NCqAjFybP7OP+MmrKBQilRdgvvZ4COP5Ww==@lists.infradead.org
X-Gm-Message-State: AB4q+uFhUeYxoK2NWAZB+y8dniVnPAQrwOm5DBLcI85kvH8IKUm4cIiJ
	X7sXRmWrvmrc6Jxd7V6s+jgH/lIutIgV2z0ci12UGgw7zlg6IQXBFodn+Lp3Lka9ySHknT3ZZh6
	IzssJaJR7zw==
X-Received: from dybmi43.prod.google.com ([2002:a05:7301:fab:b0:387:48d8:26c])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:9c87:b0:387:58bf:9f57
 with SMTP id 5a478bee46e88-38a540d579fmr2510453eec.17.1797399190268; Tue, 15
 Dec 2026 21:33:10 -0800 (PST)
Date: Tue, 15 Dec 2026 21:32:26 -0800
In-Reply-To: <20261216053228.145757-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261216053228.145757-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216053228.145757-15-irogers@google.com>
Subject: [RFC PATCH v5 14/16] selftests/perf_events: Support s390 in
 unwind_user_cfi test
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com
Cc: jpoimboe@kernel.org, rostedt@goodmis.org, peterz@infradead.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, hca@linux.ibm.com, gor@linux.ibm.com, 
	agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com, 
	linux-s390@vger.kernel.org, luis.augenstein@tngtech.com, 
	maximilian.huber@tngtech.com, gregkh@linuxfoundation.org, arnd@arndb.de, 
	linux-arch@vger.kernel.org, shuah@kernel.org, linux-kselftest@vger.kernel.org, 
	acme@kernel.org, namhyung@kernel.org, linux-perf-users@vger.kernel.org, 
	wnliu@google.com, dylanbhatch@google.com, Ian Rogers <irogers@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_053313_432785_E3F83AFB 
X-CRM114-Status: UNSURE (   8.33  )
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index 8d2da9ae06dc..cc9bc8c732aa 100644
--- a/tools/testing/selftests/perf_events/unwind_user_cfi.c
+++ b/tools/testing/selftests/perf_events/unwind_user_cfi.c
@@ -687,6 +687,8 @@ static int cfi_clobber_fp(int x)
 	register long bad_fp asm("x29") = 0x13579bdfL + x;
 #elif defined(__riscv)
 	register long bad_fp asm("s0") = 0x13579bdfL + x;
+#elif defined(__s390x__)
+	register long bad_fp asm("r11") = 0x13579bdfL + x;
 #else
 	long bad_fp = 0x13579bdfL + x;
 #endif
@@ -742,7 +744,7 @@ int main(void)
 	ksft_print_header();
 
 #if !defined(__x86_64__) && !defined(__i386__) && !defined(__aarch64__) && \
-	!defined(__arm__) && !defined(__riscv)
+	!defined(__arm__) && !defined(__riscv) && !defined(__s390x__)
 	ksft_exit_skip("Architecture lacks Minimal DWARF CFI user unwind support\n");
 #endif
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
