Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06041606A31A
	for <linux-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 02:03:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1qBoX4ua;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=N5a53op2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=v6OIagtyVs0zdja27B5oyEGvs/pRjhTl0RykQaPucXo=; b=1qBoX4uavn2f2FWGIapAF4KjV9
	DI6IfKNVNYODCD1mXaYB0lTIFg5h1GVyBRQ9UUIiyGPr1R9cgXwzJi6eAMTqjA0M8txL/iXtmETqj
	Fwz5ip6eqIycRroASlwzlLQyaExNcoN2W1NQG/ngVyu8XBGQz63q4KHkClJAocdTpt1s5cRK4pv/5
	/C21x8YVlS6dy19XaSnTAsJLuc6Uyr4Yu9nC1XgJ4ySmvOTHkvRhhJMLc3mx8t/Zzelt9ZEaAWUlH
	snDgcxFCJDCxYHvW4qFtsruBZvQflbfbKKDbM047O8AYHXZFfrkqBhQnY/T8on4lTon25yNHoR3dF
	uLelmn5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfpDO-00000009SNr-47GJ;
	Tue, 22 Dec 2026 02:02:58 +0000
Received: from mail-dl1-x1235.google.com ([2607:f8b0:4864:20::1235])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfpDM-00000009SMp-0PP5
	for linux-riscv@lists.infradead.org;
	Tue, 22 Dec 2026 02:02:57 +0000
Received: by mail-dl1-x1235.google.com with SMTP id a92af1059eb24-1b7839816d1so574306c88.1
        for <linux-riscv@lists.infradead.org>; Mon, 21 Dec 2026 18:02:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797904975; x=1798509775; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=89X5EW09sxmf3oIwEelHpbp7ip+7gvlqsPPuWP1reEc=;
        b=N5a53op2vNvrR4Cguc4SQx5FS09EF+bKLqlOX/R4stUw4dpoJlz9CDACA6pnSpycoG
         yZ2JscZ/uDG5EKFMNgRqKw5knvHN6wCHKmyEs55XA/rZvE+E4qKCC4eU1FnToSUvrmiC
         iQKDV6CR74HLf+W1FC1XUsjecNt3aDaZ5m/IjE3OvKSSkqF27nn/oK7y9ZprJJiWBzfA
         S/mQv6Q621EllxpeM41GbwgKu53RxKUXlmv3Fe/FWq8BSykctyBO0JB/HEzk2EocE7Gy
         U54od5XMKuDCDkPGvIH1zsJHV8OfYP5s2sXVePh6Ft7Y4tzFpvm4vRGJ1T0tCMOv1Xxo
         Iokg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797904975; x=1798509775;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=89X5EW09sxmf3oIwEelHpbp7ip+7gvlqsPPuWP1reEc=;
        b=FONZ9NDJ8kd5nY3BiH5t8QfiECu6MbI9zz5mI3ZNfGKWzxxzssuEYDiO4mqEB+j5sl
         6xEweA8duvPSFyDtJP3i5r30zPL4d80v2CYFi7kynP2f9s6O/DFuvxHyptRQyrnP64em
         3YUknYmP0bjwcUZKlXfKmY/+lkuOBIsMbZkKuQQI/eeUtl+QGsu5aUE4xqZ/cqYWT8Oz
         0hwQq9IqACJksEtvfJBpATCPbTKVez1Ta1Pxr0bS8pYmh9iCAef88+bICrSg+hHl+gY7
         4u9q9dsdMo3gKM0YWCor/EFTXfH54HNxT9MG9BS87EYL8WUGYCyd/hPLMIKTNu/n4f3W
         w9Yw==
X-Forwarded-Encrypted: i=1; AL+hErENL4FHm225m6vFLJ9CdDQgNC7kYoTDxAkCPBiHy9vY9Z65y7NySfAJZHNLUPwy14S2v7lBv1w7esJnOA==@lists.infradead.org
X-Gm-Message-State: AB4q+uE9Pu+8gThtJcnQHFPkjeEH/h+0c5v/wn/cxWBboXYxHql3Jhq4
	DaCOwFJ6Mo0T7aiemm3WpkvR/fjRXGM050+D8VtEFQQWvmaH5W/yY5bqHf80a/GqiPE=
