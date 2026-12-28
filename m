Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEA3C606A69B
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 14:55:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eS4W/ubm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EBKoQ3ql
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Q+aFug4PPcLQBX29ZG1Ab+v1waUgbjXDe8FAoLuWQmA=; b=eS4W/ubmg4t5aq8FQz95idw4HF
	/wdkn+JBU3TEc+fthHiSJcj/gglSirNUcEHyGC8bpJgGzuWyIxEYeQ1jU9rmP49Cz76zsow7+jD3D
	Dwrx6UJEvKnwiPAvvJCyVPUuJ+fBGsv3VP1PcpnDyFWKPuIcdhTPq8+DzXg9NqWpg+see8xzP4l+w
	fypzOot+0E43q2bxm3d35n4+QQzVQZaz2bVwlFnkWn2aVJMXRtJQsOmFXL7r6TxfAmk2deKHJlEyM
	dSvAJ+RwdevAnek/sqi8COe/k/XiRRuAS2eatNRantE7Rs/Co73VYrj69s8/S4Gtks+g4jS/XqiX6
	HqHtwOOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiC84-00000002U5C-48QT;
	Mon, 28 Dec 2026 14:55:16 +0000
Received: from mail-pg1-x536.google.com ([2607:f8b0:4864:20::536])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiC81-00000002U2O-2QIf
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 14:55:15 +0000
Received: by mail-pg1-x536.google.com with SMTP id 41be03b00d2f7-ce3fbd1c7a1so2067294a12.0
        for <linux-riscv@lists.infradead.org>; Mon, 28 Dec 2026 06:55:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798469712; x=1799074512; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0oIgaHBRi/gxwNGeXVV+p1iG97xQWQi+YqJembfG7Lo=;
        b=EBKoQ3qlvODaFHaGQVcFKcuaRLIANq0x3Bcga4CiFNNkfMVONNL8o+fC8DCed3k4sh
         XUDWSTQd9gdJRAZkX/ZIhC9yMsGgUSdIgSa/tqvWS0o1WzqEuXqKEpynyAHncod87nI/
         dRsGm0uaoTAbYFH8P56JcZQzZwxHFolNUu3/wcCUp8DzJ7a4nAAoOrFudrsMsg1Z3gsW
         iPwjM6VIYxhLZiGw9azuFAPJOWyw7KfJGAGStQv5xQ6z4v832JGxFfgOqq7BKnfIZ9jI
         jNAVIY+RYDMuAumQJyOFc7cA+U0cFD764QNXyoaf8VcxXFhIU94PUu9pIVBx/qxjpzLY
         QyUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469712; x=1799074512;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0oIgaHBRi/gxwNGeXVV+p1iG97xQWQi+YqJembfG7Lo=;
        b=KebTedNRWs+/diS9q/KiMsGCYpEZxaYajtdsuEi87dbD/3hmYh4Xey0MG7rpRMetCe
         zIBI4JzlMkMfSrJvQpud/tqbfmFhP+zS9J+ADvv26hMpCq9Z9n5VpCwYInoOpIL9c+bA
         ESJvFBP5noD9ffHwXyLt1IJcCtdi6YYyJOHCsqtuNKOq52T4vuDmng0l1BCLNo8kLROJ
         CAD4qHdcQnLq79RMdPeKzn2+WtOqVbBT07L1Ax085cDiHCwi4/vtVQQwhiUq4nzfGZgP
         E7UWU+E9QIFQWAquyaceVTbXrSxayMr9FD53SkHjwiws1PjJvh+CpTlcoKLZgyyk6LhW
         d1TA==
X-Forwarded-Encrypted: i=1; AL+hErF6QGDcit7jEVZjnlV8xGNPuFFZqtibSmyUDMkURudnnKzoa/pcevxJwT2koV14boBypdmi+VoZXskvyg==@lists.infradead.org
X-Gm-Message-State: AB4q+uGhFlYycYM5jGQmlQsokT5dn4yAdSw5xxOxNStVnBZEXMMj6/Vs
	9XbFM6nEmQnv1gPRwLnFPH5cyFsKUlrDnyLndDSIzmvQgKUWJPcD7Y24
