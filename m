Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEF37606A31D
	for <linux-riscv@archiver.kernel.org>; Tue,  8 Dec 2026 02:51:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mNU3tiU+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IU/Hbskj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=t0kRh46Ern+5vUFKEK/OvEVtUgloVJiCSN3OdaOQgCs=; b=mNU3tiU+r5ikQjTrL0tRF2XFv3
	na5PRg750nrYIXOCDrBRPsjGxKph2Hkty8u9jx/oVG/5uYjHNZIPJ0NiDm1UppXaV34eL30Wlg6z/
	6yjkuIK89/ujDDLOG+dfhgE4pTkRfd4HuOqo3lYZc1uRQ/yIbCYAaN4GYFFppGQCR9OeZoY6lTJf8
	6CceC3Zl53X6OjPMjqg/hUU3MfS1pxlASz5UDb7i7mbiMS4XuzsfCABmt/DLQHUWZeyv8KUNq1rxv
	bn+M0NpnuBnYvmh+2FuKLAEQnfBK4hst2jxBULHOV2RyCxBjcSuUkXFNpFvO8mxPq5kxeoBIVcrkx
	7/fM86Hg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalIr-000000082e0-3Pl0;
	Tue, 08 Dec 2026 02:51:41 +0000
Received: from mail-pj2-x0b.google.com ([2607:f8b0:4864:39::b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalIl-000000082Wu-1VD7
	for linux-riscv@lists.infradead.org;
	Tue, 08 Dec 2026 02:51:40 +0000
Received: by mail-pj2-x0b.google.com with SMTP id 98e67ed59e1d1-3b426133d98so1230766a91.1
        for <linux-riscv@lists.infradead.org>; Mon, 07 Dec 2026 18:51:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698294; x=1797303094; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=53F2uF5A3JUr1k9FdAInmIWxxLKUF++C+JgmrCes5GI=;
        b=IU/Hbskj3XMw6Sjmtt7zBiaqur88eY8kHbGSXABNZF9UE19CU9pKBYDm96IlcyeYJf
         hLDa4o6GNNe4QP5AWA59rVCQ+OULm1dwfhYAYusg5s34KMRN2wpc3xP3prXU7+fj+Vd/
         EzNrQBBIx81EcIqCDwpQJihTxJTyxWOCVBKyU5LCTaVMX58Z3SLP1VGyLV5pb9Oz0ghZ
         FFUcovpuyvzOuQhki5RcpK6InfV8c5GCQkE9i+NlDXy/C6GmOU8MH8ieDsErPSB0ZEwT
         9AWw/pmaehZSYye6b3bjUTG6VJEmddju/pSvqOQqW4dqnOEGD0Jx2WJ3e/Dds2QngBiI
         MLNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698294; x=1797303094;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=53F2uF5A3JUr1k9FdAInmIWxxLKUF++C+JgmrCes5GI=;
        b=0G/MOzztvgmuOekwMywLW6B52Ndgn0rSBDI/8tzxAOm9JZH+puMsHOhFvVYlSOToQc
         p8S9c6V68hWG4LSXxuyBoaT3NFKce2Bc1Aes3WcCvaLdyYmuV92i0C20kTajLG2eRz3T
         M1lzIKrJ41fS332pQVjIDVl6nHfEE/1DTkETANDsC9QhI9JB0maYr7wqYOfiTLRhbJF7
         vn9eFmFbxwtlu+EUKlvcVD8L6JNdnR7C4C4qJer9aEDkEc9X1MbcMvKs2TDdue5meUvG
         GMyfo7x8QBdWwrBoWewrAg4MVwGkw5cubHP3cRucyFOQq6hDDifnapkXL9ayfQAy/hky
         EPSQ==
X-Forwarded-Encrypted: i=1; AL+hErHMt3TEgGJJzVdGxJ+fAR5QXOXN9xVqE+5wNvMdPCqbRYbxBzCSReCgPF7o76I6ETNQ8llledspqHYr4g==@lists.infradead.org
X-Gm-Message-State: AB4q+uFGQWND5n+zcPjkrD9vRH5czXn90bFrWFZbM8E6AQ0VjIQoD1PH
	zh23if7v+2xM+S4rZLpD+BBCweH/9qkhNrcbRTAfPgyIfe+9fDKMwR0m
X-Gm-Gg: AZFdTZfgmRytvsVxdZpboConIzqcO6+71TbUWjPfJf9HNh0+kG0cxW8GSSqyVnOSqP+
	YAy36biKps+iPNt3kBSEjQpDxWjx6HJR8l6rHaZ2/crktxRb5cBDDXJmV7tjOit0p3NHxQ0gZcg
	bA+NUGmfBCkqiBY6THD0Wp9Y7nb/4FNf1WhdqQbIkXE5ydZ1C0hinPD52RSEsqNvxUUEz7rylLt
	cp/xVm/x4JC7cUvepZPjK9SIJrGkFSuN9QK6mfsheBA86vKWmkJNtBc8EOw3UuORJV6A85yG7lj
	KHNV3wwKPqPjJPGweuSx2FS7O8ql6HDSEOIj271YOe2iQhsVC2H2K186djtXT17sMLjenhBNx57
	p+r8jHifWOGErrB6Rxw5dANPtafq9oFg4CrTCsikL1jHAC/+8YU+uuIt42zeT+T9rAoQJAeyuPK
	uNv71ZsDai2Eqdi3zrscyK5aIe0CQL+lcQnM9gMOTCFqdjtyiGC61RNQ3RXVPxIRe6iuK+oJbqv
	n4WQGsd50WQLiDzkCyL7IEJLvTuiOn1lY1pF2SQ/fSMX5MMQ/LZJK+yPYBG+P+SFll67NgGavVB
	1yRHgaCqCTsw6aICh1Ga9VY5D1j7h8im+4GzwiJoSw==
X-Received: by 2002:a17:90b:53ce:b0:3ad:eb15:aed9 with SMTP id 98e67ed59e1d1-3b5e0536f8bmr11213344a91.9.1796698294473;
        Mon, 07 Dec 2026 18:51:34 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.51.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:51:33 -0800 (PST)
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
Subject: [PATCH v11 8/8] crash_core: skip MEMBLOCK_NODUMP regions when building vmcore ELF header
Date: Tue,  8 Dec 2026 10:49:32 +0800
Message-ID: <20261208024932.2843062-9-chenwandun1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208024932.2843062-1-chenwandun1@gmail.com>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_185135_452632_693976B6 
X-CRM114-Status: UNSURE (   8.86  )
X-CRM114-Notice: Please train this message.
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

Reserve regions (for GPU, DSP, ...) carry no data useful for crash
analysis. Exclude MEMBLOCK_NODUMP regions from the vmcore ELF header to
reduce vmcore size and capture time. crash_should_skip_region() now also
returns true for MEMBLOCK_NODUMP.

Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
Tested-by: Meijing Zhao <zhaomeijing@lixiang.com>
Acked-by: Baoquan He <baoquan.he@linux.dev>
---
 kernel/crash_core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/crash_core.c b/kernel/crash_core.c
index 394a0bbcd01e..edb3947fc313 100644
--- a/kernel/crash_core.c
+++ b/kernel/crash_core.c
@@ -283,10 +283,10 @@ static struct crash_mem *alloc_cmem(unsigned int nr_ranges)
 }
 
 #ifdef CONFIG_ARCH_KEEP_MEMBLOCK
-/* Exclude NOMAP regions from the vmcore. */
+/* Exclude NOMAP and NODUMP regions from the vmcore. */
 static bool crash_should_skip_region(struct memblock_region *reg)
 {
-	return memblock_is_nomap(reg);
+	return memblock_is_nomap(reg) || memblock_is_nodump(reg);
 }
 
 unsigned int __weak arch_get_system_nr_ranges(void)
-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
