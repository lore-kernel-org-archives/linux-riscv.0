Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A6D9606A31D
	for <linux-riscv@archiver.kernel.org>; Tue,  8 Dec 2026 02:50:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l4FtXMnd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tgiEn2TT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KPqfxVeYVPiqvCTpSubEs+Zb/Pje3eSD0ZNdsD6vMC8=; b=l4FtXMndpNoUvKc7hCmyu2WDVX
	4KUPwj45toSdBJiAr0j2JaDNdChp3PT4xFJ356f1G/OpTny9dhRXd+rPWqQycJB4Jp8rEnSe4DZRm
	tRO2Agxy98+APrychqBuW6ADGUX+lhkIq7Gq1PTFMk9SxT3slh6ViGPl5kGeR5FgAi0I5DMdYAsfs
	wc5716RhHuY9R5P+kLUa1t+mORdDY7Ph1QbQEJArqiSnr7EGoN5A4GLW3yB3BBDjX1rQmFROcSNPB
	9eqAgOcHdx5GFObttLPAf2elYaIQJ7x1sp2mXmlyV2K/WACXeZj1sDwogHRmtX3F7GqoG1gQeW7FF
	93sl2gPQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalHy-000000081ej-0AsB;
	Tue, 08 Dec 2026 02:50:46 +0000
