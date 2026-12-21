Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99D8E606A31A
	for <linux-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 10:53:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gucYtzyb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LxRikdW5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=56A1oJMaE0h72EKo4OmbP0BNv9FrgtnYUW/oiuyc1Dc=; b=gucYtzybPZXDYvK7PZKWDoPOYT
	WZPBptkwsvh6yx0Ljw2tfef5gUE6++UhEIHXodajK087OqerBSj6MYND0VU89wEbbvA/4mfBNEHmf
	hvI9FHF4WmzMmVxaYIy30/ufekDplipYIb0lmM2ytEsd1frfI/9mRfifYU5iM+YFlHfMFzR4NE1I5
	c2PyUPchwqKspy23IK0N2k7WfKx4axnZ8s/PGmW95HuerMePu6jaeeEYmVSiwUkSNLNF3QmHoz1Qu
	bganxQxit/0k2EtXEnPzI2LPZLImC1wOTKaG32Fkmfuftw5Mhi05a3xR2bwCFJv6oJUilfIhZLDp+
	27xFk/6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfb18-00000007mWh-21AQ;
	Mon, 21 Dec 2026 10:53:22 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfb16-00000007mWR-13Ec
	for linux-riscv@lists.infradead.org;
	Mon, 21 Dec 2026 10:53:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B158461C7E;
	Mon, 21 Dec 2026 10:53:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A8951F000D9;
	Mon, 21 Dec 2026 10:53:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797850399;
	bh=FfCTqdksIeAGCS6BCulenOq3XLyN72Cu+5juniDONSQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LxRikdW5ZJxzeD1GKHR0Dg2Xc0CnxNmjHrGi5ntuv8WqWxxg7dsNp4GeTyh1ndtjO
	 aOErsIobOWAlJGN8snUvTboshvFwCiJpfJ63DnuQketFjqNNuJX77zNC2jZo+EFm0E
	 XxsJeTzoSIO49ftH2OoIbMkl1kC5B6VBoqy2NCkdcsWjVYX5bUEDdC46N1aYH9ZSHJ
	 Mo9cltgvjs3LuaqK9tSIyZBBHc7QGV+4c5EhORfnUAmTE8vzgBZoX3keQtWGX2hkLV
	 xrfpKiG03StPVtyUywujiSw4EQdWW4uoG4hnItMGUY5mpOcX4ADk6OZIjNO52B/HQH
	 DzV1ldyldDnaA==
Date: Mon, 21 Dec 2026 10:53:15 +0000
From: Yixun Lan <dlan@kernel.org>
To: pengshun2007@gmail.com
Cc: Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	linux-can@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev, Liu Changjie <liucj1228@outlook.com>
Subject: Re: [PATCH v2 3/3] riscv: dts: spacemit: k3: Describe the five AP
 CAN controllers
Message-ID: <20261221105315-GKA342804@kernel.org>
References: <20261221-k3-flexcan-v2-0-1fbf9acd43e6@gmail.com>
 <20261221-k3-flexcan-v2-3-1fbf9acd43e6@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261221-k3-flexcan-v2-3-1fbf9acd43e6@gmail.com>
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Peng,

On 16:35 Mon 21 Dec     , Peng Shun via B4 Relay wrote:
> From: Peng Shun <pengshun2007@gmail.com>
> 
> Add the five FlexCAN controllers in the application processor
> domain. Each has a 16 KiB register window, an APB bus clock, a
> functional clock and an APBC reset.
> 
..
> Select protocol clock source 0 as in the vendor device tree. The
> driver defaults to source 1 if the property is absent. Leave the
> functional clock rate unchanged and use the INT0 interrupt for
> each controller, matching the vendor configuration.
> 
Could you clarify the actual reason behind to choose clock source 0,
or what the register bit FLEXCAN_CTRL_CLK_SRC means for SpacemiT IP?
Not we do like this but copy from vendor.

> Keep the nodes disabled so boards can enable the controllers they
> route to a transceiver.
> 
No need to repeat above, I think it's a default policy that to have
device status set as disabled, then enable at board DT level.

