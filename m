Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32B21606A31F
	for <linux-riscv@archiver.kernel.org>; Tue, 29 Dec 2026 15:37:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2U7GvwAP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=MGBQha0U;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hb3LnIUM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=02zCRuEWuwuH01Yw5nqea8wSyYkrRNqAoCC4k0XOwpw=; b=2U7GvwAPKTCQRG9cNNwBa+Rldg
	YOBbNquD4AiYajSSHtk8aIQ9XP3z6cyADNpKcAhWLJ3+K1qoNFIWTlhwqVWgfSO5dc5z/8TTfFG6D
	swAgeZQzxjFYTD3pZA3R6sSUyZCHKdIOLrCZ93+aTDn0WKuPG+1kkspc5/BeBm0/XfL5yrKdC2jcb
	aTqCL1Febu7icw/AQQTHY523wbjbIO/LKXE48hOqIOfWfqBBpuMhTuTNBdIBMvw7FciAcwHvamaje
	IyKThOYFgNae+KlZmO5PAxWLlBaHk5rBTJ4KQ1ChHhHra+MtIvwz5XdeJmpilO6y8SKAdt/69VtbJ
	LfUe2Dpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiYla-0000000470b-2w1Z;
	Tue, 29 Dec 2026 15:05:34 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiYla-000000046zb-05KZ
	for linux-riscv@bombadil.infradead.org;
	Tue, 29 Dec 2026 15:05:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=VKjGb46DSt8Z68qf9+j8ZPU3tyCkIJ/4lc7Oa4Yq3OA=; b=MGBQha0Urw46tIEZxAcU38HD/A
	H1lgilA8M5FPSpFZwVIOhziCgqA6GNaMsZPwCl+PbpQnZbGnBTd1YAmZGazYXC1wIjwBbxrr1sqNi
	uG/9jmJHvGUvKCN6O5XTnZcIi4JfZKT9cVpOdrRZdJQbWgAItP1dN9GGeCX6bw70qjt88UKviyd9p
	0gwEi7Al4NxwsOqzbHh0o1zuWg1Ul1629EoFlyznoy5GgBeB1uc4JubXW74xTcKz6EvogpiAL6AX7
	l0BO8F3qEQGqQ0scUmVAh/+pwX2+cr9W77kTwr8t60CzTiNBenLsMVuuh7KamNf9jvXEDpeJ/+zHu
	+jrEAmOg==;
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiYlR-0000000Fh0C-27nL
	for linux-riscv@lists.infradead.org;
	Tue, 29 Dec 2026 15:05:32 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso45265495e9.3
        for <linux-riscv@lists.infradead.org>; Tue, 29 Dec 2026 07:05:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556722; x=1799161522; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VKjGb46DSt8Z68qf9+j8ZPU3tyCkIJ/4lc7Oa4Yq3OA=;
        b=Hb3LnIUM3+21avBN0LDETVBc5NjfnagwV0aFwpwGQfB39EodoQugYhotrh53QJvW8l
         4WcmFYy7xJ3rmq/lT3d6UU5xxMh+989IvWJcOTLGnRUD6I+QYlJnik2UZ6sTvOfFNdfw
         y/aibmjUPmeaPOY0lED1ImB6e6nHCy9hpNu4ZQeLEQu7SToNtyIeWWUPJALjVxZ+dVMj
         MuX0+Np/trHc4v6t7wmp7OV7Orps6+p9S7vnCkqS+hDiqDNUxA1lXD0iod+X7QsGsGz/
         R8o0ScMMq7v4Fe1WeB0qyRwPBeYmG97IYUJEaYvKCAD6anFhEtpEwTfexSsWKJ59c6dP
         SygQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556722; x=1799161522;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VKjGb46DSt8Z68qf9+j8ZPU3tyCkIJ/4lc7Oa4Yq3OA=;
        b=HwgXTzE2UrKpuyIyIwXJYMnrZqQEuxcziuA59wZv2uUkrM69w06WbJrc701uguhDVO
         Bu1isSNyTyILwBn0xwdD4MYugvtYC43ujQMsMPDzOSPdEmeDt7RUjm9cnr8AMkytWUSF
         m6TBmgZnjBzbPmjA2NxUNNImVVPMtQg9i7ZBQfLTBQkRlqmCdFuOkeNLPJytJBvy56qn
         8ikiCF0XvGsXy4CfY8WjiIdo1940JI2nByYqG9SiCMgsyFGKEjSaozrG+Hw/kdZdLpB2
         AGgVZq3dlTN+YiL82/LHqgXO4tPQzAiFH96Pf7qQbGqfbuAK8hcWHsajfODjpnHfdO1n
         C4wA==
X-Forwarded-Encrypted: i=1; AL+hErGuLJqW3TfGqVMZxRKkZcX2LHd+u/m5oz8XRf59BVwl546GzaYA2GijWLuB0ZBQE4Gl5Dd1LEhOCr5mmQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uFiNrTWIA/aKgn8hHbLowpQVHAMNLFdUNZxCvWN6ZUmexKFrsHJ
	Th3yKKhi9TWmlt7il9YX9H7fEVYyr70NkOY/l+RLGv4ayCbRJtLibFgB
