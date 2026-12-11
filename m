Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC4D606A31D
	for <linux-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 14:34:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gbeuFPVL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Tot+kIpc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qR1pFkldO1cFVb03wQYK5T7d2qa42+JOwdB2JktIE3U=; b=gbeuFPVLs9R7DY5kI9s5v/3fgD
	uzAhplmDNyhszHPiK+udwlt2a/JyXTQTDwJDSbYyWsFyDwfGVLAEtIb0oPEvnCNSWovcoWRRXbiu0
	W4d+D7mzAODpwZBrTD6orN4lP9d4fLvEyarOKZ1f2P9wWBEfunioXqGxPyL9b84MifOYawO2abMq5
	kEDTQCqruqfDIdFTQ+fKLe17jMtZROp2HduMsxf7Iyl40UciE+Jgk79z5swrEiVzsXocVXI2WxxRi
	Weu7VaONz8IJcjHxu2bU31AeH9od6YR3UVgHq2Wz6BSTXUlqGq+eI+3H/y/X+7OoKyzzHaRBrGqjO
	NYnnlsBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1h1-00000000ymB-3Tuy;
	Fri, 11 Dec 2026 14:33:51 +0000
Received: from mail-northeuropeazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c200::1] helo=DB3PR0202CU003.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1gy-00000000ylU-3qQU
	for linux-riscv@lists.infradead.org;
	Fri, 11 Dec 2026 14:33:50 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tlP9E2h224r8jPWWhjCuC5INp0bcW7b2gM2DKq4s+nqQD8HQvgWoIOcg/CUyGoRlunlYXAVI+X6tKQGMyJIU/TtRZVN6wHsLP5iq28cm3gIDYoo/30jy0LSII/cAIAnoVYFqGtUbt6EJfpfzLswu88ywi9P2T78dnpQNZ5zlBZe6/xvWV/9Ry+2DyFl7/nPbsY5NjCfnQLzAV2QDL7pF8yQsrHrBM5kTgIsVf7zalk30XOdUn2MK9/GWTgzfcpa17TNNKJmLRe09C+kHhB9I/i32H6Xi+sWSJZW2iYjm+HlrjJF9WUg64upzoA7/CQfif8ySvKMtoiZkacYD9VgEdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XyulaXk+uV9/FhgVMsoTNaidX/BjZlSYdUpCBPdlxLc=;
 b=g0kpgjgz2OWYiUsJxiiMMMyObhnh81SoDmxHfFZmcxQgi4rwNfvXDbxfn72twzorzPikYfkO0KARFveBz0FZDSCjCOUK5TpiCvk6fK1XuYHqdX33VV4whlOPSdx8VuwkwHSWuxwwRpXKZRTekR9VNYOzb5zaoQauQA14kc5EcbrsOLxJ2lg+fcSlp8wdj8xwpNxpyVv3MwbZq1Z+1fgsPek84j/pqvt4tgNFl7XJCVPE5uffdByHBXSV10VQgFNQMNVBVHF0CjBMXeChqridMrZR4Wu2H7oHvURvPJ5u4F01i3qbZaxmcuB7tVFhcvlHnKu8i24YfsnSTc3YNrvclQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XyulaXk+uV9/FhgVMsoTNaidX/BjZlSYdUpCBPdlxLc=;
 b=Tot+kIpcCFM1IHC3DUk/BA9YL7GhJZvK/OZ3tJ2UIh1I60cUtfgB1lBd13a51GChIVoVWOSD+97N62Njcw9qLPPS9onQM9ha90VeSGyBwjeY0cse6snZ+93sY0L3Sef0QVBaW9mCSC0GmjSIvY30CvXvDYnAi0xoCxSc9Ug7TjmwpC84Jz2FLItrKUJMqfv0urcj7NL2ZWP8gECBKSnxCgXN9Bg7Fcca5r+HV6m44iJrWiVXTEYQbni4xeEkOQ9CZ54J6vz3l3cHdZ9+4qBxOA1snBvybu5hirIWoyH4/YOIAG7aYWCRfDdH8vdMeLOoGeecH5t1oM81Vdv2iKTykQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AMBPR04MB659109.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 14:33:43 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 14:33:43 +0000
