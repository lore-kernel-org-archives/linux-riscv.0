Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 529CD606A6A1
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 21:28:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y/ZW3exR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YkeR/P7K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=kVdDkpoD1HACc2wqRY9EgS9IHoSAsdHPaTzUjC8hC+w=; b=Y/ZW3exRHwcIDJ/O+sF13weiRn
	XQYmul50C+YVZry3dawkhMSGZNVxUH6+cR7TCi7OJSFLPKMsL7n64Ta0v9TRzNu9sBrMI1XkExXo2
	eZgdYfUX4Gbs7+FgG3iYjnRaHUE3+h9qM+DMySC08joV4K3iTUm6Q3hOalMmYArCumT3aiclNoZxl
	hUNs1+BqaO3Qk6mu0WHDRmF+cJs/dvmA5SvAe1U2JMLs0GcW3o5E4UpTehswLbupe99X1/gUjCqVj
	HPt1J3Xxnvy+eX9czblI4VGPGyr0TByrnMVDc7TiYdJFLsESlXAjt1M9GkgM83CEIYWAK6M3HCEpP
	8C2vvBoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagGN-00000007RbZ-3Kuf;
	Mon, 07 Dec 2026 21:28:47 +0000
Received: from mail-oi1-x248.google.com ([2607:f8b0:4864:20::248])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagGF-00000007RTz-2Mtq
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 21:28:45 +0000
Received: by mail-oi1-x248.google.com with SMTP id 5614622812f47-4cc89e86e4dso4814376b6e.2
        for <linux-riscv@lists.infradead.org>; Mon, 07 Dec 2026 13:28:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796678918; x=1797283718; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k8mDVdr7lx43ru9hEoQSk7HNQc6qiFg4qHhG4lO6vbg=;
        b=YkeR/P7KawFqtem701ts9maoMNUHoB7YhrmK/ZLR4+7D2I+qcRWLxv47EuA/kUWzcs
         HX/tja7gj5cWw7RwytIdMSCcC7q8kJ1L0MgTaokvRIQCosSTZO5YRl1VX8agBqctKpWO
         jyLw7kcg0MqFbVndR2eo8mvh/V8ab/QsNX0ajIEV35rEdAvMfPP6+rmWyL+b4VGlZ2gA
         Or7MDb6mtaGlvKz+aR4Sxl5DPQbjzZnNoMFHDePE1oQedJ/3z45/prxKDwGHcbsWNtVL
         uRJ21JVFT/prfWcDRz7pGoHq3H8P0Ywaakuo5y9na21VKKxNrngp0isD5GOCQQMKlvCh
         Unmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678918; x=1797283718;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k8mDVdr7lx43ru9hEoQSk7HNQc6qiFg4qHhG4lO6vbg=;
        b=mBV5oA4goQvuejhNueU/VQw2/ecIzokaYHjbxWKHlBSZ5dGpi3sbA1gHn9sCiXE2+D
         bU00H3k+ijuHhF6MgzcKNHdcQLRulZpHFqm4CnSWE3ACLtuyOwJpKxuApBbNCj/iUiJM
         6Pq+yzEntfGVL6+QB41iSVg1f2kvKf2lBnVcmLtu/RgAXspk/NBg/rOx7t7bWhD41pff
         W/A4j/N3rJeIBsJtAT0EmOInJ2ZaO0g/cHPig0P5dAFgkCrU9/3BcW/E0VfwwgJLbXLa
         /DLGG93Zs0DQYVh3vUqB7+6d8qDaRbo3Uoiy+boflkIwTVcSP4xdlzzKCEezRMKRKX+H
         y35A==
X-Forwarded-Encrypted: i=1; AL+hErH/r1Qk6vI8tniNbSMRx4rTEyMbzrbEcJr9QGMH/uTBE+PDGmLIJWdcgnBPndmloQrNCguJ4GzdVKWy4Q==@lists.infradead.org
X-Gm-Message-State: APuU4Z98P/NbwJ59321lF1w9VSaqafkcU7AqPGa6O53CSOMC3XKGo2qX
	F+3QLg06gy4/stHQ5h4xcXRoUb2hn1TKnYHHclgZLfOxKzdxQClIjBR/xTvZ79ViQSoxZ4B180Q
	oDbSBOcLCUQ==
X-Received: from oigv2-n1.prod.google.com ([2002:a05:6809:6c2:10b0:4f4:549a:d85d])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1986:b0:572:72d4:9ac9
 with SMTP id 5614622812f47-57f207be25cmr10369808b6e.27.1796678917695; Mon, 07
 Dec 2026 13:28:37 -0800 (PST)
Date: Mon,  7 Dec 2026 13:28:11 -0800
In-Reply-To: <20261207212817.1541814-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261207212817.1541814-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207212817.1541814-5-irogers@google.com>
Subject: [RFC PATCH 4/9] tools include: Add linux/uaccess.h stub for userspace tools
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
X-CRM114-CacheID: sfid-20261207_132839_624159_16AE9586 
X-CRM114-Status: UNSURE (   9.94  )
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

Add a minimal tools/include/linux/uaccess.h providing a no-op
might_fault() stub so userspace tools under tools/ can compile shared
kernel code that includes <linux/uaccess.h>.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/include/linux/uaccess.h | 9 +++++++++
 1 file changed, 9 insertions(+)
 create mode 100644 tools/include/linux/uaccess.h

diff --git a/tools/include/linux/uaccess.h b/tools/include/linux/uaccess.h
new file mode 100644
index 000000000000..5a9e6bf4cfb5
--- /dev/null
+++ b/tools/include/linux/uaccess.h
@@ -0,0 +1,9 @@
+/* SPDX-License-Identifier: GPL-2.0-only OR MIT */
+#ifndef _TOOLS_INCLUDE_LINUX_UACCESS_H
+#define _TOOLS_INCLUDE_LINUX_UACCESS_H
+
+#ifndef might_fault
+#define might_fault() do { } while (0)
+#endif
+
+#endif /* _TOOLS_INCLUDE_LINUX_UACCESS_H */
-- 
2.56.1.987.g2ec0ab4260-goog


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
