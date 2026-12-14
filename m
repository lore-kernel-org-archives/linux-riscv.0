Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3284B606A69F
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 23:39:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4RcGPxmv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T37ok2jM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=kVdDkpoD1HACc2wqRY9EgS9IHoSAsdHPaTzUjC8hC+w=; b=4RcGPxmv6T6BZt69LTqWIpY47+
	2bFKSqntgFrBFJZfNCs7Osssg3RkV8mXGmMYPv5J+MNUWTu2pi5DZFHKHw7z9C4dKiJdiKJJ4ysx6
	pG1y1AfOgFnYjpzraVX96PChOGi8nM2zw5PrDX/V7jwIJGdzC8UHQ3wiQ9kEyqEgUpg2Q2iyldFKW
	sEKwaTR3wYZLu9n4rc3ZKzeMmarb/Lqy+snQnwcS228yI7Wd8CbSKPi29P6GPCpedqxppO836feP7
	nkzXLDUqi9pa5lHI5+pHL23quNP0MC99LrUGkxWhxO+dkW99e3hpgfYv4QW9tJZYck8CbJkSGEA/T
	D7mxG3+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFe1-00000009DUK-1t2s;
	Mon, 14 Dec 2026 23:39:49 +0000
Received: from mail-dy1-x1345.google.com ([2607:f8b0:4864:20::1345])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFdy-00000009DPw-3rVS
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 23:39:48 +0000
Received: by mail-dy1-x1345.google.com with SMTP id 5a478bee46e88-30bcb065bfdso127652eec.0
        for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 15:39:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291584; x=1797896384; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k8mDVdr7lx43ru9hEoQSk7HNQc6qiFg4qHhG4lO6vbg=;
        b=T37ok2jMLzC2U/ifmYLUzJvMCw8p4F/WYcEVhBcDs/En5CZfsbtZEhyenJFGA0Zw3z
         RhBoTM81iGmmalADjJbOC2PiPoTaKiDKGKNagQB+vboCtwwewkd9xssG/VirFsRuw4IG
         FfVq1TQZNM7zGD/n2iNH1wzk/uF4nWdd+8CTqVQPDAAH6/Ng0OgWpavSNqdxLFzaRRjO
         FoKaWthtZ6MIcQ5QvzWQkAyRXoYXDKahaU3hg7nHKbaS8VQSGwGteXNOIkxl+XlidOjr
         QR90fAjb95n0Fma7hKDIWma3zCqNHJA17o/mKQPh1LrLKad+mFPD7D19HAp95SulTnR6
         9PVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291584; x=1797896384;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k8mDVdr7lx43ru9hEoQSk7HNQc6qiFg4qHhG4lO6vbg=;
        b=SNkdPHaDlo6fP/1skRKHsno0QA5h1g15xLd7GQ1XuPfkPcaLrH/kRTfOinkkOSdO35
         i19DmoPr1PqH97Dr1Rp7kQcTxYyOZvjVKHdlx2TuF30wcnOwPA0YokOv828ygT1hr0EN
         4gpjga4+zqeAfXCCDFVgvRkaN6waRo4Lic5xGl0WrXXLVmG8ULPAtNdIpEx+C8Yzufkb
         k4W2CDLx3EzxqP+FCDd2+agVAoUkDxG2oZZT0rj9/toOhpYl8j2ew4oZ2A5UX3ByLLFi
         C5JsgcjEI547fDjeZWAQq46YK0qRjlj5adSxumML+0wV3NgnDmv45oKZRH5MWKw2eUU9
         g4nQ==
X-Forwarded-Encrypted: i=1; AL+hErEUefoxd7dYuQBcG+qutNUANqf9cFEfdoQa6jbehK+9Arj7bStUTqkarXYk1RztKkQQi4DMSFxdhAnobw==@lists.infradead.org
X-Gm-Message-State: APuU4Z+h1xG67idzHD6jdQhifga5eD9/82UjXfl7YSB00DtR+V3O3xNm
	VydHFFOk9Lssz8+x6KEVIKtuCFfckBwWzkpPzfpsDaqJ6qc/S9VJuABZAcliqYl0vy1lb1iReV/
	LLZTW9KN/mQ==
X-Received: from dybfx29.prod.google.com ([2002:a05:7300:c39d:b0:387:1741:8d69])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:1803:b0:386:b494:864e
 with SMTP id 5a478bee46e88-38a40b346demr416202eec.15.1797291583840; Mon, 14
 Dec 2026 15:39:43 -0800 (PST)
Date: Mon, 14 Dec 2026 15:39:22 -0800
In-Reply-To: <20261214233929.2816999-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261214233929.2816999-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214233929.2816999-5-irogers@google.com>
Subject: [RFC PATCH v2 04/11] tools include: Add linux/uaccess.h stub for
 userspace tools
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
X-CRM114-CacheID: sfid-20261214_153946_974966_2C319067 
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
