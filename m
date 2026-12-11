Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A760606A327
	for <linux-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 06:34:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mAHHt4b1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4TEG7WGyURKgzdkfoAws/kMPXZ32gEZhpWujx2y6zqE=; b=mAHHt4b1G2yZncH1pddR6ohiPZ
	aQMNcT25yOjdhm5ngHIHK0w4w5ZkO3zax+/HTJktKGpR2BlIHGmJEvSDsqpGUJiDRaBooq1lWkzT4
	v2o3mP9n7RhLKy1gnAfuwCaJdMhNyFa5SHlV9ASIurNWeo6RdJhojLo8WLo2A6pUgi+0OK6m3xTb3
	plpWMDf+xOUI43l1KhWZwRsZmIuZVoroK3ufg6pxzIXJ2zem7yXdaP0MMrjfAH4uZbDOkfeH95uaU
	1IA5+f+B7mvUbEtja92EqtxFkCo3hje2EzM7BhXUiok3fXyIs2aH1uDC1RP5SV52/Kdcio0e9XyV3
	P+ID/oiw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbuD7-0000000HRiU-3cWh;
	Fri, 11 Dec 2026 06:34:29 +0000
Received: from mail-bjschn02on20725.outbound.protection.partner.outlook.cn ([2406:e500:4440:2::725] helo=CHN02-BJS-obe.outbound.protection.partner.outlook.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbuD3-0000000HRhR-3j3b
	for linux-riscv@lists.infradead.org;
	Fri, 11 Dec 2026 06:34:28 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=hZlJ/hipHuRkoaNAFP4QZUL2ibsAtgI8LBO9E3X2Wq0SQsx3IbzFDXY5fVerTAxy0Z6clpUt749itHBgV6YMpTYjd4FwieOOdbL9L375vw1UcNZzjqeYSAXAq30904C8gfGtmDI7CISmi6WRE+KGbOuHWPNm8L5zVH9baUNrsTYniOU1ifzktHneVk6epO3IY+mKTckaCY5SUds9wABnlM0WqGdtbN/PmI8SOc/dGgRE8Qv0bwxboQxAB+Q1+qc5vlxQlqqSfGjJ9chPV3OPDDjagtUXAw3l/6NcBYfWWYgAo71bgNvSByavUGsvqi6zyI7cmzRUPmIbRxfSgrROVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+zaSPt+wclODtIlxJ5TGCRdjesW/nss6l9cJQHWXp7Q=;
 b=bkB8Cm/2kCjYjU9kIt7uiN4AOtn1iHBzjWdyk5bVEXueMWDqFHWn72zaMPnoQYop0iNnOpmaWndGOmgWps0n8PazpwvHF9dWdu3dN/nlgr4aS9ygQ7XOxzaiaBxyHlwk44bQJwc7d9RnVms4hBeY50OMMfwpD8uNxGFejo0JitsGi0Gqr9ZYwwytN7/TFW52ayp6hHM7LgETIIdxZIqY7Pta8PeumRq7B1rkfAB2sggwuZSZLKCO2HDqlnyaJnH0T/EAwcD5UqHZr5mp4Bi2OWJEZdWMbgCiotiI0GunmV6COANLEJP8qwo0h0nP6E1BYuZraRJbHtUZ+wUZIPavuA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Received: from NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:7::10) by NT0PR01MB1037.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:6::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 06:34:12 +0000
