Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 889C8606A31F
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 22:18:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HbrIWHbL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vzpUuI5N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EeaIBAyFNUN2/KBlR5LjBl7jkJhO0lxYZC0ewqkwiKo=; b=HbrIWHbLHMA4D4eJCpLkOXP2Ja
	5HSiMv+gQ70UhToe5/iZpLab2yYnmP4vqUbIogNEH/f4GzIxiX2fCBDhd2ruBKSncT8iDCr5Bz+Ff
	zVYMYrK+15qq6psk1LbTFmGPIFMxR4jwd4TxsG6oV/fE8oo2BK6LQHiKhFGyQOfoYY9aJyMqSLpB4
	O6xKAGWalWSyADv8Ux38+Cicuy3OOLThf5jCu7NWxPPK56Hq5wI1C44+noHnrubYpdrvHykyPOX5n
	Q8yjgrhsULq3tf2h+MZAAXRZuA9o1Hl2ulrooHVXy11GCaU66P9Cf8NXE+twl3HriaJq40uylye5P
	b4ve/5Ng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJ35-0000000308V-0MPK;
	Mon, 28 Dec 2026 22:18:35 +0000
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJ2z-0000000307U-2OkG
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 22:18:31 +0000
Received: by mail-pf1-x42f.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so3751108b3a.1
        for <linux-riscv@lists.infradead.org>; Mon, 28 Dec 2026 14:18:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798496308; x=1799101108; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Dg43vYxwcbQqTgFypRyqTl3XHH7GeqlpOVlhmHmRumU=;
        b=vzpUuI5NZpYA+wPYz7MqNiihTaVuQpxra3880r7arKdnQUy9FgM00/QuYZtxME8m0V
         em5kO34ca5RSMIjNE8ZZqZOjaFMzIU97Z4WahpnqHawbjpdrh2W+CMU3UOIQkoH9fsyn
         iYJL0Yjirrx4QjTsUc6oHkImqmVKvpS0a/1HRGcjdROqeLqJqOfjgz0DBH+L3Nm5avQD
         CJwLRMy02j1yxzuJoiDqQDuNMb5gUi+ExIZdj+eY/i/0ZrfCiQq+PqXabpA76BRAN/Lx
         Ltg1WT/cktccqwdON8S6bSxls0a6TqmxHMFQympkUsUiC7edrD7LhqhuMbh9dl8f9flS
         GJTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798496308; x=1799101108;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dg43vYxwcbQqTgFypRyqTl3XHH7GeqlpOVlhmHmRumU=;
        b=ifUrpM/ieklCKkZZMa/SX+x3f5vzAk8zhynrteISZL0GVYvuRIOTyy60TcZVnpQVae
         R5W7fvisoX3E3UhMx+7xie+vi3LKjpp32v7ws77X6O0c+6L5fmTBslcyxwlqLNc3CDzI
         PwPHTpqa4PFwFsZ0+1Ki9hWdx4lC07tjy0v2d0FbNRX2rPmAI1hW16NJeNoceWaUzbux
         unHwSgTKIYKwyDD3OQd2v4Ja6V/anpRLXOmRivP7H/vJk9UjPjyiiPIxaZfZHQueP2Mq
         A0vOoCPl+lrYJZLVsyIbYMdRvbwc85ZQhaQIdMCQ3ZzLY9myY1KoseB65zddgP+prajm
         F+Lw==
X-Forwarded-Encrypted: i=1; AL+hErEXiYCtC3fCzOlWgNZI4DllTyQm4vjT5QS4JIwnjRS4VlGiDrdz0aB4e8uTGc8z0nDq+ORaDtbKdl7n5w==@lists.infradead.org
X-Gm-Message-State: AB4q+uE6KwBhpYEMof2MGoBfSfZLB3GlNtKpVImZQFJ0ce/XldoAQ7iF
	2vWdq5c/2HFO9BOOScyem2knKqNqNCnPOKom8J2WaRDINEfkfoxNE+3w
