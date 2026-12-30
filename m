Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1933606A31F
	for <linux-riscv@archiver.kernel.org>; Wed, 30 Dec 2026 02:40:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aRCLFQib;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=a+40l/p4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NV1e0g4S3T08TGs10Deq+sJxoAPvmQrDM6SMei0Nlb4=; b=aRCLFQibqxS56Q2wjnWJlIGzTR
	CvTy+e9kUNlQ9e3LdYbjeBh9TgoTz4h98tttEx1cnmp18yLrVDH+K5ODCoqOZ9jKXAvkzIyyO+OeM
	d+S3QpyLdMW4O4rWn1cJniZouJCFvUhgdVK+OBHEJyYdPePPxtx0Rp38Rff45Z7yJBJRE9xRL7Gdi
	BeXb7rdD1yzGLqqJrJRIqQbcymAxUTXPmm1/d/G/FqICZTYs4egkAKlj3rE7OM83wR83zzjTBaw9z
	zJ4AWAHWD3p9VSxVM9yuySEZxsnAX4hNumwFkemXruiR+Zo15cisiBtpRefC4cu0OTy3rzg2Gi6KG
	Ri4uOt2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xijbm-00000004xbi-0LsC;
	Wed, 30 Dec 2026 02:40:10 +0000
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xijbj-00000004xb7-356m
	for linux-riscv@lists.infradead.org;
	Wed, 30 Dec 2026 02:40:09 +0000
Received: by mail-dy1-x1335.google.com with SMTP id 5a478bee46e88-38a3a7cb097so12757181eec.0
        for <linux-riscv@lists.infradead.org>; Tue, 29 Dec 2026 18:40:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1798598407; x=1799203207; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=npgdWcu7nEaZ1ZSXs2y8/EU0LnuzYImzZ1ME+3iZEKM=;
        b=a+40l/p4Rqp9VKWEq7cTudeTBDhhKl9iAdJOI6KQHcDmgBGh49Vzn/Q4OWUAyjGqa7
         SaIMT6C7qu1eIeXT46mbhL/MyPFzTWpMaJPWIQlayAoJ2k8xBwry77d4olxz0fW/yz0J
         Js8zzNWhNIQHyxJ4WeuI4amRpzkx7XCxMcFmH2nSk1TfDllBVjfe7spQKY24CDSzIATe
         Zs2R0YXUR0R0pGfWgRxpzUt5kPrQMTjQLhN12Wrk5PxjYv0W6IzayadyAc54AKkeucV6
         DkK+CbUU4mUH9BQBYYsc7Bd1yyUQE9Nw3EiRrP6HlPqNkmMlCk0KiTdEV6oZVnFqzESh
         2Osg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798598407; x=1799203207;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=npgdWcu7nEaZ1ZSXs2y8/EU0LnuzYImzZ1ME+3iZEKM=;
        b=rQs7oRbwaBdmZU7lvNmMq2B1p67C4opvGFMe5a5CYViFZ2ufL/Ldv1NsQZChqyHomN
         p9w3gN2Q4usVsvFHaokUZUqC0jRHMsg1KyaBJQsDfmAbuYrfkz+bFNQE06J/akZ8jYWT
         /Kn7cm5n37E0AsvMGyODApAN53UkUP7YUgogmjZuP92Iwq/p6MIsWnI9xeF99/ZpZriP
         UDMd6ZnRb4zOJMUOXdV2072qJFq9i0uvakVvXuDaR+xMz+zJ3imXMXC5/J6te9lNYAnt
         dLSDIV5PqpQ3PO2YxeYHmRvtOdXEHZsGUGrMub5uV3a7yReKHUTSIF9+0AVtxAHp/T1J
         n2zw==
