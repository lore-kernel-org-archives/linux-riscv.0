Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5583B606A31D
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 21:29:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ePPFJyMW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lQzGJpMM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=4wFrsQML802Uu0kMFdMH1K8LwsIceZ71Ix1XTKOtQ84=; b=ePPFJyMW/hWrCKnxbV1WVFFMni
	1jxo/G8QcOB5Z/rj8Wl3F9YrChUp+0O5rKheIRGLSWW3X9b7pBIJGFy8nM0itZVHa+4Ay8aCceRHz
	9N6lSgAWdbM+qCbDmN6TwHJ9kzS+WzxcpMSe6+VChqCXYvT8iV1VHmIP4jGsi7OxbWli0/osiz/ld
	XpYc3CD1MaPEQDtcF2km/Z8H8F6KthGDaWOCETVYVKutp1SAPEaU2bgP3eAgvcvZ7n7WLUlIdos3W
	6kWVbZn1RVR3/PgoFuiDdAwr7e5Wo2iaTI6wS1lar3nXFLQFDI87Pb9SoOTWhFrtHXFzGooRtE0N6
	Or7Lo4Gg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagGi-00000007Rt9-3OCN;
	Mon, 07 Dec 2026 21:29:08 +0000
Received: from mail-oo1-xc45.google.com ([2607:f8b0:4864:20::c45])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagGX-00000007Rhv-1JzY
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 21:29:04 +0000
Received: by mail-oo1-xc45.google.com with SMTP id 006d021491bc7-71ae9b6983eso4512286eaf.1
        for <linux-riscv@lists.infradead.org>; Mon, 07 Dec 2026 13:28:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796678933; x=1797283733; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ct8pFyUwhbYFiyiM5iI0cG5wRpBbCQXxevivewHxzIw=;
        b=lQzGJpMM9GCpM1M27y02YyNLv65wZ1zh8IDDaCQdvU+moQJIxd1AnSNyzf6wvLv3F5
         GWYbgUSJX4iQXs4liMy04qrMNZC1XiXNxVOzspjNlby5H45a5zWmUdkT3yVeX7SnELGj
         BoNhuFEVLIoHzBLuAzQlAJmuvMAiXcx5DWit3RIa900nohdGryL4v9klmEXASVGsZVLq
         m5UHbmEu0BXyUyWnWrw8NvK2oj/kKLnaBUUO8JIudT42KOeSflHoiZdi0uUAo+YHD5Q1
         BM9ZtLF6i1vIPUFz4oYHfAvBPYb1aECbe8z0ZQSNtYvMETzHSLVJljALBayRVEf6MokX
         S+XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678933; x=1797283733;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ct8pFyUwhbYFiyiM5iI0cG5wRpBbCQXxevivewHxzIw=;
        b=mqmRliI97sMf7V9dp0cgC5azIbj83vIFAU6Qx38TF/7/ZfW5IXg/sNmh/g/G1OoMq+
         34TJP3tOABWt9j08Ok8waYOO4NDnZOTpxyn/VxzlbevZ6RaX3Rc8rAV4O4/E0z5g7K37
         mJDNDmmxGpmOPZHnaEIdCqBaQBUoRDdBX247U1/8yd1hl0S/Ok4jmG4E1Wh9ZW181ZEZ
         QiN9L1PaRJ3xmkGupDpWcFpx5FgrUFbU64FVI6LORUeYKdFVZHcfUGxLoNX8VVLWlaXn
         1Vt0jFow3uCaNRe9ea6BMa77MDnPEXtnFWBE2+P5Xj7XkmSgRKuRWXAMhONFdlNXNIf2
         v0ng==
X-Forwarded-Encrypted: i=1; AL+hErHVKZoXboqcwyvSmOdwGBi1xXMAVj5PGYgeZz7UKXunYpW1UZ7OGH0rcCWNXl6WJgCAV6y8FXfGFJWzeA==@lists.infradead.org
X-Gm-Message-State: APuU4Z96THIA/E8hUjaJAN87w883ozjw8/VuGhrhIgjLJLWeFhuH0rj8
	EiKj68UZq8VKUDRmbvwj46oXlsOV/WLEHmoZFQydQ1ToxJtacNo0k2O6AihyAvjmJ5Y1qq1217x
	HlF/Vq7xAdw==
X-Received: from oatm18-n2.prod.google.com ([2002:a05:687c:4492:20b0:4ad:867b:6ccf])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:c745:b0:71b:d05d:6a43
 with SMTP id 006d021491bc7-71bf1ad7142mr6570342eaf.7.1796678932470; Mon, 07
 Dec 2026 13:28:52 -0800 (PST)
Date: Mon,  7 Dec 2026 13:28:16 -0800
In-Reply-To: <20261207212817.1541814-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261207212817.1541814-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207212817.1541814-10-irogers@google.com>
Subject: [RFC PATCH 9/9] MAINTAINERS: Add tools/unwind/verify_unwind entry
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
X-CRM114-CacheID: sfid-20261207_132858_269550_AC3CCEBD 
X-CRM114-Status: UNSURE (   8.01  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index d127c53343fc..dac13a324543 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -9505,7 +9505,9 @@ S:	Maintained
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
