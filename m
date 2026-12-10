Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24815606A31D
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 09:50:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=44jIrd3X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=h98kg69XAFF1FjU8OY/jm3GPrfC6mHsGIUL/9XUONGo=; b=44jIrd3XJ1roJVRK5P0rRCDJ9g
	BaCbHfQEkXnq8OV+HbqgSIzmTcJ7uB7+eGQmqJJZVvDbsfSh4xJwEWhmNbzzyEOuda9YOz5Zqm0HS
	PYTxQAyqVMehhqls4gPNkt2YjLFzol/mT1Dcw0j6NRD+cAfQ3WUMUsNMSsPu9CcCHCh+LwnSdnerv
	wvM0RRCDO8+zzHyPnYw/2sCwRpK/L2Jzim8mWGy2aFG4o/jQ+/XB9kvixRGhEEcUZ+lYAylje82w1
	r979WlZ252vW3yFAsy2JmhFWsPszP500ZXaa3VbNrHRN+yC6pkWEDCPKHjJXtxZbq6to91pb+/xYk
	9G/8682g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbanL-0000000EQv7-46pM;
	Thu, 10 Dec 2026 09:50:36 +0000
Received: from mail-sh0chn02on20721.outbound.protection.partner.outlook.cn ([2406:e500:4420:2::721] helo=CHN02-SH0-obe.outbound.protection.partner.outlook.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbanH-0000000EQuB-3ho6
	for linux-riscv@lists.infradead.org;
	Thu, 10 Dec 2026 09:50:35 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=U5vh6nkRAcjNWpDPwoMD4CrKxnFUogH4fo2cAOTIzOL11uL+nTTGn4c0OORqnz7GA85Uec+Mr87oC4iZA66bKxVDLo3y5s/wrsBz7eQNltTUvP20uBBbMY+rj2GcQF2Tt+9FQ+mtW+myUzGpJrXZ/a9Qq3KmWiO/hu+XAzhVNXWYMd7PB88P/jvUgoPqaPRNuSbfiRPvQFSUdCpeUJSDF1Dh4zrn6CybLUMbUrgazzRrfqVtds2nSYhVPM3/pTLfA2g+uLV6c6ehcHvNIEttWznAJ6zywXamklQKjno3x5tDRhfvSPoJF7kd8dT1DKyMl9aH9brWrJhPY5QNgoBbvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pjoAKSK+b31oQgih6j4Q/j01K7DvbYNBpAha1ByDYDw=;
 b=nIxDiWZHaDPpIlCC/DlbDTWV1GE/oXnL6LQiDIfuUjF7lkC6WOua9/Vq3u50J7waKXnh3mwO5Il7ESNsg3nmGQwWNwlbApRWZDnLWnX7qlHYoNqfTQwSGnchEU0HJhG5NGBAg7iLlJboeooXvNSNEiu4iy6WwrWmHrpaAcODi5paIO8c3l7OvhFACjJitmG/hmkG3tbJ+LbZJQoa5ObtQnCiNvFojxkAiyUIq6c+Boc2MfcjWCCxtBzma16HUjo4TLiGuFlcCk0zIGexrtKA8277tbjs4M3nRzJDPV1bCTHswKCZtIAkX+urk9gjRNIUKatf+NXmXzE2uykH+Ro8VQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Received: from NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:7::10) by NT0PR01MB1134.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:7::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 09:50:21 +0000
Received: from NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn
 ([fe80::be4a:d29e:5188:b37e]) by
 NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn ([fe80::be4a:d29e:5188:b37e%6])
 with mapi id 15.21.0688.013; Thu, 10 Dec 2026 09:50:21 +0000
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
Subject: RE: [PATCH v3 4/4] riscv: dts: starfive: jh7110: Add the RTC node
Thread-Topic: [PATCH v3 4/4] riscv: dts: starfive: jh7110: Add the RTC node
Thread-Index: AQHdcGFQYyfUkHLI90mG30V/eOJkcLdWNiew
Date: Thu, 10 Dec 2026 09:50:20 +0000
Message-ID: <NT0PR01MB11023FF7C03162E27E1132AAE6542@NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn>
References: <20261109154501.63762-1-oo.hehir@gmail.com>
 <20261109154501.63762-5-oo.hehir@gmail.com>
