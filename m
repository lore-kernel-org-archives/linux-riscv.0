Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CCA9606A683
	for <linux-riscv@archiver.kernel.org>; Thu, 31 Dec 2026 07:52:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qjcghh7g;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=dSAWWodR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:From:Subject:Cc:
	To:Message-Id:Date:Mime-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hNOt9RP/kRrLg/WCmOlXpAk+aaxMRVnH12R4YfZb/J0=; b=qjcghh7gzL0FJ/cPzEXiHQ6aoR
	dP27Gj3JWvQhrwSRjDGQT+X+oZEUH3EsecbKtKzAKQojgxZ/adylZWBtd7bZiBBBz03BcxR3MKgFf
	vov3kmEeaLczZI3IHi07g23yHRvlWbtA56cLijSY4v3Y1xkgEIQNKq0A2Wz3FfltNZaG50a1aSvtL
	3AmaqzCFo4oM34ck9kmQokIPzREaLwwvxPFxnI3fbKR6Yw9CSFfAj93mlzxK8UHEi5xaopzviTgE/
	zWnDWlcA0b5plsy4Y7m6b07ZCbPFl9tUlix7LZV/j163ph5TAhObec+PtKTAIwTNsvsZhHChoUHnZ
	NC3v+gGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjAxC-000000071iM-0rSN;
	Thu, 31 Dec 2026 07:52:06 +0000
Received: from sender6-op-o15.zoho.com ([165.173.180.15])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjAx8-000000071hi-1NNJ;
	Thu, 31 Dec 2026 07:52:04 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1798703507; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=GY9E6fkv0oMHAkUgGAEaYR/TFpz0imSS9s37pYsfBwh+uGgJ1Vo0+NE8DSB+XJjM0wcRHoEjSqeYRXdXnZI6FjorBpoMMI45OqhTY+tIDeNSLAA95HgCFQ1RIvsztUaRz0tVO/90VfnxQ2Ky/NeqXp1BzeOHdxnLkoxQF/Ow4G0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798703507; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=ftK6R9ItPN8Fcf+n1RzcdryyfSKNkbOCdlA6br6P6/Y=; 
	b=MXXhN9+1FQ/HNkXz32HYf4O2i8l05pvfaOW1yn1VpWFjNsDSFDym18f3hXlzu+pfVhyn+r1S9sOAN+KD3l2l2Y1jKstujEGwd+yKSHPZMA9oUdZgdAW8Xku+MxvVVGhyQe/JzIr0s6aAlxasBFibifmMpRbYheQokQ7a5IK6Y+Q=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=pigmoral.tech;
	spf=pass  smtp.mailfrom=junhui.liu@pigmoral.tech;
	dmarc=pass header.from=<junhui.liu@pigmoral.tech>
DKIM-Signature: a=rsa-sha256; b=dSAWWodRF3uWwOTQTXK1CiqAG1Ni2A9fGK8d9z+dP66+KNa91lYZQoXNTESCxA/Oraac5Uy5m6UGLnqKG4VSRCU/FOt+kwguAeITGpcMn1yPcqmrttA5Er5jj+/uQm0mNd4fmV0w5o9dvzcB7w/aVZ1/QbhqnPDJ1mjwW5YRS3c=; c=relaxed/relaxed; s=zmail; d=pigmoral.tech; v=1; bh=ftK6R9ItPN8Fcf+n1RzcdryyfSKNkbOCdlA6br6P6/Y=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798703503931275.16401341409755;
	Wed, 30 Dec 2026 23:51:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Thu, 31 Dec 2026 15:51:32 +0800
Message-Id: <DNYR693RYDJX.D2SM7SYKWM8U@pigmoral.tech>
To: "Iker Pedrosa" <ipedrosa@redhat.com>, "Vinod Koul" <vkoul@kernel.org>,
 "Neil Armstrong" <neil.armstrong@linaro.org>, "Manivannan Sadhasivam"
 <mani@kernel.org>, "Rob Herring" <robh@kernel.org>, "Krzysztof Kozlowski"
 <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>, "Yixun Lan"
 <dlan@kernel.org>, "Troy Mitchell" <troy.mitchell@linux.spacemit.com>,
 "Paul Walmsley" <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>,
 "Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>
