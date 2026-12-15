Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 329E4606A31D
	for <linux-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 03:52:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4pbHUk9q;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=IYmGzb8z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Enj0/Ed1S9GLpPs6jyba6Q/AnDNlTUI8c6OaPAycYuo=; b=4pbHUk9q/pD0/blRDII9M6D7RA
	W47zxR7Xt7Y453qOa+uQRVEhUjxSbFwkd4bXTEJMV38X0KvdFENg+fiQzIoBFnq3HH2247MrshV8+
	yWCT0qzAmYwa1rkI/rYqtoDjPdq2u1rlIfYkQ7BR64nmqMyXBiFnf+5zSjN6xs2nPuKDHjnDzaAey
	6zfOTwwdDu7lJuA8YE8U5EbTEw8sOkiFnUt04MRjmlQ8I47/RF+F3gHi6fhQsdEs/91jYkXUXIPGx
	imPAyhQYrhdqvjPK6VPhkcqMOhZeDTpz5iwiqk7Sm7whaWSQp8qVJF9+K6Rww5ESYNp/brVV5LJMR
	HIv+8OUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdJa9-00000009Z5S-2roz;
	Tue, 15 Dec 2026 03:52:05 +0000
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdJa6-00000009Z4R-3ROy
	for linux-riscv@lists.infradead.org;
	Tue, 15 Dec 2026 03:52:04 +0000
Received: by mail-dy1-x1331.google.com with SMTP id 5a478bee46e88-3874cf7625cso360675eec.0
        for <linux-riscv@lists.infradead.org>; Mon, 14 Dec 2026 19:52:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797306722; x=1797911522; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r5PEMQA3tfF3Zk277SoUirkR5fqrZXGIh5pTVO6NbLs=;
        b=IYmGzb8zxxE/6C6kFYuB5Rn5/fgK5EpLZDcYLMp98jcKi9EKbiMc8QOLBzWshHr8Nt
         Jn2i23iuTgJJzRSrWLHosBu2sSfcdqskZlMpcKzKCpyFH0YUXkEazSo5X7siz5qO9ZAN
         s0he25aldQvFzNByDyPKUVnOcC2FCjehrmOYPkgP3CoyetmPGUD6XjFNNMWZ/w0h2d0f
         O25xHh/1lh5bcUc8pbxxPlZAU9Ha3DE53nxJyRMdNBh6RygPg3RsRxDf55sXrDlcA4OQ
         5b0GRP4/Hfm9WgoxshQgndAkKDxU0In60t2JzMHgxdJAQi/o5bqfMAMBJeacmPaC+IZF
         fS4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797306722; x=1797911522;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r5PEMQA3tfF3Zk277SoUirkR5fqrZXGIh5pTVO6NbLs=;
        b=GY2MmIShwlNkhMWUQnn/zKHxv8LqSlLicLOqBP0u+PIOlgu37HU5W/J2hn7TdHNT+5
         kVxzPCTdpXXytSTuXGM8qh3FHMTGjpUTUzf4347CtiwKGJ/2Utv7kf0zkwkz//sG1RsZ
         0sbfjHcXb3sE2/F81HKN8v3qetHVtAuUqREe2BwrmqJloxKJigyDPRSyCFqsPF+hYWXu
         AFCBY0HEZYk4R5MBxc8TOh4EZaS7/Rjjak3DuOBGq5V+91z7Q9PxoXVRWiy8j8e1j81K
         ECbWiZRX6R9FdcRWa6FfvrOKWAXFLC5g5kOOrc0hdJP8XIzL5aP9BC8ZwIfZXUwbfKNX
         RAYw==
X-Forwarded-Encrypted: i=1; AL+hErFBy8qkqNqv07qvpAV+JLKow5nac4Dc/lG79TM/jN/oSnbXwI+Np+ytQTJoT3Saafyd+Cp54Ec+N/KuMQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uG39MWY1zQYFC6Ood7u8iPyRC1ljMFeRusevZGOSWNvGnaw6w4c
	RpEiin0zGRSZYjjpPrlcFE+ytsFaTybZx7+pB3ycZPqbbjisO7q0u4K0qGkUQiCMT4UDiYey+8i
	KWvgr8fo=
