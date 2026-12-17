Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF35E606A31D
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 05:48:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ao8ye8F4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=YI/nJv8K;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=L81digb+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=Hyv/sMWxJBZGU98BtUpL7/oyKwdF/o2ovXo3ebmRn5Y=; b=ao8ye8F4yR6oJwMSEArHpQ+8CF
	a1oRaZAJuBwO7onFoHZ6xO01nQ58VX/Jm8cK36rKeFdI/m07QT2IFLb+OCKLJaa0qqlujhDpMw7mC
	AxLoC1cY8k8bBwoyp9R303agcPomSPprXA+XzGp/+xNxnDwxk+YEAlobJdoCaukd01RQwWuAdsWtf
	uV3qKAyKCXR9ZSOYR3+iZrMl1h2ot2B6E0BQKAZpXTbKt6s75Xo3h41Fz0NulbftrWWGwA63n03FM
	wRvq4eXs2NUzQPjnuDMsHo+Ll9ovkiSFsZ/A7Cl/me3X7mRVWgPKmPSiu/OrskOCqyf0vzqwSIgOE
	U0UFywlQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4LQ-0000000FnQ1-2ANo;
	Thu, 17 Dec 2026 05:48:00 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4LF-0000000Fn5w-4A8n
	for linux-riscv@bombadil.infradead.org;
	Thu, 17 Dec 2026 05:47:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Cc:To:From:Subject:
	Message-ID:References:Mime-Version:In-Reply-To:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=28K6Ws4afsiHSiSv7nKlz5PKVLlCgUFJ2GK4qgUXLDU=; b=YI/nJv8K7pb5JDW0Pp0qd9ZJM3
	B6DkZvEKFQXPGnktmkS3BFUGRYlYxM5th/4Fvtz1UYX24XGp6aG/leHqIyNFPUyNcfMJTQ6jTyPAI
	FthpmawdlZoOG9ltzX0DAkgTeATFHzJ04gTxceGwqWl1NrySHg5eVs7S7OLDhvLMDLk0eDNvRkPqF
	YRyH0qEBEV2w4kDeKc2zNSs7cUQrbuaRmWwHrjI5V0TXhbmK7NLK2IHPMVD52fE/VHUzjxGQHgm63
	RB8ITtLCMJQ4wxg/fKPUm6f31WYfDdNnzJNyrMN82zFi39N0uxTOaVq82ZnBnSocO9fq4PQfFgtWF
	YJWO3MzQ==;
Received: from mail-dl1-x1245.google.com ([2607:f8b0:4864:20::1245])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4LB-00000007ICS-0z0R
	for linux-riscv@lists.infradead.org;
	Thu, 17 Dec 2026 05:47:48 +0000
Received: by mail-dl1-x1245.google.com with SMTP id a92af1059eb24-1b77be1cc6dso416291c88.0
        for <linux-riscv@lists.infradead.org>; Wed, 16 Dec 2026 21:47:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797486459; x=1798091259; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=28K6Ws4afsiHSiSv7nKlz5PKVLlCgUFJ2GK4qgUXLDU=;
        b=L81digb+Nl/92T9+D8EV8Z5CRw7NZloiYqc+jrZ0ixHWH4IOhOvqzQf0mSzFoP/63F
         Y71DFtMpqu4t9Q3Ww6GJ1mpFDkLpZwlCt/vucyKbwn1NCN6igcJfW4DQTUagQ3Dsx1n/
         vdZ5owSh6Uv/oz1bG80UauYSaMDxMcRqA/JLkmw2UNp7U6XeGf+5OBj3P09m7UkPsbQJ
         6c/yEBsahc/xAVYKnv+4wqeGHgOcLJuWPxe2EmpKOQpv1ZQmqgLFvdTuJoZhJmaEjagy
         VrFoZntTQ/H9zrt8S6Xdw/MAby4rMvbKG8KiXt8prchpV+F6bmQbAUw4es1aAPwp8KZB
         asew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486459; x=1798091259;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=28K6Ws4afsiHSiSv7nKlz5PKVLlCgUFJ2GK4qgUXLDU=;
        b=m7+AwgidLCDeHDsvuuWl69KrchwqgTPALx6dO1+sOWWtGIHK2gV2vnvnxpTkOuW3do
         lJKkB2JsuLrRNzjC4H9HhX/aVVkZdzFa0iNMmdBE+3irXIAxA5af3JG6OvW1f33UBtFm
         jyDhCpNhE2y5tt6pRWOb/2zc8NDVG7gSobeH2FDpJiP39Pfvy25Wvpe7S571UTl2wzyH
         fzEmmyr3D+PxbfP0h6RbtjD68O1x9YBw6DTu3r37rflfvBIRvzXdxo8/a3yksxgA2fD4
         Qv8QtB5CGdeqfcUL60K+Cm8461Ok4ohIyKw2vdOYMlDYTF8VNnMaKh5CF/UV5rwK9uMc
         o1Kg==
