Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 779D9606A31A
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 09:41:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZKbFoirU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=H+kzS0xKEm08nU1v50Bs9D/xKeVcqlUEeJ4FYrP0lH0=; b=ZKbFoirU/cIhjgrc0ysusq44sD
	/hOMHhvHkOhyN6EURRQEoBM2pvuQ/7uQJpbf9A2/ECeUd7Mld8OhLMPNUJ5CIRGGBHdxaD6Kz0sqd
	WnMYyd/1/lI2sMkLEf4hB7FT7QzEPEAKsgFAzI0jOOTYQhYis5BOhZQ4ElZEK4yREPwQFooslkXxz
	CcUk9YBT5C/pGLERi46dAvALtWanxC8VcUB2ixSyeyHfmUhoXgFTCeFyuxXcGfd7l5P1FrTr87bMP
	VaUFAzx/DeX2jk/I4k/x/xgST3ZJVTrJM3T/Rv0XnruZdKn5XeT7YNQS8EcV8wIjVHYJFRegEmHCK
	BCqNwYrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaeK-0000000EPJQ-3ZKJ;
	Thu, 10 Dec 2026 09:41:16 +0000
Received: from [2406:e500:4420:2::727] (helo=CHN02-SH0-obe.outbound.protection.partner.outlook.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaeG-0000000EPGe-2uMX
	for linux-riscv@lists.infradead.org;
	Thu, 10 Dec 2026 09:41:15 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=ekqL0xLVZeEA9dqfDy42sKtfzcHZ0rhtdnVpRFrT00sZKTV9Rzd3HCe33Epk/YTvLpEeW/zUnyVGw+R6YBeAmB0QAbK0WprYQLxcjmAAacrXiOTQHMbGRLKw0/5OLajbFDDf1HYvegbOst3w5NkAAWCLjPrvdnSP7MIB9lxOP28/8KZeverCBCv1rbMZITBLuC0tHS/T+mLdcrgOVjaUBw07TqNVs91+e5Bb1XCQeNu7GN7RJprUk/lU5tHUY9wVqjieNhqz9ghg7KaS3bTzv0UO6yO+wc+5Ezhcms2ISQvydVX1/jhxw9uKnjbeeWBExv+ZYJcDfb1rYdocOsewwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zmVHpViiJSjI+kkWwWI9RkqbNtLGrTXvl8RNQU+8gNA=;
 b=QD+5+6lNbWNpi+npr9D0Jx0N2KLpzkZSp2lD3QYjEOHS0YdqwifS4suh4sqPRqEV1EZ+Pnyf7KxK01Bs+JtILpC7gX9nXcagfMFs+vT5UxaZv8vf7TQRJKPZFbY84EjD1+y1KUIJDFn3tMNo+dwLkp/Et52imd/AMek4eAlqmUnwVdkzaoYimrg9Z7mm3emiRn/XzImLpcxdyzRVwsQ5kX72ZeKa7GrrwU9oLy9Sai6CkkDouHkTuZMeudw/+pXzo/DFQHwIhwhpW3TD6xb+Uozlqcf/0f41icjvrQ5h2dKmn+JDSCDoVNWElTFxY/w+A3PklwAnkm+qG6vG2iPuoA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Received: from NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:7::10) by NT0PR01MB1262.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:e::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 09:40:55 +0000
Received: from NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn
 ([fe80::be4a:d29e:5188:b37e]) by
 NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn ([fe80::be4a:d29e:5188:b37e%6])
 with mapi id 15.21.0688.013; Thu, 10 Dec 2026 09:40:55 +0000
From: Hal Feng <hal.feng@starfivetech.com>
To: Owen O'Hehir <oo.hehir@gmail.com>, Alexandre Belloni
	<alexandre.belloni@bootlin.com>, "linux-rtc@vger.kernel.org"
	<linux-rtc@vger.kernel.org>
CC: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Emil Renner Berthing <kernel@esmil.dk>,
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert
 Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Philipp Zabel
	<p.zabel@pengutronix.de>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "linux-riscv@lists.infradead.org"
	<linux-riscv@lists.infradead.org>, Conor Dooley <conor@kernel.org>,
	=?iso-8859-1?Q?Uwe_Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>, E Shattow
	<e@freeshell.de>
