Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A2B5606A33C
	for <linux-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 15:25:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pTQn5gvT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=axTjhNmH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=BPVCCDjk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RU6q09SARHl1oDA9sTw/r5m6ipEjhUxoRZ1oYBHi9ac=; b=pTQn5gvTwdJfHVKWcIyA/zpEma
	W/Uss85Aitile70adWehBnoX4Zrp7G40Nk/IrnGzWfTCA4jUt7Odkt8XpjuUNchZCUfMG+0vdpFBe
	3SEIleAit8aFTBcfNP4Me154dhm8KkRqIaV+XYOfPJg02cCDnDmC3UaEBexYcxr01OPSG4gYBd6xu
	rdyHy3IBLQl94OMYNjGWFh1j+CiJS5YXOkMIzU4i3e221iGpPbYX2QhSZvZVJUoocFHdUlnhRpVqT
	u7MI+NQKlbUFLnOh5gv4tnQcj2dAF8l0e/ZJA798ZQV8Qc+IaPmkSM7TCgMQ6KXDxCxME5v2y/Ibt
	7uXhy4eg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1js-0000000AwKa-387u;
	Tue, 22 Dec 2026 15:25:20 +0000
Received: from mx0a-00128a01.pphosted.com ([148.163.135.77])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1jp-0000000AwKA-3LxE
	for linux-riscv@lists.infradead.org;
	Tue, 22 Dec 2026 15:25:19 +0000
