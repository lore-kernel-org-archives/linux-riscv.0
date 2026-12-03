Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B809B606A322
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 09:44:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AnwAfTbP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UYuhNXbR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:From:
	References:To:Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description
	:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=slHy5SUsonzoTHzj55q2dOe+4oPp4VnerHX8GFzbwuM=; b=AnwAfTbPzqWbotuNYthH6tDiDp
	vb1s+/phUNVkQLz14Tge00V7RUQvMyMPQGtnaxqNXSjV4f0EcA9sfkcbLRuSY+x3khkVWYsWEGv6m
	lnMxecsWOuSJTWlqjlNT1XAFXvJ+Q16JgKWduVwg2beqRoLczN6Zi4kuKEHvOKNVATFU/y7HrBBij
	r3ZSlQ+TOSBsZ6YMgujt+AThsykJ4253X4c6ahbgtLG8nu+VRn9R88yJHwyOUQypCDcYE/M4/nt5V
	WyshsCGuxmA10hHWKZWB+yIltrWSNcW4Z2TXRDtax0oyAsvz8fvlXlAyePejsnSFa3DLcsCYZKum1
	xYpar+fw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ3MJ-0000000E21l-2UqG;
	Thu, 03 Dec 2026 09:44:11 +0000
Received: from mgamail.intel.com ([192.198.163.7])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ3MG-0000000E21Q-1Et8
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 09:44:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796291048; x=1827827048;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=f1q8blF4k5krojN2o9eXda6+8eU3vAkZaTyqjfoLTrI=;
  b=UYuhNXbR1s5yD3alw7qw73GOst6Os3pNFzdaoXyxkLvz40JOwyU4dWJG
   MMKZoUiCRXOMkgFW0lB2l58QN3K31aWazddtVbTqWvn82deIOqUhxbkBD
   ngB/aKh9tCye6v1TtrbHkvsjW+M389iyD6RUnZFbUVm/rVWsR3oDYK8T+
   MKyoUpSjTgOn+aCzl6H3/7Udb3i4iaV6cARQf2gZMKiB+Ee4tQYNPZ+IU
   523xaErkQFP1I6Rjb0uxCL01JlDLzSjRJkzlZpThvFOn2gCXYuLm1kqX/
   yuQAgCx82LKRAgwPBwwWtC9Hq+U/Z2JqVCjBmE6Ud93RsS071syCE65j5
   g==;
X-CSE-ConnectionGUID: gC3FU70LQrmQNrHpfAhfGw==
X-CSE-MsgGUID: kcYnr71mRYKV5FaHpOla5g==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5094388"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5094388"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 01:44:07 -0800
X-CSE-ConnectionGUID: SFvTfFf8Tw25hjVhfmLiVA==
X-CSE-MsgGUID: bBQqXJ8iTwO1CUFzBdH3Sg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13974438"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 01:44:08 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 01:44:06 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 01:44:06 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.46) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 01:44:06 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Rfla8tM9pKA4tVHmxzezCtjQaUjv92Qjjc49t50mp19f+ExVdU4jjMwjwubM/bZOzoMhrqfb2s7QD+kD2Lby3G4arsOHZo3+lKQFWEH+F/S23A0s7kvpVTiCiJvDTsTwFQ23g/RUt2k2jzA77sdz6/sC3Hk6gWbQ9wEbaKxgTL4TU+5gaGLddxeEiGSJPmxhwLmRk29kZyqrh/N4Huq/sUHdrpCW++kumrlSVEk705UtX/StRZ3lbzc/3LRzu6RXVBfB/1oZxlc+GNlVhzCfy5YQS7TXx8AhWikyx5Zlh+maLi+T62jRqVsFotGf59HUk/QBWAdSJBhiikMECkXauw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=f1q8blF4k5krojN2o9eXda6+8eU3vAkZaTyqjfoLTrI=;
 b=vCgkMw/RGiuv5B6Bvk8zl8EQYQ8BkuMDKCi9kwLPZkr/WvL/hwXOu7E4LUbs8aofWxtZz62CioQjXzc6XwuGuq+eCY2KnZ2+mm/8aGLVyTfO0c8u7sHUDe3/BkdRWDZmo3w0GSeZ0Ikopad+mleGRV3UTzJoIQRUgvJubRC+RuyDSg/bPuLuDlpVZ7B6ZyqjRfKsN0n4XSEnJF9S3OlV/9Z0GRE5itdB4M1sLSkWjReFKyuzYdoP/JisHNXwnPVjZX0wRUxIIf/rgQwkzu3QxRKgIH8Gv2/7+x/hNCtF6it6A/6ZOcrmdTut1MeRcedtPCY8ftoV75liMe9hhBjjag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by IA1PR11MB6146.namprd11.prod.outlook.com (2603:10b6:208:3ee::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 09:44:02 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%2]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 09:44:02 +0000
