Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 356C3606A336
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 16:19:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=peOtBCWj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y12m2y9h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:From:
	References:To:Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description
	:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NdDHQLLeYdaD5sXPX2wRIeIehzHU8q5Ps2UK+hncfi4=; b=peOtBCWj8Py2VJ8OR6MpEDLgN4
	uMNCrqK0vEsMrv9I2wE8lDW0h1IqZCJ8EKEC7m3p+n1/w52d4bf/hCHzxDqv6a30B44bLnKj2s+SP
	Qxe1OyzjuLsdkoW/lVhC0w6L7MLoPXPkYUDz+ksXYjP1uc3Il0gjuaiXLLaEfa4Z0c2LAHTVg7vuv
	RapXQSnukI+Uiw/frWfbw5o3YUQSbXL5s2JUXvMkeJH8I9/nmB9T7aiEYxhqLPF4HaUBNUb81y0u3
	tf/wg6K/xf7EJPZalBckHMut6nMjxuWCEKF47X9mb0GRhF1bzmslOGHPHvEGk/usbL5zsXisXPXRU
	EQzjTfJA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ9WV-0000000FG1V-2pt5;
	Thu, 03 Dec 2026 16:19:07 +0000
Received: from mgamail.intel.com ([192.198.163.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ9WP-0000000FG0v-0obi
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 16:19:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796314742; x=1827850742;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=6xpgqIvVC2gPQZGFfkyOwu6QDe4b7ThHevLb475NUfY=;
  b=Y12m2y9hxYB7j/j/mRpVMWkgRVAQIYOWJzIv3JMn55biPOp4rm537tZe
   M1FiPCXAXkzJL4SrQCQtxsH52eIBzrWnjoAwk7Zt7UcCJzcSMW1hPk65n
   wLNDxVYvq0LlbLDawPcmetOeiL/h4aoVFwQsuzcdwVvRo1cef/r84K5wA
   dNWBEli1S0eEoJOlJLiAy6FWwvzq6dXlsunGPiQihdHRETxGWH2sgz0dn
   1B6OquZDF4kxPbutIYvKXojaWvW+icUNjSIY65TcvoiPrVdYvG0qUifac
   7qwqkKr+IpMcgVhyGZEW7hfP0i0/eREhOI1cGavPuhUi+XJYzuxYdyi0x
   w==;
X-CSE-ConnectionGUID: BAS570gsT8ui/Yk+ekMo9A==
X-CSE-MsgGUID: MRaNNQKMQtexujuI1uHlMA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5186646"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5186646"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 08:19:00 -0800
X-CSE-ConnectionGUID: V1lECJnaQMSgIuhdlsnF/g==
X-CSE-MsgGUID: 7z9G/8CKTM+qMbK0iIBUkQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="14121570"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 08:19:00 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 08:18:59 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 08:18:59 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.3) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 08:18:58 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ht40M4zPoVPve+Vg837/GCDZjaAmwSSgI465kw6/4AZ3t/O3gVrvpA+gbKYZKbOZxh6fvt3zuSrPKxlLfEjoO4axQNQSqR/Km90xZMB93XsiYA1O3hI8ksk2tX1PogEWOxxsU9oOpqruWLP6kN8PssCQsSTGDsCzfi147yVIKjp6BCawzvpNcKrKTfd2xq64GjzCLlghWU9GUt435BYTqer3BVb53vksYi3fcIgE0QpStFoAqNkBg4d8tiKhsD+n8tLwC1ZVtX9zr/Vby70BaxK5+PLb4633WnSnV7gFfoW5JqO8DsYJuA9VFq4V516myOdx1QKL+kSMv3K9QFE9jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6xpgqIvVC2gPQZGFfkyOwu6QDe4b7ThHevLb475NUfY=;
 b=VyUXL7H+hwuqA0YMPaw/ZeQs7XhbtOOY5At+P4EHI0ufGhdUV81JVAO2/8SaN0wewnWAUkwbQWMjo9c0/jNcLmx0PPCFuffrPFIi6o4S8LW0sTQtjbg0CS0jT44VjfxgJDCat+STjHVezA8tlyz+r0jYYXt6jD19+YXzdCyIW9qjKpsfPN78eeoeE1A2CCJYHhQeQZAnHxpiwiXvyQWmcINyhxKhdEWQ2VPojHD6J9Rp/FUrp8+LhAszPiRI2AmdcE/h3UyI/zghNGxWmroCo5XGfTI73Jzm36QUViJ6YYcAcUNl5IpWO+2pHIXA+NwNhJqk0wwudUvuB8vyWn+v4A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by IA1PR11MB7175.namprd11.prod.outlook.com (2603:10b6:208:419::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 16:18:55 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%2]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 16:18:55 +0000
Message-ID: <521ebb5e-6acc-43f6-aa0c-aa7048644800@intel.com>
Date: Thu, 3 Dec 2026 18:18:49 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND v2 5/8] mmc: sdhci-of-k1: Configure PHY mode
To: Yixun Lan <dlan@kernel.org>, Ulf Hansson <ulfh@kernel.org>
References: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
 <20261201-07-k3-sdhci-fix-v2-5-6645f4fe6eb1@kernel.org>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <20261201-07-k3-sdhci-fix-v2-5-6645f4fe6eb1@kernel.org>
