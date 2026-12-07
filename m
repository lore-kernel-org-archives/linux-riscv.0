Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7C0E606A31F
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 02:56:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WdImKCRN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ae7R+f70
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WYbs6HRm+Ryd7D6tPJIIur57JWz9woPF7cRXSDfwEas=; b=WdImKCRN4INo2DidzSOxYot5CM
	MO98axsf77FObjw6jfxn7K5W8uhgpFIlOLyU0eusjbXRbpU+9lAQRFaBxVy/dOgfa52apJYJjug3K
	mbQ4rKVAgje9WOhAQSqXBDxVyqeFXOIj7+SwnytusuwK5pJX5rxBec4Xpj09j1nOfoUj6ngIiiY1G
	sYDG3djAlOhjHHvwfABSdEPzxLsjBBNpJ8g4gVnAeYJNwOYen88PXpLq8mmvu5QNfntivj9pzetWq
	KYTS/efG+qOaUpZmR7RADemaxLonV3TcwrVzSobHUyC8gm4tAOjdIhT27zvifd9PhdkXHjWkhoUp6
	MrRjksmg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOtX-00000004ThK-0S4D;
	Mon, 07 Dec 2026 02:56:04 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOtU-00000004ThB-3HDl
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 02:56:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DCBF1605EF;
	Mon,  7 Dec 2026 02:55:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 045691F00936;
	Mon,  7 Dec 2026 02:55:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796612159;
	bh=BLl9HEJeRg+XRN1R6NwW49YSl8NPLlfV869PkF7HVy0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ae7R+f70vUSBBTUeKqRiwRmMUFaxDiNdL27PExDfuu4NKulX+qlgXURp23tiAuUC6
	 1DoOLAZWP+5jpRG2jUbu92U2b71qegp9oTYCLXoAI+FiZjCD1nOBMpvAHAXXBGm9q4
	 WMKN0st7fAgnAXIL5OWEyNxpR28URENVmK4I4Tv1gLQ9rJj+eARvaQt/Dzr6tGHwBq
	 EOM8sooqSroANTCjkzqfzCqIlArguZdrj9OaXoZJxde/y0ScOcUKG04fPaiUXVEjYz
	 ZxUpTgSl27n1H1CRdR8vpWvMCPFLWvxzZFk7b4S4JGVehlPc6tfg4mLLjDkF4ZJXnc
	 73eZ9XCWiHbLw==
Date: Mon, 7 Dec 2026 02:55:55 +0000
From: Yixun Lan <dlan@kernel.org>
To: Chukun Pan <amadeus@jmu.edu.cn>
Cc: Rob Herring <robh@kernel.org>, Paul Walmsley <pjw@kernel.org>,
	Alexandre Ghiti <alex@ghiti.fr>, Albert Ou <aou@eecs.berkeley.edu>,
	Conor Dooley <conor+dt@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 1/2] riscv: dts: spacemit: correct regulator for BPI-F3
Message-ID: <20261207025555-GKB107080@kernel.org>
References: <20261202100001.1278152-1-amadeus@jmu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261202100001.1278152-1-amadeus@jmu.edu.cn>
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 18:00 Wed 02 Dec     , Chukun Pan wrote:
> Correct the regulators name based on the schematic. Remove
> regulators that do not have driver/device dependencies.
> 
> Signed-off-by: Chukun Pan <amadeus@jmu.edu.cn>

Reviewed-by: Yixun Lan <dlan@kernel.org>

