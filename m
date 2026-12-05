Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 173CA606A322
	for <linux-riscv@archiver.kernel.org>; Sat,  5 Dec 2026 09:23:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qClcfpp0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m5A+tTLa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=kC8n5GIR5iZIesI+iCGHyOMva3CynizP3NBd6xQ9mfY=; b=qClcfpp0qbX6JsVu9TOBZgyyzO
	7IxXIiHmSnM4GrYkq91YxftjD1HiFYdddlWa8qHHpL+dxOAegXAMaxvi3hVtKAYJkzX0HfbFtnTxT
	oGTk0S7UXhW6wa9pEuhA2t67NciUaMUODyyMTJJ7spqGmAmlJxOQZG+UOwQ5Ge2wnJWeoGbabOdLG
	6R96KNAX1oD8+whfH91dWA47Eq2DHo7m7mNuz+VU+Pf/PYoI5aBpRf4DDQUWJtlJLvSQt5n2ldlyH
	3bj888lPawc/RVxIrGxju1veEI7Hx+fV9UJtlfbOuNA9sYHg26bIqnOtg3Wk3M7HLDWmGrPFJXWjo
	pQU08BwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZlyr-00000002EIH-3BcH;
	Sat, 05 Dec 2026 09:22:57 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZlym-00000002EHs-241M
	for linux-riscv@lists.infradead.org;
	Sat, 05 Dec 2026 09:22:54 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso11409835e9.2
        for <linux-riscv@lists.infradead.org>; Sat, 05 Dec 2026 01:22:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796462570; x=1797067370; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lJ3VTYFiRXs5xEKWvq7wLTP4V4NC88YEC6QO05ssWu4=;
        b=m5A+tTLa9Dl9uP8AkcMTediGpMu9rxroSM4CZU7W+/sLbQklYRQ13AZqxzIJybcZ+d
         EKPvKJ0WvLn6mKJFrMghn1eqQI9gnPREqPyah9k8Xw35RTiKLWF7GHl2N3RPlzLaZjZM
         tBGDGRKzPelY0xc4uuuzhiCbsnG9qB6ajZZakh0nLvIKsQ/d5vnnEt9y83lTL7/2wX4n
         oDSCNcU1CE2xEPcm1pSPCKx2dWWLN9MwETXtOi6DUmxvfWwdvd65L+fOSTKKylzTCcwR
         aI7sxjv0QtYKGFSuERo/rOgfdK7hmsTYOnz6WsKk/gdhBEQaOWf5L4OufCzyEU49R0S7
         YnRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796462570; x=1797067370;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lJ3VTYFiRXs5xEKWvq7wLTP4V4NC88YEC6QO05ssWu4=;
        b=Ex30EtfxaLSjVdklpLwBo6E6JNeIDWFxxBWuS0DLQ37J4CUdKjppt+lfh56itZxzH9
         oC0pKM2FuZ4RoDK0uB/ht9RECJor++ULvSxs62aAqwCOr2yjtDo0aKe8YEIg0op43ToJ
         NeWWPVQSaQFbMQ/RlAvrvzlL5RLOCKgfXKnP65qNKgRXqxq3/GuxgVXUwWH2vRPaZ5ly
         ze0MMM2oQ1rVy08oZkxSAnhvvMQ8PlzoLGtwGUPi9ffpVWE7ncDAY1RizewozBmZvdCl
         e+J95ggWYQ3jxGil8OskLagtSZndWqLvL1fRmRGkrbmgbKw6GfhLntOzexXxmmwq8zmx
         IMrQ==
X-Forwarded-Encrypted: i=1; AL+hErEwzK9VtypSKuUY4SHWP4OWK0qz2DmUJwTamhfJiTjDsnmZN1gnrhCuZdMqQUd+n82OJ330+ducHkNeLA==@lists.infradead.org
X-Gm-Message-State: APuU4Z9IWPjeKR8lT0K6+br7lj8yxWbUwrYEXPNgbPY1lWFQHgjmn1At
	JNj+mFfJ3Xw5EcFJZY5bCmTwh0/vVYl/eevkXcSY/H8DYFhPug+KW+l5