> Signed-off-by: Peng Shun <pengshun2007@gmail.com>
> ---
>  arch/riscv/boot/dts/spacemit/k3.dtsi | 60 ++++++++++++++++++++++++++++++++++++
>  1 file changed, 60 insertions(+)
> 
> diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/spacemit/k3.dtsi
> index e89d2cc5ca8c..716c7515d777 100644
> --- a/arch/riscv/boot/dts/spacemit/k3.dtsi
> +++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
> @@ -1276,6 +1276,66 @@
>  			status = "disabled";
>  		};
>  
> +		can0: can@d4028000 {
> +			compatible = "spacemit,k3-flexcan", "spacemit,k1-flexcan";
> +			reg = <0x0 0xd4028000 0x0 0x4000>;
> +			clocks = <&syscon_apbc CLK_APBC_CAN0_BUS>,
> +				 <&syscon_apbc CLK_APBC_CAN0>;
> +			clock-names = "ipg", "per";
> +			resets = <&syscon_apbc RESET_APBC_CAN0>;
> +			interrupts = <161 IRQ_TYPE_LEVEL_HIGH>;
> +			fsl,clk-source = /bits/ 8 <0>;
> +			status = "disabled";
> +		};
> +
> +		can1: can@d402c000 {
> +			compatible = "spacemit,k3-flexcan", "spacemit,k1-flexcan";
> +			reg = <0x0 0xd402c000 0x0 0x4000>;
> +			clocks = <&syscon_apbc CLK_APBC_CAN1_BUS>,
> +				 <&syscon_apbc CLK_APBC_CAN1>;
> +			clock-names = "ipg", "per";
> +			resets = <&syscon_apbc RESET_APBC_CAN1>;
> +			interrupts = <163 IRQ_TYPE_LEVEL_HIGH>;
> +			fsl,clk-source = /bits/ 8 <0>;
> +			status = "disabled";
> +		};
> +
> +		can2: can@d4034000 {
> +			compatible = "spacemit,k3-flexcan", "spacemit,k1-flexcan";
> +			reg = <0x0 0xd4034000 0x0 0x4000>;
> +			clocks = <&syscon_apbc CLK_APBC_CAN2_BUS>,
> +				 <&syscon_apbc CLK_APBC_CAN2>;
> +			clock-names = "ipg", "per";
> +			resets = <&syscon_apbc RESET_APBC_CAN2>;
> +			interrupts = <165 IRQ_TYPE_LEVEL_HIGH>;
> +			fsl,clk-source = /bits/ 8 <0>;
> +			status = "disabled";
> +		};
> +
> +		can3: can@d4038000 {
> +			compatible = "spacemit,k3-flexcan", "spacemit,k1-flexcan";
> +			reg = <0x0 0xd4038000 0x0 0x4000>;
> +			clocks = <&syscon_apbc CLK_APBC_CAN3_BUS>,
> +				 <&syscon_apbc CLK_APBC_CAN3>;
> +			clock-names = "ipg", "per";
> +			resets = <&syscon_apbc RESET_APBC_CAN3>;
> +			interrupts = <167 IRQ_TYPE_LEVEL_HIGH>;
> +			fsl,clk-source = /bits/ 8 <0>;
> +			status = "disabled";
> +		};
> +
> +		can4: can@d403c000 {
> +			compatible = "spacemit,k3-flexcan", "spacemit,k1-flexcan";
> +			reg = <0x0 0xd403c000 0x0 0x4000>;
> +			clocks = <&syscon_apbc CLK_APBC_CAN4_BUS>,
> +				 <&syscon_apbc CLK_APBC_CAN4>;
> +			clock-names = "ipg", "per";
> +			resets = <&syscon_apbc RESET_APBC_CAN4>;
> +			interrupts = <169 IRQ_TYPE_LEVEL_HIGH>;
> +			fsl,clk-source = /bits/ 8 <0>;
> +			status = "disabled";
> +		};
> +
>  		spi0: spi@d4040000 {
>  			compatible = "spacemit,k3-spi", "spacemit,k1-spi";
>  			reg = <0x0 0xd4040000 0x0 0x30>;
> 
> -- 
> 2.56.1
> 
> 

-- 
Yixun Lan (dlan)

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
