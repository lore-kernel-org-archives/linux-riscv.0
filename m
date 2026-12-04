Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1EA260A2600
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 04:19:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CGfJsuEt;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=co0JJ7ad
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Cc:To:In-Reply-To:
	References:Message-Id:Subject:Date:From:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=2AxtTI20KO4UCKg2j3gLDauLDR56OkEd2D1EPPtn1cs=; b=CGfJsuEtv61ryvD3Fk8NuWNSVa
	SEfRbaZAqGT5cMOrhrmwtru6QRe2OW71f064CrThXi41cO4/KneTnAb5j5eXKyOB5xgXPR3v6ri1l
	cSikxRMZMzv8PU4DhWQsiFcdI5efR3byfr/Vb1NxVQYh31HMuu/d1K0dCgELt8kizGXhglU+eJR0t
	g2EpoDKEK2/vRNqLJE78eUDVxhdLca1/2X6Jv4SDJHNLVeaGRxPDj7/PGEVOgr7bUGjWO6gGMD3h7
	HDb8z1ZkfYeqPjRwKDWweqiEaPThKR+2UHz0YJQx4sqUh8EwZlX0z2zd6zBO0NZeBibCTpMR6BtNu
	V4YfFOHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZKkn-0000000GbAI-3H8F;
	Fri, 04 Dec 2026 04:18:37 +0000
Received: from mail-eastus2azon11011035.outbound.protection.outlook.com ([52.101.57.35] helo=BN8PR05CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZKkb-0000000Gb8H-0eWH
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 04:18:34 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uxsbpMaKRL7tVQo+qiq1U3iKbHyIW5BgFEFdqe0iYN3wV91Bet1j8K1/fW+ULWqAUhC9Eo0T8DOONk1tyG4iILukeiwUtybPwjCP3ret6Oi4FCqTb95Q7oSmqTA9pUD/Pd7epXFNWFwc2X0I8jIVvuqWKY3Xbp6FqSvgKznaSajcisLfcAypCS6t8d3qC1VpFmxtGTkK9yOvM+KI9D5y9GuP5ezWxrrW81n7vlkIDQtVrVkBPOtbZ/spBlarcwgPsTWtXBpJQISWoUxT/E5Tv+L+MwIo4hyxWEOTh/oTQBCaDG7zqE3uiZRQ5dqCoIXz8PLK7NAP2ouO5CW35vj+Qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LBPZq87ruEAY0SX4QU2XQns6G3hNU6o+JfNCL2AzzIg=;
 b=r3z34yWifV7/WM2uH7L0uaaB/Cj2GguzCZ0lB2JuhfXbRAilC7dai7mqKivjYtxdrALylB9U1G8jmo4YeJp3xPzG21fQGCxt+RkY9DNTPR23OkuHNFEz+dLEtmpL8QNI4E7wOPl49npCWy1nCi643z/GQkODVa1ioSG4VS5Qtw1mHgz4twDMFgqwqCDBG7BVsavCAZziRHta0U14UzlJIuPuaTCjgnLOWGpdQz7X/ms5X+5QzOlupkGi0gDu9tOBpgnmzIk2D2J3QbZiz1ArpD2NPgP9wchkOAAK/j4wXb+VBB80dkl58lmQMprv7SrHuFjb7niQhN0dkmz9ZRDDGQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LBPZq87ruEAY0SX4QU2XQns6G3hNU6o+JfNCL2AzzIg=;
 b=co0JJ7adPiJGf1/TtKkY8n7pQhLXn0i5X6f2TsQ2m0o0Nv+hsc0e4NnmoVzF0f2i9Ttv58pbwr/Fw4lZMjc0QGPoFpXAIJmkMTpl8Uawl6+d/ACF4ZIxuZzoEMUHM8mrc8VXjllpXC3+ku2WLIdZ/pQQOoLTKEwngmTHVVc4ZCNOh363DZlRTVg/A4RiLWnDDEiNPXZ7VQaNhVz+d5pSrKDL702HuRDJVP+tC8bvXbHl3PDMTtyeFTwREw7c5oxE0D6+cTjDPv8r6DG5cOmAKEqZBzhtm1I92uT0dMSUIiFTadfNr0xJ7JZ0FcydumYtOUTeR+IK/LdGPDKeyLTfIA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by SJ5PPF0AEDE5C3D.namprd12.prod.outlook.com (2603:10b6:a0f:fc02::989) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 04:18:18 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 04:18:17 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Thu, 03 Dec 2026 23:17:51 -0500
Subject: [PATCH v2 3/9] riscv: mm: don't let GUP-fast follow entries
 without _PAGE_READ
Message-Id: <20261203-anon_vma_uaf_fix-v2-3-3d4c746e8839@nvidia.com>
References: <20261203-anon_vma_uaf_fix-v2-0-3d4c746e8839@nvidia.com>
In-Reply-To: <20261203-anon_vma_uaf_fix-v2-0-3d4c746e8839@nvidia.com>
To: David Hildenbrand <david@kernel.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Kyle Zeng <kylebot@openai.com>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 Zi Yan <ziy@nvidia.com>, stable@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>, Jisheng Zhang <jszhang@kernel.org>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Zong Li <zong.li@sifive.com>, Deepak Gupta <debug@rivosinc.com>, 
 Palmer Dabbelt <palmer@rivosinc.com>, John Hubbard <jhubbard@nvidia.com>, 
 Peter Xu <peterx@redhat.com>, linux-riscv@lists.infradead.org, 
 Jason Gunthorpe <jgg@ziepe.ca>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: YQZPR01CA0071.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:88::11) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|SJ5PPF0AEDE5C3D:EE_