X-ClientProxiedBy: DUZP191CA0028.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:4f8::24) To IA1PR11MB7198.namprd11.prod.outlook.com
 (2603:10b6:208:419::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|IA1PR11MB7175:EE_
X-MS-Office365-Filtering-Correlation-Id: 1b95e491-a984-4986-c729-08df5159206b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|11063799006|4143699003|18002099003|6133799003|261009223027099003|22082099003|56012099006|261021121427099003|261021123027099003|261102123227099003|10067099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: r/HeipwaFallfuwbeoiGlWwdsGoGKNj7Gc6/m5D/tjt+DjnCQ9puBmbDcGJZYqR96TjL3ephnVMwdpkUqt0O5ZnLwjSWMxY2FccaKCLmHHB7UiFFrdulFLKnsPNUsoU0epLhqm9sOITbKN0h2Xj3ayHuK90debR4Y2l+Kk+34+8/iq8ctKVzLbqT5Ogzmx2gtog6A4/9sB9fDdclIwz+DTBPyXvP5eL1CZsbs2UZ/a3QXqqnZXKB1dL+9ge/8l67VMfJvLLg0GNsWBF2GNc81gDn++qHo6StlBZCqVTC+Hjul8c8KsI7jh2mCX8pxFFNXyGo6yEWcAsjAbjApXespdgSz44r1X7464TNbaDq40k6oTDTpUcgAuj1R5tmiMJJiEPktL8Hms6uR7Lj24REq/x07FbraQYNI2I2X/TqCRk1upfKN/q9Y1S8s0FFrVAEbjam9FrxBA97CvYl46eVaxzWEp+6m4CwnnIEKsvdFleXSBNhKWTm6m6x6nY0irDNtF8zJTZvDbWnK41c2rjPYx64QsYhNSguCt7E3db7PRKAP0L769V9MRddoFabwenxMMUBmOo/Kw98kp7BPVi0SKVeSPH9UZHDjBbCQxO9Ue+OYB67aqtmz1OPM/5biJDA8+QxLrTG/b7zOIi5QGIj13Sakp2yXm3SYK+NC9tod2c=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(11063799006)(4143699003)(18002099003)(6133799003)(261009223027099003)(22082099003)(56012099006)(261021121427099003)(261021123027099003)(261102123227099003)(10067099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UWNvUHJCUUszazF0NExkdFIyZEJhYWFsSWRrWmp4TEo4akNOUUpDRkl3RnJ1?=
 =?utf-8?B?WGg0RW5zWENySGZwYk9oNXlFaTR3eUZYdmN1cmJOUVNyQWN5SER5OEdqNi9j?=
 =?utf-8?B?YWJiVm5US21rNlNueXA3dUhwOGdBRWVsekw4N2RPSGJUZ0ZiRndSZ2oweGIv?=
 =?utf-8?B?cVZCN0ZTQ00yd2VUanVyUjlyaktzV1U1dG9TVytTNDRyUExESkVIMFdiVFBr?=
 =?utf-8?B?TktiV3I2NkFKTUQ2SGcyZmFzMk4zTUFZaTd6L0xjbFkzVTU3eEIwdkRkd3hI?=
 =?utf-8?B?VXRmbVRPNWYvSmJ5alZqMXlMWUJaREpRcXJESHNFTVlTaTQwMTlhakhYMTQr?=
 =?utf-8?B?eGxDeU5HdFpRNWEyV0Zwb0lZNGoyd05JRlRDZ2ttNFNpSm9XVjFhQkhDVis2?=
 =?utf-8?B?U1hhNEVMb3k5WENhQldpUUR3dEo5K1hYbCsxRUFxNUdjU1VpSGRjakpmb3hU?=
 =?utf-8?B?bjhuVlUrbE1mbmxBZ2RsdWFWN0QwOENPc09wZStndzQ3SEV2dEV0dzdxTGtW?=
 =?utf-8?B?NkYrdGNBb0ZoWFNLRzBoUmJLUk5OdW9yUGNBcm8xZ2VkbjY5LzRqTVYxWWNK?=
 =?utf-8?B?RWtJTm0zcHM4R3FKN1lZeXpBdk9NZTIySTV1bFNiWFBWTWlRR0VaN2VkNVFW?=
 =?utf-8?B?TUgyMk54M3E4cFR6KytEeklkS2FpaTMybnBIT3k5a25kNDR0dnpHa0V6c3ZF?=
 =?utf-8?B?R1RTRHlEVGl6WTFET0JnaXM5bEZkU25seXV0TkUwYXZNMFF3ekxaME4zTEha?=
 =?utf-8?B?RFJmbGloeWp3cFNNMjg4NzhPMWVxWjYxVTV0ZnNGY3g0MlY5WC9DRmNHRTVn?=
 =?utf-8?B?ck04ZFJ6Z29ta1RScVlqLzBCYUVhN0dmdERwMmFjbU5XNFk5d0VnSlFid0dL?=
 =?utf-8?B?eXM5bThZTDJZTDBmMXhOcllta1VVZ0JWejlISlZwbnNLSERTV29tb2dSaFJo?=
 =?utf-8?B?eGVTVDJLc2FkeDlrcXFSc3dSbFBLOEdqcjBqT3VTNElZc3FVNXBwWGxHS0tl?=
 =?utf-8?B?dXlhQzJkUU9sQkRmMU1WRUNoRG5BNHdRbzBRVm1oaTVHN3NDUWlvWWk2aXpy?=
 =?utf-8?B?MnQ5NHJEN3NUOUxWZGNlYnN3c1dEYjdEWUkyK3Z3anRLWXdodW5KUFZmMUc0?=
 =?utf-8?B?c21RQlJJT2NudmdqcHVJQkQ3UVVESXdwdmtiME1TS01KNTVzSGRPZlljRlJB?=
 =?utf-8?B?aVVZMlNwc1JlZU5WUSsySjkxQlowcjFMVnNsaWFNZGU0Qkg1aDZUS3BCL2w5?=
 =?utf-8?B?KzFXd3V0N3U5NDdFM2FNVkk1WW81VGp2azh2Uy84VWR3NXlVaEhnYng3OGRr?=
 =?utf-8?B?bUkyVDhUVVY3TXVqSFltQXVkTzZYS1lCT2c4OWJEbTZGUUFBSHlCSHpSSFEy?=
 =?utf-8?B?NE9WaW5pY2YwaVphU20xRkRaZ0llNjFuTHBPempyc0p2Y09pNGlMRjd2QUtG?=
 =?utf-8?B?MnMvV1BGY0pFQXQ5VVY3Z0FoVnd3TU1DZTNBK3hydC9YM1JHNDhhQXVyVDBu?=
 =?utf-8?B?Y1QvMWNZa2ZzaUtJbDhTdEtMV0pkWCtRNjdweHVGdzVRWkc3WVBhSHBENCtM?=
 =?utf-8?B?L1BxL0xGb3JTdUZqNlg4RlArb1owN2xUUCtSUEwvWGROYmI1VjhpUGhhZGRw?=
 =?utf-8?B?V2prQ000YkhqY215SGU5YnBic29OM2RnQVBZUFBTNHMxSXNDeTU1T1N3WUFN?=
 =?utf-8?B?WjlMbGJkMlhZRzZRVEFFemVNakM0OHl2MjhVWklmeWo0ZHE5dmNWK2NvcnYr?=
 =?utf-8?B?QjN6SE9BL1pPWm9WenNQSE1DbHNjSmM5UnoxUHNLbmRHbU9jUmtDV3ZpNmI3?=
 =?utf-8?B?bmxKNVJhN2RTN3hhY0RGRGRmSkp3c0t3Mzd3bkNVbEFLZEF3MjZhVGtQREZM?=
 =?utf-8?B?cDMwakRSdGNVS0RqSUtwRjR2dlRJNWNEd1o0dHpyV01jZFd0VjEwZSswZTVR?=
 =?utf-8?B?eE9tREdENlNrOWhqc05HOTR0YUFpWEE2WU5SZWJ0Q1M2VEdRWGlROUQwNnBZ?=
 =?utf-8?B?Tmd1NThDbGxpT3pnZ0xUaUNHOXRqclpCcUZ2Y2Z3MXJRTUQ4UVE5ZGNIT05j?=
 =?utf-8?B?RWZTVWVMTlBCcUhSSk5vOHlRL0FubFpuNHR2U051TjlqbTNhN0hMU29hblRq?=
 =?utf-8?B?aSt4dk1tM2VlRzJDZWxGRXBVQ0Y0OFp6bTdMeDFkcjBTVW5jV0hCYXpadGVC?=
 =?utf-8?B?SnpUZHZ4WllQUlMyN0lXU25iemhIWFRjZjlkVGdCT1VlM2owUGxuYmZQKzUy?=
 =?utf-8?B?NWRBNHJtL0dRVEJ2RjU2VmtTWGJwaUppbUh0bWVKMWx4Q3ljTk50aUIzUjNH?=
 =?utf-8?B?OVNSVW9LN0MzMnBJb2dRV3RyaVNVdnh1ZG0wbUJDSlBXMzdEejN2cjZIOWdl?=
 =?utf-8?Q?ADBiR4B0SDvrE/wc=3D?=
X-Exchange-RoutingPolicyChecked: RoKtQNzsPi9o/M1jSlcmfZbGHQm4UTYvndhqr8GSHUWZoGA76+qozerwn6qhbULTiGM+7ZC/sCZmJm6dD9Yw8zAqIHMTnXqT9piXf+kK3Czt/oLy9cDdVxJpO180TfU059tIw13BoqyzjhwbRoGExYXuZ8KqMOfu1qBwM2s8zg88Sq6AYJ2qx+JvaWi9GYB6nAU2FIbWU5Gigqld41EG+aVSHmL8MgER6kq+l41eCi/p2Hmqf8pj+udL9H4MeWs2ANclHKQEii0U9jL0LMyghNEqEuujMzaGXBx+petWTp3Znmcxh9mj3rwph3fqlm97CmaDLuVOPAWCZHHLAf1faQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1b95e491-a984-4986-c729-08df5159206b
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 16:18:55.0810
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: J8d7HOePkHjEEnbQuMATeaQbpwUHrNUJdj1+SfKM2T+AKOu2rX25JR0Emb/U9tMrRStNbV52ilW4GC4H76Sp4A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB7175
X-OriginatorOrg: intel.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_081903_116606_4DE21C08 
X-CRM114-Status: GOOD (  14.83  )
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
> Apply PHY configuration only for eMMC hosts which enable PHY function mode,
> and configure drive strength and bias. While for SD/SDIO hosts mode, bypass
> the PHY mode and select TX internal clock instead.

Could use an explanation of what happens without this fix.

> 
> Fixes: f87b273e4b6d ("mmc: sdhci-of-k1: enable essential clock infrastructure for SD operation")
> Signed-off-by: Long Wan <long.wan@linux.spacemit.com>
> Signed-off-by: Yixun Lan <dlan@kernel.org>

Otherwise:

Acked-by: Adrian Hunter <adrian.hunter@intel.com>

> ---
>  drivers/mmc/host/sdhci-of-k1.c | 24 ++++++++++++++----------
>  1 file changed, 14 insertions(+), 10 deletions(-)
> 
> diff --git a/drivers/mmc/host/sdhci-of-k1.c b/drivers/mmc/host/sdhci-of-k1.c
> index 5fb4692b58cd..01bc0f4bd6de 100644
> --- a/drivers/mmc/host/sdhci-of-k1.c
> +++ b/drivers/mmc/host/sdhci-of-k1.c
> @@ -169,21 +169,25 @@ static void spacemit_sdhci_reset(struct sdhci_host *host, u8 mask)
>  	if (mask != SDHCI_RESET_ALL)
>  		return;
>  
> -	spacemit_sdhci_setbits(host, SDHC_PHY_FUNC_EN | SDHC_PHY_PLL_LOCK,
> -			       SPACEMIT_SDHC_PHY_CTRL_REG);
> +	if (host->mmc->caps2 & MMC_CAP2_NO_MMC) {
> +		/* SD/SDIO: bypass PHY, use TX internal clock */
> +		spacemit_sdhci_setbits(host, SDHC_TX_INT_CLK_SEL, SPACEMIT_SDHC_TX_CFG_REG);
> +
> +		spacemit_sdhci_setbits(host, SDHC_OVRRD_CLK_OEN | SDHC_FORCE_CLK_ON,
> +				       SPACEMIT_SDHC_OP_EXT_REG);
> +	} else {
> +		/* eMMC: use PHY function mode */
> +		spacemit_sdhci_setbits(host, SDHC_PHY_FUNC_EN | SDHC_PHY_PLL_LOCK,
> +				       SPACEMIT_SDHC_PHY_CTRL_REG);
>  
> -	spacemit_sdhci_clrsetbits(host, SDHC_PHY_DRIVE_SEL,
> -				  SDHC_RX_BIAS_CTRL | FIELD_PREP(SDHC_PHY_DRIVE_SEL, 4),
> -				  SPACEMIT_SDHC_PHY_PADCFG_REG);
> +		spacemit_sdhci_clrsetbits(host, SDHC_PHY_DRIVE_SEL,
> +					  SDHC_RX_BIAS_CTRL | FIELD_PREP(SDHC_PHY_DRIVE_SEL, 4),
> +					  SPACEMIT_SDHC_PHY_PADCFG_REG);
>  
> -	if (!(host->mmc->caps2 & MMC_CAP2_NO_MMC))
>  		spacemit_sdhci_setbits(host, SDHC_MMC_CARD_MODE, SPACEMIT_SDHC_MMC_CTRL_REG);
> +	}
>  
>  	spacemit_sdhci_setbits(host, SDHC_GEN_PAD_CLK_ON, SPACEMIT_SDHC_LEGACY_CTRL_REG);
> -
> -	if (host->mmc->caps2 & MMC_CAP2_NO_MMC)
> -		spacemit_sdhci_setbits(host, SDHC_OVRRD_CLK_OEN | SDHC_FORCE_CLK_ON,
> -				       SPACEMIT_SDHC_OP_EXT_REG);
>  }
>  
>  static void spacemit_sdhci_set_uhs_signaling(struct sdhci_host *host, unsigned int timing)
> 


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