Received: from mail-pj2-x05.google.com ([2607:f8b0:4864:39::5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalHu-000000081a8-3Mbk
	for linux-riscv@lists.infradead.org;
	Tue, 08 Dec 2026 02:50:44 +0000
Received: by mail-pj2-x05.google.com with SMTP id 98e67ed59e1d1-3b468d0dbf2so647523a91.0
        for <linux-riscv@lists.infradead.org>; Mon, 07 Dec 2026 18:50:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698242; x=1797303042; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q1CD6Jcm01uLI/XsGbEHjkJgZoQpD7yQ/2IjdjsW4/U=;
        b=tgiEn2TT5gopooWQ4M7ncDjDcdjoWmGb6Fcjdc4NoPh/ZwfLcfOYsTC1Vjdze8FnVq
         mhMZewfgWzKzPfvDSxiBNKV4z5oHfHosE9EOA6ejqRNejRv83zBoBwk04iegJ93kK3dC
         drXHIrGyYTIlPL73TBz+2IjnLNwDSAHr4GAcbjxuLv1RiZjRDwa8B6h07T0Z5VzsSYXJ
         qqTNHiALBlDweWMjqf0DkVMV8nodXZizNAHssecVLRLejhjizesrPWatiFMOjEalEYgi
         W8cHUNOMm1Vcr7SH/uhvpkCb4TLSqT3dPF8/5qHVfxpqYr3jY4U+JP+Dk0uMD05rNy4t
         Nugg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698242; x=1797303042;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q1CD6Jcm01uLI/XsGbEHjkJgZoQpD7yQ/2IjdjsW4/U=;
        b=PannGS1v2zVoWCt7zynOSMJzfkzG/YUoiTALXabvLyeY1mgcGaJLIAtugs0RPc98XF
         FvugoLHIZoyvg8a/iBXq55Rs7mmkJZnC2/pqH+BUHZ+a2xOXHUuc+XdJ/fP4wwK8Nndx
         lOoXtInUD7L4bkA7AR+jUODjDjRzC00vm14UlruOXk+KQ70Hyyds6v0hlXd+CY+jmTQX
         AFPBqxN0kZqSE2J2vrFVFQhESDYQf2RMkVLWnqvCicwMdlH2nNLAbr31oVTOWHzO+ukc
         AO9hk0YWiFeMMZAZEG4AqOnj2gNNYFN3SbqF0MSUtjJnoMEEJNOiBiXLZsp+x76BcwaS
         lKZA==
X-Forwarded-Encrypted: i=1; AL+hErFM1rQcuvGQHCXjqkvT9+NCmkMKu2cX2XlXizcbXKc90+oQQpAgW8DTxyV6MLB3Hq2XjfSoyHK+3zH2Ww==@lists.infradead.org
X-Gm-Message-State: AB4q+uG9LJaGoIF9z1Il1arEZhcXdMlzOVl3hv1zueeG7/2W4KOIcQNH
	rZgE4BjfHzgiuq7IoUUPZaCPSgjBd4RMbl7NVB9X1YwTuhJJBPbDKDBw
X-Gm-Gg: AZFdTZcyRqiz01IPg9wAuLu7Q2Ngwb6u5vqpd1dzE8mdi7ovAVO/Zcig4xWiEDWUecx
	FtyaRRXkMcAQvFYjuwRgBoZ7tJB2u6QMKJ9pFIbN5W5jQq+fQN65b917lOJW1+h9+wIXkx6pX2m
	XS459fcxX/ZUrm+KI66E/okWSkd4HEpVUwmEWvGluMIGFHVYc5pP3ce8bhnr9syQtMlb8my/nrP
	NULLyBzzr7rBAlFFGJbqiY8eVfBU0dAWETQPNJ+6Ourv2zrBzVG1nuZYR/9Cgk2xBWBbRKbqRx9
	Kx0seCIVOeoLwPpdw03n+KpniE9WRhmhizy7U02/l3zfsIWWIzLSNkFDOkHvFNGm/8m8ZSRC7cd
	5M0NLw6i67Po+kp421VMWGDAyLvPEJGYLOvodN8TEqVuI0L7KgGlGe3eva5yFn8VTpTd5+p9nJB
	7ODQB5bwlDxIWKXzyQe5JSnm7nBpBnyGUpk5DvFhU8Azw4ujwdfBW1nvXharlL7cVgxJ+lWUEUl
	h/rAEn7moqqE+jtAsfU0/m21ZygS5D9lnLzlZIfCOa0W7hP1eXZBBnya3rrcrq91F6KZlO+BG6w
	rvsieXGYq/i0PwGGnNrlmGLjtVWO6CLyZyEm/DXNZw==
X-Received: by 2002:a17:90b:4c86:b0:3b3:c998:6d6e with SMTP id 98e67ed59e1d1-3b5e066eeb5mr11000903a91.37.1796698241732;
        Mon, 07 Dec 2026 18:50:41 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.50.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:50:41 -0800 (PST)
From: Wandun Chen <chenwandun1@gmail.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	robh@kernel.org,
	baoquan.he@linux.dev,
	rppt@kernel.org,
	m.szyprowski@samsung.com
Cc: catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	chenhuacai@kernel.org,
	kernel@xen0n.name,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	hpa@zytor.com,
	saravanak@kernel.org,
	akpm@linux-foundation.org,
	pasha.tatashin@soleen.com,
	pratyush@kernel.org,
	ruirui.yang@linux.dev,
	robin.murphy@arm.com,
	ruanjinjie@huawei.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	iommu@lists.linux.dev
Subject: [PATCH v11 4/8] crash_core: replace for_each_mem_range() with for_each_mem_region()
Date: Tue,  8 Dec 2026 10:49:28 +0800
Message-ID: <20261208024932.2843062-5-chenwandun1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208024932.2843062-1-chenwandun1@gmail.com>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_185042_850132_7FC6D7C2 
X-CRM114-Status: GOOD (  10.75  )
X-Spam-Score: -1.8 (-)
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

From: Wandun Chen <chenwandun@lixiang.com>

for_each_mem_range() skips MEMBLOCK_NOMAP regions implicitly. Switch the
weak defaults to for_each_mem_region(), which exposes struct
memblock_region and per-region flags, and filter NOMAP regions explicitly
via the new crash_should_skip_region() helper. This prepares for a
subsequent patch to extend the skip filter.

No functional change.

Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
Tested-by: Meijing Zhao <zhaomeijing@lixiang.com>
Acked-by: Baoquan He <baoquan.he@linux.dev>
Reviewed-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 kernel/crash_core.c | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/kernel/crash_core.c b/kernel/crash_core.c
index 43c0bb0ddc8f..394a0bbcd01e 100644
--- a/kernel/crash_core.c
+++ b/kernel/crash_core.c
@@ -283,25 +283,34 @@ static struct crash_mem *alloc_cmem(unsigned int nr_ranges)
 }
 
 #ifdef CONFIG_ARCH_KEEP_MEMBLOCK
+/* Exclude NOMAP regions from the vmcore. */
+static bool crash_should_skip_region(struct memblock_region *reg)
+{
+	return memblock_is_nomap(reg);
+}
+
 unsigned int __weak arch_get_system_nr_ranges(void)
 {
 	unsigned int nr_ranges = 2 + crashk_cma_cnt; /* crashk_res + crashk_low_res, +CMA splits */
-	phys_addr_t start, end;
-	u64 i;
+	struct memblock_region *reg;
 
-	for_each_mem_range(i, &start, &end)
+	for_each_mem_region(reg) {
+		if (crash_should_skip_region(reg))
+			continue;
 		nr_ranges++;
+	}
 	return nr_ranges;
 }
 
 int __weak arch_crash_populate_cmem(struct crash_mem *cmem)
 {
-	phys_addr_t start, end;
-	u64 i;
+	struct memblock_region *reg;
 
-	for_each_mem_range(i, &start, &end) {
-		cmem->ranges[cmem->nr_ranges].start = start;
-		cmem->ranges[cmem->nr_ranges].end = end - 1;
+	for_each_mem_region(reg) {
+		if (crash_should_skip_region(reg))
+			continue;
+		cmem->ranges[cmem->nr_ranges].start = reg->base;
+		cmem->ranges[cmem->nr_ranges].end = reg->base + reg->size - 1;
 		cmem->nr_ranges++;
 	}
 	return 0;
-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