X-Gm-Gg: AZFdTZcntm5kPXL35U2tMYcbyWcPbCfz749tlNzNOM3broSpc9ggrJWZcVdLvd6vHRt
	T2cMuhQS6ZwAI0GZjfElXVLts1Y3q9umCuGSCUUPAxiVtd4fVpxhGnTWk8y65qN6vlNIByvneej
	36pRYr16jRsaNE3ixUndTaWNSgrwHuZMjDByfAu44kaKBF5GUyIgmdtf/RovSlty9Qi8SegP2m8
	VasuNBqcCQQmtXuoUDYyg5V7KkWpjLhTsitJMIhphbmBkpyEjAliQAjWoQYjAhp5Z3T4m5TgkyS
	v32dFxDajAt9Ag38M5ZSX/bJjf3pmRSBxDmGUK7VPWuZmZrqNSSDgw9ZE1Il0zZ7pO6YO9LeK9i
	6/F4Wa1XcSK11SJ4o6pw/aeTCCs9PY6mnZorAdphzcEShamgIINYdBJYODQgwQmL42Oy6hoDQ9O
	i9J07hmitKcnMrvdk2J1jTavVAbPMGBkOi2Z9irvEUcBCnUgVQ99pUgchRGXcRJYI42ipp+0gTp
	mY3byL0zbpmX8rdlLENPJ7KBrWNXPHydFBy1XeqnX3Qmmv8O04Q4VmCCkC3xy30CM76yF5sbqFf
	MSRFRdpTHS/5AZKufC+Yx+E96KrOG13VraiSH2VoXajCJAxR4Q==
X-Received: by 2002:a17:90b:2644:b0:3b8:b73b:7333 with SMTP id 98e67ed59e1d1-3bbbb8de833mr16878457a91.54.1798496308208;
        Mon, 28 Dec 2026 14:18:28 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb815599a7sm42465890a91.5.2026.12.28.14.18.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:18:27 -0800 (PST)
Date: Tue, 29 Dec 2026 06:17:53 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Iker Pedrosa <ipedrosa@redhat.com>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>
Cc: Inochi Amaoto <inochiama@gmail.com>, 
	Junzhong Pan <junzhong.pan@spacemit.com>, Chunyan Zhang <chunyan.zhang@linux.spacemit.com>, 
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/5] phy: spacemit: add K3 USB3 Port A PHY driver
Message-ID: <azLf3PPkPsRtY9p5@inochi.infowork>
References: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
 <20261228-usb3-phy-driver-v1-3-afedf9d632da@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261228-usb3-phy-driver-v1-3-afedf9d632da@redhat.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_141829_657880_7E1D0E73 
