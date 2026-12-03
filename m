Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E156606A322
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 14:03:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iBWqT4/h;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C6tUrBNu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:From:
	References:To:Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description
	:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cnYNddqRbNwzUQq0pt+Pw9BsAnbj32fcVNkFH35dseQ=; b=iBWqT4/h82fuUqhxJZiqK4L22a
	yusJN0poJvaRAGLVQ5MtTVa8s7vTeduUCZJM9SDKvU6K6+53qZcWpk5XnMZOW+3hHwR35I4YpMBpS
	Q9edv4/kv88NwPHrDllir6oxwNrDR/OMoWjvKwfvndRGhY78h12b62qWKl/fkTwC032tMYPuI8ebp
	1mgOZH4X11GGsnUA4q2cXFamG40SNc/0aTFSmVgtS+X6CFcCcwjJeWgMkFj0rnweyFK5XR9TAoxqO
	1/IeIuVm8Qbm4htRoXkRA3nc9/+tFDrh666g84tElYUC3vNBkTLBqzMD6otDms3Rl2ZCSXZzno8fd
	wTCD6wmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7P4-0000000ErQE-1zeA;
	Thu, 03 Dec 2026 14:03:18 +0000
Received: from mgamail.intel.com ([192.198.163.12])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7P1-0000000ErPQ-0HsV
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 14:03:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796306595; x=1827842595;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=qHHxmRU3x9cp2MDzC58+6GXo6874mMD/kjICuaMU67U=;
  b=C6tUrBNurtqEN/6fT7AaoPPAwHRWtX9EzqJ9GRC+ArGOdr7VDlLNbO1e
   t8HhamKt+lm1aCxtP+e7YnUyCpDj2yFfPQ87XySMD+DCxFOJbV/jd/Mwm
   oNMdzCNphfd83AqP57GsmbpzvB+GaqhgBlecTo5Y9u2yLMP2fgPJj81CM
   2bsUp9wp2lX4pfvaB3Ou6O0BAcK2L3KhZuG8IapK/A1VsYUQLNHgsTirK
   rWaifB1xZS6O4jkIfTc0McMo7JhHBSvSqQD2JFIW4fGCq37csYU1mQ3jJ
   6KnghVVNCQZvgC+OxTTa3LviqgNxV+v/NalP7hg9YPDs0Oj57x0trP/m7
   A==;
X-CSE-ConnectionGUID: 2M9EYwtcQaWd7Xhta+k2ig==
X-CSE-MsgGUID: 484ESfLBQS+83a4+EdTJZA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5170602"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5170602"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 06:03:13 -0800
X-CSE-ConnectionGUID: 6Pn4zyb3T+O99mq4gUKaGw==
X-CSE-MsgGUID: MPLMwquFSHGjStwxFvCBoQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="13680472"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 06:03:12 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 06:03:12 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 06:03:12 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.60) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 06:03:11 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v9/pvH74ANOi3LMRydc0qZeChwdfmnhdkOydqC3a8+ohBm5nePbyue0LMKww2UUS0D3zie+cnVD5pEtCEsT1bBfDwfu4OtvggZQz6vvC7gIttzculF8BeyKvKiKnrKE+1j+t+EItfx2/+BvFgUpkUOuHDVFm9VqJigWJs4vBUwUtOYbwnUUc2hkNCSUXU5owSC4pQ+HsWT+U2wzJMb0ucN9PFnSlRfBR4/UWp5GJqB+Ymn4plTLCbkcY1RsNGok+dCvEt4GujdwNcCGdxhPJ3q+/gB1tDuAha/Wqd/Zk8fYZJn3zgG2ZMThK6PGiiwg/VXJSa6YqqGz+6mMLZmeLlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qHHxmRU3x9cp2MDzC58+6GXo6874mMD/kjICuaMU67U=;
 b=IoxOmazh2HsI4wrP3m/LktNhsgvK+I2OUPvDGmEAmTxiRoxwvTTR7zdjriKI1KD0s3MWRZaAJQDt8AYL4W54qvbDfmM79dPguS0Hzks9I7wg7w0H/wesyDU4Z4/bN54nkfcnNYD4LUcgzVNm42W02HGEWhUj5kuir4izCwXqAIyM21QqHtGerQqMjQQ/LkQj84U5Oymm2JkebW48BIAmRQ0h89DPnIftcuJVk/o8cJnq+sJ1j6NPruzWwZVqqysuGi84fS53bnmdKkBPKG+QBe0iTkrx3Xbjzha9h6wDqi+fK5zLPIlW6amIb43HBljgXmJC/p8OSyWTrQ/Wp284CA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by SJ0PR11MB4782.namprd11.prod.outlook.com (2603:10b6:a03:2df::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 14:03:07 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%2]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 14:03:06 +0000