X-Forwarded-Encrypted: i=1; AL+hErEAEKRtWEaFtvIXi5tkNMiv39DHOlxJ3KQMlYkE2tUKz4AWV0MLd/97Y+z7CTUESVxkGZv1KKaxY1DL/Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uFGHMKSw76/4meFQkL9I9Hr+cwcI8YA41KNHRbOg90mk9IaPLVH
	hyH+mbVjuJwilFDENXR3VMk+q/ysI+6+d5/XTPWD9y3xZV7F77EORYXzmH4Z2DrD71I=
X-Gm-Gg: AZFdTZdjec3JaRQ8bb3MiYMFOSHokf6gP+ut4dpZvk+LmjF0ySBfwbvsgX5YbFZdhlR
	D6QmNm/UiNFSjSNI/MqLfq/mWJsqPZJmeWXETRNYmu8myWnXNYE6mG24KK9Nayq18OM89lDRHLm
	lS40cxltSdMMEsZo2j8sx+PE6VorJqKpcHhEZBQjKfTGMlIe7eSdwAUU1vF0NBMzOBM59qITWlm
	AXa9h6gp0pZLgtL5RIUhDE4hQWDECtkgYHmgy3DLA+tVfbpDJYvQGQHUA64coHCKS3tXqErKgKK
	RUHz7OnX+gn+nBdvdNgLWIrYJpAEbql2sZe/TfREiAzJIF4C+HzBmPhjg+ifAoXg0SwNNNSsqHv
	MJUFE1HK8c1oOZisggQDr+CaaDUBif2QL++MfrC3D6oCokJhQhAtYVZUe9YHU4k7Uf1zila4ctY
	MAdXdtJt5AxlRvAKkVyIGGrWHK7g2ezUJTxfHcG9q2oXhlroPRNPL49qbGlyU9g+OWGBlUgnVMc
	zOeJroRnDy8mdS+tj0K+NiqWFd5mNRiU+haU5UpAm+MwpZvoi/ROwYh9B+eu07CCxiLIv/aQhkM
	QeGDani4Hr0L3EshXnD9/R260MrxdrirFn1qUTk6IooG14yzXkP+w0QAzs9QPuA=
X-Received: by 2002:a05:7300:e60d:b0:38d:9cb:e8a6 with SMTP id 5a478bee46e88-38d09cbf4admr32069456eec.16.1798598406736;
        Tue, 29 Dec 2026 18:40:06 -0800 (PST)
Received: from sw04.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm92239778c88.15.2026.12.29.18.40.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 18:40:06 -0800 (PST)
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
Subject: [PATCH v20 2/2] iommu/riscv: create a auxiliary device for HPM
Date: Tue, 29 Dec 2026 18:39:58 -0800
Message-ID: <20261230023959.2339566-3-zong.li@sifive.com>
X-Mailer: git-send-email @GIT_VERSION@
In-Reply-To: <20261230023959.2339566-1-zong.li@sifive.com>
References: <20261230023959.2339566-1-zong.li@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_184007_887584_39E39558 
X-CRM114-Status: GOOD (  22.28  )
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
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Create an auxiliary device for HPM when the IOMMU supports a hardware
performance monitor.

Quiesce the HPM on every probe. A previous kernel which does not know
about the HPM can switch DDTP off and still leave ipsr.pmip latched.

Make riscv_iommu_disable() inhibit the HPM counters and clear ipsr.pmip.
Shutdown, kexec and kdump only go through it, and a latched ipsr.pmip
would otherwise interrupt the next kernel, on a vector it may share with
the queues, before any PMU driver is there to handle it.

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
 drivers/iommu/riscv/iommu.c | 80 +++++++++++++++++++++++++++++++++++++
 drivers/iommu/riscv/iommu.h |  4 ++
 3 files changed, 85 insertions(+)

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
index fbdca69c436e..bb0abecc1c3d 100644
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
@@ -588,6 +592,59 @@ static irqreturn_t riscv_iommu_fltq_process(int irq, void *data)
 	return IRQ_HANDLED;
 }
 
