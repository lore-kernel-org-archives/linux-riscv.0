Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 180DA606A33A
	for <linux-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 16:14:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FJRJ/24j;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=e6Rwm4tc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=oVgOxcok
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Cc:To:Message-Id:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=nCT4yegP2I0Hg4+zjTCwRsO8dVPlrBlC4CbxZ/alASk=; b=FJRJ/24jeW3l+ESQQPyDPNf1rV
	RyGW1HpiuriPQ5KaYYwQrvHio0JWr45z74xxBIRb9VBF2dAQemuaCLBzdu4y+XrvqS2vctr/1Cts1
	trkKtgXu+UfuBwAIBuJzP+kVTy4fQo4q78QluOi2CHuobLfzgYprZq7PbOAJzU8pL0d+5L8qj+sYd
	aMt083X0HRsIVOVTCPd1tyuevYJa3hlJyE4llpyxryFQtD9la4PJuLxa+FTEmeFrSsJA91PFbOqXQ
	0fcdPSmB/vImYbvFHWdlteSpeVxdI1vtg+4SeiNMvexPeQ4b3sKNwhQky1pwud7qLTdmyVN0O3QRC
	eplkBp+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfg1s-00000008XRO-0hu5;
	Mon, 21 Dec 2026 16:14:28 +0000
Received: from mx0b-00128a01.pphosted.com ([148.163.139.77])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfg1o-00000008XR1-42Vt
	for linux-riscv@lists.infradead.org;
	Mon, 21 Dec 2026 16:14:26 +0000
Received: from pps.filterd (m0375854.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFP2WO2898674;
	Mon, 21 Dec 2026 11:14:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=DKIM; bh=wFiVEgXpyHLwNrFb
	P6+wR9MK1kmV6OYMNFtbJXTigh4=; b=e6Rwm4tccxHOOg+JB3f2Rnjbbcoc7Apb
	3f1bRgsKjewFNHWzx3UI32oIGpj5YeVxW+IVnANw5aNfbdu+jA9V0GiUyNfCrvuq
	xbadQkvFtNdiEVx0fFSBLUw6ld/9A3SHLmJSH4md8Np/dE5yCbHaldtktC0KAHj5
	MBOY30p8q72Tp/Tpj7jfoESq6dMzWFbgGhweY8VaRjKgOf1cEb5jxftcpp4o19jQ
	1tOBVidcj5m/+gh3ZTrnaFotwH3hXwfiVQ/4aJWT5QEzL9ErMNH4IP5iz/aV3YDH
	8qVsjfVIcAo5ZSvQVwkeM0hJDd+sK+enusl3AefnMRFTUSzeDOO/nw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=DKIM; bh=wFiVEgXpyHLwNrFbP6+wR9MK1km
	V6OYMNFtbJXTigh4=; b=oVgOxcokI4DKd6g/uIKGglPgz3LTh+7AcpyqUZMkFrE
	OH3S/tgqRu+Gx61wxONHJbfuFL5jrzg9CkudnmOnNNftWK20l5PWyGHhh92EEW2G
	EfclT4X8cEx8O1SPBc8CKHLz7cf8KWK5OjwZrQYKmI0A5BVxPaJvlOwN8S0DInVM
	ODKzfWW234iYXu/8oTZ7HppNtTD5Eny62Zs/wloZY2vkk9LV87Z9h9OC1kQ3ZhEQ
	mp5gJu7qyIT8+2K/pADvtjUAyp2fe95nEqnoDqo5C/a0zZk54VNyClq613HsKval
	kyvSTIQY5Y6L3Wc5bM6tBj0PD4sTWcot+jhdUMhum5Q==
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11010003.outbound.protection.outlook.com [52.101.56.3])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jpcukw1ew-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 11:14:13 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rhfmn7rM8QXibOUZ6DFlXKn4xxQDMHTy5CXKOAQR4WElZa4rDFJ7IlPbdIyLIwIpM4FNaH/9a7Zs7Vl5sbBggSA2uY29v8j/TVnwLlTmbldLo4rxA80wzmqdIqDABCYb7O4IMQWmjLsPjC2KshEYbtu5Wx+nh2/WQ+y8qWBERrps2SGt0OU0ZMKq3HxR84/OoN09TtSjICyjsX1Dak7YcOjzmISO2WTqvSZMh+Vtuw8dALMQkqVySA4DRkz51bUTN7J4/H5/jh42/gMu3zUudK7wkdz1eSYbNl6wuAKeA768NOwq1RfZVDc6g7WnbuCVF8AVWRIo4X0wrx9U85hkog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wFiVEgXpyHLwNrFbP6+wR9MK1kmV6OYMNFtbJXTigh4=;
 b=CVZ4ECKp5u8LnsTPUDkjCguH1sBrihR1hC3xIyvmLUblydt+EIijpdeaxrV1jJ2Bk/iEVX2+knW+wR8gt7gL/W12IAXpETLXOi+ZarJviB7gorJG10PqJsjyC77cMILklaLTc9yiv13zbJmi55VFbBMnjz+SKvZttggMZJJf+hcch9CVBlsoGPl3kLnRTVgVUm0Vv+Ff/7qffmx0yaZrNOYxTjW3Lj/JIp/s6YiPGyrLK2qIcNb0UTJVqAzvEdC7T0E3Be0MiV/ZpYUQkbCoEOM97cb86n2pPN0LzHktSdgY+NbhuuB356R3ID1n5EyYsCZbiT6llGMv9XedWdsiuA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from BN9PR03MB5977.namprd03.prod.outlook.com (2603:10b6:408:132::11)
 by PH0PR03MB6383.namprd03.prod.outlook.com (2603:10b6:510:a9::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 16:14:11 +0000
Received: from BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3]) by BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 16:14:10 +0000
From: =?utf-8?q?Alvin_=C5=A0ipraga?= <alvin.sipraga@analog.com>
Date: Mon, 21 Dec 2026 17:14:01 +0100
Subject: [PATCH] reset: k210: fix assert of resets with a nonzero ID
Message-Id: <20261221-k210-bit-fix-v1-1-914548dbd810@analog.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXM0QpAQBCF4VfRXJvanbDyKnKxGAyFdpGSd7e4/
 E6d/wLPTthDEV3g+BAvyxyg4wiawc49o7TBQIoyTaRxIq2wlg07OVElhjObGJPmFsJldRzmL1d
 Wv/1ej9xsbwPu+wHqOY6ZcAAAAA==
