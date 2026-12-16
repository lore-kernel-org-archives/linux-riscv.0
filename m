Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61E5D606A31F
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 05:33:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=33NEFgZB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GtxCD9rn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=UaFMxSZpY4Y/Tqb2DBGlijLrM3ieMF7cFwO5tju+PZ8=; b=33NEFgZBIhrAHMJei6q3XH3F5L
	9tEAv7i+IyjdWfrwaSJ2I8fcgtUQ4VIlpTBV6LTSpjxjGGgGSvHxcrST5NlFr3T8oZSyJFMWi76Ps
	r4tNGyn9eBqIldrJtBVf2Xge09XcSj1+r2fjpivYl9SqW3ZZb+2LUpkCHgHlvYiz9WyPrQ2hpkcZQ
	uoKCrBHW0/YxjCOIRaU1Gc454kcuyR3wfo+k+4Lsm84GWGH4AYd6M9iyf32uZ8e4CuOyqLYMOMaOE
	Db7D9x4kvh4CnR9eMXySmc3YxQv06OjH8vo/vMezFb1Z5fGIMctZxOXL56Bq/qqPOqizNHCr8MCHn
	KAXkOGfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhdn-0000000CW0I-2CHy;
	Wed, 16 Dec 2026 05:33:27 +0000
Received: from mail-dy1-x1345.google.com ([2607:f8b0:4864:20::1345])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhdK-0000000CVKa-0QRx
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 05:33:03 +0000
Received: by mail-dy1-x1345.google.com with SMTP id 5a478bee46e88-386c3309469so2310249eec.0
        for <linux-riscv@lists.infradead.org>; Tue, 15 Dec 2026 21:32:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797399177; x=1798003977; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m2WAGlguMENC1SC/bVEGK54h618zmQ2REJ2ueUgV2AQ=;
        b=GtxCD9rngUEY7/pdQ4Aj8Eh+neusxw6QHeqbvQTaXq2+qfejsa5A58rehAGxKqRAm6
         iraCXvBrGGDfJnk0hU9UNaE5hJr50bE2J6glIQxxQKJJedFMYInQ+Lg/ZSgYHtNw6JxL
         YtWEH6piKv6CMtRt3SCEoOh9IZS7uPhznxYzYg6rgQtRjPLumcbgrvJUjcyg8mgxX+Sa
         3oWTYmEe14cRq5eOsP2fza0fUtqZpNQ8sVtn1PyLHzGg5kvkwY6pT9HoxmloENR9yA21
         hUmQ9Z/RFnWAGOETfQLo31T0nBtIzqJ4qxesKdfUt7EXErAFrhd7DvFCum2TQqCoivNM
         665Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797399177; x=1798003977;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m2WAGlguMENC1SC/bVEGK54h618zmQ2REJ2ueUgV2AQ=;
        b=sKRJJN5pyImhbJGfc3T+pGNfzwC23ckR5wtjNPXuLkgZKWsBRDTuZSs8PVI6LXndEc
         zpbzD8Z2R2LlEp321GW0WkDFMaHZXsovxJgi2HTQ0CMllT+Ik4fpVWPQcBfb/bfJUKsc
         AhP3pquR3bJ3EKcnpaFbkbZvybJ1t6rvpJib+b9HScRdtQ/GX0tcoyXfyycgsIW/rQCy
         xbR4dOnGju3fiRNHrRvozttZOhg6noNf9pLQkK4dTj+1WMAnHPm6L5n6I175zpSS1ujJ
         aM0miV61xinKtDJIwisZpUy21PjMplSbKMqzuNwBEHsZ05JLcbyPCwDJmi7kNod4rRp3
         I6Cw==
X-Forwarded-Encrypted: i=1; AL+hErG2I+LLnsyAPRQnftdYv+IDc1p+TVLbS5+Rl3ZZpKQkbc/yB3dCpNg+N6frZzbxiV+pnhRpb1kNhTzo/A==@lists.infradead.org
X-Gm-Message-State: AB4q+uGJLjbeS2Zuebnq7OzF+OFrQuygLQv3awHE9R0HhsB7le+GGaKS
	TyaxTBGgPuy9e+UUfpgu6Ec0GB9sxl4Yum2LNcjgm/hbfb1IwMQqfUTFqlhY6jgtRhumDyd/Tyh
	oNwFjubYoAg==
X-Received: from dybdr15.prod.google.com ([2002:a05:7300:b28f:b0:386:9d73:d06d])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:220b:b0:386:959c:11ac
 with SMTP id 5a478bee46e88-38a54377462mr2504471eec.6.1797399176926; Tue, 15
 Dec 2026 21:32:56 -0800 (PST)
Date: Tue, 15 Dec 2026 21:32:22 -0800
In-Reply-To: <20261216053228.145757-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261216053228.145757-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216053228.145757-11-irogers@google.com>
Subject: [RFC PATCH v5 10/16] s390/vdso: Keep function symbols in vDSO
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
X-CRM114-CacheID: sfid-20261215_213258_171038_DA630F25 
X-CRM114-Status: UNSURE (   9.79  )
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

Keep all function symbols in the vDSO .symtab for stack trace purposes.
This enables a stack tracer, such as perf, to lookup these function
symbols in addition to those already exported in vDSO .dynsym.

Signed-off-by: Jens Remus <jremus@linux.ibm.com>
Signed-off-by: Ian Rogers <irogers@google.com>
---
 arch/s390/kernel/vdso/Makefile | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/s390/kernel/vdso/Makefile b/arch/s390/kernel/vdso/Makefile
index 54bcf2984ca1..c8a1760d662a 100644
--- a/arch/s390/kernel/vdso/Makefile
+++ b/arch/s390/kernel/vdso/Makefile
@@ -52,7 +52,7 @@ $(obj)/vdso.so.dbg: $(obj)/vdso.lds $(obj-vdso) $(obj-cvdso) FORCE
 	$(call if_changed,vdso_and_check)
 
 # strip rule for the .so file
-$(obj)/%.so: OBJCOPYFLAGS := -S
+$(obj)/%.so: OBJCOPYFLAGS := -g
 $(obj)/%.so: $(obj)/%.so.dbg FORCE
 	$(call if_changed,objcopy)
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