Received: from NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn
 ([fe80::be4a:d29e:5188:b37e]) by
 NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn ([fe80::be4a:d29e:5188:b37e%6])
 with mapi id 15.21.0688.013; Fri, 11 Dec 2026 06:34:11 +0000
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
Thread-Index: AQHdcGFOJDGouIqDEUu3uk7SyUim/7dXj6fA
Date: Fri, 11 Dec 2026 06:34:11 +0000
Message-ID: <NT0PR01MB1102F97F68E370B2CB2B95D7E6532@NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn>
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
x-ms-traffictypediagnostic: NT0PR01MB1102:EE_|NT0PR01MB1037:EE_
x-ms-office365-filtering-correlation-id: e5aadacc-d8f4-4f0a-4fd6-08df5750c4b4
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam: BCL:0;ARA:13230040|7416014|1800799024|366016|23010399003|376014|56012099006|4143699003|5023799004|3023799007|22082099003|18002099003|261009223327099003|261009220027099003|261028144727099003|261102123227099003|261026121527099003|261026140227099003|10067099003|261021121427099003|261009223027099003|261009221727099003|261009221227099003|261022105027099003|38070700021;
x-microsoft-antispam-message-info: bzPMLdVrp3XYBAV8DmjXK81rV6micxRgFYu9KfKB30pKGbzBa9XRtXlaa9NzpVdfeVdRQeWQHFVoc5JMjF4sB1KA1IfztC8aLTf5Zkboz/VXovTZMC+Z3BVoFFb2MPNxEWWIP2JQw4Wmt1SKbhe3uzW37fupgfdYYWo4CMysoJw3dMiewEtgCPkMMH/HF+BE2GdxsxC11oYQBE8KX7YFig6wErtwTqSYM7Tl3qdsWhUs+rfXR4Ck6mv5gKUWGZt4XKfgssviytVKjARrTQo0GymyaTXSNxQ3gnUe0w76apu1FaRqW8mCfgq/kg1qbWY8T2ApexEG5iGz05oWFi54CHaapX8afq2cj/rFIt3x58u898XFTVVFqC5g5HzsTepl6uK5uJE1TIYCfyysQCliBUNbnoPtBVg6hrWv4vJDTKSjUuLVEiM2bV1rQK2skaYSDe1ZPpiy3a5PNPqSmMOaUsjHIF0QXRnzDbSoOtmZPmn9vD4WLeSP8LuwcHsMxV8vJ61FQ4FFKmixi7oAdwNbQ4lO7I3640r7KQmYXnAbcTThqhGPANBOJe1rW/F344wk
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(366016)(23010399003)(376014)(56012099006)(4143699003)(5023799004)(3023799007)(22082099003)(18002099003)(261009223327099003)(261009220027099003)(261028144727099003)(261102123227099003)(261026121527099003)(261026140227099003)(10067099003)(261021121427099003)(261009223027099003)(261009221727099003)(261009221227099003)(261022105027099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?nOWamC/ppguTUevaL+7BJ3wbMBdW33STXAoC/PcLx4k7xLWAHFx69fn+pg?=
 =?iso-8859-1?Q?E4h97xo34dyxM5q7W4orezC/t7s6f1Ed0SwgDevWxZQX6HeQdcL5uvlIOD?=
 =?iso-8859-1?Q?bFsZWBEQDjWLzna0xdjWFiH3PI9ZG9Au4y9gcdLXopltvLBnkJXujKHGNK?=
 =?iso-8859-1?Q?5IV/QqkmqV+G+JbU57UZfc07qqJqOvGK5eUrlgKVxLPSMXD/e+38/FOJVF?=
 =?iso-8859-1?Q?tx4wfk1Sse107EnhQKdqgNdb3RD/8Y/AClMJQPHY/iJLwWxKKp24Enqm1x?=
 =?iso-8859-1?Q?lQQ9tAiPOGFz64100rhRITzNEfiZftt/Z6T3uKhid3PBKrEKmr1iruYLAJ?=
 =?iso-8859-1?Q?zT0dTWuHi4rLjxh2sP9qLrEmcbbVNfdbf/mGydeoEN42wOpkcAcCJsgOZ6?=
 =?iso-8859-1?Q?jekvJV9ADw5PJl2idGHGfuR3IWfbjschvVgwyYFZLxKUzPi1p6j4djmkzM?=
 =?iso-8859-1?Q?VL7vKIxVb4ysZI8qgPrCqacQbV95vbZ0NFJZ2zxm5QIu255JAYzIMum7He?=
 =?iso-8859-1?Q?c4rp9RRUi5Mo80pEAH2EtzF7pKku+kqD3VmRx19vwtUM8aeH68+AnyS5Qb?=
 =?iso-8859-1?Q?hDy/7tRtGFTRjFTopxIfGPKOELahZDsrSIWce5/8yY4DMzCdygShyuiT5a?=
 =?iso-8859-1?Q?T5H+PJk60XyMPeGoriuplwt/IvLuNNQ1SwmUoZYxoJPulQHCUIfSZd+qdI?=
 =?iso-8859-1?Q?Gv6unYNHs5U36YhQu2ZoyQmkxm/UJ2kTbZIT0j24EPfnQhrzVNluBifG/x?=
 =?iso-8859-1?Q?QXnGvKjhVWuCdt7eibDnfX2hiB46emdj6ttQ5LlEo92VWJBd7t21qkH0c7?=
 =?iso-8859-1?Q?S0WctyJ2bM0xXXhSonBHj83Hf8md0zHShF6iTyVlc31uoy/Uu1HGbYTblv?=
 =?iso-8859-1?Q?qIyd4nMXAFF6rf8mBmgK984NC+naJggFZtF7UOQfqLn2WhiM+bNU530nDU?=
 =?iso-8859-1?Q?jEDPlH6XleF8lI4kmfAabVlu7p7Euw5oXeI3PsDDv1KXv6Thbc4sRhjBGb?=
 =?iso-8859-1?Q?fQyusAoXuzR1wRv/BTwhkS2kX32oNzJjSiQNTQZSL5k4GeUYMADvzRMmen?=
 =?iso-8859-1?Q?zcrMu3BwKi0bRkzeL1l/Drla5okHkhbkJSWQ5sbkYKvjI1Wl65h/rNvGT3?=
 =?iso-8859-1?Q?ZU0C4Rqjb/rm+atcMcK/3yMbkZJCNxlk5c21ZIZtvhZo29dm1GIvTqDWUm?=
 =?iso-8859-1?Q?zJ6Uai5gKPuNlQkZqVcUacwPWFTem4DsezZsXOUz+YH+UFgPS8KUHxp47L?=
 =?iso-8859-1?Q?N+v2HIvs4WOg0myGX/atJqnA6Qf63f8/S7q3+3P11T71CkGQhiL07H843V?=
 =?iso-8859-1?Q?L5iAWLgsD+Z/ntRhTyE+Q1On0E5+bFuUb6ZAlOs/Ii1+DFa0A+g1PUd4j5?=
 =?iso-8859-1?Q?+MQ9YxQOqBuHcrEaIX94vM6rrl1aXQkgP12gBtvIQTX8alKmNj0YsAEWpZ?=
 =?iso-8859-1?Q?b3DSRm0aP4ElTPLkuAcCZ/y8OeSTtwZ1U9fG91JduD75u4h/1SOFRe7/Gj?=
 =?iso-8859-1?Q?P/bqs5u61QeV710pouq3PcltL39hCcvyLKAQ/SuN1e9D5yEEVlrHCMtnUc?=
 =?iso-8859-1?Q?4NEZ9L0CpogD7wVTZUbKi7TjIa3T2zxH5bq51y/7oV02t8ahrhnP0gn4sf?=
 =?iso-8859-1?Q?NlulhSJoz10G05ditkTpXszVerujdLL70USzUbmNq1jHSyJkKEnMlhG6+U?=
 =?iso-8859-1?Q?3uZntZoBQp3Ur/6hRViXA0eKu60dXPcM8XZspSOyxOYrSQ4yahzPn3H4eN?=
 =?iso-8859-1?Q?A/+9Us8oN93gn05peMW0lLU8qGnmH7ZmO2BqlADw0yKjvOBZCsaAEkmqlK?=
 =?iso-8859-1?Q?/03dvogHbw=3D=3D?=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-Network-Message-Id: e5aadacc-d8f4-4f0a-4fd6-08df5750c4b4
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 06:34:11.8696
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ART/k5AiQSSFlRM53HEBvkFrE8ZezFMLX85ESobWYrydsbohHEl/iyeXVsY0TZpWawZsoFN88ec1n24JjtdDd+HP6049558CS/582l0+O+0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: NT0PR01MB1037
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_223425_926108_8DF5ED52 
X-CRM114-Status: GOOD (  11.67  )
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
> [PATCH v3 1/4] dt-bindings: rtc: Add StarFive JH7110 RTC
> 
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

Also, please add me as one of the maintainers. Thanks.

  - Hal Feng <hal.feng@starfivetech.com> 

> +
> +description:
> +  The RTC in the always-on domain of the StarFive JH7110 SoC. It counts
> +BCD
> +  time and date from a 32.768 kHz clock and has an alarm, a frequency
> +offset
> +  adjustment and millisecond and one-second pulse outputs.
> +
...

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
