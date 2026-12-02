Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F16BD606A325
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 09:00:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pWS90qGv;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=EzIxfVqm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yNKQy8TnGLhkIoqiL7TjlQ8ZDAtu6jX3QMzTsQGoRFU=; b=pWS90qGvRrssgPHB09Fg+o6vtU
	ujrBI+X13/S7K4pFzRVpCFoBrGgVg4F9/Trzm56oNHgviWmJ9dWcXQLD50joo97nkAu5Wx0eacDGS
	6oaFupzn4tekAFhscObmBDG1GtXgLp4PoS3wVWfAgsdXm8KAO69f+4yMt9gFsXon/FO1xU4dDrm9d
	3sd2rRrw+Me7twRMGHZxAZucCsHVMSMGPrQM+BbuodEJ8sAJ6h6itULWGJhg2qk5AjVKVWpE3r8Rt
	I5CK822d6oTkBXhVCHyLjlIpsehjrja7HJPusG/F1CQQ0uZfVNNYIGnsYQcO8NoIlojNzwl+yeMgI
	d659Av6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgCL-0000000AkMD-2R2b;
	Wed, 02 Dec 2026 09:00:21 +0000
Received: from bg1.exmail.qq.com ([114.132.64.16])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgCC-0000000AkIB-0gzT
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 09:00:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796201922;
	bh=C5cPZf5Vm8X6IpiFsxbtkvTuOAq1KRwFhIzNnrLzSeQ=;
	h=From:Date:Subject:MIME-Version:Message-Id:To;
	b=EzIxfVqmDiHUrU0Vu+t5CCj2gyJ6Cyq56EyWS3KwUuCTYSqhuhZHepp9MLAur+7dI
	 M0gHE4naqewA55MmOuuR1pnqSR5veEd54euizCDtlkQwgSuAjbnY/pxi1NnPOQGVEy
	 TABbU+WVvTm8p1dp+5KyCKbEP07TkiyfZxMinfws=
X-QQ-mid: esmtpgz15t1796201921t02aa33b0
X-QQ-Originating-IP: mt7gM2YROh0x3xtZHkZg97A+yEx8MZ4T7V61HMdNmXk=
Received: from [127.0.1.1] ( [120.237.158.181])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 02 Dec 2026 16:58:40 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 9783400709629357760
EX-QQ-RecipientCnt: 12
From: Peixin Xie <peixin.xie@linux.spacemit.com>
Date: Wed, 02 Dec 2026 16:58:36 +0800
Subject: [PATCH 1/2] riscv: prevent overflow in is_linear_mapping when
 CONFIG_MMU is not enabled
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-riscv-linearmapping-fix-v1-1-630be6b70a46@linux.spacemit.com>
References: <20261202-riscv-linearmapping-fix-v1-0-630be6b70a46@linux.spacemit.com>
In-Reply-To: <20261202-riscv-linearmapping-fix-v1-0-630be6b70a46@linux.spacemit.com>
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Yixun Lan <dlan@kernel.org>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>
Cc: Palmer Dabbelt <palmer@rivosinc.com>, linux-riscv@lists.infradead.org, 
 spacemit@lists.linux.dev, Palmer Dabbelt <palmerdabbelt@google.com>, 
 Peixin Xie <peixin.xie@linux.spacemit.com>, Troy Mitchell <troy@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796201917; l=1386;
 i=peixin.xie@linux.spacemit.com; s=20260727; h=from:subject:message-id;
 bh=qO1oAV9FhYXCnaPD8p7y07KTypqcPLppvJh7YqVcGC0=;
 b=9pbE7zKOqYUUjpLchCNMQN/SbpUaC3JhXHegcUUl+5NzOVHXfXplKJCPhM97QWxJ+24mT6yaG
 FaIQ9I/ZWypDEPXWya6N0x+7VwUhKkgYQVdEeg2/ONFOmJf0CjlnSJt
