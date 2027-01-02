Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D702606A31F
	for <linux-riscv@archiver.kernel.org>; Sat,  2 Jan 2027 14:11:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ndRCEqp2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJA6JpV0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kIwtMKqWmyFkUzjo64kgLVos5yrdUusj8F3Z2ez5Jmg=; b=ndRCEqp2Vm4/Q3kcd5uTYoAiAp
	xCpSweYQvBsMJjU+c4yNr2Nk8qD7+SUif8I6a2OREive+1RD8u1NBB0Z8sIF1pP/x8yGy/IVeFcqb
	kKvkRhC7lYk4ZQul58yeFaTKZfMrxm3zgZRRf0DgPfNHhrb9w4/7IbJn6q9mF8rkoOk3fi/7krsSr
	B//FC6Y56RsFhemkSfJRT2j5CXTma5WoVAyNK8KiLgqbnrM4C/uT7isjL6Av5ymBvwNKEJZhHBJMo
	x/DO07e8PiCUPcRDIUpmwRfYK679t7E9ZMV7xATpHaUykcRCPvmq3vIdDH17OuqujBYiSmDO1e+AB
	aQHsBQFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzpQ-00000002c2Y-2fGB;
	Sat, 02 Jan 2027 14:11:28 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzpO-00000002c2S-47dg
	for linux-riscv@lists.infradead.org;
	Sat, 02 Jan 2027 14:11:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6E1846110E;
	Sat,  2 Jan 2027 14:11:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82C741F000C4;
	Sat,  2 Jan 2027 14:11:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798899086;
	bh=9JjgrJxnxD5pVXB3S8dgS1QcSd/uGlvUtbwDy+lpWlg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=oJA6JpV0nkARBNPQPGprMhSOzi0Kg1IlbSyq4yt7wxFEWkTgtAUrjPmmxID3g8jy/
	 g+BwLGpFJSeO5xXO7f9DxtaJoYVNA1byehJDJLSn8GHdRIxYQHVEJL8YujquJfI5Mw
	 fwMLwShXzsJ3dVcpV0H0y6ReOobZA8w/L1ZjeYkSs0hq1AkrtHy5DtwayA1T86jUap
	 cUztrVvlSbOXmgibLu6cprQq2v9WNwro/zrZlJp18NiBOz4b88Hj0t1FCymYKXvoSB
	 TYtMKVgFyj3VOVOpxcuWjS6p13mlXejaBY/S9NicEcdxnweht2OQ635YTE1metFAFn
	 /lHySJW9SZ+2A==
Date: Sat, 2 Jan 2027 14:11:14 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Albert Wong via B4 Relay <devnull+nanami.yosoro.hk@kernel.org>
Cc: nanami@yosoro.hk, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Conor Dooley <conor@kernel.org>, Paul Walmsley <pjw@kernel.org>, Palmer
 Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, Alexandre
 Ghiti <alex@ghiti.fr>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-riscv@lists.infradead.org
Subject: Re: [PATCH 2/3] iio: adc: canaan-k230: Add Canaan Kendryte K230 SAR
 ADC driver
Message-ID: <20270102141114.55b7ce66@jic23-hlaptop>
In-Reply-To: <20270101-k230-adc-v1-v1-2-44bda47fdd35@yosoro.hk>
References: <20270101-k230-adc-v1-v1-0-44bda47fdd35@yosoro.hk>
	<20270101-k230-adc-v1-v1-2-44bda47fdd35@yosoro.hk>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 01 Jan 2027 18:14:24 +0800
Albert Wong via B4 Relay <devnull+nanami.yosoro.hk@kernel.org> wrote:

> From: Albert Wong <nanami@yosoro.hk>
> 
> Add an IIO driver for the 6-channel 12-bit low-speed SAR ADC integrated
> in the Canaan Kendryte K230 SoC, supporting single-shot direct reads and
> voltage scaling from the external AVDD1P8_ADC reference supply.
> 
> Datasheet: https://kendryte-download.canaan-creative.com/developer/k230/HDK/K230%E7%A1%AC%E4%BB%B6%E6%96%87%E6%A1%A3/K230_Technical_Reference_Manual_V0.3.1_20241118.pdf
> Signed-off-by: Albert Wong <nanami@yosoro.hk>

Very nice. My one comment is really trivial so if nothing else
comes in I'll probably tweak that whilst applying.

Thanks,

Jonathan

> diff --git a/drivers/iio/adc/canaan-k230-adc.c b/drivers/iio/adc/canaan-k230-adc.c
> new file mode 100644
> index 000000000..2e9a55c4e
> --- /dev/null
> +++ b/drivers/iio/adc/canaan-k230-adc.c
...



> +
> +static const struct of_device_id k230_adc_of_match[] = {
> +	{ .compatible = "canaan,k230-adc", },

No need for the comma after the "

> +	{ }
> +};
> +MODULE_DEVICE_TABLE(of, k230_adc_of_match);



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
