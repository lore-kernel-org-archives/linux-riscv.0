Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E1DA606A31D
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 23:40:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AvilMiPc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FPVydhn2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=I/NZQU8Abl70G8upzNmheuGLUmiV5lJEXDS8ISKmuZ8=; b=AvilMiPcT2zX/ndvX4jKmCsxwz
	CZbWJLX9Z2WTzj0M71lrDuIYq8r8eZVPB7u69Uj9eK5k0W9n0GVRMwntpvAYGG/dxGR6vihJh5GLJ
	7pYbQNvUQJrVaUvzUyyclBt+p+LYDoOywQj4sxl9mOerLsHhg3TLCbPLjrWyZIUhaYh2pESfeBHbt
	fWo6dYV/tbdIzBcxngubC8jjql+8F1S3dItLLv8Fqjjti4lTPblWENmWaKxHbCKEEIf1UNwoMG9wp
	zyLCEb7648B+pz0qfAy/H0QUPKkkzpDcBRBvpAe4gLZRTfiBKiV2wmLjfRNqwYUFmMuREPwfs9wx1
	KBe3skNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFeM-00000009Dze-3Mgq;
	Mon, 14 Dec 2026 23:40:10 +0000
Received: from mail-dl1-f71.google.com ([74.125.82.71])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFeA-00000009DfV-3EW8
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 23:40:07 +0000
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b6202bd4a2so461182c88.0
        for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 15:39:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291597; x=1797896397; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vlc2//h9pb5GaelrEWxcVnclL+QrsHlzENUWkUx8w/k=;
        b=FPVydhn2ef2CXiJHFP0fuLVrLkyjCo1m5Nos1z6WzPct1zkP3f/5YcUWn4m3nKTmNT
         BmMqeqGokACWcstsAWuGanoFEFBSjZh5sMKlXhIKShIb/jvv1QrQaGycrobD9UWUe29y
         Y1iLDMtRIktyfjQaCe3gUI1Fg5q8gtZlWr9GSH5UUagqFH2ps9pIpIOezzc4K037I32J
         TkEhoHhyrSFfEwHt+Kul1k+mjTlnwIC0ovynYicvAzh2oF3tBiWN1RvpUJ7YGG1yRmT/
         13moiYb3PBCGKuR2gqBvzPmqYKGfG+y0d2qeivfR8EDFCYftnaHRotGEK80O5npB5Tjo
         i80A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291597; x=1797896397;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vlc2//h9pb5GaelrEWxcVnclL+QrsHlzENUWkUx8w/k=;
        b=ZBtZtbifSxtCv5CDPZVTT5uI8tQ80K93+FYX9BdyCPYKXV3PHge3NBEizyMkrw+Kzx
         6Jg16cfwaXOHBaQEBeGOnFt9PGjsZkZC+Axy7XFnbOvWqXTldVEItwbl11hjzQlqOurY
         lhFFz5WiIYssQbJEf4N4PTkCIjNrITyKSlfxR3BTHf7hpkFmglqbOSxK4fC6jhLUmai2
         5Oy3TspDlYK/NVSt2ABR0zsIhp1PVdxmvLzA33MXmZHPgEydD7jxJRfROJr1MfF5PzT7
         jQQ0vPIOHQuDjJjLNJqw4+j4g4ykzfW4Otk7nbC2atep1W5+xCnin4Lr7bOoXSjTJ+k/
         JViA==
X-Forwarded-Encrypted: i=1; AL+hErHQWdpg1nzsGpD4wAD/KdmlAn7+zOykEZwqPwTiwjMG8z8ULEUMcMO5U/0+0bPvBo4M+aV89z4eXS6XJw==@lists.infradead.org
X-Gm-Message-State: APuU4Z82K22yzvN+brG0KZMiTyodJTUztltUzs5uyoyWOGHp1/7/sfYG
	XXKA4zoCTpyAEhbbSn7q2SZYCuTcJpAjkq6B6KVLAsgFJHl9u53Ltiv4575mYJh8loM1HMPsXD+
	G+kYIO+o0mA==
X-Received: from dlaf21.prod.google.com ([2002:a05:701b:2415:b0:1a7:5148:9561])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:b142:20b0:196:e2d0:129
 with SMTP id a92af1059eb24-1b783b2bfb5mr160027c88.2.1797291596451; Mon, 14
 Dec 2026 15:39:56 -0800 (PST)
Date: Mon, 14 Dec 2026 15:39:27 -0800
In-Reply-To: <20261214233929.2816999-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261214233929.2816999-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214233929.2816999-10-irogers@google.com>
Subject: [RFC PATCH v2 09/11] MAINTAINERS: Add tools/unwind/verify_unwind entry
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
X-CRM114-CacheID: sfid-20261214_153958_913364_1DDFCA93 
X-CRM114-Status: UNSURE (   7.93  )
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

Add tools/include/linux/unwind_dwarf_cfi.h and tools/unwind/ to the
DWARF CFI STACK UNWINDING entry in MAINTAINERS.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 MAINTAINERS | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index efab106fe510..f3375a6beb4a 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -9495,7 +9495,9 @@ S:	Maintained
 F:	include/linux/unwind_dwarf_cfi.h
 F:	kernel/unwind/dwarf_cfi*.c
 F:	kernel/unwind/user_cfi.c
+F:	tools/include/linux/unwind_dwarf_cfi.h
 F:	tools/testing/selftests/perf_events/unwind_user_cfi.c
+F:	tools/unwind/
 
 DYNAMIC DEBUG
 M:	Jason Baron <jbaron@akamai.com>
-- 
2.56.1.987.g2ec0ab4260-goog


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