Received: from pps.filterd (m0167088.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMENYLF046476;
	Tue, 22 Dec 2026 10:25:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=sRQZpMxCVpFUbPg4pjVYza1bZHroK5ga701P2lfdhU4=; b=axTjhNm
	HYipQfDPB7LC6/DNRfouAmKXJpZKORY2thvOydnuOwfbzgzA2OrArknsuMZPuyWU
	mDbd8hHNQRvxt5ChvFgzcrjJLvfPbDnItn4M4BHYS2eEf/EMn6mb1rZdKbtQFA2f
	FCpGpItbYEehygh5/Np96MqJK0Fn2rSo9lfeFa/ePAp5HuXg4oXxtCNQSazpfpc/
	c/kLU64cg9jGuLv25bWVEK14p5P8DffVKVjfcfHC1eiAmzzXrCjYnx4gC57ldJSs
	DhSCU8HLA+kY+UmjeO1jL2bmF/9EOhXkps5EPF7Ggsk9Ska+Grd+gMkNbdeLdgs5
	/H2UYtFc7bWCgIQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=sRQZp
	MxCVpFUbPg4pjVYza1bZHroK5ga701P2lfdhU4=; b=BPVCCDjkzQovt3dSK+iv3
	VIugy30JmkSJ6WB2o56+Yr27Zd8kl6XyGfggqB2nw/2f3vl3k3UdzbXJQVORgWip
	z/R+0XXlfbZ3+DLwEWbH1KO7vn74rpR4VHlcnR8snlHtOSvpDj0cITM7YVTpBpnR
	19WhUNkWu6DkzAa7PHtenTsS+TGOkwnjulcYomzhygbYMCiYQ2D7pDhuG4Kb0yyp
	6aIj6sAAGySgIC2CM4GT/+yz+Gv8Zz6xKnG/U+JY6pjrQwcbqBSMCKPanem0xpO5
	ilFvR0VlZuWGywO4+ubBAMdk7q8Q2sd9QmtzEkHCQ68seHR8+OXOPZ1wHp2m1yC/
	w==
Received: from dm5pr21cu001.outbound.protection.outlook.com (mail-centralusazon11011004.outbound.protection.outlook.com [52.101.62.4])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jpy3mfqqs-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 10:25:06 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=C+vpYEtTdPM3KO/+3MvFxv6v0r6NGEKadwoSoO4ihGb4hHE9rOuU1zwjBNsk2PAd0inqETV26bnxgS8oPDE/1vkD0BgQwSb6T/yh2JmTVVWGYli3JlL+G7URtt817twUvqui4rLrXO7Cvabpj6h8bub0gCeRzjH8BxXgypc06bSDszEKx3sWUPnwyCSymphgPFDlaG4Cj95804V8RlRQZ1w9YjXOCKH3uR2IL/m+adzpoKTyZ2080STGYNG+f1H6sGuz7tgfhSteQQ7Msqwhszqf+7o3ZJX9865GL5nTA0/UHgCpOQBMmEspqaFoRTfE3RA6ptKOLkoGvq57pOK6ng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sRQZpMxCVpFUbPg4pjVYza1bZHroK5ga701P2lfdhU4=;
 b=ia+Y8p5bXuc4iqPE48WIiRzSGsD3BtAbzr4vs3jMroO7b8RobxphiXHKE2fVxq0qe39stLU68LDJHnvfpI48/638HTL6Ugoao8YQTMftAfrEDPwowbC7UEgiY8d8gfEN86pgYYeK8yy5nkWl/muZQZ97zIu5X5iT+9nyiu+GzApOfJj+f6Z4GZy45M/LtE/HXLGRNJE4bUCtMjCis+HnMx7UJ5LDY4eRby6bIMAl6Cj6sZ0eLWwpph2rNvrBK0N4+B9izGWhsS/TizXN4IdXxmOSpnQoxcPg1z4EMGo6FW5MVhxMSmPywYUPps+NUVRduaYJbj1/60dsn6Fw8lB1qQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by MN2PR03MB5054.namprd03.prod.outlook.com (2603:10b6:208:1ac::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 15:24:18 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 15:24:18 +0000
Date: Tue, 22 Dec 2026 15:24:13 +0000
From: =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>
To: =?UTF-8?B?QWx2aW4gxaBpcHJhZ2E=?= <alvin.sipraga@analog.com>
Cc: Damien Le Moal <dlemoal@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Palmer Dabbelt <palmerdabbelt@google.com>,
        Damien Le Moal <damien.lemoal@wdc.com>, alvin@pqrs.dk,
        linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org
Subject: Re: [PATCH] reset: k210: fix assert of resets with a nonzero ID
Message-ID: <20261222152413.782285ae786413f6@analog.com>
In-Reply-To: <20261221-k210-bit-fix-v1-1-914548dbd810@analog.com>
References: <20261221-k210-bit-fix-v1-1-914548dbd810@analog.com>
X-ClientProxiedBy: MA4P292CA0007.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:2d::12) To SJ0PR03MB5469.namprd03.prod.outlook.com
 (2603:10b6:a03:28a::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|MN2PR03MB5054:EE_
X-MS-Office365-Filtering-Correlation-Id: 99afb2dc-a1d9-4fa3-7137-08df603fa517
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|10070799003|366016|23010399003|1800799024|376014|56012099006|11063799006|5023799004|22082099003|18002099003|260925021911599003|260925022911599003|260925021311599003|261009223027099003|261026121527099003|261021123027099003|261102123227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: nOf4E2pBEc+nA4seQGqjAtnJriBG30aTEz6zuPdPsWpYCj93dWoVlaftjQQxAHdRSUY15FypO+1vubo09sqBT+xS0BSdnxdc2Y3tvAtlKYU5/ZMD4/cruHyubPwtvMFRbKBIveaVwZk5tu5EPeqHnDnjOFv6mycyZIDE04nJM2udKRLlDmSL+drRC/Bbh0g1xB3jdcBQCvJjUwH1pf10DBUdyBafxgY7qHLDVoI0p2oh1xUhNQ4B83kRAoEBh6IVDS8RXmaH/ev00tCHdeNgLbchwOHhyW/QlMSv2oZo1tDHrT6icM3vsAHEd603IaivNcU+b1nj+ZmLDjZgV22N16jZB+0KWx5THcHkh8oA1z0oMj/qFqDE6mKihHZlGUARwud/WFBJsKNyit1Zz6VaXRmNnQeymvQXKXCSrj76OSDpKLeshNntZgJsIG8x+7e3fAjwxLgSBt7OS/b/PBawW7m810T1ARpOeaXTZjJ5SXiVE50tKgivhc4Pf804omnSmCbChrQlz4mWuc39Wp4Vo5E1ODxLhjNDP4hdkf53B/k8E5w+AO5nbMr6h2WLQaMSsj330+dMQFfLnlncRqjQTicVWvVQEPvqYVsejtihaS9GbEv52HKr6vF7W7zw7noZjWkC+CA0jvQvhr4tMapbUdwsdgfTT/JXBhHI/0nJYWM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(366016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(5023799004)(22082099003)(18002099003)(260925021911599003)(260925022911599003)(260925021311599003)(261009223027099003)(261026121527099003)(261021123027099003)(261102123227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MzE4VU9tcDBESXdEb200YncxTjRNMG9senRSNXFOVFgrek1LbldRMEZnNkdt?=
 =?utf-8?B?MDB3NEkxV0ltNm1VUERtZ2dmbml5Z0FNMndaSkRLQnVaYjIwaDFiOFh0Sllj?=
 =?utf-8?B?NVZDc0NoWWx5REJGcGladkt0YmVyem84RjU4TXBxL05BVVdZRGNCbERkNHVW?=
 =?utf-8?B?WFRsbDl0Ujg0RzFmZW9wdS9nVU14dS9aQWlXZmRwTjdUcTlUbWFuNkZCcUQ4?=
 =?utf-8?B?YzZLR29RVVVjSUROaXRJZ0g0MzRDcytoRHh1K3BKeXQwSXFjUGpxSkNCR05Q?=
 =?utf-8?B?RHkrQnVLa1RoZzBobkk3ZXloSkJnQWUzeW4rcTZIT0pyQjlqVDFkeWptaHpB?=
 =?utf-8?B?RHBRWi9HeE83OGszdkUzSDYyNjRpZlFxeVBrcGFlcTJKS0NvMXlCTFl5Z1pH?=
 =?utf-8?B?L0JueHZpNTBBQjJkZGwyV3BuNmdZQSt4Mjh1QUFPdXZpSU1jYTNzNnppM3l2?=
 =?utf-8?B?SGt6OGJGYklmd0FzOVJRUWZjQ2k2d2swcklZMjFwemlUWmU1V1AyOUYvaVlZ?=
 =?utf-8?B?NHByYTBoNGdTcnJGUnZTTERRcDdiSU9IZE5oeTFsc0VGVEJORElOK3BpV1V6?=
 =?utf-8?B?WjdldXhIcWZ3a1cwQVo2SVl0L3R3SDlGbnZMWWNZanVqNloxc2lMb2tpd0Vp?=
 =?utf-8?B?eElhVnZlc0RvcjdMZ0ZvVENRZTlhMk1SV1NKTCs5dFplVVozMTFqVFlneE5y?=
 =?utf-8?B?eUV0QzdndzhWUkVlb3pGZ3N6UGxIWVk1QXYyZy9TSnBjeUdtdHhsVExiWjJO?=
 =?utf-8?B?NVU4Zmt1OEZrckVJNUtQbXFFK253MjBhNGpUVHBONGREaFlpNG9PY0ZidGpy?=
 =?utf-8?B?bDIvM3ZZYW9CSmlrb3BUWStnZURtNDlKY3I0YkF2c01uNzJPS1RXYkNycnNC?=
 =?utf-8?B?WEt0WEo1TWRyN0ltTDhzQ1lBcEdrOVpRcjlLcWQxaGt1K2VXdTN3WWZZZSto?=
 =?utf-8?B?YnBUYzRqQ1B1UkFHVjIvbXk0OVZOaEltTHJYYVZKcFBNM0F1S09HME43c0dO?=
 =?utf-8?B?SjMvRE13UVRwSG9TRWc4WlByV1hDS2xtcENOMVBpU3FHU25Ja3JsT3pEWU9I?=
 =?utf-8?B?NmZmSUN1S0Fsck15TU5LZHF6ejhuZDlzYVY2KzlpeUtuZS9FVm13ZVdrSzBQ?=
 =?utf-8?B?OVp3RWdhRitGUUIwOUpSdCtjM1RvdXVTeGhWQzd5QVp6WVdmS2dhak9zblN5?=
 =?utf-8?B?NVh4ZzE5TGRheXd0ZUlYb3JhVGo3eHBySG16aGZ3Z2VqWlRCWmppaEk5cG1G?=
 =?utf-8?B?bzBoRjFHeXdvbUoxNmxXR1MxNXZLMVU2VmxoVW5qc21vZDJCcjFvNzlaYitN?=
 =?utf-8?B?eE5TTndKY0tjeExEK2RhWjhXUzY4SVRCUUtoa0VFelBUK2VsUVl6NVBVYTQ1?=
 =?utf-8?B?anJTdnpWdDFua2c2cmQyNU9pTy9pQndIdFZsM0xvZ2xXcXc5WTVlM3p0amNR?=
 =?utf-8?B?cVhKaGxsN25vY2t2aDlDNndEMUpQcWFEeHJYOWdMOVlFUk11VHhGNzlIN2oz?=
 =?utf-8?B?KzAwSElpVGJOeG1JVkN5UDJ0VUkyaEMwTnJ2L1JMbTBrZ1VnZHVaaVRnYUEx?=
 =?utf-8?B?YVhzRHZ2bzUvTnRaVEVpU1B2alFoSElNZ3RVTUtKdFpTOWt0UkUvUEFkQkd1?=
 =?utf-8?B?VzF1WmpyUFNZeGoyN2QvOFRwWGxmTzU3Q0ZzdVA1S0NLYWRWOGJSQ3F2eXFk?=
 =?utf-8?B?T0xKbXpUWXNGTGNhdEJsRGdnNGJsWXRMNkEwdjl3OWkzaUtXRytNVW43T1V3?=
 =?utf-8?B?czNONEUrN1NDbW5ReE9RRGExYmJKN2xNZUtSbHAyVXM4c0NjY2ZMbCt4bEt0?=
 =?utf-8?B?SzdKQ1pkdXRkTWptUU9CYW1SNldwYWlINXZkQStDODNDU1ZpUUw2VXoxL2sw?=
 =?utf-8?B?OURISld0OFNzMnNOdEV6V2phejA5TUZLdnI4Y0lIcDR5TkxuTENwUkJwNzdH?=
 =?utf-8?B?d3lhWDVBVEdBVnNTcVhJRnVOcGZiZ0wrMUoxY2t2SW9aU3RtRTkremdaMTdY?=
 =?utf-8?B?RHJxMTZ1UVdpV3JWYnlqa1l2V0crUmFybEhxQ0dhMHA4blB4UmhmRVhnMmhh?=
 =?utf-8?B?Z2tQY2dvcTN2UmtXWUJMM3pDRHFhbVFPaENWdGlKNTVUNE9PVDZCRGVSSWJM?=
 =?utf-8?B?MXBHUjl4M3hxZXQ4Z0UxUWZncjRMT2lETEUxTTdONFZvRlZhUzhtam1aeVV2?=
 =?utf-8?B?M3dPSXMwT1lFYmRzRUdzWXB3ZVA1OW9LTkw3UTVSOEFFWUNvdnUweWo5SHg1?=
 =?utf-8?B?YVRVd0ZTMnBkWW4zZTRuaTNGUkM5bnorYWpWVzQvOUlWa0FTNGs2aTZkMDQr?=
 =?utf-8?B?enlFVkJDRXF5UWhsT09QMGpvRTM4cG1zZ3l1NFc4b3RMazcxS2FUSWF6UTdz?=
 =?utf-8?Q?vbHs+T9iNA1njMek1iWbsW+hzkZtkTpJXkShwZJ0YH9LG?=
X-MS-Exchange-AntiSpam-MessageData-1: fLlxC7yPvd6Kjw==
X-Exchange-RoutingPolicyChecked: SjPRGGYWtg9BtiVCEnG1Z6v3g7gwMaQUe6BWULMf+9Q8N/6VvcRa2tbWKpqCsihtAC+tXASRMYvA+gyNqBzsdmWXtuAm04nli2H7skKnB07yTigG9Bi6F1OlHKMKtuu7NGFPvmJtTQo81TfgysOc51/8x+MkDqaBsvHOmwlQB8jZX0p7PzfRZ6nqryubfFoxMrVUlDmJ0k3nd4ekH5+XBWUnIhcC+vuZNArfmujg9XMbVoXduUcjLLTnK0Zjiuv71D8L75X//qspjClsp7B0wKl5kurpQ30CulAXnEGZEO/Sh24gPdMLstjZdsLXur9TfJoHpcts2LmUiVZKwBeIUg==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 99afb2dc-a1d9-4fa3-7137-08df603fa517
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 15:24:18.2509
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hdvbgkzyUc+QRsiBCxD5UPhcb2DXiSxW0IBHcFxcciz0PUvaBOZ1YO62qnmz1ZlDrg6lNO5cvzLCZqVTogAupg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR03MB5054
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NSBTYWx0ZWRfX0L6sAqEM1i7F
 nuyxTp47vg2sKPA/a47VC8De+EEgaOHyIyAop+zXk68kIhTsndcRDZ9SxDqOFoSnK6xcbPqOpAq
 1tEWajssgDSEc7J260LMOODNxIdH/qc2fDTdxEU6JYqP4Q/pvRvnX5aholE0KsEfrmmhBlxWkxC
 uYipsQvjCLGN45F1bjtpTsVLgqnUVY7Mo+zvJQZjigF1ChQngmkNhIZHL0Cek6WPS78GagqIgxC
 do/ybDCwOz+m+M0RpC+nPHVf6PkWqqw+Rqc/xUkYWhuJJegVPu6Pw2esH7XOlGN3tXuQaMHPBsO
 EtI7dVRcMz4Ad4YXGrGNdvPsos7zFQfNZyn5ky/BcQ2ztAGIpUidFTD1hVxprXvBl7kYlUD+2Dz
 YuFpsOrs9DucdNJUbyWyga6T3sD2IXzar7YEb6i9wTVY1s2JSZujX+WpIKc5Qzbl5otSEN9ge+0
 NQd9LLWu6//cJvNuJeQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NSBTYWx0ZWRfX9IN9DaUGLqxq
 oNd3TMZefwAOBgg1/sINhFokqVKxTdbiiP4nU8L9LOhuzHS50Km802lksW5G4QgGNFXST+YK8xu
 SLArnBGoy8IU1xtddRuYQDflaALolWheGrbr894X3p+lvLijgeW+
X-Proofpoint-GUID: 1QGyND4UA25nXz_x20_T_RdMXiNgc-2N
X-Authority-Analysis: v=2.4 cv=e6KT2qp/ c=1 sm=1 tr=0 ts=6b2a9652 cx=c_pps
 a=7APEvFnVlBjFtWv3F9ubqA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=uXIjobp8t2wMuQ0fPvqm:22
 a=gAnH3GRIAAAA:8 a=hFS70yMSibNrOIW5MU0A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: 1QGyND4UA25nXz_x20_T_RdMXiNgc-2N
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1011 impostorscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220045
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_072518_162753_45E8B8B2 
X-CRM114-Status: GOOD (  27.88  )
X-Spam-Score: -2.8 (--)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCAyMSBEZWMgMjAyNiAxNzoxNDowMSArMDEwMCwgQWx2aW4gxaBpcHJhZ2Egd3JvdGU6
Cj4gazIxMF9yc3RfYXNzZXJ0KCkgY2FsbHMgcmVnbWFwX3VwZGF0ZV9iaXRzKCkgb24gSzIxMF9T
WVNDVExfUEVSSV9SRVNFVAo+IHdpdGggbWFzaz1CSVQoaWQpIGFuZCB2YWw9MS4gQnV0IHJlZ21h
cF91cGRhdGVfYml0cygpIG9ubHkgd3JpdGVzIHRoZQo+IHZhbHVlIGJpdHMgdGhhdCBhcmUgc2V0
IGluIHRoZSBtYXNrLCBzbyBmb3IgYW55IElEIG90aGVyIHRoYW4gMCBpdAo+IGNsZWFycyB0aGUg
cmVzZXQgYml0IGluc3RlYWQgb2Ygc2V0dGluZyBpdC4gRm9yIHN1Y2ggSURzLAo+IGsyMTBfcnN0
X2Fzc2VydCgpIGRvZXMgdGhlIHNhbWUgYXMgazIxMF9yc3RfZGVhc3NlcnQoKSBhbmQgbm90aGlu
Zwo+IGFjdHVhbGx5IGdldHMgcmVzZXQuCj4KPiBrMjEwX3JzdF9yZXNldCgpIGNhbGxzIGludG8g
azIxMF9yc3RfYXNzZXJ0KCkgaXRzZWxmLCBzbyB0aGUgbG9naWMgaXMKPiB0aGUgc2FtZSB0aGVy
ZS4KPgo+IEZpeCB0aGlzIGJ5IHVzaW5nIHRoZSBtb3JlIGV4cGxpY2l0IHJlZ21hcF9zZXRfYml0
cygpIHdoaWNoIHdpbGwgc2V0Cj4gb25seSB0aGUgYml0IHNwZWNpZmllZCBpbiB0aGUgbWFzay4g
QW5kIGZvciBiYWxhbmNlLCBjaGFuZ2UKPiBrMjEwX3JzdF9kZWFzc2VydCgpIHRvIHVzZSByZWdt
YXBfY2xlYXJfYml0cygpIGluIHRoZSBzYW1lIG1hbm5lci4KPgo+IEZpeGVzOiA1YTIzMDhkYTlm
NjAgKCJyaXNjdjogQWRkIENhbmFhbiBLZW5kcnl0ZSBLMjEwIHJlc2V0IGNvbnRyb2xsZXIiKQo+
IFNpZ25lZC1vZmYtYnk6IEFsdmluIMWgaXByYWdhIDxhbHZpbi5zaXByYWdhQGFuYWxvZy5jb20+
Cj4gLS0tCj4gQW4gTExNIGZsYWdnZWQgdGhpcyB0byBtZSB3aGlsZSBJIHdhcyBkb2luZyBzb21l
IHVucmVsYXRlZCBhdWRpdGluZyBvZgo+IHJlc2V0IGNvbnRyb2xsZXIgZHJpdmVycy4gVGhlIGZp
eCBzZWVtcyBvYnZpb3VzIHRvIG1lLCBidXQgd2l0aG91dCBhbnkKClllcywgaXQgZG9lcy4uLgoK
QWNrZWQtYnk6IE51bm8gU8OhIDxudW5vLnNhQGFuYWxvZy5jb20+Cgo+IGhhcmR3YXJlIEkgY2Fu
J3QgYWN0dWFsbHkgdGVzdC4KPgo+IElmIHNvbWVib2R5IGhhcyB0aGUgaGFyZHdhcmUgdGhvdWdo
LCB0cnkgdGhpczoKPgo+IDEuIGsyMTAuZHRzaSBoYXMgYSB3YXRjaGRvZyB1c2luZyB0aGlzIHJl
c2V0IGNvbnRyb2xsZXI6Cj4KPiAgICB3ZHQwOiB3YXRjaGRvZ0A1MDQwMDAwMCB7Cj4gICAgCWNv
bXBhdGlibGUgPSAic25wcyxkdy13ZHQiOwo+ICAgIAlyZWcgPSA8MHg1MDQwMDAwMCAweDEwMD47
Cj4gICAgCWludGVycnVwdHMgPSA8MjE+Owo+ICAgIAljbG9ja3MgPSA8JnN5c2NsayBLMjEwX0NM
S19XRFQwPiwKPiAgICAJCSA8JnN5c2NsayBLMjEwX0NMS19BUEIxPjsKPiAgICAJY2xvY2stbmFt
ZXMgPSAidGNsayIsICJwY2xrIjsKPiAgICAJcmVzZXRzID0gPCZzeXNyc3QgSzIxMF9SU1RfV0RU
MD47Cj4gICAgfTsKPgo+ICAgIGFuZCBLMjEwX1JTVF9XRFQgaXMgMjQsIG5vdCAwLgo+Cj4gMi4g
UGVyIGNvbW1pdCAxYmZlODg4OTM4MDggKCJ3YXRjaGRvZzogZHdfd2R0OiBhZGQgc3RvcCB3YXRj
aGRvZwo+ICAgIG9wZXJhdGlvbiIpLCBkd193ZHQuYyBjYW4gb25seSBzdG9wIHRoZSB3YXRjaGRv
ZyBieSByZXNldHRpbmcgaXQsCj4gICAgd2hpY2ggaXQgZG9lcyBsaWtlIHRoaXMgaW4gaXRzIC5z
dG9wIG9wOgo+Cj4gICAgc3RhdGljIGludCBkd193ZHRfc3RvcChzdHJ1Y3Qgd2F0Y2hkb2dfZGV2
aWNlICp3ZGQpCj4gICAgewo+ICAgIAkuLi4KPgo+ICAgIAlyZXNldF9jb250cm9sX2Fzc2VydChk
d193ZHQtPnJzdCk7Cj4gICAgCXJlc2V0X2NvbnRyb2xfZGVhc3NlcnQoZHdfd2R0LT5yc3QpOwo+
Cj4gICAgCXJldHVybiAwOwo+ICAgIH0KPgo+IDMuIFNvIHdpdGhvdXQgdGhpcyBwYXRjaCBJIHRo
aW5rIHlvdSBjYW4gbWFrZSB0aGUgc3lzdGVtIGdldAo+ICAgIGluYWR2ZXJ0ZW50bHkgcmVzZXQg
YnkgdGhlIHdhdGNoZG9nIGV2ZW4gYWZ0ZXIgZGlzYWJsaW5nIGl0IGZyb20KPiAgICB1c2Vyc3Bh
Y2UuIEFuZCB3aXRoIHRoaXMgcGF0Y2ggdGhhdCBzaG91bGQgbm90IGhhcHBlbi4KPgo+IElmIHRo
ZSBhYm92ZSBob2xkcywgSSBndWVzcyB0aGlzIHBhdGNoIGlzIGNvcnJlY3QuIE9yIGlmIHNvbWVi
b2R5IGtub3dzCj4gdGhlIGhhcmR3YXJlIGJldHRlciwgcGVyaGFwcyBhIGRldm1lbSBjaGVjayBp
cyBnb29kIGVub3VnaC4KPiAtLS0KPiAgZHJpdmVycy9yZXNldC9yZXNldC1rMjEwLmMgfCA0ICsr
LS0KPiAgMSBmaWxlIGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKPgo+
IGRpZmYgLS1naXQgYS9kcml2ZXJzL3Jlc2V0L3Jlc2V0LWsyMTAuYyBiL2RyaXZlcnMvcmVzZXQv
cmVzZXQtazIxMC5jCj4gaW5kZXggN2FkNDYyNzExYWY4Li4xYjIyNTM2NTk4NjkgMTAwNjQ0Cj4g
LS0tIGEvZHJpdmVycy9yZXNldC9yZXNldC1rMjEwLmMKPiArKysgYi9kcml2ZXJzL3Jlc2V0L3Jl
c2V0LWsyMTAuYwo+IEBAIC0zMCw3ICszMCw3IEBAIHN0YXRpYyBpbmxpbmUgaW50IGsyMTBfcnN0
X2Fzc2VydChzdHJ1Y3QgcmVzZXRfY29udHJvbGxlcl9kZXYgKnJjZGV2LAo+ICB7Cj4gIAlzdHJ1
Y3QgazIxMF9yc3QgKmtzciA9IHRvX2syMTBfcnN0KHJjZGV2KTsKPiAgCj4gLQlyZXR1cm4gcmVn
bWFwX3VwZGF0ZV9iaXRzKGtzci0+bWFwLCBLMjEwX1NZU0NUTF9QRVJJX1JFU0VULCBCSVQoaWQp
LCAxKTsKPiArCXJldHVybiByZWdtYXBfc2V0X2JpdHMoa3NyLT5tYXAsIEsyMTBfU1lTQ1RMX1BF
UklfUkVTRVQsIEJJVChpZCkpOwo+ICB9Cj4gIAo+ICBzdGF0aWMgaW5saW5lIGludCBrMjEwX3Jz
dF9kZWFzc2VydChzdHJ1Y3QgcmVzZXRfY29udHJvbGxlcl9kZXYgKnJjZGV2LAo+IEBAIC0zOCw3
ICszOCw3IEBAIHN0YXRpYyBpbmxpbmUgaW50IGsyMTBfcnN0X2RlYXNzZXJ0KHN0cnVjdCByZXNl
dF9jb250cm9sbGVyX2RldiAqcmNkZXYsCj4gIHsKPiAgCXN0cnVjdCBrMjEwX3JzdCAqa3NyID0g
dG9fazIxMF9yc3QocmNkZXYpOwo+ICAKPiAtCXJldHVybiByZWdtYXBfdXBkYXRlX2JpdHMoa3Ny
LT5tYXAsIEsyMTBfU1lTQ1RMX1BFUklfUkVTRVQsIEJJVChpZCksIDApOwo+ICsJcmV0dXJuIHJl
Z21hcF9jbGVhcl9iaXRzKGtzci0+bWFwLCBLMjEwX1NZU0NUTF9QRVJJX1JFU0VULCBCSVQoaWQp
KTsKPiAgfQo+ICAKPiAgc3RhdGljIGludCBrMjEwX3JzdF9yZXNldChzdHJ1Y3QgcmVzZXRfY29u
dHJvbGxlcl9kZXYgKnJjZGV2LAo+Cj4gLS0tCj4gYmFzZS1jb21taXQ6IDg3YjY5NzU1Y2ZkMzBm
MDI4ZjhmODgyMmE3ZjFlYTg4MDM2ZjdkODgKPiBjaGFuZ2UtaWQ6IDIwMjYxMjIxLWsyMTAtYml0
LWZpeC0wNDdlNmE0Nzc1OGEKPgo+IEJlc3QgcmVnYXJkcywKPiAtLSAgCj4gQWx2aW4gxaBpcHJh
Z2EgPGFsdmluLnNpcHJhZ2FAYW5hbG9nLmNvbT4KCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGludXgtcmlz
Y3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
