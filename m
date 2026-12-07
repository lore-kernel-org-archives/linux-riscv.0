Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3407D606A31F
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 02:56:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4Ml87Djj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=No9KdJoB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3jnORWbom3jgF3trQpkfnN0SAefjJrpl10UavkANA3E=; b=4Ml87Djj7Hvm9Kk2qDtR2md8cU
	MLDv+OFLLyLE/1/EYt/FHLW3sRx/E9IGeZif1Fv5kM8YCTnebpKNAracPYoXUVmm+K8MQbjbjIy/n
	QONtV2eDnRWQQB6HMPbDCRkxXcUpTZ36kUgwHjqUdmLpMOdZv8rycoAWmvfCsqFssekYtxDwj7+82
	r0EYcPSHs2A9UVXsmKUSLI9/XYtUgb0LAqMw///u+0zM/ejBevXJoFtoI/uewo2U4HVQhk7l4dUlQ
	wh/b0FVrw3kRr3mpfQ+wR8DznDc5POXEGIBIpb0hY4aA33Fn81nJggrC5m3sCL9fZiRN0DIBM/bWn
	UtLTh0Yg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOuN-00000004Tr9-0DG2;
	Mon, 07 Dec 2026 02:56:55 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOuL-00000004TqH-0LXY
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 02:56:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3C4F960CD0;
	Mon,  7 Dec 2026 02:56:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B6FA1F00936;
	Mon,  7 Dec 2026 02:56:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796612212;
	bh=u58+zC5huEnV9hekXQgET8UnGmyZExUCGXP8UpZWlds=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=No9KdJoB+tLfN2LB/t2zdPeC84+T237TDRdiJL+Z+TSkShkAgcqtj9XUi46vG9qm4
	 m0R3ft8JDMBde4BvgxGedo+FD3QtzgthCpmV0ffn3KPv/W1j4LGWhDWKN10ixf/Nij
	 +ql0UOfGToe/IBCksho77ZLteemYUwgACW+24vwd9Vfo+1BLqe4BMm7EVqMqmxPN/X
	 R6vArNc3Fd6kYghLkzi/yWfhx8C72kBEfKkCdCGXXVwC1ZlPDDR9uBWhC9Qshh+KxE
	 BklcY03Fd1x1COYXsvAhpQyro5I9LJMyVzdJ5fw1lEEe+VbNAuNJqirET+1pws6SGy
	 UK+HNk7LtenzA==
Date: Mon, 7 Dec 2026 02:56:49 +0000
From: Yixun Lan <dlan@kernel.org>
To: Chukun Pan <amadeus@jmu.edu.cn>
Cc: Rob Herring <robh@kernel.org>, Paul Walmsley <pjw@kernel.org>,
	Alexandre Ghiti <alex@ghiti.fr>, Albert Ou <aou@eecs.berkeley.edu>,
	Conor Dooley <conor+dt@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 2/2] riscv: dts: spacemit: sort nodes on BPI-F3
Message-ID: <20261207025649-GKC107080@kernel.org>
References: <20261202100001.1278152-1-amadeus@jmu.edu.cn>
 <20261202100001.1278152-2-amadeus@jmu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261202100001.1278152-2-amadeus@jmu.edu.cn>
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
> Sort the nodes for DT. Also reorder the properties of the sdhci0 node.
> 
> Signed-off-by: Chukun Pan <amadeus@jmu.edu.cn>

Reviewed-by: Yixun Lan <dlan@kernel.org>

> ---
>  .../boot/dts/spacemit/k1-bananapi-f3.dts      | 56 +++++++++----------
>  1 file changed, 28 insertions(+), 28 deletions(-)
> 
> diff --git a/arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts b/arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts
> index 32b62f9522e9..4a9f8b0aa326 100644
> --- a/arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts
> +++ b/arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts
> @@ -166,16 +166,6 @@ rgmii1: phy@1 {
>  	};
>  };
>  
> -&pdma {
> -	status = "okay";
> -};
> -
> -&qspi {
> -	pinctrl-names = "default";
> -	pinctrl-0 = <&qspi_cfg>;
> -	status = "okay";
> -};
> -
>  &i2c2 {
>  	pinctrl-0 = <&i2c2_0_cfg>;
>  	pinctrl-names = "default";
> @@ -366,6 +356,34 @@ &pcie2 {
>  	status = "okay";
>  };
>  
> +&pdma {
> +	status = "okay";
> +};
> +
> +&qspi {
> +	pinctrl-names = "default";
> +	pinctrl-0 = <&qspi_cfg>;
> +	status = "okay";
> +};
> +
> +&sdhci0 {
> +	bus-width = <4>;
> +	cap-sd-highspeed;
> +	cd-gpios = <&gpio K1_GPIO(80) (GPIO_ACTIVE_LOW | GPIO_PULL_UP)>;
> +	disable-wp;
> +	no-mmc;
> +	no-sdio;
> +	pinctrl-names = "default", "uhs";
> +	pinctrl-0 = <&mmc1_cfg>;
> +	pinctrl-1 = <&mmc1_uhs_cfg>;
> +	sd-uhs-sdr25;
> +	sd-uhs-sdr50;
> +	sd-uhs-sdr104;
> +	vmmc-supply = <&buck4>;
> +	vqmmc-supply = <&aldo1>;
> +	status = "okay";
> +};
> +
>  &spi3 {
>  	pinctrl-0 = <&ssp3_0_cfg>;
>  	pinctrl-names = "default";
> @@ -421,21 +439,3 @@ hub_3_0: hub@2 {
>  		reset-gpios = <&gpio K1_GPIO(124) GPIO_ACTIVE_LOW>;
>  	};
>  };
> -
> -&sdhci0 {
> -	pinctrl-names = "default", "uhs";
> -	pinctrl-0 = <&mmc1_cfg>;
> -	pinctrl-1 = <&mmc1_uhs_cfg>;
> -	bus-width = <4>;
> -	cd-gpios = <&gpio K1_GPIO(80) (GPIO_ACTIVE_LOW | GPIO_PULL_UP)>;
> -	no-mmc;
> -	no-sdio;
> -	disable-wp;
> -	cap-sd-highspeed;
> -	vmmc-supply = <&buck4>;
> -	vqmmc-supply = <&aldo1>;
> -	sd-uhs-sdr25;
> -	sd-uhs-sdr50;
> -	sd-uhs-sdr104;
> -	status = "okay";
> -};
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
