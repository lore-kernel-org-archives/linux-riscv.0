Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13E4A606A32F
	for <linux-riscv@archiver.kernel.org>; Sat, 19 Dec 2026 10:42:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xIhHuX99;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=lcra3m4I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Subject:To:From:Mime-Version:Date:
	Message-ID:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From
	:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=LY7S0aaJO7YemiDCZuu5kViFZ2BZvlj+VloKsXlETUE=; b=xIhHuX99bi6th1wLx+C/5DGOZa
	QurUYF57ODeQ+DMf3VUfSKNOTYcPeduN71egQG16D6FH8OQQ63W/SSkCA4cylVj9uX3Q5zGM9Q3E4
	jMGaxJZkI6GCRymlUjzDSDdyzgsY4nAMlxRHHfqzbtnHNAy4nHuE9f0LZ/qEZo3x2F2lxtuxosu4/
	NkngC0d9NwguE/jlfARKg0YBrU+b1O14cJi1SSbW51yYlF482SEpVfRauxwrM05j4brDqwkkhspwf
	udUoOhewC6dngj2qnkJE8//VbD3dQcfvN2wny65N2S8q6wyB3imPOG1A8g2U1ATx1ybNzNVe7BWXy
	qF39/QDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xersw-00000004bn7-0w5m;
	Sat, 19 Dec 2026 10:41:54 +0000
Received: from mxhk.zte.com.cn ([160.30.148.35])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xersr-00000004bkd-0Rmo
	for linux-riscv@lists.infradead.org;
	Sat, 19 Dec 2026 10:41:52 +0000
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4js1KY24zlz8Xrnt;
	Sat, 19 Dec 2026 18:41:37 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1797676897;
	bh=IwOas6ojVWHjc4o4kpEdn6uxXebA6sCEnOnmAiyo9+A=;
	h=Date:From:To:Subject;
	b=lcra3m4I8bRXaw9klFFro+nJK1fbLj5pIvSr3KFz+PEHvo1EyCwtbgXt2kXxxepZM
	 ZIvUWoRhqKeazieWE7yD9wXjSgcOazn4WAepeEt4oMtPspzTCluh7sVuTYpowE0uGa
	 nCSnYV7G6wSnuvRs2HJfN4KS+XhmnEaWa4ObdQ56grga1X8BiwS+UqCNUe614f/hlU
	 z8uX1uNjsE2K2ZFSLX8u+HwprK9eyR/W7eovO3olvYBtNgOXLv65JMkacPIyFsOF1r
	 mCwmIsx7J0jndsRKXs/Cj3WTWm/phKPNMjAMhQiz+2g74CXYrccmzRsqvBvAZAL9Rl
	 kKrn7rvHF8aIA==
Received: from szxlzmapp02.zte.com.cn ([10.5.231.79])
	by mse-fl1.zte.com.cn with SMTP id 6BJAfWx0016397;
	Sat, 19 Dec 2026 18:41:32 +0800 (+08)
	(envelope-from luo.haiyang@zte.com.cn)
Received: from mapi (szxlzmapp02[null])
	by mapi (Zmail) with MAPI id mid18;
	Sat, 19 Dec 2026 18:41:35 +0800 (CST)
X-Zmail-TransId: 2b046b265f5fce6-c3278
X-Mailer: Zmail v1.0
Message-ID: <202612191841354293n0jqE0U8ldcB_fR3_Jzt@zte.com.cn>
Date: Sat, 19 Dec 2026 18:41:35 +0800 (CST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
From: <luo.haiyang@zte.com.cn>
To: <pjw@kernel.org>, <palmer@dabbelt.com>, <aou@eecs.berkeley.edu>,
        <alex@ghiti.fr>, <luxu.kernel@bytedance.com>,
        <linux-riscv@lists.infradead.org>
Subject: =?UTF-8?B?W1BBVENIXSByaXNjdjogT25seSBkZWZlciBiYXRjaGVkIFRMQiBmbHVzaGVzIGZvciByZW1vdGUgQ1BVcw==?=
X-MAIL: mse-fl1.zte.com.cn 6BJAfWx0016397
X-TLS: YES
X-ENVELOPE-SENDER: luo.haiyang@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Sat, 19 Dec 2026 18:41:37 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B265F61.000/4js1KY24zlz8Xrnt
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_024151_234684_FE21F34B 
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Luo Haiyang <luo.haiyang@zte.com.cn>

arch_tlbbatch_should_defer() returns true unconditionally, so the rmap
code always defers TLB invalidation for an unmap batch, even when
mm_cpumask() contains only the current CPU.

Follow the x86 implementation and only defer when another CPU is
present in mm_cpumask().  Otherwise return false so the caller performs
the direct local flush.

Signed-off-by: Luo Haiyang <luo.haiyang@zte.com.cn>
---
 arch/riscv/mm/tlbflush.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/arch/riscv/mm/tlbflush.c b/arch/riscv/mm/tlbflush.c
index a74a7d5258aa..975b281d5eeb 100644
--- a/arch/riscv/mm/tlbflush.c
+++ b/arch/riscv/mm/tlbflush.c
@@ -201,7 +201,15 @@ void flush_pud_tlb_range(struct vm_area_struct *vma, unsigned long start,

 bool arch_tlbbatch_should_defer(struct mm_struct *mm)
 {
-	return true;
+	bool should_defer = false;
+	int cpu = get_cpu();
+
+	/* If remote CPUs need to be flushed then defer batch the flush */
+	if (cpumask_any_but(mm_cpumask(mm), cpu) < nr_cpu_ids)
+		should_defer = true;
+	put_cpu();
+
+	return should_defer;
 }

 void arch_tlbbatch_add_pending(struct arch_tlbflush_unmap_batch *batch,
-- 
2.43.5

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