X-Gm-Gg: AZFdTZeu12pQTlGZCIGyDY1D9M5OX/zdYDurM1NGlUn6v0oBAcIZeQr4YEpvX4qUn93
	mX6Fg9yw9IdnJwJG/5i2ZM/xqyRy1/TmL87CwMOp4yRADotBYki0NK/6uCeEcp8DcrY1OWnsVpm
	gBvUfPTPxALDfiq3BfsKoYR3Ofop/ZcPw3Yzcv/Plj584GBefkIDfOazLZBcSZ+0mjdkpTlWbzQ
	Msletl6abwFHHcRUT9Gc2N+y4sRalZh1C972n9O7o3p4cRhx3b7wzKmRc7d2CK0jLZyfZtjsY8o
	pa1mRFE7Rq+5zRurh/VG2m0kEVg3wdzry894PKPGbzwZyc0rOuefy1pqWGapEWEaIIVgZO6Zw2i
	aUS2UXSLcjjMsWVl5vt8FMKZc3gy+zigwfNOls0GV6Sg1EL4s6p8RBWiUIgSgidee9/BoJH3PKU
	ecr2pTYgsdeGlkb9T35tM3UpqkmimDixl0tTSKjwOFCj0CRrAGPougPzIgtLmvBSfBJVum9maZo
	EayA4Xk1vMu+23Xy3G6Uxr1CjqLbiVdBgVrh0goa9Poxzwq83gO2NWSYjCwuZ6As88pvt++DQml
	tMVQkt9BZOqyzNTnbvnh00ChsAb54tn6ZL9v/IQa17vCSjqUx7QN8tNe0LZ8/6tEHjqHp18=
X-Received: by 2002:a17:90b:1c8c:b0:3ac:b867:81df with SMTP id 98e67ed59e1d1-3bbbb7d1855mr15099815a91.39.1798469712447;
        Mon, 28 Dec 2026 06:55:12 -0800 (PST)
Received: from duge-G3-3500.taila331c7.ts.net ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcad1da1bfsm259912a91.3.2026.12.28.06.55.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:55:12 -0800 (PST)
From: Jiayu Du <duge1256@gmail.com>
To: daniel.lezcano@kernel.org,
	rafael@kernel.org
Subject: [PATCH 2/3] thermal/drivers/spacemit/k3: Add temperature sensor support
Date: Mon, 28 Dec 2026 22:54:33 +0800
Message-ID: <20261228145434.47765-3-duge1256@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228145434.47765-1-duge1256@gmail.com>
References: <20261228145434.47765-1-duge1256@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_065513_632812_4A848348 
X-CRM114-Status: GOOD (  25.28  )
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
Cc: ipedrosa@redhat.com, me@ziyao.cc, linux-riscv@lists.infradead.org, robh@kernel.org, Jiayu Du <duge1256@gmail.com>, alex@ghiti.fr, dlan@kernel.org, rui.zhang@intel.com, devicetree@vger.kernel.org, conor+dt@kernel.org, aou@eecs.berkeley.edu, linux-pm@vger.kernel.org, spacemit@lists.linux.dev, krzk+dt@kernel.org, linux-kernel@vger.kernel.org, shuwei.wu@mailbox.org, palmer@dabbelt.com, troy.mitchell@linux.spacemit.com, p.zabel@pengutronix.de, pjw@kernel.org, lukasz.luba@arm.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Expose the seven on-die temperature sensors on the K3 SoC through the
thermal and hwmon interfaces. Mask threshold interrupts and poll the
sensors for temperature updates.

Read the voltage reference trim from NVMEM. Use the backup cell if the
primary value is below 8, or 0xd8 if both values are below 8. Enable
auto-zero and select temperature output before starting the sensors.

Serialize access to the shared channel selector and data register.
Wait at least 1 ms after selecting a channel to let the signal settle.