In-Reply-To: <20261109154501.63762-5-oo.hehir@gmail.com>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: NT0PR01MB1102:EE_|NT0PR01MB1134:EE_
x-ms-office365-filtering-correlation-id: 80df2cf8-3fa4-4f59-7c25-08df56a30142
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|56012099006|4143699003|18002099003|22082099003|10067099003|261028144727099003|261026121527099003|261102123227099003|261026140227099003|261009223027099003|261021121427099003|261022105027099003|38070700021;
x-microsoft-antispam-message-info: d0jsDblNAb1c0d5XbO1Pdj+8jBu5ewcQ/PdVdCtPVPWuGoq1uWsRrJMhFqMzEMoNHSqfmIx3Z9Pky0FOAAgGh1T2k8vcqwNbyUd28Aa53gxsHPqXC09zZDiCXx02HndZ+vyNMHnxLEWxwSdPvOKs5YUz/Ni95MdFQWAtUCNaFPH6zvh2rU9v55cgVi9ZlCkevm1XLzm79KEascPP/PEgbnpG2/r541k/YRp+Bvx+1AJK/YDPVSQkqEn0lGxuDrFKFSTJeczwpR/SksQ60rrSuv78UBMDJMa/Dpv0Ret+4q27TqAHTtbKDphCXtSVtGmH0b9XtM7xdLnWAv6mo4OloVkeP5U1XyIWFi64PfajrxVKoMCtJxd9G170MuV2zQKLsvkSXVViGQAwLie41OIO5SQkRrbMl7bDY0vnQe2htTiftvLgHMU2EGm/05yQ8GJ5dFwatFY75qqRVal6DgUziKTWNONrlyIrMZSquAJzhx6QR8QfZ9duXbNVo9Td0LsTM8YgG47FOIeKr+3GFCcqlHeVtSRfXOK/KFE4vUaZK8NN4VHfvPUFQ5EdFa51LSV8
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(56012099006)(4143699003)(18002099003)(22082099003)(10067099003)(261028144727099003)(261026121527099003)(261102123227099003)(261026140227099003)(261009223027099003)(261021121427099003)(261022105027099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?uYwb6lL7EmvOozKHHihgh1y4fFPG3Fk26J1/y858IvXGxoBs9ziwoxnq7x?=
 =?iso-8859-1?Q?QYUvWYta9l9uLalyOcR9i5G+9lgEWVX4e0/gO3NlfN+NY+jMJ0X3qbgTKF?=
 =?iso-8859-1?Q?ZvubZl/LUZqVsQoRTHnLqq3C6eLzDlFmADpREuIAiMQa44r9m9adMjmHRP?=
 =?iso-8859-1?Q?cjlSqdeUdasBfSg1kjzHzBknyy3Oqv3s8uVUXJ0boT0Dq1b+vI1y8XXNPT?=
 =?iso-8859-1?Q?tHLSf1ZNOWQC9KxpbowfDN/I6X3EEf9SsYRa38XVNnQrjtgAM8NzYDCSDI?=
 =?iso-8859-1?Q?ZHboaga3RfR08iJJ9hCiLOi3oqf40wxKr3sO8T4WwRlX+gssxB7zIuMInn?=
 =?iso-8859-1?Q?p9PW1gwTa6+mTRKMZyAMELcVXR6F4ANCPaHT1ppnSv2mkMbGgyKMnkOgKh?=
 =?iso-8859-1?Q?YN4mYU6IKwRp8SH0AG0yUMMtUVG55kcWlZWjbN33tZnZoQsDJTGQ25JPhH?=
 =?iso-8859-1?Q?rHAnhYeRgD0rCFPqR7nivjvhn1afPT0QQQ3tGYj7lPyxlYmrm2Up4Zwc/P?=
 =?iso-8859-1?Q?SO6ieyzkuT/bs+h8PA5KrqOcKF0AZtCWV8WLi0UuagFqHYAvI7m9FMCeV3?=
 =?iso-8859-1?Q?Tu79fwefQG8arf5JEJCw2wJxx8Q7tVOJoGgfbC9zqWyaVS7IicSHSH6cZt?=
 =?iso-8859-1?Q?XpMdfJlQDdZ89Kdl5xCfkWUPdtZE2CeC/CPgXMsYE7yyVWwNefJg4nK5yB?=
 =?iso-8859-1?Q?EP3R3N0XhYWXtBg6uETrGijKtrRQKO9dMoxGl7AjzFl71PNVGteckJ8AFf?=
 =?iso-8859-1?Q?bxVy9TampIMEE4u7r4bqJvq2zEriiDYqjsn8GE6G1u/oCHEg4ah7LSBTcA?=
 =?iso-8859-1?Q?MsirHFFfhWDGDvnRsH42cfbiKRvTYu0OeFhgE2GKzTutgURo/y6lgcWbfO?=
 =?iso-8859-1?Q?sYLtaYbO4lbS8bf1wMLtBF3BPLbtcN6+z8MN6eV56/5+/c3ruLyNl9MZIo?=
 =?iso-8859-1?Q?ngwKWc34zTrdj4sx8/FPtCUhPhe97smirMGwaqJymgWbsrkLPeadFjC5KO?=
 =?iso-8859-1?Q?bemqAVq6Cf1S5J5Ma2X3dtLym8tV/tOG0oM8lSwYqC48Tp+MoAAGq+KWoB?=
 =?iso-8859-1?Q?BGe4rfqiWZcIdeDpzp+IHZqp4Qoa2Owc76ndTL4zVVXoFeYOtj3NWNh8G0?=
 =?iso-8859-1?Q?nLMXsTKf/JI94LsdGguz370bnUXe/tGcdrnkxdQR3xPn0IRaEHdyu7dRlo?=
 =?iso-8859-1?Q?/40441ws030VXYT5jOJTV0Mu4XqORQ3jLrqBgdNUyZusCmuZmuvkjlGkRI?=
 =?iso-8859-1?Q?czpJ4ty+WcD3q9smch7PcvuetbR7QjVU/b4jJ8L2lhK8B9TZF4F3XuMs51?=
 =?iso-8859-1?Q?oPOUSwCBVmGhkoJhM0/R+ymFYa8hFyJegYzTRT69OhhKA5Z0pMv2lxWx8H?=
 =?iso-8859-1?Q?MAOs8uMcE79+P+E4O382l1tpLh4hk6hqxti3WgggQjwECsUURs4gwgMnF4?=
 =?iso-8859-1?Q?YHLs5VZ6qbAGRXCRSdr6ZGzYuPxgr704Q/7lLLijlq6g6GXx0nFUqvVwrI?=
 =?iso-8859-1?Q?UXMsLOxDxvnrjyF31NO538s68lIVWzugyYCqboM3JBhBIG2dav360PsZpQ?=
 =?iso-8859-1?Q?3Fw8zXQ+mnWEwoW1EYdA14k1UCZgStjDDAPDmE1pQh9ZcdKIMUC9bzi41w?=
 =?iso-8859-1?Q?3GtqXX1OZFXLiGQZkCyc/II0fDAS7l3Ey0+4D5V/B6tRjkKYP3ri9IqvGW?=
 =?iso-8859-1?Q?Uz1u61tSGp6ZGcCnbQJfcz7D85siXjd6d/VQZWWEvXX4mVWA4dUZ+soyLz?=
 =?iso-8859-1?Q?OaJdtBoIOBmix5+cZmkyMZdtWs6Ua9EboPAHrbdu2D2xtV5GanQPB/BP6l?=
 =?iso-8859-1?Q?EIYeNOq+4w=3D=3D?=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-Network-Message-Id: 80df2cf8-3fa4-4f59-7c25-08df56a30142
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 09:50:20.9691
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 0NEmvXeqmBVHtEqfVIix1ZQ6dY+EzZjgHbUR4IQ8DgcjAazKiLN48IJujT4GAdq7WH8Q/7Cr3QLHlUFHpy8Lm66pxq3uNqR8B5yPKHez+Bs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: NT0PR01MB1134
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_015031_945063_CA30F23A 
X-CRM114-Status: UNSURE (   9.33  )
X-CRM114-Notice: Please train this message.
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
> Tested on a VisionFive 2 v1.3B.
> 
> Signed-off-by: Owen O'Hehir <oo.hehir@gmail.com>
> ---
>  arch/riscv/boot/dts/starfive/jh7110.dtsi | 14 ++++++++++++++
>  1 file changed, 14 insertions(+)
> 
> diff --git a/arch/riscv/boot/dts/starfive/jh7110.dtsi
> b/arch/riscv/boot/dts/starfive/jh7110.dtsi
> index 82ea63f71..817898eab 100644
> --- a/arch/riscv/boot/dts/starfive/jh7110.dtsi
> +++ b/arch/riscv/boot/dts/starfive/jh7110.dtsi
> @@ -1206,6 +1206,20 @@ pwrc: power-controller@17030000 {
>  			#power-domain-cells = <1>;
>  		};
> 
> +		soc_rtc: rtc@17040000 {
> +			compatible = "starfive,jh7110-rtc";
> +			reg = <0x0 0x17040000 0x0 0x10000>;
> +			interrupts = <10>, <11>, <12>;
> +			interrupt-names = "ms-pulse", "sec-pulse", "rtc";
> +			clocks = <&aoncrg JH7110_AONCLK_RTC_APB>,
> +				 <&aoncrg JH7110_AONCLK_RTC_CAL>,
> +				 <&aoncrg JH7110_AONCLK_RTC_32K>;
> +			clock-names = "apb", "cal", "32k";
> +			resets = <&aoncrg JH7110_AONRST_RTC_32K>,
> +				 <&aoncrg JH7110_AONRST_RTC_APB>,
> +				 <&aoncrg JH7110_AONRST_RTC_CAL>;
> +		};
> +
>  		csi2rx: csi@19800000 {
>  			compatible = "starfive,jh7110-csi2rx", "cdns,csi2rx";
>  			reg = <0x0 0x19800000 0x0 0x10000>;

Reviewed-by: Hal Feng <hal.feng@starfivetech.com>

Best regards,
Hal

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
