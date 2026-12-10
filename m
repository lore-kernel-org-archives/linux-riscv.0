Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AF3160A3808
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 10:03:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Lsa4tF4C;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=IV1dcjfH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fqgXGrY3JrFeP8qEl5DqQ8v+s1Ddsep197+nztTxZEc=; b=Lsa4tF4CpcCax4cZYNucD2LBsp
	BVH+O1lhJPigUG39h6gUAl8RKOXvzPiTtRix3Kmn3QYSgQXWoUVzqNVqRKfJlmka9+hVXdgq4bxo7
	qHfz3neYqUJ/8LFpjpJ1peTzg3xXTx3bOtLArfEcdS4OQ5LNk9Z2b0OwWj+VRQwhdrG+glMEfFxJf
	4d3H45GjelZBv2Ti5JgX/IHb6cEHtp2O4hlT86/PnBv+YV4Hmgq69Y0sLDC2WuGTnwyZkXAlebkIm
	O9szu28HGn3sKC5nLe7lyBGRLCD7kGT8R7q8ilDDiDbJ/kJ5gY2EkJ2HAzh3BCmojshBL40z5arKH
	OMvveTdg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbazK-0000000ETv8-0zuZ;
	Thu, 10 Dec 2026 10:02:58 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbazJ-0000000ETpm-0uJv
	for linux-riscv@bombadil.infradead.org;
	Thu, 10 Dec 2026 10:02:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=MIME-Version:Content-Transfer-Encoding
	:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=d7CgPahSxBhdRjVv1U2txmFQyq5Yp/JVeLKP3lP2mo0=; b=IV1dcjfHCsj0BKKDWAzYZxu2JD
	01bXNwQh0oOQ8p6uPk+vTbR5xPyxS/qhblhTRjO99zqOIsn9b7kOV8ZmNf3m2xaaByhaIWZ+TsXH1
	AKEA/kPsOGsI8AGJ7mSb7SbrHVoBZwET6tiItV7pCH/RjR+wy9JaaNGnI0bHflwLcwto5dFkz+ZnE
	7Y4S7hNuZ4D4WrON28c3/vNV6wjhomp8P7BGm6PLI4m8jBID4YZzmXYix7aJErom1rcFfEgAhbZvi
	J1avBp6kgbq2VkJdCk/SFgkaDEWUYubKWDdJOxw44y/+Lq3tvjiaIV8KJ4rhkvD9I5abOiyblfv4f
	YnxrnAdQ==;
Received: from mail-sh0chn02on2071e.outbound.protection.partner.outlook.cn ([2406:e500:4420:2::71e] helo=CHN02-SH0-obe.outbound.protection.partner.outlook.cn)
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbazA-00000001Vev-0TkJ
	for linux-riscv@lists.infradead.org;
	Thu, 10 Dec 2026 10:02:54 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Gqdz8m8AaGxCUoqUopk96S7wKVmFcfHCcgDAbTWCQrCLZ5A8EpHUkqnBbSeICUCINmijCmyXsltLhOfDyLUeqvM6eyxXrdeE9P2vq/1Hx4HN9hC7lj1DELjyHVtaPVtuBvfBz8WIebq1UoT9z66cHvzDGS+r9lQB0Aa/oFh1XcSaCzWdx0bOdv2+9dHj92U2ek5Tf6TGy6kxTPuK8BceGp5o93xmf/ZaTHkr2flWuqDatF8Z7P//b6/sjQCu2Hjz2jIno6XyEvWMleygY9EUTtnt1XY8Oq3E6iulnNc3vnZNOz7c+1UVkzH6BWEK52CPruRyJkP871frco3iLdootw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=d7CgPahSxBhdRjVv1U2txmFQyq5Yp/JVeLKP3lP2mo0=;
 b=RnGJluE9S6hVfVcme58GLgHmCCcCYcCkDFKAd8uH83NXOG73Q3hT9MDGFbKHWQ0lxRldDfrIa5RUU2xqptcFQhe2sJlhQJ1zg2hjcolwvoEjPVer5HDKJlceVEXYV16bhx9w1Y60b95eK1Ft/LIMh7szSPaHaUrtTRfeVJTZs9eFbFHxucjdje+0GmJwdj9FadYL4TYms3nZP/aYir82wnxL5VsMJBu3PDPPW+hlklE26z/Wy1UF5wirDGcCJkncq//uQoBNmDphS0xIO2+Q1kgV4wvD6ucmuxbWCy93IInZVOsmRIQLoxHigAwquNQIYP1G4DCCQzJgQHOrZgxqQA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Received: from NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:7::10) by NT0PR01MB1261.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:e::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 10:02:10 +0000
Received: from NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn
 ([fe80::be4a:d29e:5188:b37e]) by
 NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn ([fe80::be4a:d29e:5188:b37e%6])
 with mapi id 15.21.0688.013; Thu, 10 Dec 2026 10:02:10 +0000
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
Subject: RE: [PATCH v3 3/4] MAINTAINERS: Add entry for the StarFive JH7110 RTC
 driver