Message-ID: <4b964730-4e75-47c9-b635-ff4ab133ab72@intel.com>
Date: Thu, 3 Dec 2026 11:43:55 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND v2 1/8] mmc: sdhci-of-k1: No pinctrl state
 switching
To: Yixun Lan <dlan@kernel.org>, Ulf Hansson <ulfh@kernel.org>
References: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
 <20261201-07-k3-sdhci-fix-v2-1-6645f4fe6eb1@kernel.org>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <20261201-07-k3-sdhci-fix-v2-1-6645f4fe6eb1@kernel.org>
X-ClientProxiedBy: DUZPR01CA0232.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b4::6) To IA1PR11MB7198.namprd11.prod.outlook.com
 (2603:10b6:208:419::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|IA1PR11MB6146:EE_
X-MS-Office365-Filtering-Correlation-Id: 6172ed6f-a48e-4cbd-249b-08df5121f680
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|10067099003|56012099006|261021121427099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: XPOu5EHHC7wt0swZwK62rTe8vNt8h2SB455X7n+wq0F14wtQKIsKXrU/5vqmh1deKV8Tmes5UAIO+5c9eponRksE5apzYwNZ7Ff910mY6howl76Tm0YzZMSeiHAKzw6k7gO6B96DCWPWxZn56JizeEdG5Cjd1eOWIGTGHItN2l70byDsvmwGy/yNba05Vk4cnjwtOt7c5fOhqdjzmHZJTAeUjd5H7SoudVwS+wJ1AAZaptFdt1D5hjtG69PJGXi1Kv1O5G9d0xBbf/Xi/EaSr+0qp/Pg9e4zbrD+MBXJFI/GXEWfT05NH58a8s1D/BUMCt/0ic8AmVOr1SyHWM38CY2uDTvCdfHl1JdHCrBR7hiu79Ejy53UX+Z4vlERT0WUylMgEhY1TSouVzEFMuF9SSdsADURbg8kAGRaQJDnG4xsMNN5wXnyEYeX/QytrVMSNL0wR1i0Wc0wA6MwHgdWKy6iBEfrTlEzJjGjjFL1nZW9eExYS8oZO3ZNZwmWXsCwp+uf3VgvOLQJwqwAhoyrikrxU1QBe7PMa/xoyVSXRF5vLbm4vqSR8Lriqs0mGq14E/hqd5dJXvt8jMR6LA8OKTxuQhsgkS7awt81USFrRT0vIV9/60op4ZbkzL8dWkPKNIMsVxhLa7d8nfl2gyOAIpC9f7esNh19gXrqfGuNf2w=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UGNQZXY3L0wyTVZJaTlFaWxOSzVwUnRBZnp1VTFPbjJuYm5mU010U0laVUYw?=
 =?utf-8?B?dEM4UnNXOUptM2JhclgyaGR3cGdZR3VhQnpURjZmb2hQWndXN29veFRtVG1a?=
 =?utf-8?B?Y0FYemNNV3JpeVhUTXM0U1ZOMDV1b28vb2FabTFXN0o1V1dXamNGYWZBRklN?=
 =?utf-8?B?UnQ1dFhWd2k3M1p2UEUyTzIzYVphNURVWE5TbkRaM0hJY0REUTZEc2tZd3I1?=
 =?utf-8?B?V3FRbHdWMjVJQU82S1AxalVuZnZ1OFpVMkszNXprWktaUHJvcDJOR1E4MGI3?=
 =?utf-8?B?Y1ZCdEY4VWFSWFZwd1NKUzhaWVhpb3IxeFBsVEw4K1E1RXgxYW1sYWg0K25R?=
 =?utf-8?B?eXZnM3VDWjZKYVo1cmhLRU91ejVuaTBjOENnenRvbUtiMERtWFQ1cDVBamRx?=
 =?utf-8?B?RWdHSWJ3OEtvUENMLzJyb3hqTStMaHM5UlU3Q0wySHlTNWQ0c1FvQWZsblVz?=
 =?utf-8?B?dDJIVTFWTHhjZUxOZHBuRnRNUDZHVC9YL2hoa040TmpSRlpFZ09yRVZtMGxq?=
 =?utf-8?B?MFJVdzJOMG9sdGFOUE9xeVkwVGs5TENnS2k0bGRaODlMVEdNVXFuNjk5OWtZ?=
 =?utf-8?B?SWpxVUFMYW5QRFFkdFdMNkRUUFNEcUUvZ09LaHFOSHFTL1Z0QTVzV00xc3kv?=
 =?utf-8?B?VndoOGNpMlpyZ3pNY2V0NmluSml3YStKczVCRE9uL1N2RHNMZGQxaWVIdWFT?=
 =?utf-8?B?L3B0citjblBYS210T09reHNjVWlSU1M1UVdtODJJUjFacCtWelpZZzhUODNZ?=
 =?utf-8?B?K0Y1VFp6ZnlNa05GT2hLOVc3SmtBMmtMN3E3cXF4cGdIS3Q5cVFRd2YyNFVi?=
 =?utf-8?B?TjYzaTZyRmJYN2d1SVZaMzl6RWExUEU0QU9ENkQxNmN1OGRibithaGNrTXZ6?=
 =?utf-8?B?TlpMbDVkWmFVWTYzSUVha0VRTzFaMi9qUjRBdTc0ZWRjcy9TUEdsNkxUTytB?=
 =?utf-8?B?ZzhjQ0VHSE5LeFltNitmTFNRUE5CWDJzcmdaSGlpM25JK2h3dGNBM0Nqamp3?=
 =?utf-8?B?MDZyVDBmRzdHK1F0WU91b2MzelJSQm9XNmt5ODh6bW1HVEV4NmFPUmoxdmVX?=
 =?utf-8?B?eHMxSndtcTRqTjRBSE1ZYUJ0eUZUcTlxeGZjM0trdFZJR3M5V1RlT0FCY1ho?=
 =?utf-8?B?aEtzdW4weE13VURVajc3QkN4bStKc01VUC9YYjNqOXhFUUFSSEtQV2lUTVhu?=
 =?utf-8?B?K0c5ejB4NnU2aHRMbDFhSjFOa0Y5eUVxQlp2V1Z4em51TEFqZkhlYkFGRXJZ?=
 =?utf-8?B?NEhhMlkvaEdGaW1Ld0FPbDNEeXZxVWlFQzZBUjBkWTVzdDZlaHpHWjh6UkxC?=
 =?utf-8?B?cUpkOEZkTVpPaWNnbkQ0SzZFbEtxRVBaelNKMlJGaVpGZWZpakFXMlljekhk?=
 =?utf-8?B?WmhkVDhWbHNHNk9NeEJwOFRjeWVnT1lYK3RENWZoUzFYRS9BbFdOYy9HdFRH?=
 =?utf-8?B?WHdYdjV5dGk3Rm9XZ0l1a2t4bGZZYVYwaVRXU3g0SElqM0Z3Njd5U2M2WXdl?=
 =?utf-8?B?UHJqTUxycWg2Z3BzK3BseUVkUlhsTm5kcHlldGw3UWl0c3NKM1NjVWxEUUZG?=
 =?utf-8?B?WEltRE5LWEtPT1JNMG9WSEZucWw1Vzl2bURiSHgrRnpkcms2SUFEdktGbmtI?=
 =?utf-8?B?S0F5aTNJN0ZPTmNJT1N4QmVCU3owTHFGUjRuQ3g4QUd0dlp6dHNjRmh4Mi92?=
 =?utf-8?B?VkVwQzZNRWlycjBMZCszYytiZHVCbXhMeW5sMHhDZnZTcldvRjErUmxlT1gr?=
 =?utf-8?B?ditBMHhHdExEUVo5a2JBTzU4T1g0c05YanFDNk1mZGM0WEhuVmRkczNOTVpO?=
 =?utf-8?B?cjVjK0tub3VNMHV0Nmp1OXordGc1eUtPcE1RQVdEamY5Qm9TRFFoVEYyQzRw?=
 =?utf-8?B?MnRPMmMvVnJSRnRsL2dvcVV1SjV0WWNseFpNZXhBa2tpc2hVclZsMkZtTmRw?=
 =?utf-8?B?OTNPOFdQY2hURmFCdE5oNzl2R1FhMkhEZCtXUVk3MnJpTUhNNUxSTG9qR25T?=
 =?utf-8?B?RnRwVUdic0lYYkpFNFU0WmlFN3E3NU5vTUJQeGp4LzVudHlPbE9jeFFKaXla?=
 =?utf-8?B?VXJjRE1na1duZytrbDdvRHd0OHRzbERGYW1sKzFZR3c2LzhvM2xabldHSEVF?=
 =?utf-8?B?ZktSb2UreE02N01FVThJbU5HWlp5YVpybk1qY1h5ZVVpbnJicjZYL3p6cktB?=
 =?utf-8?B?TE9JNkRJSWExMmRJanM3Sk9GQkdPVTNoRUVIMXRWNzYxWElFTzBJdGlZZnUw?=
 =?utf-8?B?WXd3SkJ0aHc1WmxTSVFzY2lIREk0byt6L281aU14VkNGekIxQnRpQjVUeWl1?=
 =?utf-8?B?QmNFT21IMnZFaWE2OXpyWENhWG1WNlBBbU1sRzUxam9nUEZNMS9SSTdWZm1s?=
 =?utf-8?Q?mEbG5CL8ahMWdU0g=3D?=
X-Exchange-RoutingPolicyChecked: llA9R7rCagPIaxnoIa9c9uuvbs423m/ZWj1r0WoGiGPZVlDjAvnPZwE5ini/yiEfDLXbFXr7RFSG1U3uqzxIerp8t8CXZC36lLcsf9qD7ZJ9Hg1KyuYYqIi7tt9JFe69kfuaaXtCJVcte1BsKmXXQ3cwQb3J9irljPMBe7b1qvpQIGnSVuAVi4Uqne0Iy5+AFrYkax9Z0HVQMNM0isJvTRPBZ517abxqqeJPLiC5tbF2dCLyZveHP08e6Tkj/vFCpVIs1k0CjMaAI9JC6xZvY4rLJYz2gBVonlFptn7hXfQ+p6SEHCDAbnBLG+4r2YwQfbqOKUOK3noIg6zXS56HcA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6172ed6f-a48e-4cbd-249b-08df5121f680
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 09:44:02.3262
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XDn07Edz04Xeywl36nMrLgKHXCfvA2hLzrrjDdF1iVp1hiBnz9xydT7rbYPCrLcNaX/nlsywRVH3abb5e96r+g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB6146
X-OriginatorOrg: intel.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_014408_378163_F3953DD1 
X-CRM114-Status: GOOD (  14.17  )
X-Spam-Score: -4.4 (----)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Cc: Trevor Gamblin <tgamblin@baylibre.com>, Hung-Chun Tseng <alan.tseng.cs@gmail.com>, linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org, Vincent
 Legoll <legoll@online.fr>, Long Wan <long.wan@linux.spacemit.com>, Troy Mitchell <troy.mitchell@linux.spacemit.com>, linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, Iker Pedrosa <ikerpedrosam@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 01/12/2026 12:54, Yixun Lan wrote:
> From: Long Wan <long.wan@linux.spacemit.com>
> 
> No need to switch pinctrl state if the SDHCI controller only support 1.8v
> IO voltage which DT will only provide a "default" pinctrl state, otherwise
> function pinctrl_select_state() will trigger a NULL pointer error.
> 
> Fixes: 00a97fc57c09 ("mmc: sdhci-of-k1: add regulator and pinctrl voltage switching support")
> Signed-off-by: Long Wan <long.wan@linux.spacemit.com>
> Signed-off-by: Yixun Lan <dlan@kernel.org>

Acked-by: Adrian Hunter <adrian.hunter@intel.com>

> ---
>  drivers/mmc/host/sdhci-of-k1.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/mmc/host/sdhci-of-k1.c b/drivers/mmc/host/sdhci-of-k1.c
> index 37b0911e7cf2..9596d79fa97f 100644
> --- a/drivers/mmc/host/sdhci-of-k1.c
> +++ b/drivers/mmc/host/sdhci-of-k1.c
> @@ -407,8 +407,12 @@ static int spacemit_sdhci_start_signal_voltage_switch(struct mmc_host *mmc,
>  	if (ret)
>  		return ret;
>  
> +	/* No pinctrl */
>  	if (!sdhst->pinctrl)
>  		return 0;
> +	/* No "uhs" state */
> +	if (!sdhst->pinctrl_uhs)
> +		return 0;
>  
>  	/* Select appropriate pinctrl state based on signal voltage */
>  	switch (ios->signal_voltage) {
> 


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
