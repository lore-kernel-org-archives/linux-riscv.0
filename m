Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 697F860A5BC4
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 10:02:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RZzMTYj4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vO7GfmbOMvkacSLBeVkJHWuuuDZNDVf7fmweabzP1mM=; b=RZzMTYj4ghfNJlmzoF6CQO9oS3
	YvpXk21rUoI9+ZzijC8TsN07QDaEFX0OvtGRg0t7dklPUhnYm+ysMU2cmuzHNYqfKm3BGAddRsQ/L
	iMHg5ocvBhKkcquAicx352AZkb6q1fHD21h/RkTkIbmilP/v50sgbvRo0EeG8Qig+8uNGsUYyzItu
	FGxZbTruDZ9d1HqtKOlBDbedFD0JxjFBoksERJBecSecKJd97mR2M8gtkZQ+lzdBSucx6f2yiRMfd
	+gm9PAytL3CtqZNZSKn3H24EqrEAnTZ476g2JaXN/ds1rhDcK/An4eHZ7frbpDUd5luCY2qJplBon
	vngYOOTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbayS-0000000ESXU-3WzL;
	Thu, 10 Dec 2026 10:02:05 +0000
Received: from atcsqr.andestech.com ([220.128.198.184])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbayD-0000000ESAN-2t8e
	for linux-riscv@lists.infradead.org;
	Thu, 10 Dec 2026 10:01:54 +0000
Received: from mail.andestech.com (atcpcs55.andestech.com [10.0.1.155])
	by Atcsqr.andestech.com with ESMTPS id 6BAA0e8k065768
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 10 Dec 2026 18:00:40 +0800 (+08)
	(envelope-from randolph@andestech.com)
Received: from ATCPCS34.andestech.com (10.0.1.134) by atcpcs55.andestech.com
 (10.0.1.155) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.56; Thu, 10 Dec
 2026 18:00:40 +0800
Received: from swlinux02.andestech.com (10.0.15.183) by ATCPCS34.andestech.com
 (10.0.1.134) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.39; Thu, 10 Dec
 2026 18:00:40 +0800
From: Randolph Lin <randolph@andestech.com>
To: Conor Dooley <conor@kernel.org>
CC: Jonathan Cameron <jic23@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
        Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
        Geert Uytterhoeven
	<geert+renesas@glider.be>,
        Magnus Damm <magnus.damm@gmail.com>,
        Lad Prabhakar
	<prabhakar.mahadev-lad.rj@bp.renesas.com>,
        Randolph Lin
	<randolph.sklin@gmail.com>,
        <linux-riscv@lists.infradead.org>, <devicetree@vger.kernel.org>,
        <linux-renesas-soc@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        Mina Hui-Min Chou <minachou@andestech.com>,
        Randolph Lin <randolph@andestech.com>
Subject: [PATCH v3 10/16] cache: andes_llcache: register cache ops only when the errata needs them
Date: Thu, 10 Dec 2026 18:00:02 +0800
Message-ID: <20261210100008.3628967-11-randolph@andestech.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210100008.3628967-1-randolph@andestech.com>
References: <20261210100008.3628967-1-randolph@andestech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ClientProxiedBy: ATCPCS33.andestech.com (10.0.1.100) To
 ATCPCS34.andestech.com (10.0.1.134)