Cc: "Inochi Amaoto" <inochiama@gmail.com>, "Junzhong Pan"
 <junzhong.pan@spacemit.com>, "Chunyan Zhang"
 <chunyan.zhang@linux.spacemit.com>, <linux-phy@lists.infradead.org>,
 <devicetree@vger.kernel.org>, <linux-riscv@lists.infradead.org>,
 <spacemit@lists.linux.dev>, <linux-kernel@vger.kernel.org>, "linux-riscv"
 <linux-riscv-bounces@lists.infradead.org>
Subject: Re: [PATCH 5/5] riscv: dts: spacemit: k3-pico-itx: enable USB-C
From: "Junhui Liu" <junhui.liu@pigmoral.tech>
X-Mailer: aerc 0.22.1
References: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
 <20261228-usb3-phy-driver-v1-5-afedf9d632da@redhat.com>
In-Reply-To: <20261228-usb3-phy-driver-v1-5-afedf9d632da@redhat.com>
X-ZohoMailClient: External
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_235202_756469_8D8FB066 
X-CRM114-Status: GOOD (  16.27  )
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Iker,

Thanks for your work.

On Mon Dec 28, 2026 at 10:23 PM CST, Iker Pedrosa wrote:
> Enable USB Port A, the board's USB-C data connector. The FUSB301 CC
> controller drives the orientation mux autonomously through its DIR pin
> on GPIO86, so no orientation graph is needed. Until the CC controller
> gets a driver the port is limited to peripheral mode at high speed.
>
> Mux GPIO86 to its usb30 drd dir function. The group sets no
> drive-strength on purpose: the pad is an input, and setting
> drive-strength makes the pinctrl driver rewrite the bank-wide IO power
> domain register (pins 76-98), which the pcie0 perst and clkreq pads in
> the same bank require at 1.8 V.
>
> Tested on the board: the port enumerates on a host PC as a high-speed
> mass storage gadget (0525:a4a5).
>
> Signed-off-by: Iker Pedrosa <ipedrosa@redhat.com>
> ---
>  arch/riscv/boot/dts/spacemit/k3-pico-itx.dts | 19 +++++++++++++++++++
>  arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi | 13 +++++++++++++
>  2 files changed, 32 insertions(+)
>
> diff --git a/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts b/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts
> index 18d299b0f7fb..3a072090ae88 100644
> --- a/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts
> +++ b/arch/riscv/boot/dts/spacemit/k3-pico-itx.dts
> @@ -375,6 +375,25 @@ &usb2_phy {
>  	status = "okay";
>  };
>  
> +&usb3a {
> +	phys = <&usb3a_u2phy>, <&usb3a_u3phy>;
> +	phy-names = "usb2-phy", "usb3-phy";
> +	maximum-speed = "high-speed";

I tested your series with the above line removed, and the port works at
SuperSpeed:

/:  Bus 008.Port 001: Dev 001, Class=root_hub, Driver=xhci_hcd/1p, 10000M
    |__ Port 001: Dev 004, If 0, Class=Vendor Specific Class, Driver=usbfs, 5000M

I also observed a transfer rate of around 140 MiB/s using adb pull.

Do we really need the maximum-speed restriction here?

Best regards,
Junhui Liu

> +	dr_mode = "peripheral";
> +	status = "okay";
> +};
> +
> +&usb3a_u2phy {
> +	status = "okay";
> +};
> +
> +&usb3a_u3phy {
> +	/* PHY copy selected by the FUSB301 DIR output on GPIO86 */
> +	pinctrl-names = "default";
> +	pinctrl-0 = <&usb30_drd_dir_0_cfg>;
> +	status = "okay";
> +};
> +
>  &usb3b {
>  	phys = <&usb3b_u2phy>;
>  	phy-names = "usb2-phy";
> diff --git a/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi b/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
> index 94b9d6698265..81dd3702bed1 100644
> --- a/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
> +++ b/arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi
> @@ -821,4 +821,17 @@ mmc1-uhs-clk-pins {
>  			power-source = <1800>;
>  		};
>  	};
> +
> +	usb30_drd_dir_0_cfg: usb30-drd-dir-0-cfg {
> +		usb30-drd-dir-0-pins {
> +			/*
> +			 * Input pad: no drive-strength on purpose, setting
> +			 * it would rewrite the bank-wide IO power domain
> +			 * (pins 76-98) that pcie0 keeps at 1.8 V.
> +			 */
> +			pinmux = <K3_PADCONF(86, 6)>;	/* usb30 drd dir */
> +
> +			bias-pull-down;
> +		};
> +	};
>  };


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