X-CRM114-Status: GOOD (  41.42  )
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 03:23:14PM +0100, Iker Pedrosa wrote:
> Add a driver for the dedicated USB 3.0 PHY of USB Port A, the dual-role
> port of the SpacemiT K3 SoC. Ports B, C and D are served by the combo
> PHY driver; this PHY sits outside the combo matrix and consists of two
> identical register copies, of which the APMU Type-C orientation mux
> selects one.
> 
> Without a driver the SuperSpeed PHY stays unconfigured and blocks even
> high-speed enumeration on this port.
> 
> The register init sequence and the rcal calibration are shared with the
> combo driver through phy-k3-common.c. At probe, any orientation override
> left by the firmware is cleared so the DIR pin of the CC controller
> controls the mux; boards that drive the orientation in software get a
> Type-C switch instead.
> 
> Based on the driver by Junzhong Pan <junzhong.pan@spacemit.com> from the
> SpacemiT downstream tree.
> 
> Signed-off-by: Iker Pedrosa <ipedrosa@redhat.com>
> ---
>  drivers/phy/spacemit/Kconfig       |  12 ++
>  drivers/phy/spacemit/Makefile      |   1 +
>  drivers/phy/spacemit/phy-k3-usb3.c | 287 +++++++++++++++++++++++++++++++++++++
>  3 files changed, 300 insertions(+)
> 
> diff --git a/drivers/phy/spacemit/Kconfig b/drivers/phy/spacemit/Kconfig
> index b5f36621b207..edc8ccdae0f7 100644
> --- a/drivers/phy/spacemit/Kconfig
> +++ b/drivers/phy/spacemit/Kconfig
> @@ -42,3 +42,15 @@ config PHY_SPACEMIT_K3_COMBO_PHY
>  	  driver takes care of enabling and clock setup and will be used
>  	  by K3 dwc3 driver.
>  	  If unsure, say N.
> +
> +config PHY_SPACEMIT_K3_USB3_PHY
> +	tristate "SpacemiT K3 USB3 Port A PHY support"
> +	depends on (ARCH_SPACEMIT || COMPILE_TEST) && OF
> +	depends on TYPEC || !TYPEC
> +	select PHY_SPACEMIT_K3_COMMON_OPS
> +	default ARCH_SPACEMIT
> +	help
> +	  Enable this to support the dedicated USB 3.0 PHY of USB Port A
> +	  (the dual-role port) in the SpacemiT K3 SoC. Ports B, C and D
> +	  are served by the combo PHY driver instead.
> +	  If unsure, say N.
> diff --git a/drivers/phy/spacemit/Makefile b/drivers/phy/spacemit/Makefile
> index f679c1851b4f..cba46a210514 100644
> --- a/drivers/phy/spacemit/Makefile
> +++ b/drivers/phy/spacemit/Makefile
> @@ -3,3 +3,4 @@ obj-$(CONFIG_PHY_SPACEMIT_K1_PCIE)		+= phy-k1-pcie.o
>  obj-$(CONFIG_PHY_SPACEMIT_K1_USB2)		+= phy-k1-usb2.o
>  obj-$(CONFIG_PHY_SPACEMIT_K3_COMBO_PHY)		+= phy-k3-combo.o
>  obj-$(CONFIG_PHY_SPACEMIT_K3_COMMON_OPS)	+= phy-k3-common.o
> +obj-$(CONFIG_PHY_SPACEMIT_K3_USB3_PHY)		+= phy-k3-usb3.o
> diff --git a/drivers/phy/spacemit/phy-k3-usb3.c b/drivers/phy/spacemit/phy-k3-usb3.c
> new file mode 100644
> index 000000000000..0331fc7eebfc
> --- /dev/null
> +++ b/drivers/phy/spacemit/phy-k3-usb3.c
> @@ -0,0 +1,287 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * SpacemiT K3 USB3 Port A PHY driver
> + *
> + * Copyright (c) 2025 SpacemiT Technology Co. Ltd
> + * Copyright (c) 2026 Iker Pedrosa <ipedrosa@redhat.com>
> + *
> + * The K3 SoC embeds a dedicated USB 3.0 PHY for USB Port A (the
> + * dual-role port), separate from the PCIe/USB3 combo-matrix PHYs that
> + * serve ports B, C and D (phy-k3-combo.c). The PHY consists of two
> + * identical register copies; the APMU Type-C orientation mux selects
> + * which copy drives the SuperSpeed lanes, either autonomously from
> + * the DIR pin of the CC controller or by software through the Type-C
> + * switch class.
> + *
> + * The register init sequence is shared with the combo driver through
> + * phy-k3-common.c.
> + */
> +
> +#include <linux/bitfield.h>
> +#include <linux/io.h>
> +#include <linux/mfd/syscon.h>
> +#include <linux/phy/phy.h>
> +#include <linux/platform_device.h>
> +#include <linux/property.h>
> +#include <linux/regmap.h>
> +#include <linux/usb/typec_mux.h>
> +
> +#include "phy-k3-common.h"
> +
> +/* APMU: Type-C orientation mux (PMUA_TYPEC_CTRL) */
> +#define PMUA_TYPEC_CTRL			0x110
> +#define TYPEC_ORIENT_FLIP		BIT(2)
> +#define TYPEC_ORIENT_OVRD_EN		BIT(3)
> +#define TYPEC_ORIENT_OVRD		BIT(4)
> +
> +/* PHY registers not handled by phy-k3-common.c */
> +#define PHY_OVERRIDE			0x18
> +#define PHY_OVERRIDE_MPU_U3		BIT(17)
> +#define PHY_OVERRIDE_CFG_MPU_U3		BIT(16)
> +
> +#define PHY_MODE_CFG			0x0c
> +#define CFG_LFPS_RX_FILTER_EN		BIT(11)
> +
> +#define PHY_PU_SEL			0x40
> +#define PHY_PU_CFG_STATUS		BIT(9)
> +#define PHY_PU_OVRD_STATUS		BIT(10)
> +
> +#define PHY_CLK_CFG			0x08
> +#define CFG_SW_INIT_DONE		BIT(11)
> +
> +#define K3_USB3_NUM_PHY			2
> +
> +struct k3_usb3_phy {
> +	struct device *dev;
> +	void __iomem *bases[K3_USB3_NUM_PHY];
> +	struct regmap *apmu;
> +	struct regmap *apb_spare;
> +#if IS_ENABLED(CONFIG_TYPEC)
> +	struct typec_switch_dev *sw;
> +#endif
> +};
> +
> +static int k3_usb3_phy_init(struct phy *phy)
> +{
> +	struct k3_usb3_phy *k3 = phy_get_drvdata(phy);
> +	u32 val;
> +	int i, ret;
> +
> +	for (i = 0; i < K3_USB3_NUM_PHY; i++) {
> +		/* Power the PHY up: clear the power-down override */
> +		val = readl(k3->bases[i] + PHY_OVERRIDE);
> +		val = u32_replace_bits(val, 0, PHY_OVERRIDE_CFG_MPU_U3 | PHY_OVERRIDE_MPU_U3);
> +		writel(val, k3->bases[i] + PHY_OVERRIDE);
> +
> +		ret = k3_usb3phy_init_port(k3->dev, k3->bases[i]);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	return 0;
> +}
> +
> +static int k3_usb3_phy_exit(struct phy *phy)
> +{
> +	struct k3_usb3_phy *k3 = phy_get_drvdata(phy);
> +	u32 val;
> +	int i;
> +
> +	for (i = 0; i < K3_USB3_NUM_PHY; i++) {
> +		/*
> +		 * Return the PHY to its unconfigured state: the PLL
> +		 * will not re-lock until CFG_SW_INIT_DONE is set again.
> +		 */
> +		val = readl(k3->bases[i] + PHY_CLK_CFG);
> +		val &= ~CFG_SW_INIT_DONE;
> +		writel(val, k3->bases[i] + PHY_CLK_CFG);
> +
> +		/* Power the PHY down: force the override value */
> +		val = readl(k3->bases[i] + PHY_OVERRIDE);
> +		val &= ~PHY_OVERRIDE_CFG_MPU_U3;
> +		val |= PHY_OVERRIDE_MPU_U3;
> +		writel(val, k3->bases[i] + PHY_OVERRIDE);
> +	}
> +
> +	return 0;
> +}
> +
> +static int k3_usb3_phy_power_on(struct phy *phy)
> +{
> +	struct k3_usb3_phy *k3 = phy_get_drvdata(phy);
> +	u32 val;
> +	int i;
> +
> +	for (i = 0; i < K3_USB3_NUM_PHY; i++) {
> +		/*
> +		 * Enable the LFPS RX filter. It needs the SoC 24 MHz clock,
> +		 * which is in the PM domain and gated off during system sleep,
> +		 * hence the power_on/power_off pairing instead of doing it in
> +		 * .init().
> +		 */
> +		val = readl(k3->bases[i] + PHY_MODE_CFG);
> +		val |= CFG_LFPS_RX_FILTER_EN;
> +		writel(val, k3->bases[i] + PHY_MODE_CFG);
> +	}
> +
> +	return 0;
> +}
> +
> +static int k3_usb3_phy_power_off(struct phy *phy)
> +{
> +	struct k3_usb3_phy *k3 = phy_get_drvdata(phy);
> +	u32 val;
> +	int i;
> +
> +	for (i = 0; i < K3_USB3_NUM_PHY; i++) {
> +		/* Disable the LFPS RX filter */
> +		val = readl(k3->bases[i] + PHY_MODE_CFG);
> +		val &= ~CFG_LFPS_RX_FILTER_EN;
> +		writel(val, k3->bases[i] + PHY_MODE_CFG);
> +	}
> +
> +	return 0;
> +}
> +
> +static const struct phy_ops k3_usb3_porta_phy_ops = {
> +	.init		= k3_usb3_phy_init,
> +	.exit		= k3_usb3_phy_exit,
> +	.power_on	= k3_usb3_phy_power_on,
> +	.power_off	= k3_usb3_phy_power_off,
> +	.owner		= THIS_MODULE,
> +};
> +

Shall we use k3_pcie_phy_ops in phy-k3-common.c?

IIRC the type C phy and the normal phy share the same backend

Regards,
Inochi

> +#if IS_ENABLED(CONFIG_TYPEC)
> +static int k3_usb3_phy_switch_set(struct typec_switch_dev *sw,
> +				  enum typec_orientation orientation)
> +{
> +	struct k3_usb3_phy *k3 = typec_switch_get_drvdata(sw);
> +	u32 val = TYPEC_ORIENT_OVRD_EN;
> +
> +	if (orientation == TYPEC_ORIENTATION_REVERSE)
> +		val |= TYPEC_ORIENT_OVRD;
> +
> +	return regmap_update_bits(k3->apmu, PMUA_TYPEC_CTRL,
> +				  TYPEC_ORIENT_OVRD_EN | TYPEC_ORIENT_OVRD,
> +				  val);
> +}
> +
> +static void k3_usb3_typec_unregister(void *data)
> +{
> +	struct k3_usb3_phy *k3 = data;
> +
> +	typec_switch_unregister(k3->sw);
> +}
> +
> +static int k3_usb3_typec_register(struct k3_usb3_phy *k3)
> +{
> +	struct typec_switch_desc sw_desc = {};
> +	struct device *dev = k3->dev;
> +
> +	sw_desc.drvdata = k3;
> +	sw_desc.name = dev_name(dev);
> +	sw_desc.fwnode = dev_fwnode(dev);
> +	sw_desc.set = k3_usb3_phy_switch_set;
> +	k3->sw = typec_switch_register(dev, &sw_desc);
> +	if (IS_ERR(k3->sw)) {
> +		return dev_err_probe(dev, PTR_ERR(k3->sw),
> +				     "failed to register typec switch\n");
> +	}
> +
> +	return devm_add_action_or_reset(dev, k3_usb3_typec_unregister, k3);
> +}
> +#else
> +static int k3_usb3_typec_register(struct k3_usb3_phy *k3)
> +{
> +	return dev_err_probe(k3->dev, -EINVAL,
> +			     "orientation-switch requires CONFIG_TYPEC\n");
> +}
> +#endif
> +
> +static int k3_usb3_phy_probe(struct platform_device *pdev)
> +{
> +	struct device *dev = &pdev->dev;
> +	struct k3_usb3_phy *k3;
> +	struct phy_provider *provider;
> +	struct phy *phy;
> +	int i, ret;
> +
> +	k3 = devm_kzalloc(dev, sizeof(*k3), GFP_KERNEL);
> +	if (!k3)
> +		return -ENOMEM;
> +	k3->dev = dev;
> +
> +	for (i = 0; i < K3_USB3_NUM_PHY; i++)
> +		if (!platform_get_resource(pdev, IORESOURCE_MEM, i))
> +			return dev_err_probe(dev, -EINVAL,
> +					     "expected %d register regions\n",
> +					     K3_USB3_NUM_PHY);
> +
> +	for (i = 0; i < K3_USB3_NUM_PHY; i++) {
> +		k3->bases[i] = devm_platform_ioremap_resource(pdev, i);
> +		if (IS_ERR(k3->bases[i]))
> +			return dev_err_probe(dev, PTR_ERR(k3->bases[i]),
> +					     "error mapping registers\n");
> +	}
> +
> +	k3->apmu =
> +		syscon_regmap_lookup_by_phandle(dev_of_node(dev), "spacemit,apmu");
> +	if (IS_ERR(k3->apmu))
> +		return dev_err_probe(dev, PTR_ERR(k3->apmu),
> +				     "spacemit,apmu lookup failed");
> +
> +	k3->apb_spare = syscon_regmap_lookup_by_phandle(dev_of_node(dev),
> +							"spacemit,apb-spare");
> +	if (IS_ERR(k3->apb_spare))
> +		return dev_err_probe(dev, PTR_ERR(k3->apb_spare),
> +				     "spacemit,apb-spare lookup failed");
> +
> +	ret = k3_phy_calibrate(k3->apb_spare);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to calibrate phy\n");
> +
> +	/*
> +	 * Clear any orientation override left by the firmware so the
> +	 * DIR pin of the CC controller controls the mux.
> +	 */
> +	ret = regmap_update_bits(k3->apmu, PMUA_TYPEC_CTRL,
> +				 TYPEC_ORIENT_FLIP | TYPEC_ORIENT_OVRD_EN |
> +				 TYPEC_ORIENT_OVRD, 0);
> +	if (ret)
> +		return dev_err_probe(dev, ret,
> +				     "failed to clear orientation override\n");
> +
> +	phy = devm_phy_create(dev, NULL, &k3_usb3_porta_phy_ops);
> +	if (IS_ERR(phy))
> +		return dev_err_probe(dev, PTR_ERR(phy),
> +				     "failed to create phy\n");
> +	phy_set_drvdata(phy, k3);
> +
> +	provider = devm_of_phy_provider_register(dev, of_phy_simple_xlate);
> +	if (IS_ERR(provider))
> +		return dev_err_probe(dev, PTR_ERR(provider),
> +				     "error registering provider\n");
> +
> +	if (device_property_read_bool(dev, "orientation-switch"))
> +		return k3_usb3_typec_register(k3);
> +
> +	return 0;
> +}
> +
> +static const struct of_device_id k3_usb3_phy_of_match[] = {
> +	{ .compatible = "spacemit,k3-usb3-phy" },
> +	{ },
> +};
> +MODULE_DEVICE_TABLE(of, k3_usb3_phy_of_match);
> +
> +static struct platform_driver k3_usb3_phy_driver = {
> +	.probe = k3_usb3_phy_probe,
> +	.driver = {
> +		.name = "spacemit,k3-usb3-phy",
> +		.of_match_table = k3_usb3_phy_of_match,
> +	},
> +};
> +module_platform_driver(k3_usb3_phy_driver);
> +
> +MODULE_DESCRIPTION("SpacemiT K3 USB3 Port A PHY driver");
> +MODULE_LICENSE("GPL");
> 
> -- 
> 2.56.1
> 

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