X-MS-Office365-Filtering-Correlation-Id: 993766a1-4f8b-4ea4-6936-08df51bd9ef6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|6133799003|22082099003|18002099003|921020|261026140227099003|56012099006|10067099003|261028144727099003|261009223027099003|11063799006|261102123227099003|261022075727099003|261022105027099003|261021121427099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: hnaFG2eU8W0KGhbFFd8klprEGq7GhfwY8WNwH9nNrxgf8qKNCpq0SiIuLzExuD99DEif2sXz5Y53SoJjjcODackpd5iMn/6WiE4ZjGGHTuRwhOzW3DNT1uAEBvMQloU1i2aM9yJUWcv2oGTXK5mHwuwHbAu7jRBwoqVlnO4pf5yoV6t4jeSEQTBqLLsStoVfhCPStrVkLyxO0Iie2HLfcbGU3aZlP7u1Dqp9cq/dVNh8VC/0BZiXw1S9qtSDHmBOyd8ca5Fzb/Z9ndI5hCB+B6uj231dBEpqRHs+qZ5khIFF//to5TvWh1T0GNzsVfS97HcwAMpXlbul2fGqNeLdL9WTwNn0mczo2hTGT4eSdcfxj4rEmW5ePU7QFeh26KdoXYfLM2mP/40LDeOfICIdX2x8YadJEcX5+9RifizNbsWV/ch9aXUXWfMBH8uSJK4hhtpVyCKs3YO50jMvNYIJEPsJxomMXeSMyuRcS3wK2ttInKhsePs9C9kv6AnHMq9TNsPqsAWs3ipCSHTAJdttvD9DA3/4OBgm8rYkU7H4q7+jQ+c2mkDMynPQBvbJhHpdUVtooDygb24UpgufweiGrOg6bgEZ/vKVeWcRILU089fxBj5KveaxEA+QXbn9WkLe3QzH4KdXdmCXhm0v2qhe8u+WCSiOvzWNurV7gIGPlj1Mlz7bHogeATx6sPf7sS6y
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(6133799003)(22082099003)(18002099003)(921020)(261026140227099003)(56012099006)(10067099003)(261028144727099003)(261009223027099003)(11063799006)(261102123227099003)(261022075727099003)(261022105027099003)(261021121427099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NWlqc1VONFhHZkltbk9HeWJiQkJVZ2dRMDFRRFh1NnRBSURHR3JVWmlHemUz?=
 =?utf-8?B?QVYvcFM3WWY5TFhzMVJGUmNkUlpOT1lEVWk0L1RoRnNoYWZOYVRVQ05ocUpw?=
 =?utf-8?B?NTJQNWxvcW5VUG41YUZ2RWFNbWIyR292QUNiVDJ3Y05wSkdBSEJMdlFhS0Vi?=
 =?utf-8?B?RGxqcWlGQVNKVjhZd05CbUxoOVJTeGo1YmhIaHZFZjVUVXludHR6QXVXRE1M?=
 =?utf-8?B?T0JaRXkzeXdRdEpMYzlZOVVveDcwdG5nRC8wU244a2orNUx3UWt5MUhDZkgw?=
 =?utf-8?B?Y2FVZDBMbUxqaTRiQXk4VFZEcEl3OG00UUZsRk83MjBrSU1KK0dGcnJ3VHQ3?=
 =?utf-8?B?UGRWQ3c2ZmhRL3c2Y0JmbUd3S3N3RHlJYWJIVjNZb3ZkOWhZajNVbVpWNlpO?=
 =?utf-8?B?c0RpdlJTQWxGMGZPdkE3aExwM0ZFQ2JyOTlWTjkyMzA0TTcwUVpjcXZwVVY5?=
 =?utf-8?B?TmJBMmJHb1BVeURvcmtqeHdzSHc4enhacTBydzQ4T05SNFFicEQvY3h5Ujhk?=
 =?utf-8?B?Rmp2OTNEdUtOVWJGYWpOZ2ZvRitCVWVnRExHSWZCNFJJamVmTGZibFhQNWJu?=
 =?utf-8?B?R2FzL1QwWnFPWmJYb0hIMnBOM2o1WnN6eCtxdjRqRnFyS3JnVk5VNkE4TmdZ?=
 =?utf-8?B?a0Y0VXc0eExiZXdSajUrWmJtd0ZiL2FpVXNqRkNWZkgrNnJhamg5ZTZ6dExl?=
 =?utf-8?B?OXhlcURHekpDVFBVMkNoOHB5OTlQb1VXaVEwdjV4ZVRWMGxpK1hPZ1g1RWM1?=
 =?utf-8?B?ZzBjZjJLdENjd0Vua2ZvOWFLQ2FmYTRkNmhUOEI2V3d0UDZqM0xITE56ODJl?=
 =?utf-8?B?enFsWTV0RnNlcUZmSWoxenlwNVFHQXJzZGF1c25UdmFmV2M2R2VSYjFlcE9T?=
 =?utf-8?B?a0NBaUNmdFVTOVk0NHFTTUxwY1NNa1pQdVpHd2hlWjdOTjBhaElPYlBVR0o5?=
 =?utf-8?B?V2hFVWE3Rno2SGVwdUNpTUhWVGY1a2NOSlcrWWpNYTU5QXY2b3B1Q3I3SWVv?=
 =?utf-8?B?MHNRdzBiZDRoSHlWKzZxT2hNellMQmMxWStPRUdEUVIxVmxNakFZUXRleUlG?=
 =?utf-8?B?TVRhTjFlNXE3Z1lCcG9xcmdyYW1ESEh0Y0JmaUVNclIvV2NGdDVGY2dKM1Nq?=
 =?utf-8?B?dlVSNituMGZlcy9xaW5HVjFxQ3UrWDVaeHJoVFZRNGlOZzBoRHVtSGY2dmM3?=
 =?utf-8?B?L20zRmJsVjZFKzRNSDBtNWZRMldQLzdRbXFvOU9MRHI0L0xvQ3dLektFSm5L?=
 =?utf-8?B?T3FJTnAvUGJZNGpsZU84dG01RXF6N1JqQzY2UzdTWDA2NUtGcWsvUTIydEw5?=
 =?utf-8?B?clRHdUt5ZzNLeEV1aU05YkV3eENQenh3cFY2TUFmcysxbHBTaWdUWUVCK2hM?=
 =?utf-8?B?REZicHBZQlZMdklNZXhsNkFBdFBMTkpyQ2c3dTJGakdnd2xiMk1HR2gwKytm?=
 =?utf-8?B?ZHFjM1FUcWlySUd0bnF2ZjJQblFnQmxDNmZQZDR3UDJ0YjBFZU9odEhZNGxE?=
 =?utf-8?B?SWZQS3h4WlNrdFcxck5pMFp6N2RQVjlpRmNrajN2SW5BSTdCSnZnR1o0WG0z?=
 =?utf-8?B?WE1QVjNMcDJ4a0dGMWZjQlNvQnJZNzFHK1A2SkdRU0lEb2t2WEJxK2ZhYStq?=
 =?utf-8?B?aU1veTdCa002V2tqdk1jUzBVeElRa2h6SzBBMXQyWjBCd1ZXVGpldW02c3ZI?=
 =?utf-8?B?Q2J5aHdXdkNXbHRWS1JWYzRpdDRFYTVtamx4ZUFaQThqdzhQdFJxZ3ZrZUxq?=
 =?utf-8?B?dnkrbnhvSk01cHFaTENwOVJpQWtWZmErREY2bVpQTjJyTjZiclBiZjdXTDUy?=
 =?utf-8?B?cS91d3pvZ1l1dlpZREJ2YWdhbVlaNHVwL2xPZUtQcnJlajc4bDI5TmVuNXFY?=
 =?utf-8?B?SmEvZ0hFS3l4MFBkQWw2Wkp1OGQ3bnlKZ2pSY1YvUW9QcGlSRWluL21VUURq?=
 =?utf-8?B?dWR1Ny9jOUlyNlBxdG5yQnc4TEtER3hKK3IwNFMzSTV2TXlpbGJod2VtUCtw?=
 =?utf-8?B?VFdlTEZTMEFGazBNckRSdW9heUtSQm9CR3B3ZEdqUUtoU1hvZUNaa0VPangw?=
 =?utf-8?B?QjFmTXVGYzhrV0RzbFBNZGFHSGJaa3RkRExNQW1EcDVjSkVtemdJVlROeStO?=
 =?utf-8?B?MDJ6alc3YjZ2U0djeVVIODJlWkRiMktZYm9NUlJrMWtkSURKZFNsMERkdTRW?=
 =?utf-8?B?ZllOQnY2L2tCb3BqUUNKRGZZbDRONFk3N2d6a21JSGRjWFREVU1MN1lyeVVL?=
 =?utf-8?B?bnhwNmdQeDVITDFJR2c2WjJwTkdOZkRycWZpSnlXanl4VzhFOTl1c1RMZ2dX?=
 =?utf-8?Q?7x9aMgTc/D1uug2Ibj?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 993766a1-4f8b-4ea4-6936-08df51bd9ef6
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 04:18:16.9317
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yCpOpiz0lYN7VwiQC9Z5kPCBpwiivS3NOfld9Lb0L46svP93c8QEFOVr69kbwWPV
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF0AEDE5C3D
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_201828_888954_CA3913A6 
X-CRM114-Status: GOOD (  12.98  )
X-Spam-Score: -2.3 (--)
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

riscv maps PROT_EXEC alone as PAGE_EXEC, which has
_PAGE_EXEC but not _PAGE_READ, and a writable shadow stack entry is
XWR = 010, which has _PAGE_WRITE but not _PAGE_READ. riscv uses the
generic pte_access_permitted(), pmd_access_permitted() and
pud_access_permitted(), which only check that the entry is present and,
for a write, writable. So GUP-fast follows both kinds of entries:

- a read, e.g. from vmsplice() or an O_DIRECT write, can read an
  execute-only page, which userspace cannot load from;
- a write, e.g. from an O_DIRECT read, can modify a shadow stack page,
  as pte_write() is true for it.

Slow GUP rejects both: check_vma_flags() fails a read from a VMA without
VM_READ and a write to a VM_SHADOW_STACK VMA, unless FOLL_FORCE is set.

Fix it by requiring both _PAGE_PRESENT and _PAGE_READ in
pte_access_permitted(), and using it for pmd_access_permitted() and
pud_access_permitted() too.

Requiring _PAGE_PRESENT also stops GUP-fast from following a THP PMD
invalidated by pmdp_invalidate(), whose pmd_present() is still true.
Code that invalidates a PMD and then decides, from the folio refcount,
whether it may drop the mapping relies on that. x86, arm64, and powerpc
do the same thing.

Fixes: 3f910b7a522e ("riscv: enable HAVE_FAST_GUP if MMU")
Fixes: c68c2ef9d641 ("riscv/mm: teach pte_mkwrite to manufacture shadow stack PTEs")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20261015-anon_vma_uaf_fix-v1-0-7b977303b42b%40nvidia.com?part=2
Reviewed-by: Jisheng Zhang <jszhang@kernel.org>
Signed-off-by: Zi Yan <ziy@nvidia.com>
To: Paul Walmsley <pjw@kernel.org>
To: Palmer Dabbelt <palmer@dabbelt.com>
To: Albert Ou <aou@eecs.berkeley.edu>
Cc: Alexandre Ghiti <alex@ghiti.fr>
Cc: Jisheng Zhang <jszhang@kernel.org>
Cc: Zong Li <zong.li@sifive.com>
Cc: Deepak Gupta <debug@rivosinc.com>
Cc: Palmer Dabbelt <palmer@rivosinc.com>
Cc: Jason Gunthorpe <jgg@nvidia.com>
Cc: John Hubbard <jhubbard@nvidia.com>
Cc: Peter Xu <peterx@redhat.com>
Cc: linux-riscv@lists.infradead.org
Cc: linux-kernel@vger.kernel.org
---
 arch/riscv/include/asm/pgtable.h | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/arch/riscv/include/asm/pgtable.h b/arch/riscv/include/asm/pgtable.h
index 07ccacd51ab54..dcbcfa38a27c2 100644
--- a/arch/riscv/include/asm/pgtable.h
+++ b/arch/riscv/include/asm/pgtable.h
@@ -373,6 +373,21 @@ static inline int pte_write(pte_t pte)
 	return pte_val(pte) & _PAGE_WRITE;
 }
 