X-Gm-Gg: AZFdTZcKI1e1zZP/UfefT5H6EB98P8qHd5wpC5LdYsY+6TfMvjwzPd7nbRTY5x13lyQ
	BYR4ZJxmgcCuAyBBeugFOw9X4P/h+h7J3CPmweyoNFGUTl5g5dZz53zIcQd5AxDglpfbUmIWT8A
	4OMdAJiTuR5z72XYJ+Wheby6fIWYX4hmlPiglmp53F9coORBXcg9gP/DHPrmXWpYgbE5UIIe+tt
	l2oOdLgdybifcjf91jN8uc8GztMNk0NvbKFpTvevxVPBdcFWHtk3eEZKVxgWEL74mY93fuExZPF
	XXSCo9vM8BmhhdkN8F8AeZdmGScrO6tnQ9jw2v4OTujwWotshB7bTIsUQ8sZhDKU5kV8mSRvsvF
	f46+g3clKWvFtGWej+z7v55XJH5kUr15eECtHszn8e/fuW2Mz4YLnFP7uFYtC6XWzNJwPmy2gCB
	Vr5YhnztY4LNS8vxx7PqE8IE+posig7NmJZXukFATqWpHCcachErWQnHmKS07KP0EnNkmOzTfvm
	/rvNTAubcDmnzmgyRkh7jetpio8IQ5YYGOIz6uSaJs9Eod8LBn+Ue9ZQSdOunf4vHlJm5xslvuM
	w2YvK1kEOrwkArLsKsmH1wwGR2B+kHJVBlDlyHKGsFrDwzW2OwQe3S/Id/cQNFs=
X-Received: by 2002:a05:701a:cc02:10b0:1c7:592a:50a7 with SMTP id a92af1059eb24-1c9b8c2a1c9mr538365c88.23.1797904975132;
        Mon, 21 Dec 2026 18:02:55 -0800 (PST)
Received: from sw04.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm28502979c88.6.2026.12.21.18.02.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 18:02:54 -0800 (PST)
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
Subject: [PATCH v18 2/2] iommu/riscv: create a auxiliary device for HPM
Date: Mon, 21 Dec 2026 18:02:47 -0800
Message-ID: <20261222020248.80240-3-zong.li@sifive.com>
X-Mailer: git-send-email @GIT_VERSION@
In-Reply-To: <20261222020248.80240-1-zong.li@sifive.com>
References: <20261222020248.80240-1-zong.li@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_180256_146100_8D0358C4 
X-CRM114-Status: GOOD (  21.27  )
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
 drivers/iommu/riscv/iommu.c | 67 +++++++++++++++++++++++++++++++++++++
 drivers/iommu/riscv/iommu.h |  4 +++
 3 files changed, 72 insertions(+)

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
index fbdca69c436e..cab76364bdf3 100644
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
@@ -588,6 +592,43 @@ static irqreturn_t riscv_iommu_fltq_process(int irq, void *data)
 	return IRQ_HANDLED;
 }
 
+/*
+ * IOMMU Hardware performance monitor
+ */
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
@@ -689,6 +730,18 @@ void riscv_iommu_disable(struct riscv_iommu_device *iommu)
 	riscv_iommu_writel(iommu, RISCV_IOMMU_REG_CQCSR, 0);
 	riscv_iommu_writel(iommu, RISCV_IOMMU_REG_FQCSR, 0);
 	riscv_iommu_writel(iommu, RISCV_IOMMU_REG_PQCSR, 0);
+
+	/*
+	 * Stop the performance monitor as well. Shutdown, kexec and kdump only
+	 * go through here, and counters left running, or ipsr.pmip left
+	 * latched, would raise performance monitoring interrupts in the next
+	 * kernel as soon as it enables the queue interrupts, which may share
+	 * the vector, before the PMU driver (if any) is there to handle them.
+	 */
+	if (iommu->caps & RISCV_IOMMU_CAPABILITIES_HPM) {
+		riscv_iommu_writel(iommu, RISCV_IOMMU_REG_IOCOUNTINH, U32_MAX);
+		riscv_iommu_writel(iommu, RISCV_IOMMU_REG_IPSR, RISCV_IOMMU_IPSR_PMIP);
+	}
 }
 
 #define riscv_iommu_read_ddtp(iommu) ({ \
@@ -1582,6 +1635,7 @@ static int riscv_iommu_init_check(struct riscv_iommu_device *iommu)
 
 void riscv_iommu_remove(struct riscv_iommu_device *iommu)
 {
+	riscv_iommu_hpm_disable(iommu);
 	iommu_device_unregister(&iommu->iommu);
 	iommu_device_sysfs_remove(&iommu->iommu);
 	riscv_iommu_iodir_set_mode(iommu, RISCV_IOMMU_DDTP_IOMMU_MODE_OFF);
@@ -1648,6 +1702,19 @@ int riscv_iommu_init(struct riscv_iommu_device *iommu)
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
