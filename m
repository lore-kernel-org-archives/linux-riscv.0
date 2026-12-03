Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57551606A32C
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 16:41:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=diWPqXCt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Cnly84u2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:From:
	References:To:Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description
	:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OeH9sCmDt82pJ1fcMcLIYtOzCoTVdvNAh4NsBAOPoIk=; b=diWPqXCtfgWacX2oQDEAhJnXYA
	TFjDn47InRKuDyqPS5AKHA4PkWRk6vdp+d3ODRFgmZFFGPuDEZIgf0LBz3yjwVArhvDhzdnc+aJfO
	TgnZgdvC4WFXo88/0x4yd7p7YH9gLQYWc5dhEReBQPCrh7R7aYEpnZStKBFFQhdcmuu7ZJT+dQWOH
	PYq46mfkXG6mgGI7PSPflsCHKtF7wlw3y+svurXMHxHtKdh4txd3emzlAe79zpJayM1yjxAPhODsq
	boonudxMLjIIGSYxe5Ew6v2Rf7TyOHrFQFfkpUMJG5I9wm0BkkMYJeX7Ks1lZLkeZNGu0xl3afwRU
	mNSgABlg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ9rW-0000000FJLI-3i5b;
	Thu, 03 Dec 2026 16:40:50 +0000
Received: from mgamail.intel.com ([198.175.65.19])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ9rU-0000000FJKM-32Zy
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 16:40:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796316048; x=1827852048;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=nrkQOatMV5EAMfDBLjUaRp/IxlB2wHEmMBLvA8sbxE8=;
  b=Cnly84u2kmf1jcZnM8yn+o7GQ1HEtozjdFkoR2Hg2l7xWzdGTYSpebeC
   whzjpV6px0E+u0mvvhcU5rJz1PFsBUMJLIw6ea93SnCtrN0Y4KMGFFigI
   BJHKyXsKmiERgrEPLBhee+set0+qHJObrsWz2U47PHRL/mMqeyNh8wzD0
   9Pd+tfk4Mbuzj+m23434Bt68RGLfw9Hq2FXjlAdmXg45hfYH2x0y1vifs
   E6wCPXAJ9fc2p8I0rDoYGjMkodae26BXzsOdA4nofndmBT12uFM523TKe
   KSOd3kicBOOG3BAI0TC8h60WsZnuJphFdLw/PPgCtbp6cXOIP6dzLr3dU
   A==;
X-CSE-ConnectionGUID: /67OOaBNSTGiWJoPN/LK5A==
X-CSE-MsgGUID: bcDrRC8+TCiiwAmtxZwxjg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5363626"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5363626"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 08:39:19 -0800
X-CSE-ConnectionGUID: boweHPWMQQONGZkosRARPg==
X-CSE-MsgGUID: t5NwPpohSIuK81z7L6VjBQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="14098576"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa002.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 08:39:19 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 08:39:18 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 08:39:18 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.57) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 08:39:17 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lmfFk98IWEL1e+KljkVZY/bHk6zhWzeEgz3BGCZkfKMFb9Al/xNRSQ2brCYqpdGrzQrO+4LxqHp7UCvS73Sp+80J5MGbz7C76vAlT5hrIr6vYYNvnwD+t0yK7/lxsa8gODbF7JT8N5r9KPaSks9eGix7vdCjGwlY99yEH++MGAbN26fnayFXgMWRx4KmWi6YdCX5xUoJ/DwpJzy8bBdnUEbdbkgLlHw0Jd2vKOxo+iFxLgaomqUR33u1XCFNKCruUjd36pdAmY6vEodXtpChEmFfMJxhemOIGKazv7IyaewY2iAACLP4z6IhorspSkLHf5fkNz9tOqPJS7JRN3KOuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nrkQOatMV5EAMfDBLjUaRp/IxlB2wHEmMBLvA8sbxE8=;
 b=I1XIBexTNXHc6a5g9iPMKJoZzhru8+4yZWjCW0spha9lQOLwDEh0WoD0S5Fc6anR2f8uvcfoX483o0fX7a97Pa7GsjXW4TciLQ9njxDmK8NQ+5cCwBaz3aFJ+H1gF/k7+bEP7BRVu4lGpGE0cbce6VZzm9/Adq1BwNdX++maKx/9G603/6AGfxMR6OQVVAqkSDgY2bHWLXAEA7hiD+KVv9JxCLPlg5Cx3ES/v3610jnhWX7E4LYmqKCQ1juimQtEcgWtVV7GO0HLY7v34+uXnAi3Z94Raf4ksqjevGI/xFuhZciKolrgKYUd+WQllg8yWUFW4gr4Mv7SBcl4TZf4Ow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by DM6PR11MB4625.namprd11.prod.outlook.com (2603:10b6:5:2a8::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 16:39:12 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%2]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 16:39:10 +0000