Signed-off-by: Jiayu Du <duge1256@gmail.com>
---
 MAINTAINERS                           |   1 +
 drivers/thermal/spacemit/Kconfig      |  11 ++
 drivers/thermal/spacemit/Makefile     |   1 +
 drivers/thermal/spacemit/k3_tsensor.c | 234 ++++++++++++++++++++++++++
 4 files changed, 247 insertions(+)
 create mode 100644 drivers/thermal/spacemit/k3_tsensor.c

diff --git a/MAINTAINERS b/MAINTAINERS
index b852a90873a0..d21b0bd475b0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -26535,6 +26535,7 @@ SPACEMIT K3 THERMAL DRIVER
 M:	Jiayu Du <duge1256@gmail.com>
 S:	Maintained
 F:	Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml
+F:	drivers/thermal/spacemit/k3_tsensor.c
 
 SPACEMIT RESET CONTROLLER DRIVER
 M:	Guodong Xu <docular.xu@gmail.com>
diff --git a/drivers/thermal/spacemit/Kconfig b/drivers/thermal/spacemit/Kconfig
index de7b5ece5af2..00b19029916c 100644
--- a/drivers/thermal/spacemit/Kconfig
+++ b/drivers/thermal/spacemit/Kconfig
@@ -16,4 +16,15 @@ config SPACEMIT_K1_TSENSOR
 	  Say Y here if you want to enable thermal monitoring on SpacemiT K1.
 	  If compiled as a module, it will be called k1_tsensor.
 
+config SPACEMIT_K3_TSENSOR
+	tristate "SpacemiT K3 thermal sensor driver"
+	depends on THERMAL_OF && NVMEM
+	help
+	  Support the multiplexed on-die temperature sensors on SpacemiT K3.
+	  This driver reads calibration data through NVMEM and provides
+	  temperature readings using polling thermal zones. Hardware threshold
+	  interrupts are not supported.
+
+	  If compiled as a module, it will be called k3_tsensor.
+
 endmenu
diff --git a/drivers/thermal/spacemit/Makefile b/drivers/thermal/spacemit/Makefile
index 82b30741e4ec..8ea3b3a6a96a 100644
--- a/drivers/thermal/spacemit/Makefile
+++ b/drivers/thermal/spacemit/Makefile
@@ -1,3 +1,4 @@
 # SPDX-License-Identifier: GPL-2.0-only
 
 obj-$(CONFIG_SPACEMIT_K1_TSENSOR)	+= k1_tsensor.o
