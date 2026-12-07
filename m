Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F68F606A685
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 21:04:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e4unDe5e;
	dkim=fail reason="signature verification failed" (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=HADCxobW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8KmpYVRlNqgJkS/MlZfG9sCA7m06ts2uE5kGaOtdOMg=; b=e4unDe5ezv0f9qD2+HXBCDwjMi
	BJhjjP8eSZdaGTljcYNGMxqoQHkbOUnfHo3vKJCW1ZwQVjOTAd60dBptfsR4F5uazz61c/VuoDR/t
	Zpp87xuv94Ofqnybc6eoR+IHI0kE/oo4nS8oZh/HZZcRCKMwLo4hp7TVDuM3Pmyx7xW9bqZ0zVq2x
	3jVA545GUoE7iXM2bIRn3Mm+rLWNzBPc7VBriLPf5ksAvrrHOzFf+xHYEMC4cFukzQfiSaqcPHIFN
	Mcxe3dWs/WrjrmuEuZNaFYy0oSgGB8RN3xWnb3G9xkiD/4FokuiouA8d6s8tiKrRe+3uAt/OSnkOk
	Ij7G6CHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafsQ-00000007JtK-1ENo;
	Mon, 07 Dec 2026 21:04:03 +0000
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafsJ-00000007Jpk-0zEk
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 21:03:59 +0000
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com [209.85.221.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 478324020D
	for <linux-riscv@lists.infradead.org>; Mon,  7 Dec 2026 21:03:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1796677419;
	bh=v+Ng2zTLq2R4dC2MZpue5aUgK9Lb5aCKqVF4M4LPQys=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type;
	b=HADCxobWYpJP+VaOQC3zJCJpy9XZyD+glQL/786eh/mtG7afFkorkrKfXQrA4JIk5
	 tTFipeklFop4j9cW7lyk/XhPdOsdc4YDWtIkT0dCfzjS7AqnU8Ebl0Dg3Rbw29+vWD
	 KN4cfOwwS4eYHHZTqnYvTZAOt+TkScIGoEdpFF2LY4TEoZ9LheI1xrMrgsWiT8U+hw
	 3dKHZhkXNT30Dnpqk/z5kBXh+KuMMU6bkALkIuCxh9XH5XjdN6CwArQWe35vGDrTfN
	 zUA+Jya6273iuhLTK5wDwxoTbt9GSJ6B86BXxyrswWc5KZ88c/px3thAxMWsi0KYUH
	 pBCgDZ1S+4hV6Pf0kdz4FzjzG/Vmsd1HzG4LhhH+oSOcEtTOfONoSJbMW1wnd43u7M
	 bJe8zO15y3j2Y2G6sXtSrvyswOzKterFp7N3EGk9pjRR5PnCpmJqS+TR1GqfeDWcrd
	 +zQX9ckJRhkmZBnQYnC9ftQJjXayfkMG4jIaa/PTjmWrZ+31CJ1oiXSOPqYA35WHaR
	 h8KAxbRp8Wy8ysusJqv1NNi2rRymDpczWaesz/TcMMxEXh0KByKkFMexP5+RghnYNN
	 s4W+1swUEvXK0x3YvEQzJFBkaRmk92+OwaxVc409LOMO3UDq2ivktzf87SDxeF08df
	 3crNGLl2m3NEHbpmh1h5eRWo=
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-48c6a1d4034so2650321f8f.0
        for <linux-riscv@lists.infradead.org>; Mon, 07 Dec 2026 13:03:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677419; x=1797282219;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v+Ng2zTLq2R4dC2MZpue5aUgK9Lb5aCKqVF4M4LPQys=;
        b=KhLo8C7eWNBqazc3VxLzO1qZIRw2KIf4g0pKr6Ep8PYRVL9SpnpdajF4qvxoGkiHTX
         X0KC8yrzTzWr8QnmLfLl3Zx/2bivUDqmmicPl4TA9fQIsUbe9qeXoRdyexFqu3wxePt5
         kSDmgPw6NTjgYf8jMudw0h/0FbkoYuN7yIcUb+V+824M6zrnCwBE9IRm+X2rzwLmwH1P
         OeMrPR7t1Ve50anVp9VwD6AjRYy5cPA3xvJRe4q6r8Fwov3gRZL4oA4jkOvwsHIZtY0z
         Zy2sDhgt70yooZ42aRX91XEGaqqBzDObNzAlUrLyk8T8XHdcFiSGLUr+DbALI1MNnMP2
         s5TA==
X-Forwarded-Encrypted: i=1; AL+hErForYXM44ZyWihzuxdNoSdi4oXIQPTa9J3YpCjAepnUMTZ0ByRqtWWarWT5/Fk9eKoDQeKbfkwWm2MFLw==@lists.infradead.org
X-Gm-Message-State: AB4q+uECVhN5xpHolLJbmUdqILgxZD1M1R+hbNvQDXKKpj+w/kOdw4fb
	vQdQk5BqC7kFimOOXdUXmEqjniKCXXacbUPdLSjaUf7GucTs0pyXnwdDiD7vEFQfdeFowxLXkw3
	QwuqEJLE5J+UTc+sw1avoksNc1VMMDkDMK4ETek6chBJpNQ1Dji+ujHa58xJAVLagZEyrKVQXAI
	GirPbAPs6Tvw==
X-Gm-Gg: AZFdTZfHBTzRROx78NSvFLbqx0ggqkDhSpWyTf20L0bVJcvLujeqIJVIvrxE5xQFqWc
	UXcDZOfr9BGjMNoRU2HpLz+CuwHVXhprrfLAT1Scgta/ob1gnm7N5rwxhet7cuiV23zEjOTr6Q0
	Qf1GP2AyafRqiIyToDKz0K19qefTrHISG+NQmlcbYf6tO87cOkFh/+a29qKlecV8E/OAdzlMte1
	LhseyPShlXgnnNpfWP35OpQzWrbpOB0CP5iwT4OBxzblzUI2Qs8c99WFKBRm5e4SzEdI7IjT8Nu
	Vwezsa2HaexApi/HbZhzFZzePZMJczL0EEor+iDlfzZBkkHDoUQ16y/zPrUZC5OJMTaMZusclUJ
	ebFpTZsVmliptBlWxZAVt0/152L/Na2ushQg1hwyOneyO2Y3DF3OwW2ERvpgz19lJf/wHJefhS3
	cIsBT82pSJhvHhnmmk1kv/L3VvH5VCKrWbPW/4ooz+yt52Bkw6JaUVq/521l6eHvC663rkY+Vu
X-Received: by 2002:a05:6000:43c5:10b0:491:68e2:bf2f with SMTP id ffacd0b85a97d-4d1ec44a40amr18662634f8f.52.1796677418461;
        Mon, 07 Dec 2026 13:03:38 -0800 (PST)
X-Received: by 2002:a05:6000:43c5:10b0:491:68e2:bf2f with SMTP id ffacd0b85a97d-4d1ec44a40amr18662603f8f.52.1796677418019;
        Mon, 07 Dec 2026 13:03:38 -0800 (PST)
Received: from ?IPV6:2a02:908:1242:30e0:9bd8:5a47:37cf:e4df? ([2a02:908:1242:30e0:9bd8:5a47:37cf:e4df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfa05sm27168665f8f.35.2026.12.07.13.03.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 13:03:37 -0800 (PST)
Message-ID: <b57c0048-ee09-488e-a918-fdaf9bc4aef3@canonical.com>
Date: Mon, 7 Dec 2026 22:03:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 6/6] PCI: spacemit-k1: Add Spacemit K3 PCIe host
 controller support
To: Inochi Amaoto <inochiama@gmail.com>
Cc: linux-pci@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
 spacemit@lists.linux.dev, Yixun Lan <dlan@gentoo.org>,
 Longbin Li <looong.bin@gmail.com>, Aurelien Jarno <aurelien@aurel32.net>,
 Jingoo Han <jingoohan1@gmail.com>, Manivannan Sadhasivam <mani@kernel.org>,
 Bjorn Helgaas <bhelgaas@google.com>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Frank Li <Frank.Li@nxp.com>, Sherry Sun <sherry.sun@nxp.com>,
 Niklas Cassel <cassel@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 LECOINTRE Philippe <philippe.lecointre@thalesgroup.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Xincheng Zhang <zhangxincheng@ultrarisc.com>,
 Randolph Lin <randolph@andestech.com>,
 Senchuan Zhang <zhangsenchuan@eswincomputing.com>,
 Vincent Guittot <vincent.guittot@linaro.org>,
 Vladimir Oltean <vladimir.oltean@nxp.com>,
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
 Pengpeng Hou <pengpeng@iscas.ac.cn>,
 =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig_=28The_Capable_Hub=29?=
 <u.kleine-koenig@baylibre.com>,
 Gustavo Pimentel <gustavo.pimentel@synopsys.com>,
 Alex Elder <elder@riscstar.com>, Sarah Emery <sarah.emery@canonical.com>,
 Emil Renner Berthing <emil.renner.berthing@canonical.com>
References: <20261125041523.242588-1-inochiama@gmail.com>
 <20261125041523.242588-7-inochiama@gmail.com>
Content-Language: en-US
From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
In-Reply-To: <20261125041523.242588-7-inochiama@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_130357_027976_31E97533 
X-CRM114-Status: GOOD (  36.96  )
X-Spam-Score: -4.7 (----)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/25/26 05:15, Inochi Amaoto wrote:
> The PCIe controller on Spacemit K3 is almost a standard Synopsys
> DesignWare PCIe IP with extra link and reset control. Unlike
> the PCIe controller on K1, this controller supports external MSI
> interrupt controller and can use multiple PHYs at the same time.
> 
> For PCIe controller on Spacemit K3, each controller can have
> multiple phys for many lanes in one port. Each phy can provide
> 1/2 lanes, depends on the APMU configuration. This driver does
> not care about the APMU configuration and only consume the phy
> phandles in the device tree.

Hello Inochi,

You leave the APMU configuration as a fixed value in the device tree
(spacemit,apmu on the combo PHY). I think the best configuration can
be inferred by reading a GPIO. SpacemiT's own software does that for
the K3 generically: the vendor kernel has optional spacemit,bifurcation
and spacemit,device-detect GPIO properties on the PCIe ports, EDK II
has a DeviceDetectGpio per port, and U-Boot has spacemit,device-detect.
A board only has to wire the GPIO.

The K3 Pico-ITX is an example. It has an M.2 M-key 2280 slot and an M.2
B-key 2242/2230 slot. Two lane switches (U22, U26) route SoC phy1
either to M-key lanes 2/3 or to the B-key socket. Their select is the
net MUX_SEL33. It is pulled up by SR141 and goes to B-key pin 21, CFG0,
so it changes when a B-key module is inserted. The table on the same
sheet lists MUX_SEL 1 as M-key x4 and MUX_SEL 0 as M-key x2 plus B-key
x2. MUX_SEL33 also drives the gate of Q1 (2N7002K), which inverts it.
Its drain is the net MUX_CPU_M2B2, pulled up to MAIN_VCC1V8 by SR43,
which goes to the SoC pad GPIO[4]_89 (gpiochip2 line 25). That pad
reads high when a B-key module is present and low when the socket is
empty. That single read tells which layout to use: low means
spacemit,apmu = 0x11 (Port A x4, no Port B), high means 0x19
(Port A x2 plus Port B x2).

These are my results with Ubuntu's 7.3.0-10-generic kernel which is
based on a prior version of this series.

   M-key   B-key   GPIO   apmu   result
   ------  ------  -----  -----  ----------------------------------
   970EVO  -       low    0x11   drive on Port A, link x4
   970EVO  -       low    0x19   Port A "Device not found", drive
                                 on Port B
   -       SN520   high   0x11   drive on Port A, link x2
   -       SN520   high   0x19   Port A "Device not found", drive
                                 on Port B, link x2
   970EVO  SN520   high   0x11   only the SN520 enumerates
   970EVO  SN520   high   0x19   both enumerate, x2 each

GPIO is the level of GPIO[4]_89 (net MUX_CPU_M2B2, gpiochip2 line 25).
970EVO is a Samsung 970 EVO 2280, SN520 is a WD SN520 2242.

The firmware does not help to set the value. SpacemiT's EDK II and
U-Boot both implement EFI_DT_FIXUP_PROTOCOL, but don't update
PCIe nodes.

I guess the bifurcation logic should be implemented in a follow up series.

Best regards

Heinrich

> 
> Add driver to support PCIe controller on Spacemit K3 PCIe.
> 
> Link: https://spacemit.com/community/document/info?lang=en&nodepath=hardware/key_stone/k3/k3_docs/k3_usermanual/14_connectivity/pcie.md
> Signed-off-by: Inochi Amaoto <inochiama@gmail.com>
> Tested-by: Aurelien Jarno <aurelien@aurel32.net>
> Signed-off-by: Inochi Amaoto <inochiama@gmail.com>
> ---
>   drivers/pci/controller/dwc/Kconfig            |   4 +-
>   drivers/pci/controller/dwc/pcie-spacemit-k1.c | 137 ++++++++++++++++++
>   2 files changed, 139 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/pci/controller/dwc/Kconfig b/drivers/pci/controller/dwc/Kconfig
> index 0a0d56fcf0ac..b936672fa306 100644
> --- a/drivers/pci/controller/dwc/Kconfig
> +++ b/drivers/pci/controller/dwc/Kconfig
> @@ -443,7 +443,7 @@ config PCIE_SOPHGO_DW
>   	  Sophgo SoCs.
>   
>   config PCIE_SPACEMIT_K1
> -	tristate "SpacemiT K1 PCIe controller (host mode)"
> +	tristate "SpacemiT PCIe controller (host mode)"
>   	depends on ARCH_SPACEMIT || COMPILE_TEST
>   	depends on HAS_IOMEM
>   	select PCIE_DW_HOST
> @@ -451,7 +451,7 @@ config PCIE_SPACEMIT_K1
>   	default ARCH_SPACEMIT
>   	help
>   	  Enables support for the DesignWare based PCIe controller in
> -	  the SpacemiT K1 SoC operating in host mode.  Three controllers
> +	  the SpacemiT SoC operating in host mode. Three controllers
>   	  are available on the K1 SoC; the first of these shares a PHY
>   	  with a USB 3.0 host controller (one or the other can be used).
>   
> diff --git a/drivers/pci/controller/dwc/pcie-spacemit-k1.c b/drivers/pci/controller/dwc/pcie-spacemit-k1.c
> index f20c74eca73e..9fd0c946bc59 100644
> --- a/drivers/pci/controller/dwc/pcie-spacemit-k1.c
> +++ b/drivers/pci/controller/dwc/pcie-spacemit-k1.c
> @@ -31,8 +31,18 @@
>   #define SMLH_LINK_UP			BIT(1)
>   #define RDLH_LINK_UP			BIT(12)
>   
> +#define INTR_STATUS				0x0010
> +
>   #define INTR_ENABLE				0x0014
>   #define MSI_CTRL_INT			BIT(11)
> +#define RDLH_LINK_UP_INT		BIT(20)
> +
> +#define K3_PHY_AHB_IRQSTATUS_INTX		0x0008
> +
> +#define K3_ADDR_INTR_STATUS1			0x0018
> +
> +#define K3_CACHE_MSTR_AWCACHE_MODE	GENMASK(14, 11)
> +#define K3_CACHE_MSTR_AWCACHE_BEHAVIOR	0xf
>   
>   /* Some controls require APMU regmap access */
>   #define SYSCON_APMU			"spacemit,apmu"
> @@ -47,6 +57,9 @@
>   
>   #define PCIE_CONTROL_LOGIC			0x0004
>   #define PCIE_SOFT_RESET			BIT(0)
> +#define PCIE_PERSTN_OE			BIT(24)
> +#define PCIE_PERSTN_OUT			BIT(25)
> +#define PCIE_IGNORE_PERSTN		BIT(31)
>   
>   struct k1_pcie;
>   
> @@ -318,6 +331,121 @@ static int k1_pcie_parse_port(struct k1_pcie *k1)
>   	return ret;
>   }
>   
> +static int k3_pcie_init(struct dw_pcie_rp *pp)
> +{
> +	struct dw_pcie *pci = to_dw_pcie_from_pp(pp);
> +	struct k1_pcie *k1 = to_k1_pcie(pci);
> +	u32 reset_ctrl = k1->pmu_off + PCIE_CLK_RESET_CONTROL;
> +	u32 val;
> +	int ret;
> +
> +	regmap_clear_bits(k1->pmu, reset_ctrl, LTSSM_EN);
> +
> +	k1_pcie_toggle_soft_reset(k1);
> +
> +	/* K3: Set IGNORE_PERSTN and drive PERSTN_OE high (assert reset) */
> +	regmap_update_bits(k1->pmu, k1->pmu_off + PCIE_CONTROL_LOGIC,
> +			   PCIE_IGNORE_PERSTN | PCIE_PERSTN_OE |
> +			   PCIE_PERSTN_OUT,
> +			   PCIE_IGNORE_PERSTN | PCIE_PERSTN_OE);
> +
> +	ret = k1_pcie_enable_resources(k1);
> +	if (ret)
> +		goto failed_resources;
> +
> +	regmap_set_bits(k1->pmu, reset_ctrl, PCIE_AUX_PWR_DET);
> +	regmap_clear_bits(k1->pmu, reset_ctrl, APP_HOLD_PHY_RST);
> +
> +	ret = phy_bulk_init(k1->phy_count, k1->phys);
> +	if (ret)
> +		goto failed_phy_init;
> +
> +	ret = phy_bulk_power_on(k1->phy_count, k1->phys);
> +	if (ret)
> +		goto failed_phy_power_on;
> +
> +	msleep(PCIE_T_PVPERL_MS);
> +
> +	regmap_set_bits(k1->pmu, k1->pmu_off + PCIE_CONTROL_LOGIC,
> +			PCIE_PERSTN_OUT | PCIE_PERSTN_OE);
> +
> +	val = dw_pcie_readl_dbi(pci, GEN3_EQ_CTRL);
> +	val = u32_replace_bits(val, BIT(7), GEN3_EQ_CTRL_PSET_REQ_VEC);
> +	dw_pcie_writel_dbi(pci, GEN3_EQ_CTRL, val);
> +
> +	k1_pcie_set_device_id(k1);
> +
> +	/* Finally, as a workaround, disable ASPM L1 */
> +	k1_pcie_disable_aspm_l1(k1);
> +
> +	return 0;
> +
> +failed_phy_power_on:
> +	phy_bulk_exit(k1->phy_count, k1->phys);
> +failed_phy_init:
> +	k1_pcie_disable_resources(k1);
> +failed_resources:
> +	regmap_update_bits(k1->pmu, k1->pmu_off + PCIE_CONTROL_LOGIC,
> +			   PCIE_PERSTN_OUT | PCIE_PERSTN_OE, PCIE_PERSTN_OE);
> +
> +	return ret;
> +}
> +
> +static void k3_pcie_deinit(struct dw_pcie_rp *pp)
> +{
> +	struct dw_pcie *pci = to_dw_pcie_from_pp(pp);
> +	struct k1_pcie *k1 = to_k1_pcie(pci);
> +
> +	/* Assert fundamental reset (drive PERST# low) */
> +	regmap_update_bits(k1->pmu, k1->pmu_off + PCIE_CONTROL_LOGIC,
> +			   PCIE_PERSTN_OUT | PCIE_PERSTN_OE, PCIE_PERSTN_OE);
> +
> +	phy_bulk_power_off(k1->phy_count, k1->phys);
> +	phy_bulk_exit(k1->phy_count, k1->phys);
> +
> +	k1_pcie_disable_resources(k1);
> +}
> +
> +static int k3_pcie_msi_host_init(struct dw_pcie_rp *pp)
> +{
> +	struct dw_pcie *pci = to_dw_pcie_from_pp(pp);
> +	u32 val;
> +
> +	dw_pcie_dbi_ro_wr_en(pci);
> +
> +	/* For IMSIC interrupt */
> +	val = dw_pcie_readl_dbi(pci, COHERENCY_CTRL3);
> +	val = u32_replace_bits(val, K3_CACHE_MSTR_AWCACHE_BEHAVIOR,
> +			       K3_CACHE_MSTR_AWCACHE_MODE);
> +	dw_pcie_writel_dbi(pci, COHERENCY_CTRL3, val);
> +
> +	dw_pcie_dbi_ro_wr_dis(pci);
> +
> +	return 0;
> +}
> +
> +static const struct dw_pcie_host_ops k3_pcie_host_ops = {
> +	.init		= k3_pcie_init,
> +	.deinit		= k3_pcie_deinit,
> +	.msi_init	= k3_pcie_msi_host_init,
> +};
> +
> +static int k3_pcie_parse_port(struct k1_pcie *k1)
> +{
> +	u32 status0, status1, status2;
> +
> +	/* Clear the status registers */
> +	status0 = readl_relaxed(k1->link + K3_PHY_AHB_IRQSTATUS_INTX);
> +	status1 = readl_relaxed(k1->link + INTR_STATUS);
> +	status2 = readl_relaxed(k1->link + K3_ADDR_INTR_STATUS1);
> +
> +	writel_relaxed(status0, k1->link + K3_PHY_AHB_IRQSTATUS_INTX);
> +	writel_relaxed(status1, k1->link + INTR_STATUS);
> +	writel_relaxed(status2, k1->link + K3_ADDR_INTR_STATUS1);
> +
> +	return k1_pcie_parse_port(k1);
> +}
> +
>   static int k1_pcie_probe(struct platform_device *pdev)
>   {
>   	const struct k1_pcie_device_data *data;
> @@ -395,8 +523,17 @@ static const struct k1_pcie_device_data k1_pcie_device_data = {
>   	.device_id	= PCI_DEVICE_ID_SPACEMIT_K1,
>   };
>   
> +static const struct k1_pcie_device_data k3_pcie_device_data = {
> +	.host_ops	= &k3_pcie_host_ops,
> +	.ops		= &k1_pcie_ops,
> +	.parse_port	= k3_pcie_parse_port,
> +	.max_phy_count	= 6,
> +	.device_id	= PCI_DEVICE_ID_SPACEMIT_K3,
> +};
> +
>   static const struct of_device_id k1_pcie_of_match_table[] = {
>   	{ .compatible = "spacemit,k1-pcie", .data = &k1_pcie_device_data },
> +	{ .compatible = "spacemit,k3-pcie", .data = &k3_pcie_device_data },
>   	{ }
>   };
>   MODULE_DEVICE_TABLE(of, k1_pcie_of_match_table);


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