Message-ID: <3b4135ce-2f6a-4ddd-8c84-69c20b476913@intel.com>
Date: Thu, 3 Dec 2026 18:39:04 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND v2 7/8] mmc: sdhci-of-k1: Improve RX tuning window
To: Yixun Lan <dlan@kernel.org>, Ulf Hansson <ulfh@kernel.org>
References: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
 <20261201-07-k3-sdhci-fix-v2-7-6645f4fe6eb1@kernel.org>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <20261201-07-k3-sdhci-fix-v2-7-6645f4fe6eb1@kernel.org>
X-ClientProxiedBy: DUZPR01CA0260.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b9::8) To IA1PR11MB7198.namprd11.prod.outlook.com
 (2603:10b6:208:419::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|DM6PR11MB4625:EE_
X-MS-Office365-Filtering-Correlation-Id: 4e81bddd-6745-41df-ccaa-08df515bf4b1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|261009223027099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: nJWTdyxcK0AsjgPI68kueyLbI1GM7OMW9deOqXFnNiuIQcWSWo3BTtQ8PNGigoBG1+H0QGkjP8Iq8k1gjZpEkcSQr/0fey/REOa7zqGRBmf+AXNV6R+1mYJhxknjsVVUe36skjX2alI1uae7WZGfT9n8/3jhrLZ2pB89gmlx69CaapBze/f57NpSfHcS/mea9b5W+ZFzXRlSjcoc80E6hGtjFTlWJy6mAedWcBgoEqjStGBI1uRXy6faSRfAd82xeVEf+jCfouRrzxDT/BUN49/sxjZxipQLuV/v7RTchTcLHuXTgh2Iu99TxdXKxmCBv/aNEjmPKpiLcsppDZ5Lv1dzfYB/hzaOm+ktyNuNM9uVNbT75x38Gxb9liyXEgjNfq20nKcGggEmbTiEg0nNpLhSzjsRk43D3latTbIwAJ1FcVnaio9Z8PpdhLDbTiCbk82EP5BGmZuJIPIyb5lD57K69VQxQPp3vj7WY8LU4cMtD+H7x/U+/7nLP+SgO2TOT101N/14Y3heeZe6dgsL61jznuaga/4pQ0/7SW3Z5+QiFsU0H4dHOGF51ssYMT2N5M/G5FBO06VvStRVCQY+4C3PjkYgraSxrk6MIkHB0hYhH35zTY2cWnk32+R5LvToSId5S3TPMRwS7S40nrNmqMfyHVCMdKsy1hACP6OWCdI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261009223027099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WUFUNXBpbUFGYndwMnlBOHBVMGozZm9iUjZMQWVTTHlqMnhFMk9jYW5McDg0?=
 =?utf-8?B?MWlGbjVpeFlFWWhwcG1WNU9GbU8vUlhXTlZvNHFNWXFzbVVucTdoUUdkaVJm?=
 =?utf-8?B?OEQxbnlEZnBYODJEbzdUNzBOL2w2WC9RRk9ZNk9OMUFqcnc0cTVLNTU1Nmg2?=
 =?utf-8?B?S2tTYjE5dXFVQ3o1TUxmVFBpeGRKV2RrcWVYdXExY3B6RHZXZFYzcHpuWWpI?=
 =?utf-8?B?dXRVSFdFWC9jRlhWc0Y5cTZib1c1ckFGZkdhNjROVHhELzZOWXBSanBiNnNQ?=
 =?utf-8?B?TytCeXFNdjFLWDl0QUNaazAwT0grVzRIR0pudkoxQXMveDEvOC9DZ1pRcVNZ?=
 =?utf-8?B?VWhMZ01UWDVaMW5SQjVFVUxraExEN2RFemFTMDZrVUJKcE5Mdms3RmhwOU9Y?=
 =?utf-8?B?RjJyM2RZc2o2a3dtZndmeU04bFljdURja2p6T1F2UDZhMnBtRVNyRGdaWEVJ?=
 =?utf-8?B?b0ZVZkJGKzBYWk5WTkJLclpzNVAwamFaY1NpSmYxd1I3UFlyTjZIWnRpUkhW?=
 =?utf-8?B?cWJXZHNsWUphTEtEUXFIQkNlZllmTno3U0RUWkdBUEZtUlpkekpBaVJpSk9v?=
 =?utf-8?B?aE9CajlERk1VRzZmSFVNbkJaU0xQQ2tPU3QwSHBHNmpxei9IemxNbnl3cm9V?=
 =?utf-8?B?dzhtTkxyQUtud1FtTUROTmpib050Z2FkUndGWVlkMTJQOVRCYWxYNXY1VXFC?=
 =?utf-8?B?Smx2cU1uWTdNMU02NjVxRzBrZVRnRml3VE13QUNQYXJEY0IvaGt2d21abDNv?=
 =?utf-8?B?M0NRcWMzTUl2WEZjSjFrWmdhN0V1YllMSHZaTjdad0JRcmQ4cktiQThSZ1hs?=
 =?utf-8?B?UkxUZ0pSMkpGUVVnU0xkN2FCTndBT0ttS2F2TmRZUnZyS1dlUk9vYTJMNjh3?=
 =?utf-8?B?dURGM2Rpai9KNTQ4L05oOFlabm42OGFqTUNrSlZBSkFDWDY1V3NSVXR6R2VI?=
 =?utf-8?B?VWEwS2lUL3M4MDFuODI2RGJoQkJaSUJyMGdqbjUyb2tTTyttSVgvK1JEZXFD?=
 =?utf-8?B?MDl1d1RXWTBtQzltZEgzR2NDY1BOL25vQ0RZR0kzeFAwRnVVTzYrYll1a3RH?=
 =?utf-8?B?ZUdpTjhlNHZ5N0RSZGw5aFltREJrOXBLeXNOUm5QZFZPOEttS29XZUdQcFJF?=
 =?utf-8?B?OHFqN0VVMG5IM2pPdSt2aW9oeWg1bTFycDNiNUNWb3dIRW1VK1NBdm5haUxR?=
 =?utf-8?B?NHBsbXUvSVJrMDFjSjNwcGNwSkhneVNodjBWU1RvV1RVNWxUQXdrZzBHSWN2?=
 =?utf-8?B?cXhIdXdCT2pDYWxRNENMZE5nNko2SXpaUk9LeXNSZzd0aVhlWmdmcUIwSDBV?=
 =?utf-8?B?Ym4rRkZLTHUwajYrU0NqL2E3S3lMTHNCaFBNZTI2YTdLcHMwMkYrcUtFcGhr?=
 =?utf-8?B?N2VzOHJFUHAxbUhDdWpEbzdidm9SRjdkN2o4a2M4b2YvYkZWNkZ3QnAzaThv?=
 =?utf-8?B?VEx0dzltanJqMno4dUdOMXMvdWxHa3BKd3hiWUNZODVaaVFuSlprbytQeERH?=
 =?utf-8?B?RTdNR0F2VmI5OVYzb0J1TnFWYkQ5Tll5QW9qazl0TzNQK0dPV3c3SURPazhH?=
 =?utf-8?B?V29UZjN3SEo2VlpRSWhaRWE0ZmZncTB3YnFyUlo2SDE4YURsSnB2aHR4Z2VS?=
 =?utf-8?B?Tkx5T3hrNHVqMU9ZRzJWdEt4cG5KM3lFbUxhdGVJdVZXa0ZGcUpxVlUxMmV5?=
 =?utf-8?B?RjJuKzUzWHh1RGVFZmVFbzlvZm82bjgxRUJFNjl5YnF4QitLL2hBd3lUelVj?=
 =?utf-8?B?Zkd3S3VVNndaM0cxOGhobHd2NkJnZlo5cVllbTNCTkVQcGRaMVBYOXJBc3BF?=
 =?utf-8?B?SnNSOU5PZzJmbjlkazkycFlTV1ROdWtTMUFWMmthcGZNa2k2V21ZbzRWZGFa?=
 =?utf-8?B?OGt1N01JWHc0TVdYUnI0Q1QxMzFMRTFNTVpTWDZ0dkY2Y1FZMEg1MU9KUkZi?=
 =?utf-8?B?WUZDSTNhdG9rOW1wM3dVSWJLR1ZxWG9zakJBZlc5WGlRZzA5OU5yYUdxNGNY?=
 =?utf-8?B?aXVkT3BFaGszbVBMWmtnUlB0a1J1dVV6a3dxd1F4TThvWWNjYzZvazVYck9G?=
 =?utf-8?B?NEpOTG5VQVY3Z2QyOFZHcXE4SlBDdVFUY2l2Nll6MWpBN3lqNkZkakJKTlY5?=
 =?utf-8?B?OHJsY0dKcmZhQnhGZm9rREF5bm1pMlBMenlHeW1WbFJITWZWVTRLdDVxZlMy?=
 =?utf-8?B?d3pSU08zcmhPRnYwYnNobGVYSXJyejE1a3ZYNklyQWVxZUhjdSs0MFRSMmVE?=
 =?utf-8?B?cE5PZ0kyNHFaUXJkdU5yOGNDWDI5VThpWThoSEpVUkdDMURMNWlQdk1BbG8z?=
 =?utf-8?B?Tk1vYjBEUkJHVGZKVVFWdTl3OVluWUxxVmlPd3ljZlFvajhPam5RY2dMc3NK?=
 =?utf-8?Q?ybAQQQc/a3HekJJk=3D?=
X-Exchange-RoutingPolicyChecked: DejTRytgcwXJTjFNnKqc6dKxq4CP/ulzeMtl7ZJYu7Z4YFh35l2L0mbmtWxML3pvr+nD6Xm2pGQWhHQYkGLE92BXAiL8DKBWUtYEf2cuEtWYGyHVLAylCJjL0q9BFuTttCazijcPIIAnwA20/HttgvA7mDPaAxFChIhuaSPwpoza6xTpOx5x/UFymROEVr4qbjOq38bBteAIxtY/F24hhgV4LPKKU3LTH6BLa/2r+o7AECureJ582870Y4PQh0NG3CcM70Mu1Iso7oDzyiBjgRq/G28p7DTrEcicNPci2lmbTWQ85yP5mxO9TZgDOfmCeZExlM0UUOakT7YVpaGl6Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4e81bddd-6745-41df-ccaa-08df515bf4b1
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 16:39:10.2257
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ILRiZFqViehC1IcUidSYPPLvytNHipyPFPb0JUiKEHAjbMsNs4Ic8a1bbValQxDMz0t8ZwkJHlRyIWVY/WnIDw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR11MB4625
X-OriginatorOrg: intel.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_084048_947061_9C8206A0 
X-CRM114-Status: GOOD (  16.08  )
X-Spam-Score: -4.6 (----)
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
> Raise the minimum delay codes of RX tuning window from 3 to 50, to more
> accurately retrieve a valid configuration.
> 
> A window of 3 codes wide leaves no sampling margin, which will result
> tuning tests reporting success on a configuration that drifts out of the
> window under thermal or power variation.

How does more readily returning an error help?

> 
> Fixes: e9cb83c10071 ("mmc: sdhci-of-k1: add comprehensive SDR tuning support")
> Signed-off-by: Long Wan <long.wan@linux.spacemit.com>
> Signed-off-by: Yixun Lan <dlan@kernel.org>
> ---
>  drivers/mmc/host/sdhci-of-k1.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/mmc/host/sdhci-of-k1.c b/drivers/mmc/host/sdhci-of-k1.c
> index ba01434284eb..9f15cc6a4a8c 100644
> --- a/drivers/mmc/host/sdhci-of-k1.c
> +++ b/drivers/mmc/host/sdhci-of-k1.c
> @@ -87,6 +87,7 @@
>  #define SPACEMIT_RX_DLINE_REG		0
>  #define SPACEMIT_RX_TUNE_DELAY_MIN	0x0
>  #define SPACEMIT_RX_TUNE_DELAY_MAX	0xFF
> +#define SPACEMIT_RX_TUNE_WINDOW_LIMIT	50
>  
>  #define SPACEMIT_TX_TUNING_DLINE_REG	0x00
>  #define SPACEMIT_TX_TUNING_DELAYCODE	127
> @@ -316,7 +317,7 @@ static int spacemit_sdhci_execute_tuning(struct sdhci_host *host, u32 opcode)
>  		max_pass_start = current_start;
>  	}
>  
> -	if (max_pass_len < 3) {
> +	if (max_pass_len < SPACEMIT_RX_TUNE_WINDOW_LIMIT) {
>  		dev_err(mmc_dev(host->mmc), "Tuning failed: no stable window found\n");
>  		return -EIO;
>  	}
> 


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
