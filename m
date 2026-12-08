Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62472606A6B8
	for <linux-riscv@archiver.kernel.org>; Tue,  8 Dec 2026 02:50:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Vmb6mOrG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gxukkON9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zeC+9GNa5wQX6Yspg/TsiiOg4tbr4BXMn63mWQ80GXk=; b=Vmb6mOrGwMFzcdVYchf5wqP7bu
	kcpqYZZqAKztU9iTX+Y6tWFU6uYhQzsxtNR6BCVZRHCogVIQrbccfrLyaQacalBorxWulYTFUHy8t
	BruC3R2oKmVSipxRYEU551SlgxwpsEPZj/JZdNncN3sN2tAE2L9XlHJmU1UCOGHW8U3hTmJm+61UI
	ER4z0LgbkBVwDqMdYRyUzGDN5eeRxLEwumAPPOx341+eCYMOwp9uXiWahBwWCyIXbVtFiz6zLnYL7
	vXLKhXabn/DT24fPNo4WkvqlrF5gykUSnUNQ2PU3/D+AvmYPzi2tverXMC4RefzCa8kyusI7Fds8g
	5J26znSQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalHM-0000000812m-18xE;
	Tue, 08 Dec 2026 02:50:08 +0000
Received: from mail-pj2-x03.google.com ([2607:f8b0:4864:39::3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalHH-0000000810Z-3ctI
	for linux-riscv@lists.infradead.org;
	Tue, 08 Dec 2026 02:50:07 +0000
Received: by mail-pj2-x03.google.com with SMTP id d9443c01a7336-2f08b80a840so28189045ad.1
        for <linux-riscv@lists.infradead.org>; Mon, 07 Dec 2026 18:50:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698203; x=1797303003; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9RO6ulZccdCD4qI7hpPsuYaXnXTrKMewdjnu0JHqK4g=;
        b=gxukkON9xYKF+MG4kdPg7KtqnKC6O4zXTfld/tNCTTvE+hopV9S0q4g+h/TmalpUhE
         Y7TNxnzjcRPRhukOYzf0shZqZCK24R0Oi4K3tvMQZpUIXqUkrr77f038r5i24hd8PxaB
         Tc/Qk4AK3DEwHje/gfR/M6LZuVfVXuNoodcAiueby1Z6K+1iypwWtpXGuMZMjOEgiGfu
         7WVuNb/8pv7N10vBX7OybHOnjaaAe2F+PBqeD59fmmEkvvgxmEBHD6gGtHhUKFE4ia7k
         7G07iSb1gf8I2bxMRieonLvcJTWFV59XKe38Z4T6iMwce8ux/5jrcLwicxU6ualhnRCM
         Oytw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698203; x=1797303003;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9RO6ulZccdCD4qI7hpPsuYaXnXTrKMewdjnu0JHqK4g=;
        b=qVpOYdz+S1vpIswUB76iAHJokzdNT4kGlnGj81/G/6tbTtQEkOEsBz6As+WidRJ7EJ
         MaQutrf1dX9oBFwIFWSnSNod2Xdhf2hrQoi3jLY+KG2zBs5Br4tLNmmLMWanTcgSRwqR
         7It+l1YyjKBhikM5KMab3c2TzqUCV6BCl1xXCvRidB+FR3V5Q5mEv2+WPWYUq9UG3Q7P
         OopV4IxL/R4e4i8MlTecK7xRgBrDBKMlcYTcmXcgYB+8SnLuNKX6762ib0PtcW856Kwo
         iGDRqg7N5j8ZkeW05imlRs27CST4v6i7pIJT9RTRd7xNO489vI0HcXpLBkBq3AIBXcdr
         PZMw==
X-Forwarded-Encrypted: i=1; AL+hErFLfZCK1gYH+YsnxYszqSV00I5PpnTWo66vuIBlWbBZW8jgRO10QJe/h/ejYEpO0TyNKSR8azS6a3cymA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHLtppAG5WgMB72nD07dMJPz2AZNrrs5wcW/H2XWuSqYro16wM7
	OYECZfdaHfFCwrSVq3c4VuB9qTPwLRUdjlhqa8kcwMszW14lRw0lnVPF
X-Gm-Gg: AZFdTZczaG4I3Xlc/0SDbKQNdQaLZMmkh7b1hqWZ98Y/VF/gjNIYxi/3VpIbJLhYJMi
	h+VDxYQEawBM+aloSP+5UFHtoolTBQ7M5CiD59J4U/48P9gFYDiJXuDOPLeDlS/jv70/7wskt+0
	SGSSqQDzHvGIuIN6J2L+EvNuNZzH0lHT6GU7rowEGmgMS3C/1sOPnrznQBYsqev0AHaWc5GJnQB
	nnncL2pUvlJqYF5VL0gM8ocdTvVHHVp57qLYNBQIKVAI+DbT/D+LViDtcM4qSJ25ZZKPAAA1Gzy
	hE3T4/jBvl197M15tsxOK8MESj543Sw339RmrRPW9QTCuyH9eX72SerD5S799wBkYmV0VbNZGS9
	S9AgJBf4PmYbnN+Z64khTvXFI4DToye0e6Ae4jO8IXHreetkB63XoAzxvRHmWOqVR64J5U5dwo7
	/tO9zuoQ5qQ/ABD2YNhfbbmDuU8hPe3Wph6MzzK+Tu/Oj6TKzGcdvDmzJGkg2RDc+DQWNrdanjd
	O1R4u8wukQh/uuUU9ktE6e8LOGAlk+1blApa7AMHYpn7K7ZqrgtFOrPLNcySyKpt3YMAOsvfgAb
	/RgsFuM2ble4iYhft46HjzFHhSHofTPWJY/EAepEoQ==
X-Received: by 2002:a17:90b:56c6:b0:3ad:6090:a190 with SMTP id 98e67ed59e1d1-3b5e0694527mr11928192a91.41.1796698203227;
        Mon, 07 Dec 2026 18:50:03 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.49.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:50:02 -0800 (PST)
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
Subject: [PATCH v11 1/8] riscv: build crash_mem ranges from memblock instead of resource tree
Date: Tue,  8 Dec 2026 10:49:25 +0800
Message-ID: <20261208024932.2843062-2-chenwandun1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208024932.2843062-1-chenwandun1@gmail.com>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_185003_909030_A01BE51B 
X-CRM114-Status: GOOD (  10.45  )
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

Replace walk_system_ram_res() with for_each_mem_range(). A later patch
introduces MEMBLOCK_NODUMP in memblock, the reserved-memory regions
marked with MEMBLOCK_NODUMP can be excluded from the vmcore by walking
memblock.

for_each_mem_range() iterates memblock.memory, which is freed after
init unless ARCH_KEEP_MEMBLOCK is selected. riscv needs ARCH_KEEP_MEMBLOCK
to filter reserved memory from the vmcore, so extend its condition
(ACPI || KEXEC) with CRASH_DUMP. arm64 and loongarch already select
ARCH_KEEP_MEMBLOCK unconditionally.

Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
Tested-by: Meijing Zhao <zhaomeijing@lixiang.com>
Acked-by: Baoquan He <baoquan.he@linux.dev>
Reviewed-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 arch/riscv/Kconfig                     |  2 +-
 arch/riscv/kernel/machine_kexec_file.c | 31 ++++++++++----------------
 2 files changed, 13 insertions(+), 20 deletions(-)

diff --git a/arch/riscv/Kconfig b/arch/riscv/Kconfig
index 5d1bab5ff331..bd4e18b48083 100644
--- a/arch/riscv/Kconfig
+++ b/arch/riscv/Kconfig
@@ -60,7 +60,7 @@ config RISCV
 	select ARCH_HAS_UBSAN
 	select ARCH_HAS_VDSO_ARCH_DATA
 	select ARCH_HAVE_NMI_SAFE_CMPXCHG
-	select ARCH_KEEP_MEMBLOCK if ACPI || KEXEC
+	select ARCH_KEEP_MEMBLOCK if ACPI || KEXEC || CRASH_DUMP
 	select ARCH_MHP_MEMMAP_ON_MEMORY_ENABLE	if 64BIT && MMU
 	select ARCH_OPTIONAL_KERNEL_RWX if ARCH_HAS_STRICT_KERNEL_RWX
 	select ARCH_OPTIONAL_KERNEL_RWX_DEFAULT
diff --git a/arch/riscv/kernel/machine_kexec_file.c b/arch/riscv/kernel/machine_kexec_file.c
index 26cd2a8bd0cd..dad7f02365d3 100644
--- a/arch/riscv/kernel/machine_kexec_file.c
+++ b/arch/riscv/kernel/machine_kexec_file.c
@@ -37,39 +37,32 @@ int arch_kimage_file_post_load_cleanup(struct kimage *image)
 }
 
 #ifdef CONFIG_CRASH_DUMP
-static int get_nr_ram_ranges_callback(struct resource *res, void *arg)
-{
-	unsigned int *nr_ranges = arg;
-
-	(*nr_ranges)++;
-	return 0;
-}
-
 unsigned int arch_get_system_nr_ranges(void)
 {
 	unsigned int nr_ranges = 2 + crashk_cma_cnt; /* For exclusion of crashkernel region */
+	phys_addr_t start, end;
+	u64 i;
 
-	walk_system_ram_res(0, -1, &nr_ranges, get_nr_ram_ranges_callback);
+	for_each_mem_range(i, &start, &end)
+		nr_ranges++;
 
 	return nr_ranges;
 }
 
-static int prepare_elf64_ram_headers_callback(struct resource *res, void *arg)
+int arch_crash_populate_cmem(struct crash_mem *cmem)
 {
-	struct crash_mem *cmem = arg;
+	phys_addr_t start, end;
+	u64 i;
 
-	cmem->ranges[cmem->nr_ranges].start = res->start;
-	cmem->ranges[cmem->nr_ranges].end = res->end;
-	cmem->nr_ranges++;
+	for_each_mem_range(i, &start, &end) {
+		cmem->ranges[cmem->nr_ranges].start = start;
+		cmem->ranges[cmem->nr_ranges].end = end - 1;
+		cmem->nr_ranges++;
+	}
 
 	return 0;
 }
 
-int arch_crash_populate_cmem(struct crash_mem *cmem)
-{
-	return walk_system_ram_res(0, -1, cmem, prepare_elf64_ram_headers_callback);
-}
-
 static char *setup_kdump_cmdline(struct kimage *image, char *cmdline,
 				 unsigned long cmdline_len)
 {
-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