Date: Fri, 11 Dec 2026 08:33:35 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Paul Walmsley <pjw@kernel.org>,
	Samuel Holland <samuel.holland@sifive.com>,
	dmaengine@vger.kernel.org, Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>, linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] dmaengine: sf-pdma: initialize channels before
 requesting interrupts
Message-ID: <axwJv8nMUEAY8zlU@SMW015318>
References: <20261211132652.1375352-1-yuanfuxie@stu.pku.edu.cn>
Content-Disposition: inline
In-Reply-To: <20261211132652.1375352-1-yuanfuxie@stu.pku.edu.cn>
X-ClientProxiedBy: CPBP307CA0004.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:1::13) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AMBPR04MB659109:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1573b6b1-c704-47c3-9f1f-0c26b8fef630
request-id: ac231b21-44b9-414f-77de-08df5793c172
X-MS-Office365-Filtering-Correlation-Id: ac231b21-44b9-414f-77de-08df5793c172
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|19092799006|23010399003|366016|376014|1800799024|11063799006|261009223027099003|18002099003|22082099003|261102123227099003|261026140227099003|56012099006|10067099003|261021121427099003|261022105027099003|261021123027099003|261028144727099003|261022075727099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: VrY+2fKSd+t4kKQbSM4bDh7vzQDEbsXHj/ID6SpkeX5qkT4VLX4Ba4jRi8hGAj+J08RtR21tNhYkV1TXkb1NZP62UD74XKaCC7pPFdDcwITzxGCiTzF+91nZWTAFQOag1LmQ7n1OJ7FJuR6+3CLspIAuxKhjyEFKir3dj5JCmSTXM+fl+gOaQOnYtSwgaDre5iZevbDfJfT8+YoOz0StCuLVAGN2f/8GwykiJiR5gY4g7HG1UHLww4EKw5cJk8LQsmrLxQKuANFwdMw7uxWD3QzGeojFd0Oa2799cySGBbPFm+idkVy7iOhQwUcd14/vUAXFvwuKX9JSl6XysQ66El7lrdQWOjgufst9fpilQokstB08vLsm8aHHdiFC7AzHBC4tcda/O4hWm0+3AM6Vdraaobx0fICOX300bzDFGzluMRFgBaRXuWe/tPjgh4MpypzFteSwYk0xz9KUGTOBdk5k11D+v86GLusCKJgGXN9/cY+OGPzsfskS+KiHFvsoosInMwHnb26FT/IBuow7p61af6PnQ5X5NGQlU/WmUUEFVDOJ+4XHzMGUu+h6OQxMzyc93TitX9qYZtei5tlawK3q0CB8HKwEnmnkTFWep+8ySXzMcBoGdo0+kfAyguhXRQ6I7pbbgNTODNyefiuMbld3AeuIZPPGqoQ/BT3n0H8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(366016)(376014)(1800799024)(11063799006)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(261026140227099003)(56012099006)(10067099003)(261021121427099003)(261022105027099003)(261021123027099003)(261028144727099003)(261022075727099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ndL9tUmL1x6seLryuWtGK9YgNzlqluxJHVG311jtU8DHaJnjjX73E0uKOFD0?=
 =?us-ascii?Q?9dCtU6bXuxB5QXGCv6ptxNFsT9mTzWFEftZO8S+UGZiA9tN+l/y62NK2Xs4p?=
 =?us-ascii?Q?qeGQLX+hONzfRk/7oOjMyGqKi3/BudWL2sbSmqoQa9m3ygzyIv+Hv71jUdNm?=
 =?us-ascii?Q?UbK/YgNhqJgnn8YRtBHyvIOo+y+BsUWn6iiawzCoQSuct1lU5MnZ0zppAqqd?=
 =?us-ascii?Q?SK6YCMJzL5dgezwgb2bUi6XIaI2va1hvo2g6aR6FF0z3XNy1qD71JGloqAcR?=
 =?us-ascii?Q?oMu76LwguZSDK+rMrafIrMPJrh0TUDUnwBsk2RQBs7WrIVGnMpoix71hGZwE?=
 =?us-ascii?Q?ksNR0cyowavzfzFOwoYoSWAVV47e8R+YskU5HJQXnvXULbnNa8ov2e4m/dv1?=
 =?us-ascii?Q?/b1KSR/s4yi58RGB0L8L0uhh0D2MQYu/D9+E0/Hh+UOOQmLs89afFk81RMbD?=
 =?us-ascii?Q?qUx+X2NZhLGZnZlwqrC3xEPmb8fkZqFzR3+jMGKBe8uwRqar5xIakjeX8dO6?=
 =?us-ascii?Q?EaKaaK0aqej2qaGMmsskG5SqLehraM3BobM4fRwldsaUEkbMTpSQdA5saZff?=
 =?us-ascii?Q?4j1DrE2+4+21QjMnUdX8q8ERW3V2U3fhx0NAZaS6w+qjAhUCrw3Q7ECtf/Vw?=
 =?us-ascii?Q?8yiwJpQz+mMjMCv+q9UbjB1VDAKfmSLa1pcTBnmwr9vP+2vI201BNFm0xhaX?=
 =?us-ascii?Q?+PzdB225UrHJi1JGQM61ggldxyu25UksZ+kgGYFPKSIseN66bosP2uziNizS?=
 =?us-ascii?Q?QZHMTIx63XCVeVk86/o/EIsEMXqKpYPoEhjcape3FnCENaMi2EctEhjMtwRs?=
 =?us-ascii?Q?UDxFp/aXG35eAehh1qc4JH/UNuIpTyS0GlupEpaBp0SRc+6yTkbDXYJvJkYg?=
 =?us-ascii?Q?B3TYUkbUBoEF1Yu1lGn4f9wTg8G2nyoBlShsjDm4YhLItCjv2IYZbDfoxHqO?=
 =?us-ascii?Q?+y8YrYZmyEVg1FCQEFc2R5u2FzkRdKnehub1QgYuuqb85p8gwmh57baD7rjh?=
 =?us-ascii?Q?dxPiTRJBh5kk40LVwLk2BPVsg6mSfl1pDI+Dukt/hU0BRtfKD+ZMs3ITQGqy?=
 =?us-ascii?Q?fx7k96cMxhT+wL3C2WMdaL803KqvsXu0e4P+LAuMcXAT/BGALIEtK3aHQy9j?=
 =?us-ascii?Q?NewzBRkFQO4QiWbOhd7jdrc887BJO+Rk4ByRPBb0ETYfiBq2Mu4j6QwWFCOC?=
 =?us-ascii?Q?1zDuloUebFl1a81OAvd0D65bg5pgSitmjsp3xJ5WXYSWiqVY4FFjYGKZ5fKn?=
 =?us-ascii?Q?Th25TIb1zmoyuxuD0HMmLYA/fywkitV8sdcHNWx36yMryDbQrDFbixElnzci?=
 =?us-ascii?Q?VEVOdARrCmPt3P4y9GeBZu7YZfIAFyOtPV8GfRG6AMop7EFPXLSBddOp/VEo?=
 =?us-ascii?Q?F5irwKA1kqb+sgNBj0jsavx/WpVzwFVS9YuVBLxko8cIDvzW0Augt4Px0w2t?=
 =?us-ascii?Q?Z3ZFRi/1cF3EEZSoi5aUJWOhQMjZiaT4N/YLuiYIEz4wMv0kPmw5OEjUoOWx?=
 =?us-ascii?Q?i9tNlMmlSyBVPYyxHJ3TB75/GyKu5lWHO7dViQF/X7EL0P1/6THRIgp4VLzr?=
 =?us-ascii?Q?1khWW7sWU4KYbJ8YMFhkJXqZhTr5fyc7WRSXJUA7Dzp3b30DAxPvCUrR02yl?=
 =?us-ascii?Q?Av2lTZKUQj63tJUfe1Y0dfuf/EEiHxFslgAGZynrn5Y04UXfU0L6665HFKHM?=
 =?us-ascii?Q?BvFJAd+i1hrN0PJNFU0TqNQxfdzF1ZHKS5Pp2WNs3pkNd1TrBneOomddf5cT?=
 =?us-ascii?Q?xBHW9r30W/SXqn3Tgm+Rug/Edfbi+b0ZmKR4+2oB4c9vCtNXooRA?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ac231b21-44b9-414f-77de-08df5793c172
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 14:33:42.9646
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TbMGc86SyLH1BMv5ZZKTwcZ9M88QPQsjSmBIg5QBjjE84BPyEqlzzqzs8+A9koTUj1Ws2P9iYr3vSfSxxjErUGFD52VHjVQwXPC2ea0N5X7xItzc+IsW1pBtDKduxj/u
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB659109
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_063348_963369_58D6BB0B 
X-CRM114-Status: GOOD (  19.46  )
X-Spam-Score: 0.0 (/)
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

On Fri, Dec 11, 2026 at 09:26:51PM +0800, Yuanfu Xie wrote:
> [You don't often get email from yuanfuxie@stu.pku.edu.cn. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> sf_pdma_probe() requests the done and error interrupts before
> sf_pdma_setup_chans() initializes chan->regs, the spinlocks and the
> tasklets, and before PDMA_CTRL is cleared. A pending interrupt left
> by firmware or a previous user fires as soon as the IRQ is enabled,
> and sf_pdma_done_isr()/sf_pdma_err_isr() dereference a NULL
> regs->ctrl.
>
> Initialize the channels first, then register the interrupt handlers.
>
> The crash seen when the interrupt arrives during the window:
>
>  BUG: kernel NULL pointer dereference, address: 0000000000000000
>  RIP: 0010:sf_pdma_done_isr+0x38/0x100 [sf_pdma]
>  Call Trace:
>   <IRQ>
>   sf_pdma_done_isr+0x38/0x100 [sf_pdma]
>   __handle_irq_event_percpu+0x115/0x430
>   handle_irq_event+0x59/0xc0
>   handle_simple_irq+0xdf/0x100
>
> Fixes: 6973886ad58e ("dmaengine: sf-pdma: add platform DMA support for HiFive Unleashed A00")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/sf-pdma/sf-pdma.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> Tested on a v7.3 kernel (x86_64, KASAN + LOCKDEP) with the unmodified
> driver bound to a stub platform device and a memmap register page.
> Injecting the done interrupt right after devm_request_irq() crashes in
> sf_pdma_done_isr() on the NULL regs->ctrl (4/4 runs); with this change
> applied the same PoC produces no warning, because the controller is
> quiesced before the handler is registered. Both the unmodified and the
> patched module build with W=1 without new warnings; checkpatch
> --strict is clean.
>
> diff --git a/drivers/dma/sf-pdma/sf-pdma.c b/drivers/dma/sf-pdma/sf-pdma.c
> index 4770ec3470cb..bb98a6388b3e 100644
> --- a/drivers/dma/sf-pdma/sf-pdma.c
> +++ b/drivers/dma/sf-pdma/sf-pdma.c
> @@ -531,12 +531,12 @@ static int sf_pdma_probe(struct platform_device *pdev)
>         if (IS_ERR(pdma->membase))
>                 return PTR_ERR(pdma->membase);
>
> +       sf_pdma_setup_chans(pdma);
> +
>         ret = sf_pdma_irq_init(pdev, pdma);
>         if (ret)
>                 return ret;
>
> -       sf_pdma_setup_chans(pdma);
> -
>         pdma->dma_dev.dev = &pdev->dev;
>
>         /* Setup capability */

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