X-Gm-Gg: AZFdTZfvNjBiiq9MViWdfTsu3ZcBnDoLcJCWWm0yQl3QSHw6FowqbwgEKbASVsV0fW4
	e1rYTlTUARYMjaduYT6Zd4Jyvg+7TObCWV6q9RJ07ZrlawAC1sTqqJjkZ9f27i/maYedOL5Cr9l
	2QC/6mNcVgnremxd6m8sO0YV0pgi40Hkp4dfLn+pZm7KczS7b4OvzWqJxatGwXSurV6o0CXyKIi
	ThEqHiur0M6ksiiVMQRzqRn89Rr4/u4JcaVJikSe3P/IEirbQak9DZaUAS3wU1i+c9axCpSM7a7
	1wLWgLqU7JFSCYtFhKInqIJBrAJzyTyZezxEGQFegHkzUZjqsikRgv7NNDIRJctGvMxemp9BJ1l
	IzhXZf0HSJItozmjgzuq0S+iyDG0jwEfFX5P4+lAJcHmlfmJCQLc56Ep9pWlCLj1WDMD2crwt3v
	wJmShb/gNEy2tGuPr13B6wbssQuYdw3JdkVbKx5gdz85VhsvBK6Bb15sS4ltEEhVgfOAshoqq7n
	c4pSA5kneKsbSb0le1oLWvDLgWUgz92cCAsTWEpnf1UVIAT9GG1FvyAg7vacuxjwguiquZrSvrF
	eQhuovU7Ud1OAtIwB2fUHnhoSKzgFTutS6p9jN5Gd5M8z0yZrsaWT1bcxvbrBM8+7IL0uq0=
X-Received: by 2002:a05:600c:3acd:b0:4a4:3a2d:15da with SMTP id 5b1f17b1804b1-4bbeb8cafadmr82631205e9.15.1796462570178;
        Sat, 05 Dec 2026 01:22:50 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe21895edsm219288115e9.15.2026.12.05.01.22.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 01:22:49 -0800 (PST)
From: Christian Sagstetter <christian.sagstetter@gmail.com>
To: Shuah Khan <shuah@kernel.org>,
	Paul Walmsley <pjw@kernel.org>
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Charlie Jenkins <thecharlesjenkins@gmail.com>,
	linux-kselftest@vger.kernel.org,
	linux-riscv@lists.infradead.org
Subject: [PATCH] selftests/riscv: Report mmap layout test failures
Date: Sat,  5 Dec 2026 09:21:51 +0000
Message-ID: <20261205092151.1904374-1-christian.sagstetter@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_012252_599046_DD11DA09 
X-CRM114-Status: UNSURE (   8.80  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

run_mmap.sh returns the status of the ulimit command that restores the
stack limit. For example, on riscv64, running the script with an
unlimited stack makes mmap_default fail its top-down layout assertion.
Even so, kselftest reports that run_mmap.sh passed.

Remember failures from either binary. Run mmap_bottomup only when the
unlimited stack it needs can be set. If that fails and mmap_default
passed, return KSFT_SKIP. The script runs in its own process, so its
stack limit needs no restoration.

Codex helped find the issue, write the fix and changelog, and verify
the results with kselftest in a riscv64 QEMU guest.

Fixes: 4d0c04eac0c2 ("RISC-V: mm: Add tests for RISC-V mm")
Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
 tools/testing/selftests/riscv/mm/run_mmap.sh | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/tools/testing/selftests/riscv/mm/run_mmap.sh b/tools/testing/selftests/riscv/mm/run_mmap.sh
index ca5ad7c48..1e53f6bf9 100755
--- a/tools/testing/selftests/riscv/mm/run_mmap.sh
+++ b/tools/testing/selftests/riscv/mm/run_mmap.sh
@@ -1,12 +1,15 @@
 #!/bin/sh
 # SPDX-License-Identifier: GPL-2.0
 
-original_stack_limit=$(ulimit -s)
+ret=0
 
-./mmap_default
+./mmap_default || ret=1
 
-# Force mmap_bottomup to be ran with bottomup memory due to
-# the unlimited stack
-ulimit -s unlimited
-./mmap_bottomup
-ulimit -s $original_stack_limit
+# An unlimited stack selects the bottom-up mmap layout at exec.
+if ulimit -s unlimited; then
+	./mmap_bottomup || ret=1
+elif [ "$ret" -eq 0 ]; then
+	ret=4 # KSFT_SKIP
+fi
+
+exit "$ret"
-- 
2.53.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
