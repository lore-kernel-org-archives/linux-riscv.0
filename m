Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA69D606A31A
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 08:59:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2+DZUtT7;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=E7TIq+k/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tt624yrWv4lLBTf+jnExQO/o5RCWjlMKIFO6HZahLy4=; b=2+DZUtT7dXSx6ecGOai5qz8lPS
	wh8tV9kwQdFxbPXOlfeJ7J8wmYps6nz8cwzgbWqB5eJtQ3XcDOFcyZjcnA2zB2kvNpsc+1ujcaQcJ
	OQAm4nJ/54QnVBWS2HIpHUrAmNtU2vcN8hGHFquVeL3MA8TbTvIZdM2B8yaUHdb0NxSfRWztZvWM0
	fWZwx7jB7WF2Djh5KjHIHPFNRBHSknay1wh+Z81kqz826T2t0NeUV/+vMjynTVM3HS0U2dA2fWmpE
	kFHrtm/AV2EEStAWLVNWJPtwtt5L+OnsA4SnVAXa5oF+nBdHjfWOAtxcoUgUxyc7VQ0opgVCwnQ8R
	2RVO7dnQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgBp-0000000Ak5F-1QhU;
	Wed, 02 Dec 2026 08:59:49 +0000
Received: from smtpbgsg1.qq.com ([54.254.200.92])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgBi-0000000AjqW-2OY6
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 08:59:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796201925;
	bh=YQChUJm+KaOhhqMR+Tv3LnmPVQjEBVvudR2f19XPUZs=;
	h=From:Date:Subject:MIME-Version:Message-Id:To;
	b=E7TIq+k/l21dx5ZyvmAwjswiRnfscWtFIi4hCPdtSVZnogVOsZyq3iDNf2W959q9o
	 bwFWFQ05QHc0uZqg/cutVjxKHR1DhVx1DRnDYd8S1ezaVwtse3AsBHDPdrrKgbUcEA
	 /Glm5QamuX63c+YLz6fNe1UQ7eKRSfr+QTeHEECQ=
X-QQ-mid: esmtpgz15t1796201923tf7d35173
X-QQ-Originating-IP: M9V6H6y9eeOM9xE1tPN8/atPTN0p8UiT3KE4nrW/qM0=
Received: from [127.0.1.1] ( [120.237.158.181])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 02 Dec 2026 16:58:42 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 17143412160931693192
EX-QQ-RecipientCnt: 12
From: Peixin Xie <peixin.xie@linux.spacemit.com>
Date: Wed, 02 Dec 2026 16:58:37 +0800
Subject: [PATCH 2/2] riscv: fix virt_addr_valid's linear mapping check
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-riscv-linearmapping-fix-v1-2-630be6b70a46@linux.spacemit.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796201917; l=1538;
 i=peixin.xie@linux.spacemit.com; s=20260727; h=from:subject:message-id;
 bh=CpUPcEa4bQrN5G7mlamZm+PLU04TjRXhzC2zem3uOs4=;
 b=iqTUyxicwAfIMgs1m47HrjI12ZsdfAhbPRINj3AJhxJf5W4zOtm2f+wT7NT5TR0oOx/gMYAIq
 Go0J72vL4RPB2wGCleZkKCiy94+l+/fQrHl/sUBJBMxh+IHxvdC9lQd
