Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EC93606A31A
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 14:18:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sbWn1nZ3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=picoheart.com header.i=@picoheart.com header.a=rsa-sha256 header.s=feishu2604151535 header.b=Ga6a96k8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:From:References:In-Reply-To:
	Mime-Version:Message-Id:Date:To:Cc:Subject:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=mxO/3ZE3XLRf9OsASYtOwuK8m82EuQ51CL0UBi1o4dc=; b=sbWn1nZ3NWoAqe+lcWHBTyrEWD
	9QjBKfMF4kSulsMC3pynBN7BD2iLR7V4RGISid2EY756WZ5w+YcVL0U+mKIEoGLiT76LVATG4IjBH
	qpAiNCe30/CjpTLMyCXCKTsOevmf+6JaqGbXC8/30nzfcbf2GnibOJzm3og/5sdV0ukeAr9+sebGq
	gH/wtUBYvM2vgpfZOrbo7cHw7FAxebaCyVm4x3Zv5mmkFVyCKRT4QVIg7mpC4i8OqliYRev1eL4uK
	MwZWiHVGYVLlf89Cgo+ngSkAKEOW/RBy7+HCbcARVTPexck5ngX6ug85adJErYP07AKnuBnbdE8Tt
	t95yPi1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlAV-0000000Bimm-3wEY;
	Wed, 02 Dec 2026 14:18:47 +0000
Received: from va-2-27.ptr.blmpb.com ([209.127.231.27])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlAU-0000000Biki-0XOy
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 14:18:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2604151535; d=picoheart.com; t=1796221121; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=a63A1Y0XebBAEzPxPXqYkf6BOLfmmegzqU7FdL7qH6M=;
 b=Ga6a96k8vVx7oW7g43dm3QDidRQ4lPu0tRc66FvSZh6R3hiogWl8dv8tYHUiWdfr46UTV8
 Pa3pKpFWIRkhgq+Taq3PiEu6SXrquN6JaMLF+F0iPplNSYe+VRWOE780U/zBeb+MK8g/kX
 nWrPSeLpTGzAr9HcAw1/ArhN1cEdHQkxOexK7Ew1y9WOUXg0BTQqWlBwiDIsqwn1ar8lhX
 XAFydEoEzNo8igObG4wlKPWmRkjY59iKCes80EzCZe2ThfnB7I0ivxgPplPVnOmkDqAmCp
 pnoytquNraIyOEy+S2PheVVV7fa4JYoxRU/wNlV7n/6giIWjOZPz4jCtTovSBg==
Subject: [PATCH v7 5/5] riscv: errata: picoheart: Add workaround for AMOCASQ errata
Received: from G9WYR9K0VW.ramaxel.com ([211.95.64.137]) by smtp.feishu.cn with ESMTPS; Wed, 02 Dec 2026 22:18:38 +0800
X-Lms-Return-Path: <lba+26b1028bf+53e117+lists.infradead.org+yang.yicong@picoheart.com>
X-Original-From: Yicong Yang <yang.yicong@picoheart.com>
Cc: <conor@kernel.org>, <wangruikang@iscas.ac.cn>, <ganboing@gmail.com>, 
	<alex@ghiti.fr>, <cleger@meta.com>, <geshijian@picoheart.com>, 
	<niehaitao@picoheart.com>, <cuiyunhui@bytedance.com>, 
	<gaohan@iscas.ac.cn>, <yang.yicong@picoheart.com>, <jszhang@kernel.org>
X-Mailer: git-send-email 2.54.0
To: <pjw@kernel.org>, <palmer@dabbelt.com>, <aou@eecs.berkeley.edu>, 
	<linux-riscv@lists.infradead.org>
Date: Wed,  2 Dec 2026 22:18:26 +0800
Message-Id: <20261202141826.45757-6-yang.yicong@picoheart.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
In-Reply-To: <20261202141826.45757-1-yang.yicong@picoheart.com>
References: <20261202141826.45757-1-yang.yicong@picoheart.com>
From: "Yicong Yang" <yang.yicong@picoheart.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_061846_263791_F14DED72 
X-CRM114-Status: GOOD (  13.82  )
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

Some Picoheart CPUs implement Zacas extension but lack support
for AMOCASQ PMA attribute. Thus makes the CASQ instruction de
facto unavailable. Since currently no ways to retrieve the PMA
information and the riscv kernel will declare cmpxchg128 support
if platform declare support of Zacas, the use of cmpxchg128 will
lead to PMA violation and crash the kernel.

Add the errata workaround to disable the use of cmpxchg128 on the
affected CPUs. This keeps AMOCAS.W and AMOCAS.D available for
32-bit and 64-bit cmpxchg(). On our platform, successful, uncontended
cmpxchg() calls took 20% less time for 32-bit operands and 21% less
for 64-bit operands than the LR/SC fallback. With 16 workers
incrementing a shared counter, 32-bit and 64-bit updates reached 7x
and 5x the LR/SC throughput respectively.

Tested-by: Han Gao <gaohan@iscas.ac.cn>
Signed-off-by: Yicong Yang <yang.yicong@picoheart.com>
---
 arch/riscv/Kconfig.errata                    | 12 ++++++++++
 arch/riscv/errata/picoheart/errata.c         | 25 +++++++++++++++++++-
 arch/riscv/include/asm/cmpxchg.h             |  4 +++-
 arch/riscv/include/asm/errata_list.h         | 22 +++++++++++++++++
 arch/riscv/include/asm/errata_list_vendors.h |  3 ++-
 5 files changed, 63 insertions(+), 3 deletions(-)