X-Forwarded-Encrypted: i=1; AL+hErGdRH+SE/WMn7T4Nr0g7JL7P2FoDBNb211WLLbP1M5SaffwczthzG9sSwmfuuR77mFzGcR72n190oKk+g==@lists.infradead.org
X-Gm-Message-State: AB4q+uFSlAoZhK39Kr54DxJao9kJeqCXq7wTtgsiQGR93WGtVSSlYJW1
	XPxNzmOSiNWRI7kE5zx5OuZj9t+WknmxR2u2F9IcQFAcdJrW9nS8+F0MsBg4DiJWwXyzQCzyScy
	tb+gUs4HeOg==
X-Received: from dldz15-n2.prod.google.com ([2002:a05:701b:418f:20b0:1b5:55a9:d18a])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:6942:10b0:1b3:abd2:2eb2
 with SMTP id a92af1059eb24-1bc0a41061cmr634533c88.10.1797486458192; Wed, 16
 Dec 2026 21:47:38 -0800 (PST)
Date: Wed, 16 Dec 2026 21:46:29 -0800
In-Reply-To: <20261217054630.1711222-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261217054630.1711222-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217054630.1711222-15-irogers@google.com>
Subject: [RFC PATCH v6 14/15] selftests/perf_events: Support s390 in
 unwind_user_cfi test
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, rostedt@goodmis.org
Cc: jpoimboe@kernel.org, peterz@infradead.org, mingo@redhat.com, 
	tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, 
	hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	linux-arm-kernel@lists.infradead.org, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, linux-riscv@lists.infradead.org, 
	hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com, 
	borntraeger@linux.ibm.com, svens@linux.ibm.com, linux-s390@vger.kernel.org, 
	luis.augenstein@tngtech.com, maximilian.huber@tngtech.com, 
	gregkh@linuxfoundation.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, acme@kernel.org, 
	namhyung@kernel.org, linux-perf-users@vger.kernel.org, wnliu@google.com, 
	dylanbhatch@google.com, Ian Rogers <irogers@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_054745_569073_59D2E339 
X-CRM114-Status: GOOD (  10.12  )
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
index 217bf2051fd8..79620cb985e4 100644
--- a/tools/testing/selftests/perf_events/unwind_user_cfi.c
+++ b/tools/testing/selftests/perf_events/unwind_user_cfi.c
@@ -511,6 +511,8 @@ static int cfi_clobber_fp(int x)
 	register long bad_fp asm("x29") = 0x13579bdfL + x;
 #elif defined(__riscv)
 	register long bad_fp asm("s0") = 0x13579bdfL + x;
+#elif defined(__s390x__)
+	register long bad_fp asm("r11") = 0x13579bdfL + x;
 #else
 	long bad_fp = 0x13579bdfL + x;
 #endif
@@ -563,7 +565,7 @@ int main(void)
 	ksft_print_header();
 
 #if !defined(__x86_64__) && !defined(__i386__) && !defined(__aarch64__) && \
-	!defined(__arm__) && !defined(__riscv)
+	!defined(__arm__) && !defined(__riscv) && !defined(__s390x__)
 	ksft_exit_skip("Architecture lacks Minimal DWARF CFI user unwind support\n");
 #endif
 
-- 
2.98.0.rc1.299.g237ac43ce3-goog


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