Message-ID: <ec0687b7-f608-46f6-882d-ed6bc7fdc7d8@intel.com>
Date: Thu, 3 Dec 2026 16:03:00 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND v2 4/8] mmc: sdhci-of-k1: Improve power control
To: Yixun Lan <dlan@kernel.org>, Ulf Hansson <ulfh@kernel.org>
References: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
 <20261201-07-k3-sdhci-fix-v2-4-6645f4fe6eb1@kernel.org>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <20261201-07-k3-sdhci-fix-v2-4-6645f4fe6eb1@kernel.org>
X-ClientProxiedBy: DU7P191CA0018.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:54e::11) To IA1PR11MB7198.namprd11.prod.outlook.com
 (2603:10b6:208:419::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|SJ0PR11MB4782:EE_
X-MS-Office365-Filtering-Correlation-Id: e1e78b96-7295-4841-3ea4-08df5146279a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261021121427099003|261009223027099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: tdM7dg+DX26new/x8Fmgt46nyH/jxvkG+VVQaXTGZs8mZUNwtQCOPQlWD9MKSxbRd3iDiHtz62m+U4p++y8tAZSxQRmbiU5bxxBLtD4xiyu0ujyN4fsd9pPfhm3MO6ddj8Ka76/hV26LkXuvbngz4/3C6GsdpsOTGKnAfwPO8UG+Nn5G5mU9hhD7ueVTU1dBP3k725SYXWFxDIbd8cSvFtnt4Cqsa0GjDLOGTYFOswiw7Ox82icOnwa9FcEpRSN/tdRTnTNdO9a2HpVhokxv21G85axAIjBdf4fIC8Q1cDULWBp54Dxh0G0HtxbodHDYLhUiSnrcGM28ngg+Lg5n6lb9MWlOqIdhak9IkTOJeW0NikePLUTy5saAaamnrvUm0JzRoJ6O+wqKiqdlEDIE1zDyDFDCeVe/Ef1C5ScZHiFF1nwz80xursQ1mK8qhLM93w6r4MhgpWx43EyPnkHFKouk0xXVX6JhMS2T40FfGU3l4TteQcRV1vDpvLJ4/Tf7C7J/6axhJjOS/01hQIySMeb5p00paNgCosPmlsCTQYeMNR9NGiL5iSwtmNfbUlAPldPCqVulBgDLamg3tVZCJi1jWcPKI0J6eb0ODCo3fh/Z+1OppmA5UT0r2SZ9mmG5bT0KXM3umn7yIILBZIQqCm67TpkZ8HNP6flxdISJFEg=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261009223027099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QXIxdTliM2M4MUNXU25nNjJTTFUrRW00Y2tPeWdLc21CQ0FXMUtSR0M1OWIz?=
 =?utf-8?B?Y2pqZG8xSjNFZkxZRmxnQzVLWmF4aUV6MElKWHVWMVNtV3c3cUYvSHlCSEhH?=
 =?utf-8?B?N2JLdWEvS2kwbS92eHRSNFV5Z0E2UGNDRzYyL3NZNmZFenhTek8rRkcrRlFx?=
 =?utf-8?B?bXBhS2VXSEsraTc3Z3dIVHRuL2k5RWVjeUZvb1Q5eG1NMXN0a3RHeE5BWnZ0?=
 =?utf-8?B?VThEOHJPc1FmL3Vya2FRbHE1ZThtakNEZEJjQ05DbDVoZDFneEZOYnZucGFK?=
 =?utf-8?B?WFJNNzZwZkJhUGtRbHhSYmQwcDd2MHR4Uzh4d1hFZ0V1T1J0ZENOcEJaWERl?=
 =?utf-8?B?bnB4K1E0SExjZE1oWE5KVm01N0xDaTFKUEtrK3BzQVVNZFg5S2ZkblEzK2Jv?=
 =?utf-8?B?U1NvdVlYczlnY2ticUM1Qk1IOC83UEM3emlFOHhDV0ZHWTkwdWYxcUp1d0NN?=
 =?utf-8?B?WkR5SXpwamg1RlVpMjdxMXhQbU55RXF5c2tScTdxSGFqVDdhYmwvdTMxNFdI?=
 =?utf-8?B?OW4xVHo3RTB3bm96aVhxUTJWd2xhb2tIT2pCcVdUQWhLZ0VtMllxZy9DMjNm?=
 =?utf-8?B?S1RINmMrekpvRWlicGl1U1FFaDVIR1FuOS9UbE51cmFtQ3k0Z0IrR2VHbklV?=
 =?utf-8?B?U1hhNTF3TlpnRXlLYVFnaXgvTnFZZXlXVTY1Sm9GbERjbEpKdDN2WmE1T3Fv?=
 =?utf-8?B?T3NIY2N6bk5jZWlvaVV3cUQxUmVWemFyWHU2YUIvRldDeVVObDJRS3N3VWNo?=
 =?utf-8?B?SXJ4K2kwWmd5TWczZnhuUXFWV1YrM25KTHp6bzBGS0NiTjF2MTVOM1ZmU0xK?=
 =?utf-8?B?M1M1UU9ZZmNnbXQ2UjJveEp3UXl6Sm4wZGFzcENMRzJnQVplTzl3Z1pMUHJU?=
 =?utf-8?B?STFqcUhqa0U1aWV5RkdTZWtxTVBkZ1dwWG5mVUZrOFo0RkJHSWxsUU9MZ3R0?=
 =?utf-8?B?eDk1RWNFRDUzQTh0MktnNnBmUlI0YWNXRDBCcWRRdTdZbTc5U3BwYnhlM1VR?=
 =?utf-8?B?cGlYKzJNZ2d3a3l0dGpPR0ZSVDBPcmo5L1RHOEVwWEVNREw2QWxZSm03RGYy?=
 =?utf-8?B?Ullwbkt0RlNUL0RncE5ybkI0ZE45QXVnSEFqWmFVU3cxOU5IQmY2cUdmV0ly?=
 =?utf-8?B?anZFZjAvaDVOendVK0hWd2F1NWgxWWozak42S3ZxS1VPdVBFb2JIRDdIQTMr?=
 =?utf-8?B?STF3dVo2SThmT1RlRDQwNHZvbUI2ZkNDNnEwYU5jUCt4RHFNSjZ4UDREc3V1?=
 =?utf-8?B?cDNqaTRhemx4WEVCcWg1Wnp0Rm50UlpHc0FVZzI4cE1WMTUyYW5ncUFqY2FZ?=
 =?utf-8?B?WWJ5QzJNUkZxcXJvM2RaSFo0emRtTkNleTJ3RnJXVng2S2xtdGhMUTJhU2RR?=
 =?utf-8?B?U1RhZTJGUzlLM0JHQkdmVVhrdENJdVNaMFlKSDRORTA3S210bmtiVFZYd01F?=
 =?utf-8?B?V0Z4N09vbVA2Zld1Mit3VWFueGRQY3ZDNVFScVZsOEZNc2tNVlk0ZTZEWFhP?=
 =?utf-8?B?VVN3bFNoUzJlblJDMlNDb2wxL1NnNzlObzR6MXlzVnJGczBFNUZZblQxUCt6?=
 =?utf-8?B?U3hwQXFMSXI4Qm45WHNkNitBNHZqTHI5TTdwbjE3eXpSc201REQ4RUxyVVNL?=
 =?utf-8?B?cE9WMVlqSDdvRUhnc1BjRk5wM3hrT3FFbFU3T1o2eGp3SzgrWHp2eHlmWm5a?=
 =?utf-8?B?WU50SEJkcUlFbVI3Vml0Z0xEMlhQcVlPL0dZaG9teFdwcnBQM0d1ckp2L3dw?=
 =?utf-8?B?dmJlNXgzeXY1Z1I5d3VoVjdYVzBhL2w2RnVCZkxCM2xSNkVRT1BMeHByak8w?=
 =?utf-8?B?Z05Pcno2NVBDYXlZS0UvWjhyazZaV0FsanZOa1BYcUUrZ1JVS1JOMmFTaDZY?=
 =?utf-8?B?M3ZJdk8wNE52b3M3VWtpMFFjdnVPa0kxV2RlUTdTcDNjM3Z4WWtBbUhsOUdr?=
 =?utf-8?B?T1BxaDBCNDQxbCtJeUhmVXJKV2ErRjg0d282c3g5RW5FN3lnV1ZQZW9INWFw?=
 =?utf-8?B?aUFBZWdlSjNtNEE2VVFKREJnTS9MZFdmdUNmMVpSNU9vREltM0pNZmw2UE5V?=
 =?utf-8?B?NE1wUklUcXV0UmtGZHhzOUtDeUtLSjExd3pDSWxjbTdhZzVXOFMyNkUvWXc4?=
 =?utf-8?B?RjYxSUlhN1FQd0x3WCtObmZoVW8vc0FseHpESVErUXg0Z1o5NmhmNWE1Qy9R?=
 =?utf-8?B?Y2NtMU5vL3E0aWFBWm1PVmYwcTRpRGZLd3FCdVRYSkVxTitvT2pJcEtEY0V1?=
 =?utf-8?B?U1JnK2swMzJ1NWtWWFJuY2VvcWh2ckRjQjc0TjA0Z1FkeHNhL1lTejA2VnZN?=
 =?utf-8?B?SVV3WlVma3BqUnAwd2dYM1JORlZSSTZxK0NTTzRLMVNpSlpVVHUwTm1qZnBP?=
 =?utf-8?Q?r6wLNr3l/NTPwEmU=3D?=
X-Exchange-RoutingPolicyChecked: hpLTrCEzdzyod8MnHIwuqFhiSNaSjoYK2i8hS78jPkqiHBTcIuUY/pmD8b0+YfmOAcOcJcO1SUj/awRAbeEi8e2c36F1muTNNU5RtXTid2SAW23bLZkNHLoJLmOG2i01nYdE5iXyjHsGl3QWM9VBUS9NOnRZmWcwcZF5O1Ym1gg6Ut9MunbXbw3pMiydvpvlZP3gTDOdo6U7GwjHovhr/a4Vo9x/MfNOgzuUxsUfAmeAp4RGZyDAejbdmJ0UxZXS55osZENgIXAOHg+IflB1gVRYtOdX3EEakTL7+YynE23dtHFLyPSP4SkVGe9J3dBKnXfT25AG7mBw+USl0wNibA==
X-MS-Exchange-CrossTenant-Network-Message-Id: e1e78b96-7295-4841-3ea4-08df5146279a
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 14:03:06.6637
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vDpZS5WFREmj1shj4VQS9rKEKnNQ0EHsTI4s7M5tyC21PVAu15oOs7Jd3DO/kSvxP57gL1ktui161X006brlzA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB4782
X-OriginatorOrg: intel.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_060315_127531_C233F45D 
X-CRM114-Status: GOOD (  12.97  )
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
> The default sdhci_set_power() skips the SD bus voltage select field
> entirely when a vmmc regulator is present, leaving SD Bus Power in off
> state of the power control register. To fix this, configure the bus
> voltage explicitly.
> 
> Fixes: e5502d15b0f3 ("mmc: sdhci-of-k1: add support for SpacemiT K1 SoC")
> Signed-off-by: Long Wan <long.wan@linux.spacemit.com>
> Signed-off-by: Yixun Lan <dlan@kernel.org>

Acked-by: Adrian Hunter <adrian.hunter@intel.com>

> ---
>  drivers/mmc/host/sdhci-of-k1.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/mmc/host/sdhci-of-k1.c b/drivers/mmc/host/sdhci-of-k1.c
> index f86f3636f5a9..5fb4692b58cd 100644
> --- a/drivers/mmc/host/sdhci-of-k1.c
> +++ b/drivers/mmc/host/sdhci-of-k1.c
> @@ -497,6 +497,7 @@ static const struct sdhci_ops spacemit_sdhci_ops = {
>  	.reset			= spacemit_sdhci_reset,
>  	.set_bus_width		= sdhci_set_bus_width,
>  	.set_clock		= spacemit_sdhci_set_clock,
> +	.set_power		= sdhci_set_power_and_bus_voltage,
>  	.set_uhs_signaling	= spacemit_sdhci_set_uhs_signaling,
>  	.platform_execute_tuning = spacemit_sdhci_execute_tuning,
>  };
> 


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
