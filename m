Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FCD0606A330
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 14:39:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZMuqW02F;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HH+g2pMv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:To:
	From:Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/Hq3J3ZQofP99GFUI0ORC22mof41DkuPbxR87R3YrXQ=; b=ZMuqW02Fm6BxJgh9DNhzmfz+ig
	Rwfh7Jv1qriQQGDgIietTtdKhw3RXfZ4tYxMRKHz6o4Y9ZIKqDpDEVtET/2gaZMiJ9CaTB4FEVjaV
	e4OJgi5BiUaP58cpn9OhQhiJyJV3mAsI7+wLVGPITRkVjJBOW0qMYTmxzPuISvnvFwPDXPkyze3lP
	p4OWMLWU0L2I157Tk2Adlk7SwiZXY/EBhGS43TLB9VZY6tmYkw6whcssR4/F3hCxVaAU56ZoazqgL
	NsRCALOjvTyq/ivEwFB58kInLZ0MhuCKgs5tXhvAACQnazyslb62Y9jahxQ7rzGUs35QnXrtokTGD
	EPh4GNIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7xm-0000000Ez0j-1Y6b;
	Thu, 03 Dec 2026 14:39:10 +0000
Received: from mgamail.intel.com ([198.175.65.20])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7xj-0000000Ez02-3yW3
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 14:39:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796308748; x=1827844748;
  h=message-id:date:subject:from:to:cc:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=kx5+HBkJKXukmtTogClV2U7ZcS9MDs7TPJkvXRoToDw=;
  b=HH+g2pMv37ThRiX0csu/Q1+aQD5wyEnt/6t/dODZA4MXeTcz48fDqmSU
   kMJ8zG/sXXX3bvNMbjNt961YkbkNz9t5OvRDAQ/Hdv/P43DqKRr+VyDcT
   MLj6kgE2XLuzMc1IfRT0VzxbokVvJOsAcfC3ROaARcU31a+5jdoT/09Ht
   h93tGAMFxj2SA5vKhlLwQORLnxoWbf6sar+H8A62UH8pzB5s2enV9kb9k
   9pqxeCYm9GkOozGczIqZ7ADP9628WHS52GOT5dMBrIc1TEj+ly4zASvvN
   3ijsD9a1kAmogl3xJsovMUHldWxyXLNcn0pK+I5+52uPZNOQ4bR9ryC8R
   A==;
X-CSE-ConnectionGUID: KA3V7zyxTBWBJZFP0kZ4sQ==
X-CSE-MsgGUID: mSvpG+ttRSCh3IKmnLaanQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5316901"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5316901"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 06:39:07 -0800
X-CSE-ConnectionGUID: KxRykRXWQMWctZYuEIZVMA==
X-CSE-MsgGUID: f94nH7fFRmyC1DJDmVwdYw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="14028438"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 06:39:07 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 06:39:06 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 06:39:06 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.29) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 06:39:05 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JKjr8th43oLzXc+PXrcFLRvxecVtOTGmMwVkJgyJTMovf6gTGE9cksT0tjWbtRDyCEnkloEhqIiJWmi0dhuATDO75ri/H4GAAFp9QAurqHSxg/ShKb7heguDw8ssD7FGu9JRNbePYj0sS8oeVr+P5MFqwkZNuCYNo+UsIX0zda8qKj62lWMpeW99Vii+1Kolgqk+u1XWwAO9QPnz/BHoNxFTag15EIcQo8dPhYc/cQ5zg0GgXGnwr7xrNGL1o1kbXla/rfK6KVXdgFdHoHW4cUNtB6OcvJ9zNW9COemiBc2GSEZ2ksTF+A+ff9PxCN41n6bIvZC+coKM0YaukgfOgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kx5+HBkJKXukmtTogClV2U7ZcS9MDs7TPJkvXRoToDw=;
 b=okOQCi2o/LwzRGhnPhugNz8SHhnbXbrybXt9IHHiXbQqoOgy2z/cn0DB95DLNVvNmSZItgqjrme0jysij0gb4z+DLYOdGZj6TDuQK26VOYm8AyUz5YcKQMtlxcM6CATTiK7xbTCFQbithsjCUbrIm1lYEkI7WIlmnu8y7FpPZMqCBkZbiuMOh5E+OmwrlouiPcytSbxYoaVmQBfzxjfwDZsq2RfVWqmohY5d9WDwrTMZshRMXDb0jqEoAYiCfBQyndkC+ZdVYcIXuvcKo39ZhPmZ4SCTrBaP/+7cUMiSJrgvDzxJzNqp4Fv4kSADp5wbVpwI/mPsajgkEAC4kId+gg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by SA0PR11MB4655.namprd11.prod.outlook.com (2603:10b6:806:9d::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 14:39:03 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%2]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 14:39:03 +0000