X-Gm-Gg: AZFdTZcAleu7BMhW7IloR8iMpaoACGZmBkn8H+LnYGTvEiRUP0/BKxLXXNz3oz1Y45G
	ru4ZdF9jl8RHgCgZ7TyRGl3dqFsU6BiqbDXUYdyf/MWxfkRMUPH0qupdxPb+tkpSyK5V/EzTIn8
	eb3lIvZvOMVfr3erwvRiV6FjL6N2w5yiO3j6eb5B0DfTEnQ52R01gKtXx4m/cLAvcLIOxht17J2
	YyFgeMRgQSRr8nKXT/8+NmI6X0CPMzq/rjNt9Ooj94G126Ayw6VPB3mWWtcob2iaFxHffXSGuAV
	tlfDdIj3A2ESn+WwgMLpPHi0mveQkdQ1ZvFr7L3CV7WXrHqtHnG6lzRV/NrMQeuj9nYfFAczFxP
	5bgf0YiHyC2+k1HiyWKfIIfeJmJdkd6AHXvcIbF8EXNyDbov7S2kez5FB3T5W9OB8KyT1x5CHWd
	7nrUr6Vcux9Pt2WMipId3++4ZxXy1McQB5hqRhi/nl6nd8zY/+9C9xfw6dFbAC5N+R2K0uNFPWg
	TS/N02lyJ39xEAVTQOMYxEjApdFh6VPPr7PbsnPFbbTRefeMIeY4yIzNc10q1CW3FQJSvXfwRKs
	D6jlM/j3y+hQHsIUnxD6+XEldGC3b7DPfu7COeJ44ag+LxEniC1D+Z2FQBQX6xohZfxjtfOqB6H
	cpLJ5Y++S0PRIgTTil2zcBGa6Q6B0vSzJ9WTCZj9sFhll+rmdSqksKcGgI7Bb5Z+lNZPfdu6X2w
	==
X-Received: by 2002:a05:600c:46c6:b0:4bd:d54b:90e1 with SMTP id 5b1f17b1804b1-4bdd54b9cb2mr368175965e9.11.1798556722462;
        Tue, 29 Dec 2026 07:05:22 -0800 (PST)
Received: from Developer ([216.234.217.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm845813615e9.13.2026.12.29.07.05.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:05:22 -0800 (PST)
From: Seke Kazuru <kazuruuni@gmail.com>
To: Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	liveupdate@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	regressions@lists.linux.dev,
	Chen Pei <cp0613@linux.alibaba.com>
Subject: [PATCH v2 1/2] kho: bump the compatible string for the bootmem rename
Date: Tue, 29 Dec 2026 17:05:04 +0200
Message-ID: <20261229150506.1644-2-kazuruuni@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
In-Reply-To: <20261229150506.1644-1-kazuruuni@gmail.com>
References: <20261229150506.1644-1-kazuruuni@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_150530_475793_F3A037B2 
X-CRM114-Status: GOOD (  13.00  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 8ebd2eb87f50 ("kho: rename KHO scratch to KHO bootmem") renamed
the /chosen property that carries the KHO boot memory range from
"linux,kho-scratch" to "linux,kho-bootmem", but left the compatible
string at "kho-v4". A v7.3 and a v7.4 kernel therefore claim the same
ABI version, while on device tree platforms neither finds the range the
other one passes.

Change the string to "kho-v5". The comment above it still said
"kho-v3"; update it as well.

Fixes: 8ebd2eb87f50 ("kho: rename KHO scratch to KHO bootmem")
Signed-off-by: Seke Kazuru <kazuruuni@gmail.com>
---
 include/linux/kho/abi/kexec_handover.h | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/include/linux/kho/abi/kexec_handover.h b/include/linux/kho/abi/kexec_handover.h
index 2f4fb9c63..6f12f5037 100644
--- a/include/linux/kho/abi/kexec_handover.h
+++ b/include/linux/kho/abi/kexec_handover.h
@@ -41,7 +41,7 @@
  *   restore the preserved data.::
  *
  *     / {
- *         compatible = "kho-v3";
+ *         compatible = "kho-v5";
  *
  *         preserved-memory-map = <0x...>;
  *
@@ -62,7 +62,7 @@
  *     };
  *
  *   Root KHO Node (/):
- *     - compatible: "kho-v3"
+ *     - compatible: "kho-v5"
  *
  *       Identifies the overall KHO ABI version.
  *
@@ -90,7 +90,7 @@
  */
 
 /* The compatible string for the KHO FDT root node. */
-#define KHO_FDT_COMPATIBLE "kho-v4"
+#define KHO_FDT_COMPATIBLE "kho-v5"
 
 /* The FDT property for the preserved memory map. */
 #define KHO_FDT_MEMORY_MAP_PROP_NAME "preserved-memory-map"
-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
