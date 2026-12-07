Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31C67606A32D
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 22:44:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tkQ+DjuI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H2bZ+i8I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=J3UcSdIzO9oq4pia40JMYbeO/F33qCSeJJAbeADqPT4=; b=tkQ+DjuIH9gEp3pYMjGVFOMlcF
	TC3aBOcW/156rWM6YP/RjGN7MhJNXnvmSEd0/OfFD4eIl0Cg/EU/Ryw8SsMNR2+Wg5OiQiUJ2XEse
	bJTBEjKIhzOlfFAxGQ596ORdH+rg0zOasH3ExAT3WUHvaDheoSHlqIM4lnJeAx457cl0Z+GD5D2m0
	aeKiMhOxhrwxAmd5ga2oDST4utrAeU9EfBCTaOsDg3TQFZEP8/8q/l7niAdfeB7ys4kZBnGSE8V4K
	N5yR3y65y2aSmem3RHHlV9dxYOeT497e9t2qeZfv480nKzQM/XOAlptoL6F8mHyZFuE3N9MsVDIvb
	rPudcSZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xahRD-00000007fux-3Bsv;
	Mon, 07 Dec 2026 22:44:03 +0000
Received: from mail-pj1-x102a.google.com ([2607:f8b0:4864:20::102a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xahRA-00000007fuc-2yz7
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 22:44:03 +0000
Received: by mail-pj1-x102a.google.com with SMTP id 98e67ed59e1d1-3b439e37813so2615955a91.3
        for <linux-riscv@lists.infradead.org>; Mon, 07 Dec 2026 14:44:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796683440; x=1797288240; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6quJkshfgBqBMo8uw262P7qDoIfprpncVJhQUW9/aNY=;
        b=H2bZ+i8IwRAaS7bF4xf8hIGz1CYUhlQCxdFxu0w4D/1ibRDL4uRnOTBHgSRDZGmjCm
         EB5VvKDgalvfv8LERWXUNIcz1aQ6Gcw88UnxjMQh8BajNcMCY1mLIGQBwLj1SCBpEZWc
         eqfZNu7cCCdpyaR8B6agWSerO2H7ojtZyw+1eGsepZg93HAg2DYiDlATLj+RQcCIxuYG
         yTZOP5ZziSsbzPpzPbHzdJ4/WcFcZOfiuyMzS7b/0Ytlxk9N+FTPDUPiszNUREAFy9uF
         D6v/sIdRYjm5uBA4WQ1zKqYLsHdFBDMTjFaUEgr0DdtJaB7fSEaJkUexVRTxN05fNiSM
         4MTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796683440; x=1797288240;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6quJkshfgBqBMo8uw262P7qDoIfprpncVJhQUW9/aNY=;
        b=m0jYjEGlQ0s6zUxqjLNmcLoXQDrr6g5SIqVOen0T7teLYvq60vbv7VMxGu7uaqDUB8
         kYI7TXc6mNWH7KFQJl2CQPcjkqZr2QHXVFI6SCzCS38f+T89yI+rBQchYJWhyfCxB07U
         gIXb06K0Ls2N2HOMR/tWGF17o8kQZ9CzqzAlAW9In97A3ZRsG3fJeYL2TN2HtU4ayu8T
         I4yp3HQatMRaWkNPVB1bt21sykvsCBzQmNYhpLEI5l3wrOaks6qmYfKWFf0z3+i5TfGZ
         UNLPbjFuEnOSYfIs30OkID/NPLfZkzkEZ1w7zQVRYtQmdGP1pnyY1X/2ln+NZ/phoAnD
         eP/w==
X-Forwarded-Encrypted: i=1; AL+hErEsOf+nkhFhIFrG0Bf3/kJ0yfgLaA+SmNRwC7UYtDgJxsPQY0iPBPaqmhcquMAgF7uj6eFuoX/6k2ckHA==@lists.infradead.org
X-Gm-Message-State: AB4q+uF8jrzAMcWTy4g9PrAXF56mERS+aNhc6Avh4BQBLuDO1zalzLn8
	6f5taa8LM0xt+A4V0xdLOwo7CXIOpipNEXFJv1qhBqVHdu2vtY/0lEDm
X-Gm-Gg: AZFdTZe81du+GWRwsl23M1Oo2Uhtsz9ETLwC0qkx3XFOXWFsuBPgUrZi8mzgUFHltvU
	x34im36UbXif15g0wK1w+I2XtpVfdOT6lgLBxa0sAjelmxbsw4nNq0zqNgfj5UnEiF5rWqdKZM3
	4LW3mgVuyMj8QKw9xY4kkOhvsNdQY2n/6QTezFUdr132DEplLhRzccmgavylqL/aKJoWF0Wjd3o
	RJVdSjU1l+WZ5XqQdEGL+xed9O8R15ZTHx2DxvOwqrgfcwdCAS48t/5cuC+e37tLLP/HleOD7id
	lqMVl021bLUE7m8F5GpGx8pXpLZNJ6zaWa1tTrnNYf6+cprdiMMOYvLkvAlAnlCCeIJyhBRkTSu
	aVz2CuOK+xTPeZXeudd+1EYcgz8q6dzZA7bTz+74n5C9JT/aCxlMOL2cWSClaBsJPkOjwNo1HT2
	e3KxaFxhP3wWcRbZ/CO1e7wL+yBYQ3rdydI29LIFDvVbIQnhvmK8MuHuhocbdh1Zs6mqhNAttP5
	0NGsmbG3nHsMjK9BSZKeFZi2vVbAlO3kWZio3qyl+aJBIMRxEaWNaHEMqAILzQJQIdIeEjGPNtf
	HUmlON1aSuuABDAPicECnz90ioI=
X-Received: by 2002:a17:90b:2742:b0:3b4:22d:e066 with SMTP id 98e67ed59e1d1-3b5e0539de3mr10735493a91.5.1796683439663;
        Mon, 07 Dec 2026 14:43:59 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f26daf8sm246457a91.0.2026.12.07.14.43.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:43:59 -0800 (PST)
Date: Tue, 8 Dec 2026 06:43:49 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>, 
	Inochi Amaoto <inochiama@gmail.com>
Cc: linux-pci@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
	Yixun Lan <dlan@gentoo.org>, Longbin Li <looong.bin@gmail.com>, 
	Aurelien Jarno <aurelien@aurel32.net>, Jingoo Han <jingoohan1@gmail.com>, 
	Manivannan Sadhasivam <mani@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Frank Li <Frank.Li@nxp.com>, Sherry Sun <sherry.sun@nxp.com>, 
	Niklas Cassel <cassel@kernel.org>, Arnd Bergmann <arnd@arndb.de>, 
	Marek Vasut <marek.vasut+renesas@mailbox.org>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	LECOINTRE Philippe <philippe.lecointre@thalesgroup.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Xincheng Zhang <zhangxincheng@ultrarisc.com>, Randolph Lin <randolph@andestech.com>, 
	Senchuan Zhang <zhangsenchuan@eswincomputing.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Vladimir Oltean <vladimir.oltean@nxp.com>, Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>, 
	Pengpeng Hou <pengpeng@iscas.ac.cn>, 
	Uwe =?utf-8?Q?Kleine-K=C3=B6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>, Gustavo Pimentel <gustavo.pimentel@synopsys.com>, 
	Alex Elder <elder@riscstar.com>, Sarah Emery <sarah.emery@canonical.com>, 
	Emil Renner Berthing <emil.renner.berthing@canonical.com>
Subject: Re: [PATCH v8 6/6] PCI: spacemit-k1: Add Spacemit K3 PCIe host
 controller support
Message-ID: <axcznXjFmOUU4OAr@inochi.infowork>
References: <20261125041523.242588-1-inochiama@gmail.com>
 <20261125041523.242588-7-inochiama@gmail.com>
 <b57c0048-ee09-488e-a918-fdaf9bc4aef3@canonical.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <b57c0048-ee09-488e-a918-fdaf9bc4aef3@canonical.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_144400_769493_125CA304 
X-CRM114-Status: GOOD (  49.62  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 10:03:34PM +0100, Heinrich Schuchardt wrote:
> On 11/25/26 05:15, Inochi Amaoto wrote:
> > The PCIe controller on Spacemit K3 is almost a standard Synopsys
> > DesignWare PCIe IP with extra link and reset control. Unlike
> > the PCIe controller on K1, this controller supports external MSI
> > interrupt controller and can use multiple PHYs at the same time.
> > 
> > For PCIe controller on Spacemit K3, each controller can have
> > multiple phys for many lanes in one port. Each phy can provide
> > 1/2 lanes, depends on the APMU configuration. This driver does
> > not care about the APMU configuration and only consume the phy
> > phandles in the device tree.
> 
> Hello Inochi,
> 
> You leave the APMU configuration as a fixed value in the device tree
> (spacemit,apmu on the combo PHY). I think the best configuration can
> be inferred by reading a GPIO. SpacemiT's own software does that for
> the K3 generically: the vendor kernel has optional spacemit,bifurcation
> and spacemit,device-detect GPIO properties on the PCIe ports, EDK II
> has a DeviceDetectGpio per port, and U-Boot has spacemit,device-detect.
> A board only has to wire the GPIO.
> 

Hi Heinrich,

Setting APMU to a fixed value is the thing that provides a fixed
PHY topology for PCIe driver. Actually, deciding this topology
is not the responsibility for the PCIe driver but the one for the
PHY.

So this is the question is, since the PHY is designed to handle this,
the design of vendor kernel that uses the GPIO detector in PCIe driver
is a mixed and weird way. So even in a early stage, this function is
dropped for both PCIe driver and PHY driver to keep the implementation
clean.

As a result, I think it should be the function for the U-boot, or
mostly the responsibility of UEFI firmware. I think dlan may have a
right to push the vendor for such an improvement. And this is more
like the modern system like x86 PC. both of them are handled by the
UEFI firmware, not the kernel.

Regards,
Inochi

> The K3 Pico-ITX is an example. It has an M.2 M-key 2280 slot and an M.2
> B-key 2242/2230 slot. Two lane switches (U22, U26) route SoC phy1
> either to M-key lanes 2/3 or to the B-key socket. Their select is the
> net MUX_SEL33. It is pulled up by SR141 and goes to B-key pin 21, CFG0,
> so it changes when a B-key module is inserted. The table on the same
> sheet lists MUX_SEL 1 as M-key x4 and MUX_SEL 0 as M-key x2 plus B-key
> x2. MUX_SEL33 also drives the gate of Q1 (2N7002K), which inverts it.
> Its drain is the net MUX_CPU_M2B2, pulled up to MAIN_VCC1V8 by SR43,
> which goes to the SoC pad GPIO[4]_89 (gpiochip2 line 25). That pad
> reads high when a B-key module is present and low when the socket is
> empty. That single read tells which layout to use: low means
> spacemit,apmu = 0x11 (Port A x4, no Port B), high means 0x19
> (Port A x2 plus Port B x2).
> 
> These are my results with Ubuntu's 7.3.0-10-generic kernel which is
> based on a prior version of this series.
> 
>   M-key   B-key   GPIO   apmu   result
>   ------  ------  -----  -----  ----------------------------------
>   970EVO  -       low    0x11   drive on Port A, link x4
>   970EVO  -       low    0x19   Port A "Device not found", drive
>                                 on Port B
>   -       SN520   high   0x11   drive on Port A, link x2
>   -       SN520   high   0x19   Port A "Device not found", drive
>                                 on Port B, link x2
>   970EVO  SN520   high   0x11   only the SN520 enumerates
>   970EVO  SN520   high   0x19   both enumerate, x2 each
> 
> GPIO is the level of GPIO[4]_89 (net MUX_CPU_M2B2, gpiochip2 line 25).
> 970EVO is a Samsung 970 EVO 2280, SN520 is a WD SN520 2242.
> 
> The firmware does not help to set the value. SpacemiT's EDK II and
> U-Boot both implement EFI_DT_FIXUP_PROTOCOL, but don't update
> PCIe nodes.
> 
> I guess the bifurcation logic should be implemented in a follow up series.
> 
> Best regards
> 
> Heinrich
> 
> > 
> > Add driver to support PCIe controller on Spacemit K3 PCIe.
> > 
> > Link: https://spacemit.com/community/document/info?lang=en&nodepath=hardware/key_stone/k3/k3_docs/k3_usermanual/14_connectivity/pcie.md
> > Signed-off-by: Inochi Amaoto <inochiama@gmail.com>
> > Tested-by: Aurelien Jarno <aurelien@aurel32.net>
> > Signed-off-by: Inochi Amaoto <inochiama@gmail.com>
> > ---
> >   drivers/pci/controller/dwc/Kconfig            |   4 +-
> >   drivers/pci/controller/dwc/pcie-spacemit-k1.c | 137 ++++++++++++++++++
> >   2 files changed, 139 insertions(+), 2 deletions(-)
> > 
> > diff --git a/drivers/pci/controller/dwc/Kconfig b/drivers/pci/controller/dwc/Kconfig
> > index 0a0d56fcf0ac..b936672fa306 100644
> > --- a/drivers/pci/controller/dwc/Kconfig
> > +++ b/drivers/pci/controller/dwc/Kconfig
> > @@ -443,7 +443,7 @@ config PCIE_SOPHGO_DW
> >   	  Sophgo SoCs.
> >   config PCIE_SPACEMIT_K1
> > -	tristate "SpacemiT K1 PCIe controller (host mode)"
> > +	tristate "SpacemiT PCIe controller (host mode)"
> >   	depends on ARCH_SPACEMIT || COMPILE_TEST
> >   	depends on HAS_IOMEM
> >   	select PCIE_DW_HOST
> > @@ -451,7 +451,7 @@ config PCIE_SPACEMIT_K1
> >   	default ARCH_SPACEMIT
> >   	help
> >   	  Enables support for the DesignWare based PCIe controller in
> > -	  the SpacemiT K1 SoC operating in host mode.  Three controllers
> > +	  the SpacemiT SoC operating in host mode. Three controllers
> >   	  are available on the K1 SoC; the first of these shares a PHY
> >   	  with a USB 3.0 host controller (one or the other can be used).
> > diff --git a/drivers/pci/controller/dwc/pcie-spacemit-k1.c b/drivers/pci/controller/dwc/pcie-spacemit-k1.c
> > index f20c74eca73e..9fd0c946bc59 100644
> > --- a/drivers/pci/controller/dwc/pcie-spacemit-k1.c
> > +++ b/drivers/pci/controller/dwc/pcie-spacemit-k1.c
> > @@ -31,8 +31,18 @@
> >   #define SMLH_LINK_UP			BIT(1)
> >   #define RDLH_LINK_UP			BIT(12)
> > +#define INTR_STATUS				0x0010
> > +
> >   #define INTR_ENABLE				0x0014
> >   #define MSI_CTRL_INT			BIT(11)
> > +#define RDLH_LINK_UP_INT		BIT(20)
> > +
> > +#define K3_PHY_AHB_IRQSTATUS_INTX		0x0008
> > +
> > +#define K3_ADDR_INTR_STATUS1			0x0018
> > +
> > +#define K3_CACHE_MSTR_AWCACHE_MODE	GENMASK(14, 11)
> > +#define K3_CACHE_MSTR_AWCACHE_BEHAVIOR	0xf
> >   /* Some controls require APMU regmap access */
> >   #define SYSCON_APMU			"spacemit,apmu"
> > @@ -47,6 +57,9 @@
> >   #define PCIE_CONTROL_LOGIC			0x0004
> >   #define PCIE_SOFT_RESET			BIT(0)
> > +#define PCIE_PERSTN_OE			BIT(24)
> > +#define PCIE_PERSTN_OUT			BIT(25)
> > +#define PCIE_IGNORE_PERSTN		BIT(31)
> >   struct k1_pcie;
> > @@ -318,6 +331,121 @@ static int k1_pcie_parse_port(struct k1_pcie *k1)
> >   	return ret;
> >   }
> > +static int k3_pcie_init(struct dw_pcie_rp *pp)
> > +{
> > +	struct dw_pcie *pci = to_dw_pcie_from_pp(pp);
> > +	struct k1_pcie *k1 = to_k1_pcie(pci);
> > +	u32 reset_ctrl = k1->pmu_off + PCIE_CLK_RESET_CONTROL;
> > +	u32 val;
> > +	int ret;
> > +
> > +	regmap_clear_bits(k1->pmu, reset_ctrl, LTSSM_EN);
> > +
> > +	k1_pcie_toggle_soft_reset(k1);
> > +
> > +	/* K3: Set IGNORE_PERSTN and drive PERSTN_OE high (assert reset) */
> > +	regmap_update_bits(k1->pmu, k1->pmu_off + PCIE_CONTROL_LOGIC,
> > +			   PCIE_IGNORE_PERSTN | PCIE_PERSTN_OE |
> > +			   PCIE_PERSTN_OUT,
> > +			   PCIE_IGNORE_PERSTN | PCIE_PERSTN_OE);
> > +
> > +	ret = k1_pcie_enable_resources(k1);
> > +	if (ret)
> > +		goto failed_resources;
> > +
> > +	regmap_set_bits(k1->pmu, reset_ctrl, PCIE_AUX_PWR_DET);
> > +	regmap_clear_bits(k1->pmu, reset_ctrl, APP_HOLD_PHY_RST);
> > +
> > +	ret = phy_bulk_init(k1->phy_count, k1->phys);
> > +	if (ret)
> > +		goto failed_phy_init;
> > +
> > +	ret = phy_bulk_power_on(k1->phy_count, k1->phys);
> > +	if (ret)
> > +		goto failed_phy_power_on;
> > +
> > +	msleep(PCIE_T_PVPERL_MS);
> > +
> > +	regmap_set_bits(k1->pmu, k1->pmu_off + PCIE_CONTROL_LOGIC,
> > +			PCIE_PERSTN_OUT | PCIE_PERSTN_OE);
> > +
> > +	val = dw_pcie_readl_dbi(pci, GEN3_EQ_CTRL);
> > +	val = u32_replace_bits(val, BIT(7), GEN3_EQ_CTRL_PSET_REQ_VEC);
> > +	dw_pcie_writel_dbi(pci, GEN3_EQ_CTRL, val);
> > +
> > +	k1_pcie_set_device_id(k1);
> > +
> > +	/* Finally, as a workaround, disable ASPM L1 */
> > +	k1_pcie_disable_aspm_l1(k1);
> > +
> > +	return 0;
> > +
> > +failed_phy_power_on:
> > +	phy_bulk_exit(k1->phy_count, k1->phys);
> > +failed_phy_init:
> > +	k1_pcie_disable_resources(k1);
> > +failed_resources:
> > +	regmap_update_bits(k1->pmu, k1->pmu_off + PCIE_CONTROL_LOGIC,
> > +			   PCIE_PERSTN_OUT | PCIE_PERSTN_OE, PCIE_PERSTN_OE);
> > +
> > +	return ret;
> > +}
> > +
> > +static void k3_pcie_deinit(struct dw_pcie_rp *pp)
> > +{
> > +	struct dw_pcie *pci = to_dw_pcie_from_pp(pp);
> > +	struct k1_pcie *k1 = to_k1_pcie(pci);
> > +
> > +	/* Assert fundamental reset (drive PERST# low) */
> > +	regmap_update_bits(k1->pmu, k1->pmu_off + PCIE_CONTROL_LOGIC,
> > +			   PCIE_PERSTN_OUT | PCIE_PERSTN_OE, PCIE_PERSTN_OE);
> > +
> > +	phy_bulk_power_off(k1->phy_count, k1->phys);
> > +	phy_bulk_exit(k1->phy_count, k1->phys);
> > +
> > +	k1_pcie_disable_resources(k1);
> > +}
> > +
> > +static int k3_pcie_msi_host_init(struct dw_pcie_rp *pp)
> > +{
> > +	struct dw_pcie *pci = to_dw_pcie_from_pp(pp);
> > +	u32 val;
> > +
> > +	dw_pcie_dbi_ro_wr_en(pci);
> > +
> > +	/* For IMSIC interrupt */
> > +	val = dw_pcie_readl_dbi(pci, COHERENCY_CTRL3);
> > +	val = u32_replace_bits(val, K3_CACHE_MSTR_AWCACHE_BEHAVIOR,
> > +			       K3_CACHE_MSTR_AWCACHE_MODE);
> > +	dw_pcie_writel_dbi(pci, COHERENCY_CTRL3, val);
> > +
> > +	dw_pcie_dbi_ro_wr_dis(pci);
> > +
> > +	return 0;
> > +}
> > +
> > +static const struct dw_pcie_host_ops k3_pcie_host_ops = {
> > +	.init		= k3_pcie_init,
> > +	.deinit		= k3_pcie_deinit,
> > +	.msi_init	= k3_pcie_msi_host_init,
> > +};
> > +
> > +static int k3_pcie_parse_port(struct k1_pcie *k1)
> > +{
> > +	u32 status0, status1, status2;
> > +
> > +	/* Clear the status registers */
> > +	status0 = readl_relaxed(k1->link + K3_PHY_AHB_IRQSTATUS_INTX);
> > +	status1 = readl_relaxed(k1->link + INTR_STATUS);
> > +	status2 = readl_relaxed(k1->link + K3_ADDR_INTR_STATUS1);
> > +
> > +	writel_relaxed(status0, k1->link + K3_PHY_AHB_IRQSTATUS_INTX);
> > +	writel_relaxed(status1, k1->link + INTR_STATUS);
> > +	writel_relaxed(status2, k1->link + K3_ADDR_INTR_STATUS1);
> > +
> > +	return k1_pcie_parse_port(k1);
> > +}
> > +
> >   static int k1_pcie_probe(struct platform_device *pdev)
> >   {
> >   	const struct k1_pcie_device_data *data;
> > @@ -395,8 +523,17 @@ static const struct k1_pcie_device_data k1_pcie_device_data = {
> >   	.device_id	= PCI_DEVICE_ID_SPACEMIT_K1,
> >   };
> > +static const struct k1_pcie_device_data k3_pcie_device_data = {
> > +	.host_ops	= &k3_pcie_host_ops,
> > +	.ops		= &k1_pcie_ops,
> > +	.parse_port	= k3_pcie_parse_port,
> > +	.max_phy_count	= 6,
> > +	.device_id	= PCI_DEVICE_ID_SPACEMIT_K3,
> > +};
> > +
> >   static const struct of_device_id k1_pcie_of_match_table[] = {
> >   	{ .compatible = "spacemit,k1-pcie", .data = &k1_pcie_device_data },
> > +	{ .compatible = "spacemit,k3-pcie", .data = &k3_pcie_device_data },
> >   	{ }
> >   };
> >   MODULE_DEVICE_TABLE(of, k1_pcie_of_match_table);
> 

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