X-Developer-Key: i=peixin.xie@linux.spacemit.com; a=ed25519;
 pk=jczO0FmEQZBoClfXslkwCsHKDmSRchQ1hQr8W7yiiXg=
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:linux.spacemit.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: OSeVNIZH0gO3yGPJr7ttjG8AAM3U979RCiwkYB7slJ1Ey7eoGcaM6yGU
	j7t0jdRxztwkxm24q6jQGd+cexVtm/rxHYbkUOQD/oeUGQM5e6Hrc44+6hHRk0LUVizysoB
	P4K4dDVxE5ptVZUuSXds7+nixhS6VVWncVLA5E5r7xGYdgIhtVbheRYCW8xkOIAa99YHblg
	LME7cvastleCQ/u5blrIyWrrmAfJ8CpAHGsY40z1e5k3UbmWUFROyVRme/uP4ktVhcI5Zy9
	PpE56ycwu/CVLiGmq/zPQcMY+6rNARDy3bffVtWGnOoUwFJhevz6GwAvmGn0P8i8p6+hIR0
	tARWqS4wxjW480x6IelvyNbQHWlMLaIBgRw6N6S84hhaefvoE18cao9H1XZfTB0HUHH+Mln
	M2px8MgBCrfAlSxCX2WHYkKHOW4zPEpTsddVHvEdl3RX2U9S5KpHs4CGGlo4r/L8yOoDXoQ
	+6D9p1PYA3L7v7YXHYRZ4jgouPtiD7xt24i391Y+FvvqN3Xmjy+cYHqMvWsB+r+3KGQ3FTq
	gLJ9pVHI3JO18fp/6HqYWRE8aW/kXAbskBjJQAFpmJhZ1IoBwFFlyYccyQ7pfn3sHtrSKUe
	2PLkq6j3E1HS4xpxMLW1fc1oYo/EX8cT4lOYdPnnDNym/gDXbgV4L+vVEBMkngXKMARogej
	WKh4v1ElTWqZ4M0eefYl4A1RdTvaGlGUm4nZ0UofZbOLlI+tUplvg7UfHa62T8pzDawVJ3s
	9gM59CoDjTYP3BnCI+CtyPiWk8fvoHj06gAbzZaIjtMMYluGHFRfCsSd4Y4wItwvZSrmwyH
	s7Abnh5xMUMxUTkmBYIbNx1zrznE2Y4i0YELd/2469akcjcy1agRIa3LzDdmkOygU/CwqzM
	SJBL2ggR2nqW1zTA+ALxIzLJFdU6Bt7ibl0erKcsQ+ByUArJZoxTVz3I5IG/P8BY4Ev0d2d
	5dAXaNp+7lPmkXSyVJKypCnIZW4PTDFurlnLRrwrkEC5XsLRD2Wv4FOHEJcUE3mYBxOnmFl
	QUtB9tVeYQzUapIGcpMc5tXSG6qGHQ3JXsz/AE5jL+J0Y74jyRsY8GnnT1PHF+o/fNrSMUs
	WiHSvlFh2nqiYbvU7x1ghZPdtvk70fQf18d1CeuD9eQorS/LizlZDsssj9PFn78/A==
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_010012_559306_D678050D 
X-CRM114-Status: UNSURE (   9.40  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When CONFIG_MMU is disabled, KERN_VIRT_SIZE is defined as (UL(-1)) and
PAGE_OFFSET is phys_ram_base, so PAGE_OFFSET + KERN_VIRT_SIZE overflows
and causes is_linear_mapping() to always return false on 64-bit NOMMU.

Skip the upper bound check with !IS_ENABLED(CONFIG_MMU) to prevent the
overflow.

Fixes: 8b274f223895 ("riscv: Fix is_linear_mapping with recent move of KASAN region")
Co-developed-by: Troy Mitchell <troy@kernel.org>
Signed-off-by: Troy Mitchell <troy@kernel.org>
Signed-off-by: Peixin Xie <peixin.xie@linux.spacemit.com>
---
 arch/riscv/include/asm/page.h | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/riscv/include/asm/page.h b/arch/riscv/include/asm/page.h
index b4bbae55e931..af84b9fabadb 100644
--- a/arch/riscv/include/asm/page.h
+++ b/arch/riscv/include/asm/page.h
@@ -106,7 +106,9 @@ extern unsigned long vmemmap_start_pfn;
 	((x) >= kernel_map.virt_addr && (x) < (kernel_map.virt_addr + kernel_map.size))
 
 #define is_linear_mapping(x)	\
-	((x) >= PAGE_OFFSET && (!IS_ENABLED(CONFIG_64BIT) || (x) < PAGE_OFFSET + KERN_VIRT_SIZE))
+	((x) >= PAGE_OFFSET && (!IS_ENABLED(CONFIG_64BIT) ||	\
+		!IS_ENABLED(CONFIG_MMU) ||			\
+		(x) < PAGE_OFFSET + KERN_VIRT_SIZE))
 
 #ifndef CONFIG_DEBUG_VIRTUAL
 #define linear_mapping_pa_to_va(x)	((void *)((unsigned long)(x) + kernel_map.va_pa_offset))

-- 
2.34.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
