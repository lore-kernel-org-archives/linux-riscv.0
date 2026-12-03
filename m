Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66C6F606A339
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 21:21:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nV1kjQGW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=LMr2xPaA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SmqcHLUlziolHvSXO+p3cTt5fbDWE5Ymo4FUyfYRVPI=; b=nV1kjQGWljxbnvi0AsOMEWV4en
	2ymApAa/UtxKUAjwknxd5H3h7HNUu0nMY5BLyIJgt25YaZVttvBsWSmN1YWEiCzg3pJgwCXRotUHc
	wLghG8jk1SoaEk8rC7mQmnlDvCMvprdEYEVg0WTeVOIkkOhMN44L3EkHayEte5fqZpzr+hQftM6Zp
	Dx8hNgzTrQFI4F2xSUiuh2dptnc8K5hDktP506NWOw2am61SM5r+MikwQ0q1x7gL37GIZpKq6Y7Qf
	rEgnSDHzc8DhgkG+CJr+wDFfseyLu47pcF3Ss+q0Z4AXvjRSRFz2/Ryfvpl1UPrQwZW8JuZx1gl9z
	5mMicH6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZEF0-0000000G08r-27ga;
	Thu, 03 Dec 2026 21:21:22 +0000
Received: from mail-westeuropeazon11010024.outbound.protection.outlook.com ([52.101.69.24] helo=AM0PR83CU005.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZEEs-0000000G07b-3OOT
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 21:21:21 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=H6TcN+MaB5iUX/NQTr4QzoyYIOguDnQe9R1e7NTqbX9xfBFvup0aMF1rfNttoIJNkJ8P236wlRqK5Mhho6K2fjSNFIQffziF4I7MAJ69Nw9mRaYMq7jUke0gq4o6PkSYP+SP138iis+K0F0ljQE+lHrVRsyQxLt+OzoeT1h0qAL6E+z7pzeDTlB0j0V2rvBiGmYR3g+hz90KkhZNM2Ruiilbfi+dHVIHVQLoyWLKcAFRHxSeXUFeVlYI3SC+h1DYbl22VoA0a6rNOC636+5fBEr+DTRBZxyK3RPy/r3UcN/1Cw8EEHg54nEulzZHL2cQg+IXnkEqvBG+hOQqdI0ISw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5qORIrtDiA0Gs8B2pfrqcQ6olhS08o9Orl4oBoz9RdQ=;
 b=PxuY/MmKocVA1vZrJGe3o3+KLAedKn6bC5O48TxQ54sN7Ueoe0QROMu1L0lK54L8NmbJus81Krm07qnob/whmNLRPArP2l+BEm7X9CW17e1eE3xaEaDyYEYS5hiqnRekaPEiVkaY6ZkWs56hAC2u7aB0Kqz3v/m8v7UX0MonpItSBcsKgjuhd4x2OcL2dMuWlDI1I5Zhfb0QozLHpzQZrwxizelLbAeUTVkVzl13AbTvs19OkoOEVuGNOHmhA3Q8DnwNnxZaj81YLfmn1iMXiKhSW0bFjA5D6w0nR1I3pFBhNOW5faWThUpK77qQ1+2oZl2UHJQKbT3jM8aftxk9kQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5qORIrtDiA0Gs8B2pfrqcQ6olhS08o9Orl4oBoz9RdQ=;
 b=LMr2xPaA9cqrxegpmQ2sumauyuSFGZ997gZvYeMIpFlRzdH3DWxtQtc11JS7MWl978ArsXXTbV9feGYz8w3e8EE+CaBz54guS18LuZ3NJOKVTcHPxj1Sls40rVAjy0U5qwTYvQGhpFfB2rbfUsaPPf3dAgflWjCB0NkQ6HphY+ZS8tDQjBcUTLDr0QGR4EusE5oRMm1YD2JD+SoxAm3dnJPvX5JCsyMk9k9df6E1w5F6ZAR9vnkG0x+rL41yP+KfxAjxeABtk7FBP/MqlaloOyB7JFbGPaG3O7e7l1e3R4zWjF1AcZwyRBpnWMXwv83/qYId3dtvLxHXTZVc1zLARA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DU0PR04MB092130.eurprd04.prod.outlook.com (2603:10a6:10:322::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Thu, 3 Dec
 2026 21:21:08 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 21:21:08 +0000
Date: Thu, 3 Dec 2026 15:20:57 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Guodong Xu <guodong.xu@oss.qualcomm.com>
Cc: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Yixun Lan <dlan@kernel.org>, Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	"Vincent Mailhol (Arm)" <mailhol@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>, Guo Ren <guoren@kernel.org>,
	linux-riscv@lists.infradead.org, dmaengine@vger.kernel.org,
	Guodong Xu <guodong.xu@linux.dev>
Subject: Re: [PATCH 3/8] dmaengine: mmp_pdma: enable by default for
 ARCH_SPACEMIT
Message-ID: <axHdOYVLRpzS_S70@SMW015318>
References: <20261129-riscv-defconfig-cleanup-v1-0-a1499084d8bc@oss.qualcomm.com>
 <20261129-riscv-defconfig-cleanup-v1-3-a1499084d8bc@oss.qualcomm.com>
Content-Disposition: inline
In-Reply-To: <20261129-riscv-defconfig-cleanup-v1-3-a1499084d8bc@oss.qualcomm.com>
X-ClientProxiedBy: PH7P223CA0009.NAMP223.PROD.OUTLOOK.COM
 (2603:10b6:510:338::25) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DU0PR04MB092130:EE_
X-MS-Office365-Filtering-Correlation-Id: 5ba96fee-1e31-4068-6df5-08df518358b6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|19092799006|376014|7416014|22082099003|18002099003|56012099006|261026121527099003|261102123227099003|261021121427099003|261022075727099003|10067099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: GxqOugACh0cRc2x3tpNyDRq+bJe/PeeTwEn9xU5knItb+X1dMuBscc7PgERY8jQ/TC+dKE/5lNi9xhjbqQNYLwzJkwcoZK9MSQ++004Fg+feinBRPVRIEveirMKMrZ0BeyM6Q4AIDQjbZOS1FivUecPvmb6XM3jdZ9Tl9+6bpMvGjnvEjowvmy9UATbUXFO9gXtLasz2wOfhaerAfKy2RUD5frdRvfKktBLkFMDaJap5LqRVqgW/c/rxLvS8AHrZceE0ryev5VYxuWBX+B2PbLfyojbvdYWjYFF5h5s86cKCLixhsrIVtOqgfPDtq7DNdGmus9Q+aC+bIDZ0iJmJgV3p6vQuPpsRkzUPpW1aqCQGH/Iw97ZBbMgyC6fUBqowIP13R5ux5SERsG7G8+i+WKpQFZ3gcp4BN36t3scuZD8uazSQB3KOfrxOObQdtzXmfldzSuCMwfMCmcQs8BRgcaC6US/4ozx6VeRM0zfMjUoCmMmsbJ0NxqkvlRQc7WVZjQVLohX5XinBADNbEDo3mrm4dCRODog6dnb3DBHXq4cv5ULxr+QdZTr+aj9C8HqwHAvjy82c9JvqDDtIOrOrlliz6vGfBCGfM1HOyRlSgEK/mv1h7HC49KWii28W4sHCGDFaF+7HSlM+B5U16nvoPnAUkT2P7CLOMsxZNdvMphI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(19092799006)(376014)(7416014)(22082099003)(18002099003)(56012099006)(261026121527099003)(261102123227099003)(261021121427099003)(261022075727099003)(10067099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?rHR2xHPLyHfbmqPlP3GpSvDBPGA8io+enZoAKq0uhoL4PIbv97MNvNnn+5sI?=
 =?us-ascii?Q?Q432kSJt1m4Jf1zfuZT7pARzNHGgi72IvzbC9sGfU0QtYMyZMw6LVgu4sdiR?=
 =?us-ascii?Q?fnGpZuKooMVqLfrYBZ1DIadgvYnVjNHiSgko+ZVj/NMgURXQDM/VR/lF1HoF?=
 =?us-ascii?Q?Wl3/bSyKBfE0lo7Q3PMwSaDK6CvRKSN6ty2zyxLqiPciFmNXw+Lrgx/E++Ib?=
 =?us-ascii?Q?37SIz6qpsb8dubNBhZG9RR+9pDFewZW4/VQsr7L6yUeuNt9sZxdJ6kW4zlsv?=
 =?us-ascii?Q?3WvZHvIqn0w3fp4OjEbz59yAuA3sfFZ5Wk6QRI9pz3Jrf9IpjsM/mrtbX/Us?=
 =?us-ascii?Q?qIPBoH5RZuEtaQ7QeQTGqgjDvo4HYZ7fBACltjk2ku0SMI8THn7Em6teSzpu?=
 =?us-ascii?Q?O10zMrgQ+WcM29bQKJMkcXJ9Ez/XC9SUDVAY7kePvg6hQA0kXPqnhQBLgPkG?=
 =?us-ascii?Q?Pt0+r+y+DyAili0WwlBCqlOHmiEqHPe+eaho87T6VVK94T66Dmu95SDYfuGD?=
 =?us-ascii?Q?BcUg10NfCQp9AfQ5MsmDXBNXvnUDBRA9Y5/fyNPlOw6Cr+38C3q/piw5v0Ze?=
 =?us-ascii?Q?vUDvA/wX/FMSxakw23Y3L+jf7VRmYAHTG80CaJ4oXT4B4ezNSZotcs4BrgaD?=
 =?us-ascii?Q?Jy1JR6bG6XHanSkLSmOn3bP6+KR4HZRk2ATEsboWJNJQfBTcqRfrkmYR8c4s?=
 =?us-ascii?Q?lt4ZUtETFor7c78VhB7oq2z652+Ateous1u7wTWuQH3SYGwpOWuxTAMxtp7Z?=
 =?us-ascii?Q?5TS1BTkMGhO0A+3KH0yAQrsieX2VtEhrnuoL5H/bAjJg3oWQRInfBTiKple5?=
 =?us-ascii?Q?kBWk2ZzLvBFqE3DCiHhpxa8dUd33wIfHiGAMBOY40MCnn5tE6oR+guHvzbak?=
 =?us-ascii?Q?tZVgFAl6SZfZ5nVCVBvCw6ecGYxK7In+6LK4IiuBTlySylO9nbV1TCKRo/+f?=
 =?us-ascii?Q?DGzCEyVgbrUB2C5vakIjjhPxYN3JJuXLaOueLkBeKoWfqB4RtskyT5UHtwdt?=
 =?us-ascii?Q?zp1vGfZnXBtLjA9BXoPUmLUt8Bf87Zt9ocpVXsDl2w7toNIdP+8ViwCyTUAV?=
 =?us-ascii?Q?Z0OoOpuPWSOWHbfFMap0LPRA3ciXytMwyA+Ds8TjeCzWliTNj/+Bwy7EKQ9Z?=
 =?us-ascii?Q?BEa9huGzxPDx7V5YQZveRexx/L0FdJWb/nZgLltQQgd24I9qLNTZIPqK+mlJ?=
 =?us-ascii?Q?qd3QQfMBahyQj6mep1VRei3XzeF2ckwMbOisW17SpTIdZkGQjMddmeCyh52i?=
 =?us-ascii?Q?KJ7WmXCJ+Qk9Iv2xPueAjRZk67Aqa1l9O2phpVPve7aQoHvgd1PSedCbuO7u?=
 =?us-ascii?Q?kUQjhH8MMkbnWsQQ+404M+KHf5oCRPP2bfStZp/8/FAiGfXtJwSAeqPk60bD?=
 =?us-ascii?Q?ZZraHJmh4OgWypp/ruRthkoeLtUOJHzyOFX4tQ+1jz9XpThNLL0IS3S6lRgt?=
 =?us-ascii?Q?UdKxbQbcF7wqExDVqsVsg4zSJCq/7D7q2qo9h/Gk8eqsz4shOoSG+OsO47Cp?=
 =?us-ascii?Q?xJoGX2jKX5wPLfTliMPRiiY6V5LH3864LSb0mVDgGyj3/4FNYaJkTQgqj8BN?=
 =?us-ascii?Q?ZtE4ErO+fDKPgMZzxBetCpyZJqz5L6K/KiGm1Cc6jiSlHoYcu7l+LhsbtMCQ?=
 =?us-ascii?Q?ccwNEVWTOg47u23t6mTmi7alxt4jGsRYYfnN9v2Mlsqcdvr08RyuTuDNmqRC?=
 =?us-ascii?Q?dbd7AUrR6gztOLSo/7f21zRnbNr/Dlvbd8yO/M+13aXbEFVKvtPzW1ra/mec?=
 =?us-ascii?Q?KbId3bjOf1LGLS0CS6yGfD2pNlnD7x+yg1e4+InQyU0Vp1KIPvTg?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5ba96fee-1e31-4068-6df5-08df518358b6
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 21:21:08.2914
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RdFMnPgzvU/ZQRX1yD1k7ENfEdg9U2kocUsP7jjwQ7qdAxCxSSGLybG7C608BX1Ro5a4TT8oBXYOsAP20jZT3Dh9SJG8dohd28vFRWKQY2231TuU1osT9/MrWxxmbq+0
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR04MB092130
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_132119_733523_9236A4D3 
X-CRM114-Status: GOOD (  14.91  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 07:40:20AM -0500, Guodong Xu wrote:
>
> On SpacemiT K3 the PDMA controller serves the SPI and the I2S
> controllers, on K1 the SPI controller. For these platforms MMP_PDMA is
> only enabled through an "imply" in the Kconfig entry of the SPI driver,
> SPI_SPACEMIT_K1. A configuration without that SPI driver loses the DMA
> driver as well, although I2S needs it too.
>
> Give MMP_PDMA a default of its own for ARCH_SPACEMIT, as
> SPI_SPACEMIT_K1 and other SpacemiT drivers have.
>
> Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> The imply in SPI_SPACEMIT_K1 is left as it is.
> ---
>  drivers/dma/Kconfig | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/dma/Kconfig b/drivers/dma/Kconfig
> index 01f96a8257e50..eef2147c10e5f 100644
> --- a/drivers/dma/Kconfig
> +++ b/drivers/dma/Kconfig
> @@ -438,6 +438,7 @@ config MILBEAUT_XDMAC
>  config MMP_PDMA
>         tristate "MMP PDMA support"
>         depends on ARCH_MMP || ARCH_PXA || ARCH_SPACEMIT || COMPILE_TEST
> +       default m if ARCH_SPACEMIT
>         select DMA_ENGINE
>         help
>           Support the MMP PDMA engine for PXA and MMP platform.
>
> --
> 2.43.0
>

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