Subject: RE: [PATCH v3 1/4] dt-bindings: rtc: Add StarFive JH7110 RTC
Thread-Topic: [PATCH v3 1/4] dt-bindings: rtc: Add StarFive JH7110 RTC
Thread-Index: AQHdcGFOJDGouIqDEUu3uk7SyUim/7dWMlTQ
Date: Thu, 10 Dec 2026 09:40:55 +0000
Message-ID: <NT0PR01MB1102A9DE1D1F929CDBFA0A22E6542@NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn>
References: <20261109154501.63762-1-oo.hehir@gmail.com>
 <20261109154501.63762-2-oo.hehir@gmail.com>
In-Reply-To: <20261109154501.63762-2-oo.hehir@gmail.com>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: NT0PR01MB1102:EE_|NT0PR01MB1262:EE_
x-ms-office365-filtering-correlation-id: b6bef7f5-1e51-4bc8-d74d-08df56a1b05b
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|7416014|18002099003|22082099003|38070700021|10067099003|56012099006|261102123227099003|261021121427099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261009221727099003|261009220027099003|261009223027099003|261009223327099003|261009221227099003|4143699003|5023799004|3023799007;
x-microsoft-antispam-message-info: fE38/8knyEfkvVCGYPvw/y/pXVl0lfw0wyjmv50omcctN+IamV9keYzA+8HYfR/BWvTv9rpOolkt/5KXzaxH0DRl3pPga3rItANf+nPp/VJSygnasCO+rLwi0IUJI0cNn3hwx7CsU/DwshD/KriLNh06KcK8sp29zbBdJp7APLnzl9ojXWYazBY+tBIa/Qnro1kEIDESwc96NXwMW083l+kKs6oM6m7F8j+lb/TqoaCRJdb12w5aXB1sllqA8+ZUa8u+Lp+79ICc1275L9tXB2yqXxHSHFbfsVqyG8hNM+IjMw2Af13vdBWP2fYs3FXNySdKCcydig6eOgKiihJK+k8NIndLCG/P2YY2DcgMZR4Ofq93RH5s8LGq5OHI7R1/EsNfZlVmsF9IHuPkMTxpp88LgghRY6r7X3FEhEjnn0AAasqIUpXVF9noEi2zfm7C4/U/Vf0HmsdP+s7zwt5VvYTC3fdF9JurQjzVWBGCPJvU6xUdBqWciqsgPo5hQFb4n+nW+Du5/hSH3pbq5SQi34qlQsxtnYA/ERMAiDIPmutGn2CXV8OJYRfTdWI1B+9s
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(7416014)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261009221727099003)(261009220027099003)(261009223027099003)(261009223327099003)(261009221227099003)(4143699003)(5023799004)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?54s6DRGP62tDIETDaPTubb+xs9qjw8pBLYsPSz2ijDtKXVYcXQesQQBvNx?=
 =?iso-8859-1?Q?3TwEt8+hU1OxOB2z17aFF3N2SrKoLw9foo5xsj81VEX/KzPtZkWkyt16xO?=
 =?iso-8859-1?Q?F36k81+wwQoY4K0Loc+3wcqf8j72Ix0pVKjHnQMYaf+p9GkhzOTG+YoSyI?=
 =?iso-8859-1?Q?faPKxt8t8eazlCcgeAZyPYrPUcuGQHCIXjtASYocapdqVv9euriZd2D466?=
 =?iso-8859-1?Q?ozYliwyTJlEDiLZDSY44WJF7EFLrsxr0a0Dtdf346N3/NvjcrbK4SH7ajr?=
 =?iso-8859-1?Q?KjlkHzpqJnx0vgGLrA1XdGSPa626v4oOa9yUu8m29wfJvewBOUajuiRYTL?=
 =?iso-8859-1?Q?nRX4I69pp6NebiQj53lqT6DSXxNrUnIeD/cE7S4UZKmV/LmtuGPllRfy9B?=
 =?iso-8859-1?Q?+dxdd7g7RHEPdT9iaH8Kalf9Vzrt1Fm1t6atWYPByWD99eBbuM/IiayIUA?=
 =?iso-8859-1?Q?5e5kFLOM7dL6k9iZyiaX0lK41SMkd7w/TNGjnlXUNYyaYMewT9ZXY1gHu7?=
 =?iso-8859-1?Q?YlrYw2tTyAHFy8JdIm5LXf7zIJFBPu7SLNNdYSQW+FZmNfcdh4UVnEJ3IU?=
 =?iso-8859-1?Q?hxHxC4LqvBPQ+UsRO5JJFYUrmEmo6BOS4GWMBl0Ynd3Dmhdp9QQAHbx6f4?=
 =?iso-8859-1?Q?sHAFYV9QdBQ2wTrIETA/VouKh5qHu1aUmUp8kURAx+vMd4uQvRM/X0af+u?=
 =?iso-8859-1?Q?7F3tuwNMU0VasV6MeFANb1pe0UwMPrALudTkxeAmHlikxVPNoo2fEHQZtd?=
 =?iso-8859-1?Q?q+Z908zu6G4fy6Egmzy9XfUum99LcdTecmJ3VfwnhLIsQAAdqZJ6PZ3cmD?=
 =?iso-8859-1?Q?3k+kuP8F5nVx/QefLrpFX1bOmj/hHWIjmOAfbM+GsPSKZ6C8c8KmxNBFJY?=
 =?iso-8859-1?Q?c5+IZ+msSkhIkZeyL55Z758FXz7BYH+OkdAG/R9399wljdxd+vSj6Jn5/F?=
 =?iso-8859-1?Q?Lsg3pR/T/ZwcU793FodzK0mFh7g56TQqrLT+AKf+3uW6X9ftOC0Zo2Mpsv?=
 =?iso-8859-1?Q?wuMzbywRIL+UjsURPt9dKMHKx3whJFCiKR09uCO7hZXrr4FjueUiWdy0Qw?=
 =?iso-8859-1?Q?1khJhE7dbtDrGR4TEWBsx7n0MNNALsWutBYjVt+TiCBdMCnNEddm/mygSs?=
 =?iso-8859-1?Q?42tJYXGoxipj3mvwnwZ99yM/CTMhkULI7F5o6LOog8iVgLRtuaRSZPkJ3V?=
 =?iso-8859-1?Q?OhzbGa4NlY8kU+jicU0Q8hJTLhsNg/0acWp2z/zGH3905mFwevqtb/klCw?=
 =?iso-8859-1?Q?nK5UcVWQSmBCK0Aq0O8BS7cxuleJtbpfgvVi269sna88em9Zf98l3uYpCO?=
 =?iso-8859-1?Q?lGecjQVI2U6HJ/ge9YuMUUMERKPvMwND6+eBjubKu2V/TeA9QaXVsAzXYY?=
 =?iso-8859-1?Q?0A2Xv91umMH65+gT+3PYAOb5SoL8c6+uL9u32U7zVJ2A70EN0vvm8wMoil?=
 =?iso-8859-1?Q?qFXKsrGXWUtlY4fwkYeVLXv1yWtTYZ8YwpnNYf0TnJaVoTXQKvdN+IOEt5?=
 =?iso-8859-1?Q?Wqrz7sKsdnM75FtR5WRGIYhIc7EDBRF3viIREh4ZyrLnHQBvx29lXq/h95?=
 =?iso-8859-1?Q?iPh7fF62qtJdtvU94xSejCX9/h2sycxncE62exJ4ElNVg9Cr0cqMBUs5Up?=
 =?iso-8859-1?Q?0SPE0p0rhgyOYpiWoE6fOE8cjo3uMsz6/XqggzU+i4GQksZqqg/4zthSui?=
 =?iso-8859-1?Q?zluEPzD7qM4Z/kY0nrmnrUqrolkLb3wSpnkX/3jTj2u/W5Nx87iAgowgDJ?=
 =?iso-8859-1?Q?u1FmR7AlXflD0yxYlZntz4xYCzElB5EqFT/iS6qDe41Mmrsg1qNdCJyJvn?=
 =?iso-8859-1?Q?XWt1bbsDVw=3D=3D?=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-Network-Message-Id: b6bef7f5-1e51-4bc8-d74d-08df56a1b05b
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 09:40:55.8031
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: xwVJp9XcfhyWAxzotuJDA3nKu+fjeLhn/6vnUW6RnPZzwhuL3bxDJi9r0TC0cGNA7UyDmT5MfoISbac+5eEh5Os1+9Tdp+coPK2HdZ/5NCI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: NT0PR01MB1262
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_014113_622284_93530944 
X-CRM114-Status: GOOD (  13.33  )
X-Spam-Score: -1.1 (-)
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