+obj-$(CONFIG_SPACEMIT_K3_TSENSOR)	+= k3_tsensor.o
diff --git a/drivers/thermal/spacemit/k3_tsensor.c b/drivers/thermal/spacemit/k3_tsensor.c
new file mode 100644
index 000000000000..a22b953b3f2f
--- /dev/null
+++ b/drivers/thermal/spacemit/k3_tsensor.c
@@ -0,0 +1,234 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Thermal sensor driver for SpacemiT K3 SoC
+ *
+ * Copyright (C) 2026 Jiayu Du <duge1256@gmail.com>
+ */
+#include <linux/bitfield.h>
+#include <linux/clk.h>
+#include <linux/delay.h>
+#include <linux/err.h>
+#include <linux/io.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/nvmem-consumer.h>
+#include <linux/of.h>
+#include <linux/platform_device.h>
+#include <linux/reset.h>
+#include <linux/slab.h>
+#include <linux/thermal.h>
+
+#include "../thermal_hwmon.h"
+
+#define K3_TSENSOR_CFG_REG		0x00
+#define K3_TSENSOR_CFG_ENABLE		BIT(0)
+#define K3_TSENSOR_CFG_DIV		GENMASK(3, 2)
+#define K3_TSENSOR_CFG_DIV_4		0
+#define K3_TSENSOR_CFG_VREF		GENMASK(14, 7)
+#define K3_TSENSOR_CFG_AUTOZERO		BIT(25)	/* Disabling auto-zero can cause a 3-5 C error. */
+#define K3_TSENSOR_CFG_OUT_SEL		BIT(26)	/* 0 = temperature, 1 = internal voltage (debug) */
+
+#define K3_TSENSOR_SELECT_REG		0x04
+#define K3_TSENSOR_INT_ENB_REG		0x08
+#define K3_TSENSOR_INT_CLR_REG		0x10
+#define K3_TSENSOR_INT_MASK_ALL		GENMASK(31, 0)
+
+#define K3_TSENSOR_DATA_REG		0x18
+#define K3_TSENSOR_DATA_MASK		GENMASK(11, 0)
+
+#define MAX_SENSOR_NUMBER		8
+#define K3_TSENSOR_UNUSED_CHANNEL	1
+#define K3_TSENSOR_SETTLE_MIN_US	1000
+#define K3_TSENSOR_SETTLE_MAX_US	2000
+#define TEMPERATURE_OFFSET_C		274
+#define TEMP_RAW_PER_C			8
+#define CALIB_VREF_MIN			8
+#define CALIB_VREF_DEFAULT		0xd8
+
+struct k3_tsensor_channel {
+	struct k3_tsensor *ts;
+	int id;
+};
+
+struct k3_tsensor {
+	void __iomem *base;
+	/* Protects channel selection and sample reads. */
+	struct mutex lock;
+	struct k3_tsensor_channel ch[MAX_SENSOR_NUMBER];
+};
+
+static int k3_tsensor_read_calibration(struct device *dev, u8 *trim)
+{
+	u32 val;
+	int ret;
+
+	ret = nvmem_cell_read_variable_le_u32(dev, "soc_rtemp_trim", &val);
+	if (ret)
+		return ret;
+
+	if (val < CALIB_VREF_MIN) {
+		ret = nvmem_cell_read_variable_le_u32(dev, "soc_rtemp_trim1", &val);
+		if (ret)
+			return ret;
+	}
+
+	if (val < CALIB_VREF_MIN) {
+		val = CALIB_VREF_DEFAULT;
+		dev_warn(dev, "Using default temperature calibration\n");
+	}
+
+	*trim = val;
+
+	return 0;
+}
+
+static void k3_tsensor_init(struct k3_tsensor *ts, u8 trim)
+{
+	u32 val;
+
+	/* INT_ENB has no global enable bit. A set bit masks its interrupt. */
+	writel(K3_TSENSOR_INT_MASK_ALL, ts->base + K3_TSENSOR_INT_ENB_REG);
+	/* INT_CLR is write-one-to-clear. */
+	writel(K3_TSENSOR_INT_MASK_ALL, ts->base + K3_TSENSOR_INT_CLR_REG);
+
+	val = readl(ts->base + K3_TSENSOR_CFG_REG);
+	val &= ~(K3_TSENSOR_CFG_ENABLE | K3_TSENSOR_CFG_DIV |
+		 K3_TSENSOR_CFG_VREF | K3_TSENSOR_CFG_OUT_SEL);
+	val |= FIELD_PREP(K3_TSENSOR_CFG_DIV, K3_TSENSOR_CFG_DIV_4) |
+	       FIELD_PREP(K3_TSENSOR_CFG_VREF, trim) |
+	       K3_TSENSOR_CFG_AUTOZERO;
+	writel(val, ts->base + K3_TSENSOR_CFG_REG);
+
+	val |= K3_TSENSOR_CFG_ENABLE;
+	writel(val, ts->base + K3_TSENSOR_CFG_REG);
+}
+
+static int k3_tsensor_get_temp(struct thermal_zone_device *tz, int *temp)
+{
+	struct k3_tsensor_channel *ch = thermal_zone_device_priv(tz);
+	struct k3_tsensor *ts = ch->ts;
+	u32 val;
+
+	mutex_lock(&ts->lock);
+	writel(ch->id, ts->base + K3_TSENSOR_SELECT_REG);
+	/*
+	 * DATA updates at least every 100 us. SpacemiT recommends 1 ms
+	 * for the analog signal to settle after switching channels.
+	 */
+	usleep_range(K3_TSENSOR_SETTLE_MIN_US, K3_TSENSOR_SETTLE_MAX_US);
+	val = readl(ts->base + K3_TSENSOR_DATA_REG);
+	mutex_unlock(&ts->lock);
+
+	*temp = FIELD_GET(K3_TSENSOR_DATA_MASK, val);
+	*temp *= 1000;
+	*temp /= TEMP_RAW_PER_C;
+	*temp -= TEMPERATURE_OFFSET_C * 1000;
+
+	return 0;
+}
+
+static const struct thermal_zone_device_ops k3_tsensor_ops = {
+	.get_temp = k3_tsensor_get_temp,
+};
+
+static void k3_tsensor_shutdown(struct k3_tsensor *ts)
+{
+	u32 val;
+
+	writel(K3_TSENSOR_INT_MASK_ALL, ts->base + K3_TSENSOR_INT_ENB_REG);
+
+	val = readl(ts->base + K3_TSENSOR_CFG_REG);
+	val &= ~K3_TSENSOR_CFG_ENABLE;
+	writel(val, ts->base + K3_TSENSOR_CFG_REG);
+}
+
+static void k3_tsensor_shutdown_action(void *data)
+{
+	k3_tsensor_shutdown(data);
+}
+
+static int k3_tsensor_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct k3_tsensor *ts;
+	struct reset_control *reset;
+	struct thermal_zone_device *tzd;
+	struct clk *clk;
+	u8 trim;
+	int i, ret;
+
+	ts = devm_kzalloc(dev, sizeof(*ts), GFP_KERNEL);
+	if (!ts)
+		return -ENOMEM;
+
+	ts->base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(ts->base))
+		return PTR_ERR(ts->base);
+
+	ret = k3_tsensor_read_calibration(dev, &trim);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to read calibration\n");
+
+	ret = devm_mutex_init(dev, &ts->lock);
+	if (ret)
+		return ret;
+
+	reset = devm_reset_control_get_exclusive_deasserted(dev, NULL);
+	if (IS_ERR(reset))
+		return dev_err_probe(dev, PTR_ERR(reset), "Failed to get/deassert reset control\n");
+
+	clk = devm_clk_get_enabled(dev, "core");
+	if (IS_ERR(clk))
+		return dev_err_probe(dev, PTR_ERR(clk), "Failed to get core clock\n");
+
+	clk = devm_clk_get_enabled(dev, "bus");
+	if (IS_ERR(clk))
+		return dev_err_probe(dev, PTR_ERR(clk), "Failed to get bus clock\n");
+
+	k3_tsensor_init(ts, trim);
+
+	/* Unregister polling zones before stopping sampling */
+	ret = devm_add_action_or_reset(dev, k3_tsensor_shutdown_action, ts);
+	if (ret)
+		return ret;
+
+	for (i = 0; i < MAX_SENSOR_NUMBER; ++i) {
+		if (i == K3_TSENSOR_UNUSED_CHANNEL)
+			continue;
+
+		ts->ch[i].id = i;
+		ts->ch[i].ts = ts;
+		tzd = devm_thermal_of_zone_register(dev, i, ts->ch + i, &k3_tsensor_ops);
+		if (IS_ERR(tzd)) {
+			ret = PTR_ERR(tzd);
+			if (ret == -ENODEV)
+				continue;
+
+			return ret;
+		}
+
+		devm_thermal_add_hwmon_sysfs(dev, tzd);
+	}
+
+	return 0;
+}
+
+static const struct of_device_id k3_tsensor_dt_ids[] = {
+	{ .compatible = "spacemit,k3-tsensor" },
+	{ }
+};
+
+MODULE_DEVICE_TABLE(of, k3_tsensor_dt_ids);
+
+static struct platform_driver k3_tsensor_driver = {
+	.driver = {
+		.name		= "k3_tsensor",
+		.of_match_table = k3_tsensor_dt_ids,
+	},
+	.probe	= k3_tsensor_probe,
+};
+module_platform_driver(k3_tsensor_driver);
+
+MODULE_DESCRIPTION("SpacemiT K3 Thermal Sensor Driver");
+MODULE_AUTHOR("Jiayu Du <duge1256@gmail.com>");
+MODULE_LICENSE("GPL");
-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