X-Change-ID: 20261221-k210-bit-fix-047e6a47758a
To: Damien Le Moal <dlemoal@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Palmer Dabbelt <palmerdabbelt@google.com>
Cc: Damien Le Moal <damien.lemoal@wdc.com>, alvin@pqrs.dk,
        linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
        =?utf-8?q?Alvin_=C5=A0ipraga?= <alvin.sipraga@analog.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: AM0PR02CA0136.eurprd02.prod.outlook.com
 (2603:10a6:20b:28c::33) To BN9PR03MB5977.namprd03.prod.outlook.com
 (2603:10b6:408:132::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN9PR03MB5977:EE_|PH0PR03MB6383:EE_
X-MS-Office365-Filtering-Correlation-Id: 4400b0e6-b470-4cf5-f289-08df5f7d7286
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|11063799006|5023799004|56012099006|18002099003|260925022911599003|260925021311599003|260925021911599003|10067099003|261009223027099003|261021123027099003|261021121427099003|261026121527099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: rbNC1N6kBIJ7hI6j89Ve90TiO8vGn3KlknLXXjlItIKzC1AB/ydGL0SO+rhob89cOS/feGNanHM02loqBWnhdx1B9lVPznkxq7PvfsdGGKL3XYbVrszE7NEudpDoG51F5IeoGRy7K107Leualz4zn4Ml/5aGOpLnYPb5y7QwY58esTgP+8v9SV1ojGDCdb2y8UYWmEgivINIQmfwGgIc7UhC0WwDO778sJXb51kSGgTQE3t0E8dJCigZvhenwL8tSW3l0XsEOD4YzGTkQVpuv9bjBROVGLK2PLZ9D4R/zxxc6IRXLgGpvVHyh6E3A72sxlWHWHemWmN1M69cXg2+te8+yI2s8IItqZBzPHN4OAX8UDrW++l9BX37xJkFXesJG6pqrgpOtguYOwhoDVjKp3gzy+J22UMlp72FbXv508QML/IeGMEXZyzmyU3bmAjIMyVVqt5bj4YDnd3cajkVk4LXWHQ6y7g7gsLN5NUiC4HeQgcpNsBWccUXjTCGgcl7XTWqRLky6xzpwN0iilcdqr/pz7FjnnbQn+TtJNzqYetadQpKJL55zu9v9qu/LAO3qpLGG9GeMazq2MQIkFTRJKwGOfXaAuZRTWn/5f7E12wy/aTZvV4+o4+nqF8OmrYRz0HgLpkIuxBFix4kC3tIPGHkb67x0GeuVqpL22+H6V4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR03MB5977.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(11063799006)(5023799004)(56012099006)(18002099003)(260925022911599003)(260925021311599003)(260925021911599003)(10067099003)(261009223027099003)(261021123027099003)(261021121427099003)(261026121527099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bjJORlpnTWptWUE4dk1LY0FaWWxGVGVJTncxRS84S2lBMFdHSGx3UGIrZnVh?=
 =?utf-8?B?cnZZMzNDS1Y0M0dXdHdzSFB4MzBxbDh3dE1UdlI3SmVKQTh1WmRmdHhTS1pn?=
 =?utf-8?B?VldDRjlIemR0MnJQUnJZNDQvbS92ZHFMUjRGMmNCY0FlMjZVV1l5M1Npc3I0?=
 =?utf-8?B?bmJpbk5wMk9hM1VqSk1Nb1dtR081anJyQ1FxcjVaSitrcmtmU2ZhSFlBTWpS?=
 =?utf-8?B?WkZPU3FYczB2MDJkMFdDNytYbkt6N1YreHFHeFU4R2FVZXFpbEZyTzVadW9o?=
 =?utf-8?B?K1pWaUcrRmxwdVE0OGd5elEzdlp1SFozSEU5c2o2anY3Q1NVM0VTRVBvclV5?=
 =?utf-8?B?VzZrbGNEZktZM0h0cERsR2hZWTdFN3pMdjdsZmpnd1lkUWx4dnFuRFd5MDhv?=
 =?utf-8?B?SGlWL3lQaUdaWTIyMUo0b2l1RC9JVWNybzZFZk01Q2wxZzB2M3BpSzVLRk0x?=
 =?utf-8?B?RzEweG91M1A2bnBJZm94N2xpNmNFaWMrczE5VWorRjdqMDhDbGhoR1c0Tkw4?=
 =?utf-8?B?amhiTVZYOHMrb01VS2pRMldoZXJPR05LTFEwaWw4UG9hcnZURHUvM1pNUit6?=
 =?utf-8?B?Q1ZDWFNoZkNTbG50djYrZjFzSEVDV2c0VVdYeUhJck5ITE1vbzFOWDRhK3Yv?=
 =?utf-8?B?dmU0WWtBbm9HTTFybklsdWZnelo3US9nVXh4TXlSVi9oWlBJQ3lFaEVRa0Vr?=
 =?utf-8?B?c0w1V09lam1aNlJPSDRmc1ZkMWwzNzJIVng5RTNuVTE4TS8vakRpMy9saXRE?=
 =?utf-8?B?VmpJRWNnVXlzcW9TNkxlS1NHWUNXRk1IRmlGMWZYQjNXZ3VCYTBlN2JpVXlq?=
 =?utf-8?B?OEk2dVVsbXloRzVNQnVMYStMdmcyVUVVK1B6d3FqM0hXQkV2YTk2NnhQUzNw?=
 =?utf-8?B?UlBZUmc3cDFDbEsvS2hPK01ZOXhOS1hJSTZTNXFERktiYnU5MGd2MDBVTHpB?=
 =?utf-8?B?WjcrRlpRSlNnR3FZTUwwdS8vUkdmWVM5MkwrYmtLRmprMmVjMG1Ha1hRUHZT?=
 =?utf-8?B?MGtvSEJJSXJPaTFFZld2YXpsSE5mSDlXdmNJSU1qTXNzLzg2MVB5Y3ZyMHpB?=
 =?utf-8?B?ZE0xWGRpdXFVTHROWWVMTG5MZG5EZUhFVUpjVzByZzI3bGx4TEVwTml6VXRn?=
 =?utf-8?B?bVYyVVdCQnNIQUhWaG1DdjQyU21QRlN0dmVZcXZ5Q0h4clNCc3Nra01YTENP?=
 =?utf-8?B?ZzN5TDMvK1V4dlBGTGxrcDJZY0RQZU1MUzV0NndvZGgvNEt3RkRsbWhHSlpO?=
 =?utf-8?B?U0xZSFdnVmJwamlQZXhVMGMreVpPcGxVanJGMUlIcEViNVBSQ2l0ZG12dFFs?=
 =?utf-8?B?ZmhITUF5bEJ5QkRDSWtaY2lrazhEVTdYaWkveDJEV2RDemJ4M2xIU2Q1SjIv?=
 =?utf-8?B?RGFwNVBKeElVOHh0TUdOQmVweEhWTGM0Ky9PcHRIZjZVUmJENHRBMUx1YVc3?=
 =?utf-8?B?OStrNU1nbyt2d1NERW9YcGNKVk9PQ2VtMVkvYUFtaHIrNDNkSW52SWtIV3dY?=
 =?utf-8?B?MTVJMExvR3JiZjFOYmNwMnlsZXVkMDVhM0lWUk5zeEI1NTNqWUkvU0Nxa2pu?=
 =?utf-8?B?amI5VTkyVHdMb3Y1MHkzZGpvaTA5ajdjT3k0WDFRUmxYQjZKc0p4cmtJS2ty?=
 =?utf-8?B?a0tCRm1mYXVRNjBwQTA3d2Q0Vnl6cDVyNHZzUzUvNEVxQ1ZIK0JHalNCUWFJ?=
 =?utf-8?B?bE1GeTdpdks0TkxEQTNkUy9lZE5VbDJtSGhIYzNtUWRNcXU2bm9VNG1obGNR?=
 =?utf-8?B?aFdsZkVUT0NqVzFoVVgxQXU4TmNrWHI1MlNsSXJiWjJMM2hPa3Q0Tmc1aU81?=
 =?utf-8?B?czhXWHFhcTlpWHV3VmpkQlhQaURyUWRqZ0kwOGJWZ1dPZ09Ha2NJTy9DbE5v?=
 =?utf-8?B?MnBWTE5hWXNscFJNZ1krVHlkSW83V0hOMWU5VWRMMzhVYWVJdDVxTmgzZGo5?=
 =?utf-8?B?TkJMaUpJdXdBYjdHNjQwN3RLakppZlhkWmh2SXN4U3k2UlBPR1kwWDBpdzVp?=
 =?utf-8?B?UXNJVzJlWHlLRlptN3JIajFMQmptOWVFT3Fpb0M5d28wWURYSFF1TW9oOFZH?=
 =?utf-8?B?bUN6Sy9zQ3gxanY4RWE4S0tNak1ib1RJTmo2Y2RBL0MwR3FuSXo1UndpK0Nx?=
 =?utf-8?B?ZlBSeEYxNUIrWmliTkZES3FsVVVVRmpmeTRVQk5OcDBjSndSWTBqZHBjWlZ0?=
 =?utf-8?B?cXgwNTV5bVFTOFVLVzdYZ2RTeHFiTnRZQzFCVHNkZXcyUFlvTnpreURHUmJK?=
 =?utf-8?B?QkR1QUQ4N1J4Nm5WeWZEaE9YMFVBRHZmTHpzZ3R2VFlMcGJPQmoxekJlNE5I?=
 =?utf-8?B?T0w2OTM4VGR0Mld3N2ZNZE1pak1TWGV1bXM0bkdjREM3MWJpbmRoUT09?=
X-Exchange-RoutingPolicyChecked: jobNZP+4z/j3XjiCBnGjBQ1RL+s0va/TYG0OYVCbP+JTBnZu+q/O0ill3hcHNicb6dVQh4iB4ZaA13whQIOwgTvp5H0fPaJ1het3iy/ccXrd/zekPOtODA3wAzgNfat21XZmXy2LmR/96u0kAeFuoRbBCBmTtmxzTpTaq6vZydSJ25X1S1JGopiMTpxHX1A0fSMkej7JgmUV2cK7TQzJv5Tn9MSk6DchkxTbQthw6r0iZHSN98w26TWH1mbJXJ/W0cWcPOnVLQ8PLcaQsUM/+lZCZEbvjPWL+FPnIgCiTSP1D0tT6IKl6QNYa/PZv1NAualYQ1f3C6OJUWsjsi9Hcw==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4400b0e6-b470-4cf5-f289-08df5f7d7286
X-MS-Exchange-CrossTenant-AuthSource: BN9PR03MB5977.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 16:14:10.9389
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SNS4dPK2jMpJshO8cTMUj0Fb2MdrDDccXAtbU1W0ktvj4ge/LFAmnGnN8o7wh/MVIB5Gok3WMq3BzKkHW5MAf+lslJSzEDedgQYRYSMKTm4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR03MB6383
X-Authority-Analysis: v=2.4 cv=frhJ914f c=1 sm=1 tr=0 ts=6b295055 cx=c_pps
 a=miQpwXaPIJxEFudIojRT/A==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=iZSIUCweCk2Oy3QsdGPA:22
 a=gAnH3GRIAAAA:8 a=R0L79je-F45-frS5coYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzOSBTYWx0ZWRfX8MaPoTqHRhUM
 +emFmDvmeckqtZKMwLg522nh8KK1BPdo1c7X2cDAUwfsG8ofB/XHMaWjwOhj3OyZ9xC9Q4T7yC+
 AjNtgp2SDFluJegHu0RZ8dlJvuZ9MbrjgRYLxZ7Ozkh9cjiIkpCxEuufJHdTMtDmfIdF7Z10jfy
 PDE7Mn15yCG661yHebrO7ycbDDbi8o67NJg4bfNK+2lwplVeulkxhTFCU8At0e9oSwEaARDCO+f
 mF4f7nVqv4GCmhmyGOen+og3mMXbMmoQkhe5kZlsyn+hyhNfJAnOVSt1tNtgv5y823iTXetRuKC
 zCO9SZLqirKGaQ/z3ouvnVcRFtd8TDwbqgNYUqHew5M8ODEsN2lUWlOi+0cSq/CkT093vX/v4qx
 flvSHrmNW4T/OB9Qs8FF7ScmsW9YVvUVE7+e+K+ybR7re4iv6tac6fHP3t4g66by35ZLh2ToDyd
 Kewo2frE8PMNFJZRyRQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzOSBTYWx0ZWRfX3Ap3989Qxf/W
 ROmNyScLjaDXyk/3BahVpghXcxA+OMugqb/llXEEWOuKwpug7VcuqEJUNT3zQcLmZBVQ6Uy9DLJ
 i6uOOAIy2tr8WUOdnm7jwtBiksnenbC/hcoMp3KHkcM1wu6g+9DE
X-Proofpoint-GUID: 3EzO72BKWcYUgQSTTEciMDLi976DiRIZ
X-Proofpoint-ORIG-GUID: 3EzO72BKWcYUgQSTTEciMDLi976DiRIZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 priorityscore=1501 adultscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 impostorscore=0 malwarescore=0 phishscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_081425_126303_98460B29 
X-CRM114-Status: GOOD (  16.60  )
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

azIxMF9yc3RfYXNzZXJ0KCkgY2FsbHMgcmVnbWFwX3VwZGF0ZV9iaXRzKCkgb24gSzIxMF9TWVND
VExfUEVSSV9SRVNFVAp3aXRoIG1hc2s9QklUKGlkKSBhbmQgdmFsPTEuIEJ1dCByZWdtYXBfdXBk
YXRlX2JpdHMoKSBvbmx5IHdyaXRlcyB0aGUKdmFsdWUgYml0cyB0aGF0IGFyZSBzZXQgaW4gdGhl
IG1hc2ssIHNvIGZvciBhbnkgSUQgb3RoZXIgdGhhbiAwIGl0CmNsZWFycyB0aGUgcmVzZXQgYml0
IGluc3RlYWQgb2Ygc2V0dGluZyBpdC4gRm9yIHN1Y2ggSURzLAprMjEwX3JzdF9hc3NlcnQoKSBk
b2VzIHRoZSBzYW1lIGFzIGsyMTBfcnN0X2RlYXNzZXJ0KCkgYW5kIG5vdGhpbmcKYWN0dWFsbHkg
Z2V0cyByZXNldC4KCmsyMTBfcnN0X3Jlc2V0KCkgY2FsbHMgaW50byBrMjEwX3JzdF9hc3NlcnQo
KSBpdHNlbGYsIHNvIHRoZSBsb2dpYyBpcwp0aGUgc2FtZSB0aGVyZS4KCkZpeCB0aGlzIGJ5IHVz
aW5nIHRoZSBtb3JlIGV4cGxpY2l0IHJlZ21hcF9zZXRfYml0cygpIHdoaWNoIHdpbGwgc2V0Cm9u
bHkgdGhlIGJpdCBzcGVjaWZpZWQgaW4gdGhlIG1hc2suIEFuZCBmb3IgYmFsYW5jZSwgY2hhbmdl
CmsyMTBfcnN0X2RlYXNzZXJ0KCkgdG8gdXNlIHJlZ21hcF9jbGVhcl9iaXRzKCkgaW4gdGhlIHNh
bWUgbWFubmVyLgoKRml4ZXM6IDVhMjMwOGRhOWY2MCAoInJpc2N2OiBBZGQgQ2FuYWFuIEtlbmRy
eXRlIEsyMTAgcmVzZXQgY29udHJvbGxlciIpClNpZ25lZC1vZmYtYnk6IEFsdmluIMWgaXByYWdh
IDxhbHZpbi5zaXByYWdhQGFuYWxvZy5jb20+Ci0tLQpBbiBMTE0gZmxhZ2dlZCB0aGlzIHRvIG1l
IHdoaWxlIEkgd2FzIGRvaW5nIHNvbWUgdW5yZWxhdGVkIGF1ZGl0aW5nIG9mCnJlc2V0IGNvbnRy
b2xsZXIgZHJpdmVycy4gVGhlIGZpeCBzZWVtcyBvYnZpb3VzIHRvIG1lLCBidXQgd2l0aG91dCBh
bnkKaGFyZHdhcmUgSSBjYW4ndCBhY3R1YWxseSB0ZXN0LgoKSWYgc29tZWJvZHkgaGFzIHRoZSBo
YXJkd2FyZSB0aG91Z2gsIHRyeSB0aGlzOgoKMS4gazIxMC5kdHNpIGhhcyBhIHdhdGNoZG9nIHVz
aW5nIHRoaXMgcmVzZXQgY29udHJvbGxlcjoKCiAgIHdkdDA6IHdhdGNoZG9nQDUwNDAwMDAwIHsK
ICAgCWNvbXBhdGlibGUgPSAic25wcyxkdy13ZHQiOwogICAJcmVnID0gPDB4NTA0MDAwMDAgMHgx
MDA+OwogICAJaW50ZXJydXB0cyA9IDwyMT47CiAgIAljbG9ja3MgPSA8JnN5c2NsayBLMjEwX0NM
S19XRFQwPiwKICAgCQkgPCZzeXNjbGsgSzIxMF9DTEtfQVBCMT47CiAgIAljbG9jay1uYW1lcyA9
ICJ0Y2xrIiwgInBjbGsiOwogICAJcmVzZXRzID0gPCZzeXNyc3QgSzIxMF9SU1RfV0RUMD47CiAg
IH07CgogICBhbmQgSzIxMF9SU1RfV0RUIGlzIDI0LCBub3QgMC4KCjIuIFBlciBjb21taXQgMWJm
ZTg4ODkzODA4ICgid2F0Y2hkb2c6IGR3X3dkdDogYWRkIHN0b3Agd2F0Y2hkb2cKICAgb3BlcmF0
aW9uIiksIGR3X3dkdC5jIGNhbiBvbmx5IHN0b3AgdGhlIHdhdGNoZG9nIGJ5IHJlc2V0dGluZyBp
dCwKICAgd2hpY2ggaXQgZG9lcyBsaWtlIHRoaXMgaW4gaXRzIC5zdG9wIG9wOgoKICAgc3RhdGlj
IGludCBkd193ZHRfc3RvcChzdHJ1Y3Qgd2F0Y2hkb2dfZGV2aWNlICp3ZGQpCiAgIHsKICAgCS4u
LgoKICAgCXJlc2V0X2NvbnRyb2xfYXNzZXJ0KGR3X3dkdC0+cnN0KTsKICAgCXJlc2V0X2NvbnRy
b2xfZGVhc3NlcnQoZHdfd2R0LT5yc3QpOwoKICAgCXJldHVybiAwOwogICB9CgozLiBTbyB3aXRo
b3V0IHRoaXMgcGF0Y2ggSSB0aGluayB5b3UgY2FuIG1ha2UgdGhlIHN5c3RlbSBnZXQKICAgaW5h
ZHZlcnRlbnRseSByZXNldCBieSB0aGUgd2F0Y2hkb2cgZXZlbiBhZnRlciBkaXNhYmxpbmcgaXQg
ZnJvbQogICB1c2Vyc3BhY2UuIEFuZCB3aXRoIHRoaXMgcGF0Y2ggdGhhdCBzaG91bGQgbm90IGhh
cHBlbi4KCklmIHRoZSBhYm92ZSBob2xkcywgSSBndWVzcyB0aGlzIHBhdGNoIGlzIGNvcnJlY3Qu
IE9yIGlmIHNvbWVib2R5IGtub3dzCnRoZSBoYXJkd2FyZSBiZXR0ZXIsIHBlcmhhcHMgYSBkZXZt
ZW0gY2hlY2sgaXMgZ29vZCBlbm91Z2guCi0tLQogZHJpdmVycy9yZXNldC9yZXNldC1rMjEwLmMg
fCA0ICsrLS0KIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0p
CgpkaWZmIC0tZ2l0IGEvZHJpdmVycy9yZXNldC9yZXNldC1rMjEwLmMgYi9kcml2ZXJzL3Jlc2V0
L3Jlc2V0LWsyMTAuYwppbmRleCA3YWQ0NjI3MTFhZjguLjFiMjI1MzY1OTg2OSAxMDA2NDQKLS0t
IGEvZHJpdmVycy9yZXNldC9yZXNldC1rMjEwLmMKKysrIGIvZHJpdmVycy9yZXNldC9yZXNldC1r
MjEwLmMKQEAgLTMwLDcgKzMwLDcgQEAgc3RhdGljIGlubGluZSBpbnQgazIxMF9yc3RfYXNzZXJ0
KHN0cnVjdCByZXNldF9jb250cm9sbGVyX2RldiAqcmNkZXYsCiB7CiAJc3RydWN0IGsyMTBfcnN0
ICprc3IgPSB0b19rMjEwX3JzdChyY2Rldik7CiAKLQlyZXR1cm4gcmVnbWFwX3VwZGF0ZV9iaXRz
KGtzci0+bWFwLCBLMjEwX1NZU0NUTF9QRVJJX1JFU0VULCBCSVQoaWQpLCAxKTsKKwlyZXR1cm4g
cmVnbWFwX3NldF9iaXRzKGtzci0+bWFwLCBLMjEwX1NZU0NUTF9QRVJJX1JFU0VULCBCSVQoaWQp
KTsKIH0KIAogc3RhdGljIGlubGluZSBpbnQgazIxMF9yc3RfZGVhc3NlcnQoc3RydWN0IHJlc2V0
X2NvbnRyb2xsZXJfZGV2ICpyY2RldiwKQEAgLTM4LDcgKzM4LDcgQEAgc3RhdGljIGlubGluZSBp
bnQgazIxMF9yc3RfZGVhc3NlcnQoc3RydWN0IHJlc2V0X2NvbnRyb2xsZXJfZGV2ICpyY2RldiwK
IHsKIAlzdHJ1Y3QgazIxMF9yc3QgKmtzciA9IHRvX2syMTBfcnN0KHJjZGV2KTsKIAotCXJldHVy
biByZWdtYXBfdXBkYXRlX2JpdHMoa3NyLT5tYXAsIEsyMTBfU1lTQ1RMX1BFUklfUkVTRVQsIEJJ
VChpZCksIDApOworCXJldHVybiByZWdtYXBfY2xlYXJfYml0cyhrc3ItPm1hcCwgSzIxMF9TWVND
VExfUEVSSV9SRVNFVCwgQklUKGlkKSk7CiB9CiAKIHN0YXRpYyBpbnQgazIxMF9yc3RfcmVzZXQo
c3RydWN0IHJlc2V0X2NvbnRyb2xsZXJfZGV2ICpyY2RldiwKCi0tLQpiYXNlLWNvbW1pdDogODdi
Njk3NTVjZmQzMGYwMjhmOGY4ODIyYTdmMWVhODgwMzZmN2Q4OApjaGFuZ2UtaWQ6IDIwMjYxMjIx
LWsyMTAtYml0LWZpeC0wNDdlNmE0Nzc1OGEKCkJlc3QgcmVnYXJkcywKLS0gIApBbHZpbiDFoGlw
cmFnYSA8YWx2aW4uc2lwcmFnYUBhbmFsb2cuY29tPgoKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51eC1y
aXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxt
YW4vbGlzdGluZm8vbGludXgtcmlzY3YK