X-Gm-Gg: AZFdTZc+/DnMzRp7+Hg92/mVeydskuS0Rf5PL4lxTlzg9NcUwLcdt9Z4agDE5PVkn2e
	0pp/y+U42lVDZsApOxhvjKLsNrkyXIxF3aeDFS//amvp3p4+v9rtU9bAfJ5Y9pnPCauOJtFNs9q
	mo/X2GIRDODh5XM5/wasibZpea8Y+MEFSalHQM2KOEpDr6SaLuZ3R4/0r5d0fz8Zj/9Q0Zpa41a
	aU037Xqu8lABovNSAGsW/lAdLeF4B1bJbgKOroUm6dpY4IUWHMe44WyvQBD2ZeoGPC+ioIsSJaT
	CqemgZIcRV3GcgLmvCXrLSeBf+VIezfArNgVb7AcmoXTMXJHL0iNZ5X5ascWgTTfqjVsDtnnAOO
	zNCX+j8MU0v8gSsG9eRJt45NrKwk+TW1DM+83IQU+Dq0Xo2gJknIV6cCnDnrJPSt4BmDfTU6mw0
	bdES8Ait//0uLdUWGY4sgUahC9ZwRal+D3Se+yHsbGvMIWg3s6vO3FW6Ei3xIjni6IQRfL4PMxj
	hX+t86doAwxWBXgJ3GS2AtiUSDx7WDX2h9i6+JKFaQ17fmQ/VAr7krs1adnedGIvYtFacfFv+hS
	8ZYKKefZJlZJG3l7JrRximpFXAfJWf35E6WKGZPEbQ==
X-Received: by 2002:a05:7301:578f:b0:387:4ed9:405f with SMTP id 5a478bee46e88-389fc961ba1mr9622435eec.24.1797306721753;
        Mon, 14 Dec 2026 19:52:01 -0800 (PST)
Received: from sw04.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a60b81sm1726943eec.22.2026.12.14.19.52.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 19:52:01 -0800 (PST)
From: Zong Li <zong.li@sifive.com>
To: tomasz.jeznach@linux.dev,
	joro@8bytes.org,
	will@kernel.org,
	robin.murphy@arm.com,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	mark.rutland@arm.com,
	andrew.jones@oss.qualcomm.com,
	guoren@kernel.org,
	david.laight.linux@gmail.com,
	zhangzhanpeng.jasper@bytedance.com,
	yang.yicong@picoheart.com,
	nutty.liu@hotmail.com,
	iommu@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org
Cc: Zong Li <zong.li@sifive.com>,
	Joerg Roedel <joerg.roedel@amd.com>,
	Chen Pei <cp0613@linux.alibaba.com>,
	Fangyu Yu <fangyu.yu@linux.alibaba.com>,
	Samuel Holland <samuel.holland@sifive.com>
Subject: [PATCH v17 2/2] iommu/riscv: create a auxiliary device for HPM
Date: Mon, 14 Dec 2026 19:51:54 -0800
Message-ID: <20261215035156.3008945-3-zong.li@sifive.com>
X-Mailer: git-send-email @GIT_VERSION@
In-Reply-To: <20261215035156.3008945-1-zong.li@sifive.com>
References: <20261215035156.3008945-1-zong.li@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_195202_883701_13D431C0 
X-CRM114-Status: GOOD (  17.18  )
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
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Create an auxiliary device for HPM when the IOMMU supports a
hardware performance monitor.

Acked-by: Joerg Roedel <joerg.roedel@amd.com>
Tested-by: Chen Pei <cp0613@linux.alibaba.com>
Tested-by: Fangyu Yu <fangyu.yu@linux.alibaba.com>
Reviewed-by: Nutty Liu <nutty.liu@hotmail.com>
Reviewed-by: Guo Ren <guoren@kernel.org>
Reviewed-by: Yicong Yang <yang.yicong@picoheart.com>
Suggested-by: Samuel Holland <samuel.holland@sifive.com>
Signed-off-by: Zong Li <zong.li@sifive.com>
---
 drivers/iommu/riscv/Kconfig |  1 +
 drivers/iommu/riscv/iommu.c | 58 +++++++++++++++++++++++++++++++++++++
 drivers/iommu/riscv/iommu.h |  4 +++
 3 files changed, 63 insertions(+)

diff --git a/drivers/iommu/riscv/Kconfig b/drivers/iommu/riscv/Kconfig
index b86e5ab94183..8025bf0fb67f 100644
--- a/drivers/iommu/riscv/Kconfig
+++ b/drivers/iommu/riscv/Kconfig
@@ -10,6 +10,7 @@ config RISCV_IOMMU
 	select GENERIC_PT
 	select IOMMU_PT
 	select IOMMU_PT_RISCV64
+	select AUXILIARY_BUS
 	help
 	  Support for implementations of the RISC-V IOMMU architecture that
 	  complements the RISC-V MMU capabilities, providing similar address