> On 26.11.09 23:45, Owen O'Hehir wrote:
> Describe the RTC in the always-on domain of the StarFive JH7110 SoC.
> 
> Signed-off-by: Owen O'Hehir <oo.hehir@gmail.com>
> Acked-by: Conor Dooley <conor.dooley@microchip.com>
> ---
>  .../bindings/rtc/starfive,jh7110-rtc.yaml     | 85 +++++++++++++++++++
>  1 file changed, 85 insertions(+)
>  create mode 100644
> Documentation/devicetree/bindings/rtc/starfive,jh7110-rtc.yaml
> 
> diff --git a/Documentation/devicetree/bindings/rtc/starfive,jh7110-rtc.yaml
> b/Documentation/devicetree/bindings/rtc/starfive,jh7110-rtc.yaml
> new file mode 100644
> index 000000000..a88ab91ab
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/rtc/starfive,jh7110-rtc.yaml
> @@ -0,0 +1,85 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) %YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/rtc/starfive,jh7110-rtc.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: StarFive JH7110 Real Time Clock
> +
> +maintainers:
> +  - Owen O'Hehir <oo.hehir@gmail.com>
> +
> +description:
> +  The RTC in the always-on domain of the StarFive JH7110 SoC. It counts
> +BCD
> +  time and date from a 32.768 kHz clock and has an alarm, a frequency
> +offset
> +  adjustment and millisecond and one-second pulse outputs.
> +
> +allOf:
> +  - $ref: rtc.yaml#
> +
> +properties:
> +  compatible:
> +    const: starfive,jh7110-rtc
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    items:
> +      - description: Millisecond pulse
> +      - description: One-second pulse
> +      - description: Alarm and calibration events
> +
> +  interrupt-names:
> +    items:
> +      - const: ms-pulse
> +      - const: sec-pulse
> +      - const: rtc
> +
> +  clocks:
> +    items:
> +      - description: APB bus clock
> +      - description: Calibration reference clock
> +      - description: 32.768 kHz counter clock
> +
> +  clock-names:
> +    items:
> +      - const: apb
> +      - const: cal
> +      - const: 32k
> +
> +  resets:
> +    items:
> +      - description: 32.768 kHz counter domain reset
> +      - description: APB bus reset
> +      - description: Calibration reset
> +
> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - interrupt-names
> +  - clocks
> +  - clock-names
> +  - resets
> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/clock/starfive,jh7110-crg.h>
> +    #include <dt-bindings/reset/starfive,jh7110-crg.h>
> +
> +    rtc@17040000 {
> +        compatible = "starfive,jh7110-rtc";
> +        reg = <0x17040000 0x10000>;
> +        interrupts = <10>, <11>, <12>;
> +        interrupt-names = "ms-pulse", "sec-pulse", "rtc";
> +        clocks = <&aoncrg JH7110_AONCLK_RTC_APB>,
> +                 <&aoncrg JH7110_AONCLK_RTC_CAL>,
> +                 <&aoncrg JH7110_AONCLK_RTC_32K>;
> +        clock-names = "apb", "cal", "32k";
> +        resets = <&aoncrg JH7110_AONRST_RTC_32K>,
> +                 <&aoncrg JH7110_AONRST_RTC_APB>,
> +                 <&aoncrg JH7110_AONRST_RTC_CAL>;
> +    };

Reviewed-by: Hal Feng <hal.feng@starfivetech.com>

Best regards,
Hal

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
