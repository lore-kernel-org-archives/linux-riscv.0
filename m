Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7298606A32F
	for <linux-riscv@archiver.kernel.org>; Tue,  8 Dec 2026 02:44:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ruhyHBwv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Mq/LAbhDKrOPp7s5BU+9YqdV3XgmXus9yhUv7/MSY/s=; b=ruhyHBwv8FHCSbLZ7H34eGkhUF
	1wFOB2SRnM91kbn2LmR7wm4HG1P+FbZBY1Rk7e71l/vL6k+ievIrTGTNeRmuj+DJPX0i3bvdSnOo/
	TF5TZeBVyjdJLUkHz5PbGahY50cpiYjN/lUxf/Z0KzMCMDtPLGmLtpckwTRqJ7Kes+G9JNn32VxDd
	l/V4KqOJyGBL0n2ugfnMe8EqXx2YGCpNqMBASyeyOoFkRg+71Nbw9AWR66IKpLr1w96cUqEE8oajY
	LS53ZZE91X5/VfTkAGmj2QLOKPZ/AvmRJkC2g5r03wWh8ZM9Lay5YmXwc+I48hGPnZ+zt62sGLUbD
	MMSZNetA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalBC-0000000800P-48SG;
	Tue, 08 Dec 2026 02:43:46 +0000
Received: from [2406:e500:4420:2::70d] (helo=CHN02-SH0-obe.outbound.protection.partner.outlook.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalB8-00000007zyv-3ZuJ
	for linux-riscv@lists.infradead.org;
	Tue, 08 Dec 2026 02:43:45 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=jDSAKahe1Cz7h5Lrd2l2toAA7ifoYxidSkg0dpRrWmSw+yJv9l57CbqvEdEmHR6iWbKLbO9VAyvb2zXzhum8n0WkHowqLHAY3UfoYlTfRt9/vQQwPCPG2fj6rjKlkHDWRMncPv2SE+79pfuLB795jh0pNHcrgQFBIOHQgvZCmX4G2DICpLAKxhUp6yZ+yTEEsHDUdfBSif9Vh/Xjj9vzfNIxJwEv579aqxOKkz4+5NKyxpMycO3qYapS/PhGyq8CQmjNke3xt/iH33OCcC6ZIKG9V3maWGPqZDy+ni5eC8AzYoeuscaqEedHxhmTk/S2aoJHt4fh99odSEpnOrtgHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rSd6C4xO1YZ395Te9Gzj1wSUeBxODnJJn+nUgxBV6c8=;
 b=DNNsaDUJhMI1yrZkKsRO4V7JboGM4fdM1XgW3260MynAgYtba1Mp/3OirON5uEqgp0kBKW91QZba3urZ6erx7ZRtVJ8jKOyPa7UwYSGLmZ6cXBxFlKi7VUpKxXm/pWdSGLpxZVHPMlhegMQ8O+1tX8ow08XKQWcCGIutcb2JNsosOpaCQSfbUNw9sN7bNcIep8hynyvZlIxychx6ezr5NzzhdMEgBfoKwM9F8AG9zhGiaqOajsJqVXVUvkJ03k5R+UeprR8bAHcy39mRkp4SIKXBMMzpFyiHlv8bKi13kU/6vVAMYqDnAbxAlO9DfWAsUNNiJG0pLltXY4atDySY0Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:7::10) by NT0PR01MB1071.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:3::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.19; Tue, 8 Dec
 2026 02:43:28 +0000
Received: from NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn
 ([fe80::be4a:d29e:5188:b37e]) by
 NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn ([fe80::be4a:d29e:5188:b37e%6])
 with mapi id 15.21.0639.018; Tue, 8 Dec 2026 02:43:28 +0000
From: Hal Feng <hal.feng@starfivetech.com>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor@kernel.org>,
	Emil Renner Berthing <emil.renner.berthing@canonical.com>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Paul Walmsley <pjw@kernel.org>,
	Albert Ou <aou@eecs.berkeley.edu>
Cc: Maud Spierings <maud_spierings@hotmail.com>,
	Hal Feng <hal.feng@starfivetech.com>,
	linux-pwm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [RESEND v25 1/2] dt-bindings: pwm: opencores: Update compatibles, examples and maintainers