X-DKIM-Results: atcpcs55.andestech.com; dkim=none;
X-DNSRBL: 
X-SPAM-SOURCE-CHECK: pass
X-MAIL: Atcsqr.andestech.com 6BAA0e8k065768
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_020150_010625_D4BC1D6E 
X-CRM114-Status: GOOD (  24.62  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mina Hui-Min Chou <minachou@andestech.com>

The driver registers its CCTL-based cache ops whenever
riscv_cbom_block_size is non-zero. On Andes cores with Zicbom, it holds
the Zicbom block size, so the CCTL ops would override the standard
Zicbom CMO.

The Andes errata sets riscv_cbom_block_size to 1, which is not a real
block size, when the core needs CCTL-based cache maintenance. Name this
value ANDES_CBOM_CCTL_MARKER in a new linux/soc/andes/cache.h, with
andes_set_cctl_cmo_needed() for the errata to set it and
andes_cctl_cmo_needed() for the driver to check it, and only register
the cache ops when andes_cctl_cmo_needed() is true.

Do this check before looking up the LLC node, so the driver does
nothing on platforms that do not need it.

When the errata needs the CCTL ops but the devicetree has no available
LLC node, the driver cannot register them, and non-coherent DMA runs
without cache maintenance. The errata has already called
riscv_noncoherent_supported() by then, so arch_setup_dma_ops() does not
warn about it either. Warn in the driver instead.

Signed-off-by: Mina Hui-Min Chou <minachou@andestech.com>
[randolph@andestech.com: name the marker, warn on a missing LLC node]
Co-developed-by: Randolph Lin <randolph@andestech.com>
Signed-off-by: Randolph Lin <randolph@andestech.com>
---
 arch/riscv/errata/andes/errata.c |  8 ++++++--
 drivers/cache/andes_llcache.c    | 18 +++++++-----------
 include/linux/soc/andes/cache.h  | 27 +++++++++++++++++++++++++++
 3 files changed, 40 insertions(+), 13 deletions(-)
 create mode 100644 include/linux/soc/andes/cache.h

diff --git a/arch/riscv/errata/andes/errata.c b/arch/riscv/errata/andes/errata.c
index dcc9d1ee5ffd..015a07aef413 100644
--- a/arch/riscv/errata/andes/errata.c
+++ b/arch/riscv/errata/andes/errata.c
@@ -9,6 +9,7 @@
 
 #include <linux/memory.h>
 #include <linux/module.h>
+#include <linux/soc/andes/cache.h>
 
 #include <asm/alternative.h>
 #include <asm/cacheflush.h>
@@ -57,8 +58,11 @@ static void errata_probe_iocp(unsigned int stage, unsigned long arch_id, unsigne
 	if (!ax45mp_iocp_sw_workaround())
 		return;
 
-	/* Set this just to make core cbo code happy */
-	riscv_cbom_block_size = 1;
+	/*
+	 * riscv_noncoherent_supported() needs a non-zero riscv_cbom_block_size,
+	 * which andes_set_cctl_cmo_needed() sets.
+	 */
+	andes_set_cctl_cmo_needed();
 	riscv_noncoherent_supported();
 }
 
diff --git a/drivers/cache/andes_llcache.c b/drivers/cache/andes_llcache.c
index 117e2fba474b..0b22a4e833c1 100644
--- a/drivers/cache/andes_llcache.c
+++ b/drivers/cache/andes_llcache.c
@@ -11,6 +11,7 @@
 #include <linux/io-64-nonatomic-lo-hi.h>
 #include <linux/of_address.h>
 #include <linux/of_platform.h>
+#include <linux/soc/andes/cache.h>
 #include <linux/soc/andes/csr.h>
 
 #include <asm/dma-noncoherent.h>
@@ -176,25 +177,20 @@ static int __init andes_cache_init(void)
 	struct resource res;
 	int ret;
 
+	if (!andes_cctl_cmo_needed())
+		return 0;
+
 	struct device_node *np __free(device_node) =
 		of_find_matching_node(NULL, andes_cache_ids);
-	if (!of_device_is_available(np))
+	if (!of_device_is_available(np)) {
+		pr_warn("No Andes LLC node, non-coherent DMA has no cache maintenance\n");
 		return -ENODEV;
+	}
 
 	ret = of_address_to_resource(np, 0, &res);
 	if (ret)
 		return ret;
 
-	/*
-	 * If IOCP is present on the Andes core riscv_cbom_block_size
-	 * will be 0 for sure, so we can definitely rely on it. If
-	 * riscv_cbom_block_size = 0 we don't need to handle CMO using SW any
-	 * more so we just return success here and only if its being set we
-	 * continue further in the probe path.
-	 */
-	if (!riscv_cbom_block_size)
-		return 0;
-
 	andes_priv.llc_base = ioremap(res.start, resource_size(&res));
 	if (!andes_priv.llc_base)
 		return -ENOMEM;
diff --git a/include/linux/soc/andes/cache.h b/include/linux/soc/andes/cache.h
new file mode 100644
index 000000000000..486ddf06e764
--- /dev/null
+++ b/include/linux/soc/andes/cache.h
@@ -0,0 +1,27 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * Copyright (C) 2026 Andes Technology Corporation.
+ */
+#ifndef __LINUX_SOC_ANDES_CACHE_H
+#define __LINUX_SOC_ANDES_CACHE_H
+
+#include <linux/cacheflush.h>
+#include <linux/types.h>
+
+/*
+ * riscv_cbom_block_size value that marks a core that needs the CCTL cache
+ * ops of the Andes LLC driver. It is not a real block size.
+ */
+#define ANDES_CBOM_CCTL_MARKER	1
+
+static inline void andes_set_cctl_cmo_needed(void)
+{
+	riscv_cbom_block_size = ANDES_CBOM_CCTL_MARKER;
+}
+
+static inline bool andes_cctl_cmo_needed(void)
+{
+	return riscv_cbom_block_size == ANDES_CBOM_CCTL_MARKER;
+}
+
+#endif /* !__LINUX_SOC_ANDES_CACHE_H */
-- 
2.34.1


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