X-Developer-Key: i=peixin.xie@linux.spacemit.com; a=ed25519;
 pk=jczO0FmEQZBoClfXslkwCsHKDmSRchQ1hQr8W7yiiXg=
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:linux.spacemit.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: M0ZMWCe4fs0C29jvEaPz6/FH7IAqBqGla9xzEwhtjCaf7Z6u7xjHzr3a
	VcdIzwffggCO43+SBSTY9BkbSVg8xHnxa+62uDo9yuXvYyZXs/n87O7SrBqsqtMop6kwYMO
	K4TmDBrM98ySLmXw5pUpkabLuitrEc3W3J5ZYZwTAaainUGZRH5rIdA4zlAPJLH4rf6wbxj
	WgtAQ7ZI7jvX/00olGYhrme8ZyQfXGAzQO6ky0pVrSbmW8XWXjVpd+nbm7rWdmaYnGoHYhq
	XeEuBSkR6gdvgjWShC0180thQ8Gb1L8SiOtepZCFVs/H74fNLcxxjuY3a1t/7Huh1flA6AB
	9fmVrlpIEoqxTEpb4kwfAIBnjQrIEt5B4O4KxT70+yBV74wdVWMekhs0Gb14yu9nxHT5iQP
	ZJfebR8gwBQH7Vz3feO2OxdbJTXlIFwYZ4k9hphf7dS1mGPOz1t6cIYmaUBsqzSocmrU7Xf
	c8dDM5Icrcn/pcGfIrg58+bMkBGp/luW2iC0XbkPYurXr+3LSE/UHilL9ilyIik1ewhv22W
	lxD1Jz0wUKGd+rSpUnRCpuXQa2HsBDfpBVUHQhzPu1Ix+WievneRmQKDSvYYws7FAuC57b+
	A6EL8RUJZsjS4tVl7G5H5auj4jytWUrZK1QHx5uNd3s/3xpa2YTUGRJelz3cW6N74ntwoe5
	evw3m/fybFZC/zG6S6T5bfu+dGv5cVWEbk1Cm2nXsEXoWAjDjriHt4Zh566BnPIjYZrgGo1
	aeaGN4zVhPfnWPQhN2Wbv2ixKuYfanuFFSbxDLK6BTgppS9lRWGgoJDl6LTJxIMoJFA+920
	+Pi26RgtDT1TnfnG1IEfSi9FHpI07osCYQPoOF44hD5YXxKXBNN/qqOD6TKopg0gSBqWKg1
	q9dqAnjGB59oK5fjmrjFmWyHuCjgMt7yMHeZ25GJVlQRJTg5SrbhwCxo93ZneYEyTuKNkTf
	aP2dLmIWwVK5bJzWtloWbglxizaS/9w/vQV6HvHG3r9nDjXdkOodridhTzCk/tiLw+jczX8
	W+5SYlpkgdWz6MG/RWOlBqHk65qukGO8VGSAa3yl3QTfUU2SPn2ZGhXjcRW/XDGxtwgLufw
	pfYiMoZw3rmnM6MdTmnjNKalm0rgJRMlnCEfxhUMerI5Otyyd/bxLOmdoX37Gx7Zg69pTr4
	CmKHMF2l5pBEbKQQ9DQSw0N+k57vGMrN26PP
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_005943_444899_ED096E36 
X-CRM114-Status: UNSURE (   9.83  )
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

virt_addr_valid() is supposed to check whether a virtual address belongs
to the linear mapping and has a valid backing page. Currently it only
checks `_addr >= PAGE_OFFSET`, which misses the upper bound on 64-bit
kernels and lets addresses above the linear mapping (such as KASAN,
modules, or kernel image) fall through to virt_to_pfn().

Use is_linear_mapping() in virt_addr_valid() instead, and move the macro
inside the #ifndef __ASSEMBLER__ block.

Fixes: 2bfc6cd81bd1 ("riscv: Move kernel mapping outside of linear mapping")
Co-developed-by: Troy Mitchell <troy@kernel.org>
Signed-off-by: Troy Mitchell <troy@kernel.org>
Signed-off-by: Peixin Xie <peixin.xie@linux.spacemit.com>
---
 arch/riscv/include/asm/page.h | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/riscv/include/asm/page.h b/arch/riscv/include/asm/page.h
index af84b9fabadb..524620bb8474 100644
--- a/arch/riscv/include/asm/page.h
+++ b/arch/riscv/include/asm/page.h
@@ -167,13 +167,13 @@ static __always_inline void *pfn_to_kaddr(unsigned long pfn)
 	return __va(pfn << PAGE_SHIFT);
 }
 
-#endif /* __ASSEMBLER__ */
-
 #define virt_addr_valid(vaddr)	({						\
 	unsigned long _addr = (unsigned long)vaddr;				\
-	(unsigned long)(_addr) >= PAGE_OFFSET && pfn_valid(virt_to_pfn(_addr));	\
+	is_linear_mapping(_addr) && pfn_valid(virt_to_pfn(_addr));		\
 })
 
+#endif /* __ASSEMBLER__ */
+
 #define VMA_DATA_DEFAULT_FLAGS	VMA_DATA_FLAGS_NON_EXEC
 
 #include <asm-generic/memory_model.h>

-- 
2.34.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