+/*
+ * IOMMU Hardware performance monitor
+ */
+
+/*
+ * Stop all counters and clear ipsr.pmip. Counters left running, or ipsr.pmip
+ * left latched, would raise performance monitoring interrupts as soon as the
+ * queue interrupts are enabled, which may share the vector, before the PMU
+ * driver (if any) is there to handle them.
+ */
+static void riscv_iommu_hpm_quiesce(struct riscv_iommu_device *iommu)
+{
+	if (!(iommu->caps & RISCV_IOMMU_CAPABILITIES_HPM))
+		return;
+
+	riscv_iommu_writel(iommu, RISCV_IOMMU_REG_IOCOUNTINH, U32_MAX);
+	riscv_iommu_writel(iommu, RISCV_IOMMU_REG_IPSR, RISCV_IOMMU_IPSR_PMIP);
+}
+
+static int riscv_iommu_hpm_enable(struct riscv_iommu_device *iommu)
+{
+	struct auxiliary_device *auxdev;
+	int id;
+
+	id = ida_alloc(&riscv_iommu_pmu_ida, GFP_KERNEL);
+	if (id < 0)
+		return id;
+
+	auxdev = auxiliary_device_create(iommu->dev, "riscv-iommu",
+					 "pmu", iommu, id);
+	if (!auxdev) {
+		ida_free(&riscv_iommu_pmu_ida, id);
+		return -ENODEV;
+	}
+
+	iommu->pmu_dev = auxdev;
+
+	return 0;
+}
+
+static void riscv_iommu_hpm_disable(struct riscv_iommu_device *iommu)
+{
+	int id;
+
+	if (!iommu->pmu_dev)
+		return;
+
+	id = iommu->pmu_dev->id;
+	auxiliary_device_destroy(iommu->pmu_dev);
+	iommu->pmu_dev = NULL;
+	ida_free(&riscv_iommu_pmu_ida, id);
+}
+
 /* Lookup and initialize device context info structure. */
 static struct riscv_iommu_dc *riscv_iommu_get_dc(struct riscv_iommu_device *iommu,
 						 unsigned int devid)
@@ -689,6 +746,9 @@ void riscv_iommu_disable(struct riscv_iommu_device *iommu)
 	riscv_iommu_writel(iommu, RISCV_IOMMU_REG_CQCSR, 0);
 	riscv_iommu_writel(iommu, RISCV_IOMMU_REG_FQCSR, 0);
 	riscv_iommu_writel(iommu, RISCV_IOMMU_REG_PQCSR, 0);
+
+	/* Shutdown and kexec only go through here, so stop the HPM as well */
+	riscv_iommu_hpm_quiesce(iommu);
 }
 
 #define riscv_iommu_read_ddtp(iommu) ({ \
@@ -1546,6 +1606,12 @@ static int riscv_iommu_init_check(struct riscv_iommu_device *iommu)
 		riscv_iommu_disable(iommu);
 	}
 
+	/*
+	 * The HPM state is independent of the DDTP mode: a previous kernel can
+	 * have switched translation off and still left ipsr.pmip latched.
+	 */
+	riscv_iommu_hpm_quiesce(iommu);
+
 	/* Configure accesses to in-memory data structures for CPU-native byte order. */
 	if (IS_ENABLED(CONFIG_CPU_BIG_ENDIAN) !=
 	    !!(iommu->fctl & RISCV_IOMMU_FCTL_BE)) {
@@ -1582,6 +1648,7 @@ static int riscv_iommu_init_check(struct riscv_iommu_device *iommu)
 
 void riscv_iommu_remove(struct riscv_iommu_device *iommu)
 {
+	riscv_iommu_hpm_disable(iommu);
 	iommu_device_unregister(&iommu->iommu);
 	iommu_device_sysfs_remove(&iommu->iommu);
 	riscv_iommu_iodir_set_mode(iommu, RISCV_IOMMU_DDTP_IOMMU_MODE_OFF);
@@ -1648,6 +1715,19 @@ int riscv_iommu_init(struct riscv_iommu_device *iommu)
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