diff --git a/arch/riscv/Kconfig.errata b/arch/riscv/Kconfig.errata
index c75dec4b0ba7..6e3f76d35720 100644
--- a/arch/riscv/Kconfig.errata
+++ b/arch/riscv/Kconfig.errata
@@ -202,4 +202,16 @@ config ERRATA_PICOHEART_CBO_CLEAN
 
 	   If you don't know what to do here, say "Y".
 
+config ERRATA_PICOHEART_AMOCASQ
+	bool "Apply Picoheart AMOCASQ errata"
+	depends on ERRATA_PICOHEART && RISCV_ISA_ZACAS && TOOLCHAIN_HAS_ZACAS
+	default y
+	help
+	  Some Picoheart CPUs implement the Zacas extension but lack support
+	  for AMOCASQ PMA attribute. Thus makes the CASQ instruction de facto
+	  unavailable. Enable this errata workaround to disable the use of
+	  CASQ in the kernel (cmpxchg128).
+
+	  If you don't know what to do here, say "Y".
+
 endmenu # "CPU errata selection"
diff --git a/arch/riscv/errata/picoheart/errata.c b/arch/riscv/errata/picoheart/errata.c
index ba0c0b99b5a3..e9366346a678 100644
--- a/arch/riscv/errata/picoheart/errata.c
+++ b/arch/riscv/errata/picoheart/errata.c
@@ -178,11 +178,34 @@ static void picoheart_errata_probe_cbo_clean(unsigned int stage,
 	static_branch_enable(&has_picoheart_cbo_clean_errata);
 }
 
+static bool picoheart_errata_probe_amocasq(unsigned int stage,
+					   unsigned long archid,
+					   unsigned long impid)
+{
+	if (!IS_ENABLED(CONFIG_ERRATA_PICOHEART_AMOCASQ))
+		return false;
+
+	if (!IS_ENABLED(CONFIG_RISCV_ISA_ZACAS) ||
+	    !riscv_isa_extension_available(NULL, ZACAS))
+		return false;
+
+	if (archid != 0x804a555049544552 || impid != 0x100)
+		return false;
+
+	return true;
+}
+
 static u32 picoheart_errata_probe(unsigned int stage, unsigned long archid,
 				  unsigned long impid)
 {
+	u32 cpu_req_errata = 0;
+
 	picoheart_errata_probe_cbo_clean(stage, archid, impid);
-	return 0;
+
+	if (picoheart_errata_probe_amocasq(stage, archid, impid))
+		cpu_req_errata |= BIT(ERRATA_PICOHEART_AMOCASQ);
+
+	return cpu_req_errata;
 }
 
 void picoheart_errata_patch_func(struct alt_entry *begin, struct alt_entry *end,
diff --git a/arch/riscv/include/asm/cmpxchg.h b/arch/riscv/include/asm/cmpxchg.h
index 662e160b0522..0139f79ea525 100644
--- a/arch/riscv/include/asm/cmpxchg.h
+++ b/arch/riscv/include/asm/cmpxchg.h
@@ -329,7 +329,9 @@
 
 #if defined(CONFIG_64BIT) && defined(CONFIG_RISCV_ISA_ZACAS) && defined(CONFIG_TOOLCHAIN_HAS_ZACAS)
 
-#define system_has_cmpxchg128()        riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)
+#ifndef system_has_cmpxchg128
+#define system_has_cmpxchg128()	riscv_has_extension_unlikely(RISCV_ISA_EXT_ZACAS)
+#endif
 
 union __u128_halves {
 	u128 full;
diff --git a/arch/riscv/include/asm/errata_list.h b/arch/riscv/include/asm/errata_list.h
index 89216702814e..c3bcec14d45d 100644
--- a/arch/riscv/include/asm/errata_list.h
+++ b/arch/riscv/include/asm/errata_list.h
@@ -177,6 +177,28 @@ static inline bool riscv_picoheart_illegal_insn_handler(struct pt_regs *regs)
 
 #endif /* CONFIG_ERRATA_PICOHEART_CBO_CLEAN */
 
+#ifdef CONFIG_ERRATA_PICOHEART_AMOCASQ
+
+#define system_has_cmpxchg128 system_has_cmpxchg128
+static __always_inline bool system_has_cmpxchg128(void)
+{
+	/* The vendor erratum overrides the standard Zacas alternative. */
+	asm goto(ALTERNATIVE_2(
+			"nop",
+			"j %l[l_yes]",
+			STANDARD_EXT, RISCV_ISA_EXT_ZACAS, 1,
+			"nop",
+			PICOHEART_VENDOR_ID, ERRATA_PICOHEART_AMOCASQ,
+			CONFIG_ERRATA_PICOHEART_AMOCASQ)
+		: : : : l_yes);
+
+	return false;
+l_yes:
+	return true;
+}
+
+#endif /* CONFIG_ERRATA_PICOHEART_AMOCASQ */
+
 #endif /* __ASSEMBLY__ */
 
 #endif
diff --git a/arch/riscv/include/asm/errata_list_vendors.h b/arch/riscv/include/asm/errata_list_vendors.h
index 8160afed8d21..97b7bbdc4984 100644
--- a/arch/riscv/include/asm/errata_list_vendors.h
+++ b/arch/riscv/include/asm/errata_list_vendors.h
@@ -29,7 +29,8 @@
 #endif
 
 #ifdef CONFIG_ERRATA_PICOHEART
-#define ERRATA_PICOHEART_NUMBER	0
+#define ERRATA_PICOHEART_AMOCASQ	0
+#define ERRATA_PICOHEART_NUMBER		1
 #endif
 
 #endif /* ASM_ERRATA_LIST_VENDORS_H */
-- 
2.54.0 (Apple Git-157)

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