Message-ID: <14243aae-f715-4575-a4d6-c00d31a5fe6a@intel.com>
Date: Thu, 3 Dec 2026 16:38:57 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND v2 4/8] mmc: sdhci-of-k1: Improve power control
From: Adrian Hunter <adrian.hunter@intel.com>
To: Yixun Lan <dlan@kernel.org>, Ulf Hansson <ulfh@kernel.org>
References: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
 <20261201-07-k3-sdhci-fix-v2-4-6645f4fe6eb1@kernel.org>
 <ec0687b7-f608-46f6-882d-ed6bc7fdc7d8@intel.com>
Content-Language: en-US
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <ec0687b7-f608-46f6-882d-ed6bc7fdc7d8@intel.com>
X-ClientProxiedBy: DUZPR01CA0250.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b5::6) To IA1PR11MB7198.namprd11.prod.outlook.com
 (2603:10b6:208:419::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|SA0PR11MB4655:EE_
X-MS-Office365-Filtering-Correlation-Id: eb165f10-2898-4d77-723d-08df514b2cdd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|7416014|1800799024|23010399003|4143699003|11063799006|6133799003|261009223027099003|22082099003|18002099003|261102123227099003|56012099006|261021121427099003|261028144727099003|10067099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: Zdc4jxO9TqJ8TKaNIbTf7sokJl3MJCEUCL/u1lgdv8++iz59tybnxRwPg3TygUhS+tP90g+WN3B0b6aIpKXsmNlooktaW8yvcRU+uoR+opN1iyka25gZTnOwjBL434a0IfjenBn9wbokgUFB0PzTnXtzmcqeLy4aoSdiqRnjysDd5emC/LXlkX6n01J9nq4Qv3k4/iCDMXvneOYVsz5VWtknmniHl2tm8HY/dRyRuQhMMRfv5skt9E5g8JrGjrFqlxe4Ho5240uSc6zU9qvHgxj7KGHS4iEeGdd2CjdxF7thfYoF5Y1p1sKAEzSllmQ1OthMcAMrrul/hJVko4He8Qfjg3Wlf0C6TnwkimJPnkWP9BqyDfSqwHdzho825DvHCppKQ3OZdv52S0RuOPISJehdvafoCpD5REL4s+pzNhrraY3FCQX7XkOJ4YIyHs34+Cb8wccTl8LtlfLWuqOU1gtECOTDcnuz8Pi4r5ozrDV2nNC+5u1GXuls+B6zxvKPYE7X7c+v372NvsoiVKUjV/CnNLMrMevqFwyXUgTqfKa36QLCeJFN3WxHIWeXEaYWcCc6ZQ35invJ4q6pGLfR359dxENKJDukZWcQ3so+1mO5XBSxaa/jUXM7vbxSWPIRSooqGIgAnaCEuQq6WnsZIdizrP3vlupBj7RuFQJkN98=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(7416014)(1800799024)(23010399003)(4143699003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261021121427099003)(261028144727099003)(10067099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MkYvMmtrTHNsVnpnU0tXUXpnM0ZZZFV0Z255bzdUOEt5bk1kUi9aSkttbGl4?=
 =?utf-8?B?T2hUMUJSYnFUUGFBVi94a0NYVGpFRFhKbU9zZkpSMGQyZTFPcnVvTWo2U0la?=
 =?utf-8?B?RVc4d2VXbS83Q2VYL0RORGVMcFhZVmhDbmpheFZpeXZQU3Q4V2dGN1hveUlD?=
 =?utf-8?B?aTUrOFRJa3ZnQ2IyTS9ha2RiWUlETkpKNjdoaU5EYm5pOEw0QVo4Q3BabmxJ?=
 =?utf-8?B?bHZuZHZqRURUcmJCTGVnM21BVzdJSDdEWkNOZ2JBakFTa0tzbE1xV0FQOTds?=
 =?utf-8?B?eE5tOHFFWlcwWUFZRGFGUStucXZnNDFET3VWbjQvcTZMbkZ3WjJtMldxN1U3?=
 =?utf-8?B?YklzYXRnS25CdkhXU3FySGgzL0pQb1RrTi9KVkpwWG56NTVFK05zUHRHUGEy?=
 =?utf-8?B?aUtERk04ekJWb3JCeCtqOW1vN3pPM2h0cjhoWmIvcnBUM1poMEd2dG5LRmxj?=
 =?utf-8?B?ek9lNlhkRTFhTzNwSHF2K01KMVJEanhCdlQyR1NSMVFjS1h4MHBOcFZVRXpP?=
 =?utf-8?B?L1JTUmJYOU1XSWxGVkg3ZEMrMEFJYThweVo2bVdRN052LzZRSmV0TytITGls?=
 =?utf-8?B?QUtTT1NuOXE0RUxOM3BxQkR3Ymt5ajVDUEtVbHBQcmllR3F2KzROeFNyNE1a?=
 =?utf-8?B?bFlXMUpOcFNTWUd3ZWNhNDlzbjllR1piTHo4V0NabG1wVHJJbHZkeERSWURB?=
 =?utf-8?B?bmQ3VCtUR1FSNEhLaE4wQ3JEOVlkbmZWZnAwNGo2WXpVUGd5TVdaNzM1ZU5W?=
 =?utf-8?B?eWJtVW5KNHkzQTBsSzNXeGRzNVZlVm1qK1MrN2YvYzdieEVSaXNkN0JseUZ4?=
 =?utf-8?B?MVl6ZnA5cndObEk1dGQxQXA3Tlo0V3E2cWtORHR0MmxtQ1poRkVlbFYzL1Ji?=
 =?utf-8?B?amNvbisxWTZuQUxwN0o5Q3lUT2s3cmc4bnVuUllxTm15MHdhYStsQWxzRThK?=
 =?utf-8?B?NmpqY3dpOFJDWkFyMTU3VzhrNlE1MjFWbGVjMWhEcVZlRmJwc0wzc28yM2xW?=
 =?utf-8?B?VllUMWJ5VUhhVFZWeXBabVVCRFZFYkp5dFpaOFRRWGhGL05UYVZaUXJQSkpl?=
 =?utf-8?B?WEFmdHlHNDNyUW82OWZ6TGM3T2ZSUVY1aHRUK2J5Q1RVY0JvdTdtTWZHTEZH?=
 =?utf-8?B?d2h1cHhETlpqOXJZY0NPVHZmY1RDTUJaeWdQZEdoOXFybmhEN2NhZGE1MGV0?=
 =?utf-8?B?MjRmTW52amZoRkxrWkllL0F5V3o0M1Y1UDZHclZBVko5eVpqMGJjVHMzQy9n?=
 =?utf-8?B?eWdkaG9SQ2FlWmxndzRnUWtKTWxEeXRMbWtPNzg5d1hmY2ZocHVqa21UeXJN?=
 =?utf-8?B?NkNoZTFzZnNFcURIbFF1RW1WSUM5OGxWZ0RJSkJjbHI1SW91KzZHb1V0WDht?=
 =?utf-8?B?bzhHc2o5MnJiWURnSWFjTDd4MUUxS2RYWTkwTUhYNytSZGh4K0tSTVJNOVNZ?=
 =?utf-8?B?bmV6RHFrNE5iSmswbGgrY05DdDFGK3FtMGM3NVlxTUp6eGZhL3VEN1B1c0xE?=
 =?utf-8?B?cEpKRGlRVkVkcFovODducGtaaHVQSHNJNitkakNoSjBPYm5WR3RDZ1NjSnBS?=
 =?utf-8?B?czRhMVVIbXpLSENidVJ2UXNWaXIwQVc2RVdqQ21PU2dVQjVOK25Oa0FTREhv?=
 =?utf-8?B?bnNPTTEyZ3Z3WkFYY01sd3FrMjdLK2VjVzVIQy9oZDZmdE9hSW42V3krMmIz?=
 =?utf-8?B?d0pFZ01MOVZHbWVIcStRRThsc3BsZjBqNW11ZTBMeVluejQ5Uk03VGJMckpM?=
 =?utf-8?B?V3paV0pJRWlVdk5MZlM4eTlUZGhtM1dsYW9PMVRLMHFzVkttZkJyVW03MHgr?=
 =?utf-8?B?ZDFMc2gzKzRpNUd6eG1GcUlYVE8vWlJjNkFDWHdxTWxGWjNUNHRlc2VtVWd1?=
 =?utf-8?B?Yi81eTZNVHRpQ2dSRVVUQys1UmlLSWlrcTJ3b09FWEs5cjdycGJKLzBDa1Vl?=
 =?utf-8?B?SG1aODZuZjlLT1ZDVmlDOFRNOFk4c0g2RlphZFh3YUdBdzVtMElFVS8rMjdB?=
 =?utf-8?B?SWRkbnhDeDNDQTNicTFxakZBRGp1STlvbnRjeG5RTng3VFEra1VrdGxKRUlB?=
 =?utf-8?B?SU9Tbk1zUERYbXFubHZyM0NlOW8rQ1N3NWdHaWd2WGhyaWwvQk9VWXFiNzM2?=
 =?utf-8?B?K242OWNuUTN3TTZpSTZJVjZldmIxeVZFdTdHaGd2dGg2cnIxU3BoSjU3bjNM?=
 =?utf-8?B?bmRFM2FQTEoxbVh0VlZBSmM3a3p0azFhLzdqTGw3cmt0eFZCbUFzbEtpQjlr?=
 =?utf-8?B?M2NTSnY0M0VIb05wa1JETjluM2UxcG1GTnphMDZpUGVRNzUycVdlYlh5VStB?=
 =?utf-8?B?Nko4WG9SbGIxUTdZM0FuK2prZnA0VGt3VjNzRHk5dXp2UEtkdEJ2YXR4RnZO?=
 =?utf-8?Q?+TQWW4Ye4XUFRkO4=3D?=
X-Exchange-RoutingPolicyChecked: nQlKV5rzJzqcpuej5WBqGZIUKagTPeqz/FX9SJtgymR5b423g2B/BcLLOq3ntSDd9KunVraogq/Zd7suWRiD0vTgNbqdzBS076FGG0aEWzcqLthZQlCnVqNSj8YURQkcloCFTBIX8qJJpNwGER/1YLcYPGBXFR4DrUmK+WjsxtHhe1xSsT/7Xhpg9JHIo+mdPWEZhOmoHanPt00Vek2QVaGtcZ8cSdA0hiKcfJQ/1liUsWnnKyla4rGbZC7FpTJjk9D/1SSbsLMvD+k6P4L790GWATFZqlAWXc0aDrjYFVEyRWB4zso+QzVp5+gUGZMQ2YKrqCOpK7VqWI/Y+cgAnQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: eb165f10-2898-4d77-723d-08df514b2cdd
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 14:39:02.9875
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gTx2rNqYnFxC/NbY2B2d9xeOVjE64CU41AgZbJB+Tj/A7WcP9zepQnh5vzeEeFcZqAYDkZIgkc7zf3xMEfjrmw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR11MB4655
X-OriginatorOrg: intel.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_063908_050087_1DE8D7AB 
X-CRM114-Status: GOOD (  11.69  )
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

On 03/12/2026 16:03, Adrian Hunter wrote:
> On 01/12/2026 12:54, Yixun Lan wrote:
>> From: Long Wan <long.wan@linux.spacemit.com>
>>
>> The default sdhci_set_power() skips the SD bus voltage select field
>> entirely when a vmmc regulator is present, leaving SD Bus Power in off
>> state of the power control register. To fix this, configure the bus
>> voltage explicitly.
>>
>> Fixes: e5502d15b0f3 ("mmc: sdhci-of-k1: add support for SpacemiT K1 SoC")
>> Signed-off-by: Long Wan <long.wan@linux.spacemit.com>
>> Signed-off-by: Yixun Lan <dlan@kernel.org>
> 
> Acked-by: Adrian Hunter <adrian.hunter@intel.com>

Although it would be worth explaining in the commit message
how the issue manifests i.e. what happens without this fix?

> 
>> ---
>>  drivers/mmc/host/sdhci-of-k1.c | 1 +
>>  1 file changed, 1 insertion(+)
>>
>> diff --git a/drivers/mmc/host/sdhci-of-k1.c b/drivers/mmc/host/sdhci-of-k1.c
>> index f86f3636f5a9..5fb4692b58cd 100644
>> --- a/drivers/mmc/host/sdhci-of-k1.c
>> +++ b/drivers/mmc/host/sdhci-of-k1.c
>> @@ -497,6 +497,7 @@ static const struct sdhci_ops spacemit_sdhci_ops = {
>>  	.reset			= spacemit_sdhci_reset,
>>  	.set_bus_width		= sdhci_set_bus_width,
>>  	.set_clock		= spacemit_sdhci_set_clock,
>> +	.set_power		= sdhci_set_power_and_bus_voltage,
>>  	.set_uhs_signaling	= spacemit_sdhci_set_uhs_signaling,
>>  	.platform_execute_tuning = spacemit_sdhci_execute_tuning,
>>  };
>>
> 


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