Thread-Topic: [PATCH v3 3/4] MAINTAINERS: Add entry for the StarFive JH7110
 RTC driver
Thread-Index: AQHdcGFQ0WCJdfAp2ka67qAFZNdMLrdWN3HA
Date: Thu, 10 Dec 2026 10:02:10 +0000
Message-ID: <NT0PR01MB11026EF2F797389FDE68F517E6542@NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn>
References: <20261109154501.63762-1-oo.hehir@gmail.com>
 <20261109154501.63762-4-oo.hehir@gmail.com>
In-Reply-To: <20261109154501.63762-4-oo.hehir@gmail.com>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: NT0PR01MB1102:EE_|NT0PR01MB1261:EE_
x-ms-office365-filtering-correlation-id: 17123601-60bb-432b-ba9a-08df56a4a7ee
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam: BCL:0;ARA:13230040|366016|376014|7416014|1800799024|23010399003|18002099003|22082099003|38070700021|10067099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|261026121527099003|261026140227099003|261028144727099003|4143699003|56012099006;
x-microsoft-antispam-message-info: psJb6g7ZCcIdw4XRpdiwi5xKpqp66imcKXz6dR0SBAoWKBLnpdzjPivTEjuloVpgOIcQ/IBsEo73nBVcnAcNPnh/WNOyxr2LeaGiTK9+vfDf2GxD/CvygmUirN6qGJIWFXbGEd7zTeHSAEVnoFDAmMM/G5/PMS46ekQt54Eyo0CwPYLzbH0i7hMDdDXPAeEWnTXymi0xg8wn95BxuAIxfW7AKfj2Yt8d3eviiGd2M6heHBKE8xTD5TFWUqN3PtBinF4o2B+MqLO7VAW5IMCPegMtnQELTtU51maXngE6G4S9F+POkD+E7kIEeVq1Jbf/hzgRtZ/zFf5WH7C/zICq0alX63XeSlbOyShgjP9pAZc3JSBe6j4nr+Q9MriuDIuvcR1Q6o4b5WlPHXr7mCse4+IIIl23rWYwE+Q7awMMFipnqgnyGQH4i0VqtD7qZx3Z+67KqqjfP4DvUHU888mIN2aBmJ2rEgLCYNiAQyc5oUerlhM4SlY5dyYCzulXrwhY0TGnHg2+MdIbZhWq/ohfH/5jwTRD17+G13LKr3xz9d1fIMC7Ciwt0zPjOsGUbSmb
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(7416014)(1800799024)(23010399003)(18002099003)(22082099003)(38070700021)(10067099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(261026121527099003)(261026140227099003)(261028144727099003)(4143699003)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?m2Y3l9vY+ZY+FazUbl9dP/IRpY1N1RlC1HqoqnPJr3RU+bhHz3lQZKF/ln?=
 =?iso-8859-1?Q?j+EZdq2QfBAizxqkvuzDaFm227NWchEzF3r7CIJ85zTU1PKE7Z4yeT5rqu?=
 =?iso-8859-1?Q?6vk7ef4gKXm2KpmhK3iTDhlztnba2DNkKySTbwerQMi0GtYZgfKEiYiUBk?=
 =?iso-8859-1?Q?5PbwDIHIaCG++hb2tSrsz4C15drZQt+1RBWegRzbMUCyfbKndryXKCyYMr?=
 =?iso-8859-1?Q?5pXraI5wZtElt1KNx8j37sm5lu1Yb/tr6ug9Qjt92pSMjHwiMB+mNY+RE3?=
 =?iso-8859-1?Q?34Qe2/diwsS66tTh+ZdOp0/+8W/4+jR95gj5tK2Rh4dlCEHqJ0UZCwr/K0?=
 =?iso-8859-1?Q?3XMlfU0Rx5WTUa7Ncg8EXlHk3K1hN1/5cT/SP2C2vVPMjf+6mimhzr0RGe?=
 =?iso-8859-1?Q?/T1C+cfJ/TmxbPRyRv0rSPutiJIICVTbrpr3mD4dSXoyoH5WgipPc6AQSH?=
 =?iso-8859-1?Q?cbE3AT9eiSPrxEcjes+YClnsU7qRcv/zpPia4N9efjPNgSPvhcPnU6hC78?=
 =?iso-8859-1?Q?onofbj30IlN8bkx38h9R6DnZFjDU3Pnh6CyEfwEwyjAwJiRQP+uqYe2aki?=
 =?iso-8859-1?Q?wVCmn+pfyGJj5mdsqJVAIpKK+FZdghTXcJ92up7Ir0acTqmnlV9e/0yue5?=
 =?iso-8859-1?Q?SQGQVHgHDZ/KIik75hBF1AuiwuvzPXPlKYi8ne7h2U5XDQfIMKzDgeJESt?=
 =?iso-8859-1?Q?jeLuFjIqh2VtBkjNDC8ixBsveHMcAYT7AIfm0Dfbp/x4+Bs3gqDgS4jnGg?=
 =?iso-8859-1?Q?cEm6fbXaSb3FIO1QXmcw1SbmVpWwARwjrUmkkgpe9Knoc2NkHOj33JjIWL?=
 =?iso-8859-1?Q?T+zNYlTVU4JPEVw/EK3pz89mn3i7GZgJghae3hWK8DFkCAUO4DY7+mVVCB?=
 =?iso-8859-1?Q?f9GaskIOtkEgOeiyLFOwqYOUQWwazFlbkmrzMagbK9KXxdou4fqi8hWA1c?=
 =?iso-8859-1?Q?sjx3TPB4IOPZI72+PdbBDXj1StFG1OK9Ec//H03e6dbxo0KeuC5gB8v62K?=
 =?iso-8859-1?Q?/iahWzKH1vMIJe4PGCntlNDwc6RWU7XW0A4Aibd6w9XuSpnzn7b9v/q47r?=
 =?iso-8859-1?Q?zySKvE/raTm3jjhwyuQGHkNeB+UdV/zqwhgFYiFcfTsLX7+cWg51xXQgqj?=
 =?iso-8859-1?Q?552v2TZsLDg84jfugehWEQnzJIstVcbF/+kkWXmWOzUrqlwW9tZwXbrPe3?=
 =?iso-8859-1?Q?qN244SMOtjmO6MzTNAhLGBwe0VSbSsxnlY1wJjd8286UbU6yCV79dzVMel?=
 =?iso-8859-1?Q?oS5Yx2lcf3Ec3mN/sA+Wgw8nc8/+9RSKU1QOyRA7BHllgq93laXFJKNWMA?=
 =?iso-8859-1?Q?EqnGzsm02VnI4imrQhlAA/bBiVdMoTDeANd3/bQjbux2bspOhWhMXkkMbg?=
 =?iso-8859-1?Q?t5vnQ4C8r1s6UdRQ4fY4voRu3FLCReCVRVoO+mn3VRUEcKWGY+3lRbiQxM?=
 =?iso-8859-1?Q?4WGoXivbs09Q37+eBr2XB5Lp5Pp2UYPykx1t/KKF1Ka9FGUafl7e/FHO3j?=
 =?iso-8859-1?Q?385+fZvDMPS3WCxkg/vQP5KTqUoVWBHikTqUNB22Uf5dZcuz3GLuyiI2p9?=
 =?iso-8859-1?Q?BkWlZEu+hq38x1mC8IznQrSXFSSKdYrlDQlz6prUlAkg+xhpPQd+FPCRGZ?=
 =?iso-8859-1?Q?MmKEuPOrOPrmlHcHRBXAw2szt07+TXsiDO2WIpn8xSSF6Q/WIWSnVvr8rd?=
 =?iso-8859-1?Q?urqPLmJ90aPCbpGCjAfMSgR5HaBxzr4RHe1nYAHKR3tdJRAamiwRkwrUM+?=
 =?iso-8859-1?Q?y55mgwfO83SmiPNCB4GeZrOC2nXGFayicxfSyfvuXJDopoJT2HMpfItaWa?=
 =?iso-8859-1?Q?h12nZ2Vi+w=3D=3D?=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-Network-Message-Id: 17123601-60bb-432b-ba9a-08df56a4a7ee
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 10:02:10.1770
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: F0VT+kgKbk0w+BCheO7yQ3y3rNbEaWDUEEhhJb8pXegmbGD7MQkIcsBBJQCLHqOKobJzwB6y4DT9keDp0xMx+jrFTgdXxX3h/LjqNVtRJSU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: NT0PR01MB1261
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_100250_902206_3F9E26F1 
X-CRM114-Status: GOOD (  11.92  )
X-Spam-Score: -0.0 (/)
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
> Add myself as maintainer of the StarFive JH7110 RTC driver and its binding.
> 
> Signed-off-by: Owen O'Hehir <oo.hehir@gmail.com>
> ---
>  MAINTAINERS | 7 +++++++
>  1 file changed, 7 insertions(+)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index aa647f5d3..2ee86a46c 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -26877,6 +26877,13 @@ S:	Supported
>  F:
> 	Documentation/devicetree/bindings/sound/starfive,jh7110-pwmdac.ya
> ml
>  F:	sound/soc/starfive/jh7110_pwmdac.c
> 
> +STARFIVE JH7110 RTC DRIVER
> +M:	Owen O'Hehir <oo.hehir@gmail.com>

Thank you for upstreaming the JH7110 RTC driver.
Could you please also add me as a maintainer? Thanks for your great work.

M:	Hal Feng <hal.feng@starfivetech.com>

Best regards,
Hal

> +L:	linux-rtc@vger.kernel.org
> +S:	Maintained
> +F:	Documentation/devicetree/bindings/rtc/starfive,jh7110-rtc.yaml
> +F:	drivers/rtc/rtc-jh7110.c
> +
>  STARFIVE JH7110 SYSCON
>  M:	William Qiu <william.qiu@starfivetech.com>
>  M:	Xingyu Wu <xingyu.wu@starfivetech.com>
> --
> 2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