diff --git a/drivers/iommu/riscv/iommu.c b/drivers/iommu/riscv/iommu.c
index fbdca69c436e..882c676ed280 100644
--- a/drivers/iommu/riscv/iommu.c
+++ b/drivers/iommu/riscv/iommu.c
@@ -14,6 +14,7 @@
 
 #include <linux/acpi.h>
 #include <linux/acpi_rimt.h>
+#include <linux/auxiliary_bus.h>
 #include <linux/compiler.h>
 #include <linux/crash_dump.h>
 #include <linux/dma-map-ops.h>
@@ -49,6 +50,9 @@
 static DEFINE_IDA(riscv_iommu_pscids);
 #define RISCV_IOMMU_MAX_PSCID		(BIT(20) - 1)
 
+/* IOMMU PMU auxiliary device id allocation namespace. */
+static DEFINE_IDA(riscv_iommu_pmu_ida);
+
 /* Device resource-managed allocations */
 struct riscv_iommu_devres {
 	void *addr;
@@ -588,6 +592,46 @@ static irqreturn_t riscv_iommu_fltq_process(int irq, void *data)
 	return IRQ_HANDLED;
 }
 
+/*
+ * IOMMU Hardware performance monitor
+ */
+static void riscv_iommu_pmu_id_free(void *data)
+{
+	ida_free(&riscv_iommu_pmu_ida, (unsigned long)data);
+}
+
+static int riscv_iommu_hpm_enable(struct riscv_iommu_device *iommu)
+{
+	struct auxiliary_device *auxdev;
+	int id, ret;
+
+	id = ida_alloc(&riscv_iommu_pmu_ida, GFP_KERNEL);
+	if (id < 0)
+		return id;
+
+	ret = devm_add_action_or_reset(iommu->dev, riscv_iommu_pmu_id_free,
+				       (void *)(unsigned long)id);
+	if (ret)
+		return ret;
+
+	auxdev = auxiliary_device_create(iommu->dev, "riscv-iommu",
+					 "pmu", iommu, id);
+	if (!auxdev)
+		return -ENODEV;
+
+	iommu->pmu_dev = auxdev;
+	return 0;
+}
+
+static void riscv_iommu_hpm_disable(struct riscv_iommu_device *iommu)
+{
+	if (!iommu->pmu_dev)
+		return;
+
+	auxiliary_device_destroy(iommu->pmu_dev);
+	iommu->pmu_dev = NULL;
+}
+
 /* Lookup and initialize device context info structure. */
 static struct riscv_iommu_dc *riscv_iommu_get_dc(struct riscv_iommu_device *iommu,
 						 unsigned int devid)
@@ -1582,6 +1626,7 @@ static int riscv_iommu_init_check(struct riscv_iommu_device *iommu)
 
 void riscv_iommu_remove(struct riscv_iommu_device *iommu)
 {
+	riscv_iommu_hpm_disable(iommu);
 	iommu_device_unregister(&iommu->iommu);
 	iommu_device_sysfs_remove(&iommu->iommu);
 	riscv_iommu_iodir_set_mode(iommu, RISCV_IOMMU_DDTP_IOMMU_MODE_OFF);
@@ -1648,6 +1693,19 @@ int riscv_iommu_init(struct riscv_iommu_device *iommu)
 		goto err_remove_sysfs;
 	}
 
+	if (iommu->caps & RISCV_IOMMU_CAPABILITIES_HPM) {
+		/*
+		 * The IOMMU is fully functional without the PMU, so keep it
+		 * operational if the HPM device cannot be created - but do not
+		 * leave the failure unreported either.
+		 */
+		rc = riscv_iommu_hpm_enable(iommu);
+		if (rc)
+			dev_warn(iommu->dev,
+				 "cannot create HPM device, PMU unavailable: %d\n",
+				 rc);
+	}
+
 	return 0;
 
 err_remove_sysfs:
diff --git a/drivers/iommu/riscv/iommu.h b/drivers/iommu/riscv/iommu.h
index 5676001548cc..7fcd79fa47c8 100644
--- a/drivers/iommu/riscv/iommu.h
+++ b/drivers/iommu/riscv/iommu.h
@@ -19,6 +19,7 @@
 #include "iommu-bits.h"
 
 struct riscv_iommu_device;
+struct auxiliary_device;
 
 struct riscv_iommu_queue {
 	atomic_t prod;				/* unbounded producer allocation index */
@@ -62,6 +63,9 @@ struct riscv_iommu_device {
 	unsigned int ddt_mode;
 	dma_addr_t ddt_phys;
 	u64 *ddt_root;
+
+	/* PMU auxiliary device; torn down explicitly before MSI teardown */
+	struct auxiliary_device *pmu_dev;
 };
 
 int riscv_iommu_init(struct riscv_iommu_device *iommu);
-- 
2.43.7


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