Date: Tue,  8 Dec 2026 10:43:19 +0800
Message-ID: <20261208024320.3435-2-hal.feng@starfivetech.com>
X-Mailer: git-send-email 2.43.2
In-Reply-To: <20261208024320.3435-1-hal.feng@starfivetech.com>
References: <20261208024320.3435-1-hal.feng@starfivetech.com>
X-ClientProxiedBy: SHXPR01CA0010.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c311:1b::19) To NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:7::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: NT0PR01MB1102:EE_|NT0PR01MB1071:EE_
X-MS-Office365-Filtering-Correlation-Id: 8c04619f-f021-4653-a868-08df54d509d9
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|52116014|7416014|18002099003|22082099003|38350700014|10067099003|261028144727099003|56012099006|260925022911599003|260925021311599003|260925021911599003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261022105027099003|261022075727099003|261102123227099003|261009223027099003|3023799007;
X-Microsoft-Antispam-Message-Info: ODVj5M+0RfFEqMVOwmGCzLzWaw6ghMI2mkYnpiHxvfcH2rqpyUPAaeu0jirL0NAipVZKnRBBR/cUxXnsi1iqc/yJXKaaB8pMuFIFO1qvQ/AIVPiVq/fgCpUAs8mi2STVMwDgNlPwbtY/fk+B2kkWaMMbupMTjR9Fob/Z73NWASAT3LvCK3zBNKx6ywsx1KEDU2fUxYWzqaOKf6b7MQ9QyYWoypG73le5faus8uyJ+/LVfxhkE1xL3Fg72DeMg+saHEwpqauSxDdtja6QWeD/cWa2KyAEgHJObhNkU0po85Qga9Gv8GCL4OUvwEoRgTANec6QfKWMufSr88doELjX5WNCywLtX0JNWPD3DoVUCjaNvTRltP29T3qNSaEe1tT2YyjjhYgiTM2D2D95H0V7c0JPBBOhTH1C0pM8wfMOnQsC6xyGKWIo4Ngt5qP44Te+3m/GdvLhoM/zg9QBbLKkoFJClSyhBiAogJ+EU6snafoAI24QEREJtcaDSkhvgsDRQOsEFQAso9w1zDz1uRRjZQ57fTpJsrwRI+HeRLIqC0mt4pxo2Yr/jtVxXIPVOW+a
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(52116014)(7416014)(18002099003)(22082099003)(38350700014)(10067099003)(261028144727099003)(56012099006)(260925022911599003)(260925021311599003)(260925021911599003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022105027099003)(261022075727099003)(261102123227099003)(261009223027099003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?4uA/5WWrIeCobXJ1QDH/FgbUU3jQwqk1d3kVL++GSP5EKbRVBcaDiUc9+K29?=
 =?us-ascii?Q?P3yliMn6x53RexpDqN/5UDRg2jzgjuRIpwmkoDmO+b+2egSXhNaQya6dPSNk?=
 =?us-ascii?Q?3Rf1Sb04bTlA9xK8+5bdr6VyADIivkc29aGEClUIurhY6t73Nh/nvndry3vn?=
 =?us-ascii?Q?Q8VN4QmPtRvBCS+T5j/l+2n6xqYSlVE4JwkutsdnvH0f0Cn1d6R53Epqz+m/?=
 =?us-ascii?Q?2mMVTrBr2I/GLA/Xgy6HEk1RAc6aqWyAD9jzj8JfZVmEKYHZqlHf+cWCt/UA?=
 =?us-ascii?Q?wBPj3jCmPAgj4RUo2U9KkrwRRAAqTOvVwvTV1OGf9YREnvFnptE3GXPXQ66m?=
 =?us-ascii?Q?urNygJcBMH46VITPexMh9CC0JCMfaplL7uUr2HGYxkuhkGjgdFXVLEZOjLOj?=
 =?us-ascii?Q?iRoDwhDJKd/tJH0vmLQCQyGNo6KSuHmHNbJ9ZObfBBmwOYbN/jtisw3ZLA9s?=
 =?us-ascii?Q?j5F8NLieRWJmmt0VorYJD5bye0LSzfFu7v3jHKJOATu9+IhWjqdhKVImQt8n?=
 =?us-ascii?Q?QaD5146RK8OlrfaEu0TJBLHjGJZzutM5WCZwO7bEdze4AgUWAwiyInHHqXCE?=
 =?us-ascii?Q?puibL62cpE+07f8NJ40V5oZsHQDQE4bCg6f+Tdc5EKqWyvw03bTQ10z9Tc5i?=
 =?us-ascii?Q?jOhWuEPgJCNt7eOC43PzdSYPTn/6BOtXkIbVLJOIfpBNNcVrllodOL5NRy4s?=
 =?us-ascii?Q?MSJwkOCWTQoZDZyG5xzLA44k7Kr4QobMd1Njz77+c/GufoCDPbGidbdlpNaG?=
 =?us-ascii?Q?yeJXcs/FaRwWqB+VQ5JNNxydotv1k1S0OE8mon2BKjPiGw6k3UQLzynvzbJ1?=
 =?us-ascii?Q?9qBy9JLiusPtLg8YB5wbMVRZJBdWhKLeRuwLLb5/Qp+H/MdI6l2vcsMrcHoX?=
 =?us-ascii?Q?7GFl93ylPAA3Gayqojru3rVVpAOEiBDq+zKCu1xcEqWKrH/qYxhzK8/RJ9Cm?=
 =?us-ascii?Q?gEnUX8VI1aKeY1SxlIk4P/tlTKMVXBPI54J2FROzft5mrP1vqluT1aPpwv0P?=
 =?us-ascii?Q?m88k1O82PwuOcUMozBfFGbogw4BqGWnsksLhE6CNniPv4mP7eXd1Cn6vkKpr?=
 =?us-ascii?Q?sJ4SaeNP/sOpfVJWBUR+vjv2ZmMCpQLf8Z1CmbIixeQxqsYpbmE2AUpX8Hxb?=
 =?us-ascii?Q?Tcayf0EmFtyLPRFzbmO9QOOmuIeDiChYIk6h3hXJWLkw2pCIUMoDyN0WXw9b?=
 =?us-ascii?Q?got0FDqZAU32e7CKXq2GP1knSXs9gqRq7AXoDCS7r9jKvPm2Y6y1xnF/bMCb?=
 =?us-ascii?Q?K7I5+aA+v1DjJXhEE1eJTQuZLxOpieG4IMFiu9GA7VYBJxuBspq9+tOXtJSY?=
 =?us-ascii?Q?4aDYDOTi7C3A8/uOewXJBrhIqwADh9fw8XPpY0EEcIC7Hw79QGpIiKCYc5Wy?=
 =?us-ascii?Q?O5+wJ+FMJ4aYkKQrYG0b2KRacaRdVAfrgrsWEEQ0M0LsTvT9Pw6ZjUTf8jts?=
 =?us-ascii?Q?q1eXyAcVCoU+PhHO6A1tiJ+fFkCSqjdBuEmTnjMkkf0fr4FmPEbYetISobO1?=
 =?us-ascii?Q?hMVUHIob2hCsVZXVcdPVknjYCsKOwgg/VmIfylMN1ZZBIqha16inwHruBdEn?=
 =?us-ascii?Q?AvynTxzOLl96ZK6+nV6V/jxS2KmzOu21VUnZS2drO+c7wMdTX5g6JQBKLx7S?=
 =?us-ascii?Q?cxf+c6brkc9XTfFSowuXWQUqLPqSrb39Mi1e6Dh1KHNHU9fDGl26EJauAhK8?=
 =?us-ascii?Q?PPwN5ttZ0pVThIAKMq5Vs8imbc3HF8EXgnBb9/Jb4o6I4OHsdZ9c2+CrYh0+?=
 =?us-ascii?Q?ktdd8jzwCVGmx+ky/Q/45Jf2h2Q6GQs=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8c04619f-f021-4653-a868-08df54d509d9
X-MS-Exchange-CrossTenant-AuthSource: NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 02:43:28.1912
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Rbqyjl/YpPgOfdP8wjtUvGP2O5RsAfEzyG/zESJlEQCn1E8v2znxZYUFdadECoJyE/omQ6cYA4vpO16TLp0Y2WGHlDRyAMXmHwj7kgo4ieM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: NT0PR01MB1071
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_184342_896219_CE6D341F 
X-CRM114-Status: UNSURE (   9.13  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Remove the jh8100 compatible since the JH8100 SoC has been canceled and
will not be released.

Change the register size in examples to 0x10, since an OpenCores PTC IP
has only 4 32-bit registers: CNTR, HRC, LRC and CTRL.

I will maintain this pwm module in place of William.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Fixes: 2529085831b0 ("dt-bindings: pwm: Add bindings for OpenCores PWM Controller")
Signed-off-by: Hal Feng <hal.feng@starfivetech.com>
---
 Documentation/devicetree/bindings/pwm/opencores,pwm.yaml | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/pwm/opencores,pwm.yaml b/Documentation/devicetree/bindings/pwm/opencores,pwm.yaml
index 52a59d245cdb..b15468f97b59 100644
--- a/Documentation/devicetree/bindings/pwm/opencores,pwm.yaml
+++ b/Documentation/devicetree/bindings/pwm/opencores,pwm.yaml
@@ -7,7 +7,7 @@ $schema: http://devicetree.org/meta-schemas/core.yaml#
 title: OpenCores PWM controller
 
 maintainers:
-  - William Qiu <william.qiu@starfivetech.com>
+  - Hal Feng <hal.feng@starfivetech.com>
 
 description:
   The OpenCores PTC ip core contains a PWM controller. When operating in PWM
@@ -23,7 +23,6 @@ properties:
       - enum:
           - starfive,jh7100-pwm
           - starfive,jh7110-pwm
-          - starfive,jh8100-pwm
       - const: opencores,pwm-v1
 
   reg:
@@ -49,7 +48,7 @@ examples:
   - |
     pwm@12490000 {
         compatible = "starfive,jh7110-pwm", "opencores,pwm-v1";
-        reg = <0x12490000 0x10000>;
+        reg = <0x12490000 0x10>;
         clocks = <&clkgen 181>;
         resets = <&rstgen 109>;
         #pwm-cells = <3>;
-- 
2.43.2


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