+/*
+ * GUP-fast only follows entries that are present and have _PAGE_READ,
+ * and leaves the rest to slow GUP, which checks the VMA: an execute-only
+ * entry and a writable shadow stack entry (XWR = 010) lack _PAGE_READ, a
+ * PROT_NONE or invalidated entry lacks _PAGE_PRESENT. Any other writable
+ * entry is readable too.
+ */
+#define pte_access_permitted pte_access_permitted
+static inline bool pte_access_permitted(pte_t pte, bool write)
+{
+	const unsigned long need = _PAGE_PRESENT | _PAGE_READ;
+
+	return (pte_val(pte) & need) == need && (!write || pte_write(pte));
+}
+
 static inline int pte_exec(pte_t pte)
 {
 	return pte_val(pte) & _PAGE_EXEC;
@@ -817,12 +832,24 @@ static inline int pmd_write(pmd_t pmd)
 	return pte_write(pmd_pte(pmd));
 }
 
+#define pmd_access_permitted pmd_access_permitted
+static inline bool pmd_access_permitted(pmd_t pmd, bool write)
+{
+	return pte_access_permitted(pmd_pte(pmd), write);
+}
+
 #define pud_write pud_write
 static inline int pud_write(pud_t pud)
 {
 	return pte_write(pud_pte(pud));
 }
 
+#define pud_access_permitted pud_access_permitted
+static inline bool pud_access_permitted(pud_t pud, bool write)
+{
+	return pte_access_permitted(pud_pte(pud), write);
+}
+
 #define pmd_dirty pmd_dirty
 static inline int pmd_dirty(pmd_t pmd)
 {

-- 
2.53.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