> ---
> As per previous discussions[1], remove regulators that do not
> have driver/device dependencies.
> [1] https://lore.kernel.org/lkml/20260516134602-GKA3679294@kernel.org/
> ---
>  .../boot/dts/spacemit/k1-bananapi-f3.dts      | 60 ++++++++-----------
>  1 file changed, 25 insertions(+), 35 deletions(-)
> 
> diff --git a/arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts b/arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts
> index 7994d8eaf337..32b62f9522e9 100644
> --- a/arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts
> +++ b/arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts
> @@ -37,50 +37,40 @@ led1 {
>  		};
>  	};
>  
> -	pcie_vcc_3v3: regulator-pcie-vcc3v3 {
> +	pcie_vcc3v3: regulator-pcie-vcc3v3 {
>  		compatible = "regulator-fixed";
> -		regulator-name = "PCIE_VCC3V3";
> +		regulator-name = "pcie_vcc3v3";
>  		regulator-min-microvolt = <3300000>;
>  		regulator-max-microvolt = <3300000>;
>  		regulator-always-on;
>  	};
>  
> -	reg_dc_in: regulator-dc-in-12v {
> +	vcc4v0_sys: regulator-vcc4v0-sys {
>  		compatible = "regulator-fixed";
> -		regulator-name = "dc_in_12v";
> -		regulator-min-microvolt = <12000000>;
> -		regulator-max-microvolt = <12000000>;
> -		regulator-boot-on;
> -		regulator-always-on;
> -	};
> -
> -	reg_vcc_4v: regulator-vcc-4v {
> -		compatible = "regulator-fixed";
> -		regulator-name = "vcc_4v";
> +		regulator-name = "vcc4v0_sys";
>  		regulator-min-microvolt = <4000000>;
>  		regulator-max-microvolt = <4000000>;
>  		regulator-boot-on;
>  		regulator-always-on;
> -		vin-supply = <&reg_dc_in>;
>  	};
>  
> -	regulator-usb3-vbus-5v {
> +	vcc5v_vbus: regulator-vcc5v-vbus {
>  		compatible = "regulator-fixed";
> -		regulator-name = "USB30_VBUS";
> +		enable-active-high;
> +		gpio = <&gpio K1_GPIO(97) GPIO_ACTIVE_HIGH>;
> +		regulator-name = "5v_vbus";
>  		regulator-min-microvolt = <5000000>;
>  		regulator-max-microvolt = <5000000>;
>  		regulator-always-on;
> -		gpio = <&gpio K1_GPIO(97) GPIO_ACTIVE_HIGH>;
> -		enable-active-high;
>  	};
>  
> -	usb3_hub_5v: regulator-usb3-hub-5v {
> +	vcc5v0_hub: regulator-vcc5v0-hub {
>  		compatible = "regulator-fixed";
> -		regulator-name = "USB30_HUB";
> +		enable-active-high;
> +		gpio = <&gpio K1_GPIO(123) GPIO_ACTIVE_HIGH>;
> +		regulator-name = "vcc5v0_hub";
>  		regulator-min-microvolt = <5000000>;
>  		regulator-max-microvolt = <5000000>;
> -		gpio = <&gpio K1_GPIO(123) GPIO_ACTIVE_HIGH>;
> -		enable-active-high;
>  	};
>  };
>  
> @@ -226,13 +216,13 @@ pmic@41 {
>  		reg = <0x41>;
>  		bootph-pre-ram;
>  		interrupts = <64>;
> -		vin1-supply = <&reg_vcc_4v>;
> -		vin2-supply = <&reg_vcc_4v>;
> -		vin3-supply = <&reg_vcc_4v>;
> -		vin4-supply = <&reg_vcc_4v>;
> -		vin5-supply = <&reg_vcc_4v>;
> -		vin6-supply = <&reg_vcc_4v>;
> -		aldoin-supply = <&reg_vcc_4v>;
> +		vin1-supply = <&vcc4v0_sys>;
> +		vin2-supply = <&vcc4v0_sys>;
> +		vin3-supply = <&vcc4v0_sys>;
> +		vin4-supply = <&vcc4v0_sys>;
> +		vin5-supply = <&vcc4v0_sys>;
> +		vin6-supply = <&vcc4v0_sys>;
> +		aldoin-supply = <&vcc4v0_sys>;
>  		dldoin1-supply = <&buck5>;
>  		dldoin2-supply = <&buck5>;
>  
> @@ -352,11 +342,11 @@ &pcie1_phy {
>  
>  &pcie1_port {
>  	phys = <&pcie1_phy>;
> -	vpcie3v3-supply = <&pcie_vcc_3v3>;
> +	vpcie3v3-supply = <&pcie_vcc3v3>;
>  };
>  
>  &pcie1 {
> -	vpcie3v3-supply = <&pcie_vcc_3v3>;
> +	vpcie3v3-supply = <&pcie_vcc3v3>;
>  	status = "okay";
>  };
>  
> @@ -368,11 +358,11 @@ &pcie2_phy {
>  
>  &pcie2_port {
>  	phys = <&pcie2_phy>;
> -	vpcie3v3-supply = <&pcie_vcc_3v3>;
> +	vpcie3v3-supply = <&pcie_vcc3v3>;
>  };
>  
>  &pcie2 {
> -	vpcie3v3-supply = <&pcie_vcc_3v3>;
> +	vpcie3v3-supply = <&pcie_vcc3v3>;
>  	status = "okay";
>  };
>  
> @@ -418,7 +408,7 @@ &usb_dwc3 {
>  	hub_2_0: hub@1 {
>  		compatible = "usb2109,2817";
>  		reg = <0x1>;
> -		vdd-supply = <&usb3_hub_5v>;
> +		vdd-supply = <&vcc5v0_hub>;
>  		peer-hub = <&hub_3_0>;
>  		reset-gpios = <&gpio K1_GPIO(124) GPIO_ACTIVE_LOW>;
>  	};
> @@ -426,7 +416,7 @@ hub_2_0: hub@1 {
>  	hub_3_0: hub@2 {
>  		compatible = "usb2109,817";
>  		reg = <0x2>;
> -		vdd-supply = <&usb3_hub_5v>;
> +		vdd-supply = <&vcc5v0_hub>;
>  		peer-hub = <&hub_2_0>;
>  		reset-gpios = <&gpio K1_GPIO(124) GPIO_ACTIVE_LOW>;
>  	};
> -- 
> 2.34.1
> 
> 

-- 
Yixun Lan (dlan)

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
