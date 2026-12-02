Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E81B606A322
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 19:34:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GocvO1xI;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=CteQljNk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4RQfHiqeGeBCmryIWB/Q/mfcuoNE4zakg18aZyxxMn0=; b=GocvO1xITqbTG0c0Ipx3ConSEC
	kfVhQmZN+exiBnDo7U5DkKgCexI+EDoAV6Av4/Ct4i0cb5m2qiNl6J4i3jpigmuAYzqcSBgwCYV5L
	n7QceQhFV03zdCOpKHhkQ2/QNvMRqCBvqEauasQuxtg1AYN0iNuZBydLVjd+uO0Y8339m5431pY53
	Se4Dqdg/kSZTIs7iCkr7rdhEwmLUiQ8oM/izNhpDSNdcHiabaHu4WL3fgp5ToAqkfeXGVE9yHDVIP
	Uiv4DdcEIB47Ioou+5WgoYx9OfFLtw8aOxWllQ/DlPbOP36lzqU2QQpkFmRXFFk8iefd5sDSGXwBQ
	q8SlkuWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYq5S-0000000Cdp6-0NRm;
	Wed, 02 Dec 2026 19:33:54 +0000
Received: from mail-eastus2azon11010052.outbound.protection.outlook.com ([52.101.56.52] helo=BN1PR04CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYq5P-0000000CdoV-1bL3;
	Wed, 02 Dec 2026 19:33:52 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jioXY5tqxbxtplAdya1H4HAPAfyBBMiFN8YbqHHwT9Xu5l5H+pSlZob1Rujfxq1XR1eJr0SyCKSIos5TOg7FA+iYw2K/89gmDRZNvSMXbvmKuxPdP31nTg57Ggm03ORLu1MrlboMxGgvGUAtkMzT/j0+I5sHb311GCQNEE+YGI94iI8PVw/iK4JI+v+UnaAQW7dszvYHZQCz9cp2XZat2WETYQkAQkzqeVur5pBWfegdzrmCqbdVGK5sXKS3mt76KiPeYyOV8Z/2XHgxGp+3jxzdhNGzEKeqMNgsSmX4KRj6CMokkx0wc2P6DikTn0MrDamyyMC4rGnpNGkfYeePuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cHFVdG+6GgZ+FP4NyclwPosSGH/pqJihPw0UENQ7opI=;
 b=ns8sLc/jaKlhASfPn6z1d8lY+caJKP/AdUQSgrarirzLGd+dR1da4wY6jhk1OwxfM6raZue9EkbyWOJWjO2Uc+cy5OqVbSUHa7nMZ+EZYBknw6gVhYuz8aAlkmxUNhA1LB38AOCpL689+616nxaKcotAsfZXeSbWZ8VWKhZzC0EmzaR/T/stxIzV7BmhJ1cQPbMH6nDYWutistrAh5pzr7LaVO0jPMHMQNgg4oJ8V9agQlB1CN2kUOaO/wxLtR+0CGxdaFRWhmrXQqKxr5rUA5JFQypdfiG3WhPLwIVdBob75z63iNFNRUBfwkyRzdw0jedjzFdexxeVPoF0wiAbeg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cHFVdG+6GgZ+FP4NyclwPosSGH/pqJihPw0UENQ7opI=;
 b=CteQljNkfVRXJaJ/p8C1pFXGzBg/z05vzBpCAZu30I4Rewu2UA12cO7CIKI6+hyJnw3jPPzzVj2hZbKtT3x4494vgPIHZCi4emgulIiOMDk7si3uFZQWSaOPljfFz356jLcfQlqPjhPVQV5n7ytqnuV7K+N0iHlZEyMYM8kG8oP93FEwGL+OX85xoTNXh4Wywnpz761up+bdEF5xbybi2UPO+L+jXS7U6QsMs27Ar5wLeAbLE57QWpmXvqikXjt5nVoN1hJVPoSxcXsjtBK0Z4PUGg5E/ZlMJyexrSlYqBVfkD2a9jC6/isM6U1Bw0mAoHE6GYrF2EB29wyTTrLUcg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by MW3PR12MB4412.namprd12.prod.outlook.com
 (2603:10b6:303:58::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Wed, 2 Dec
 2026 19:33:41 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 19:33:41 +0000
Date: Wed, 2 Dec 2026 15:33:39 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: Alexandre Ghiti <alex@ghiti.fr>, Albert Ou <aou@eecs.berkeley.edu>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Justin Stitt <justinstitt@google.com>,
	linux-arm-kernel@lists.infradead.org, linux-doc@vger.kernel.org,
	linux-efi@vger.kernel.org, linux-riscv@lists.infradead.org,
	llvm@lists.linux.dev, Mark Rutland <mark.rutland@arm.com>,
	Bill Wendling <morbo@google.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Will Deacon <will@kernel.org>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	linux-integrity@vger.kernel.org, patches@lists.linux.dev,
	Piotr =?utf-8?B?S3LDs2w=?= <piotr.krol@3mdeb.com>,
	Ross Philipson <ross.philipson@gmail.com>
Subject: Re: [PATCH v3 00/11] arm64: DRTM, boot portion
Message-ID: <20261202193339.GA1049945@nvidia.com>
References: <0-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
Content-Disposition: inline
In-Reply-To: <0-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
X-ClientProxiedBy: DM2PR04CA0005.namprd04.prod.outlook.com
 (2603:10b6:5:387::20) To CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|MW3PR12MB4412:EE_
X-MS-Office365-Filtering-Correlation-Id: 80809d76-5f01-4309-8941-08df50ab2be6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|366016|1800799024|23010399003|261026121527099003|261022115727099003|56012099006|11063799006|10067099003|261022105027099003|261021121427099003|261009223027099003|261022075727099003|261102123227099003|261026140227099003|261028144727099003|22082099003|18002099003|3023799007;
X-Microsoft-Antispam-Message-Info: D37p25/iUuCJTVeirTxWuKWSm5uO0yV6pPnM8R8gbx8hViczgkaBHN5A2sxsvcM09Il+gAK07EYJ2CFdVJuo9mQmFdy88/65ua8kn4VRFM3mSEhkBobR1rNYfVVu1Xc1mxKSF7ucanVm9MRap9KxlY43Gg0slxyTmBzDGysGx3Mtf1kYc3p+chWabX3PLiKAuwVzlcwppG9iaSGh3xKBQ7ugkfD2XfVEgBIgdFkhaicjKQRhdfjy2MEUFN9s5wu/wwnNxw4lEDicuwBkZCNJZFgyc4t2kR2x2XknSICJV2+VTbYJHM6t+3qj0g2ynH3SiTl7+7fQ9ET+/04ghdIOGgwCStgWbRcdA7OIe/C916GtryrTYehBxVmq+wVIkOW41knGRbEuujFp2Bd5mDMGvLw1EK5HIq7pzEq/3BWh6sJheftK67/Dbadg5mLox87X/n9ZXNGob6yaUig0ZpwPM2ZFpA1LASKVRJK7rVwkh2oRF0wxBZDot/lWGwZcFgfzoZeh54kaiDj/eb1IpsTIangKFMl4+XahqVUezlDyFk++8OeDZm8rm4f5dgd5Wsf7Ng4AfHxhFzumD9CdCL/tAuRGvfNXopXqQTOt4N9XRclF1aiCsD//wIqf0Chql57g9XYURSsUAhlWGBiXvw2/6bR4hcvi+2SHIZ+liUbEMb0=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(1800799024)(23010399003)(261026121527099003)(261022115727099003)(56012099006)(11063799006)(10067099003)(261022105027099003)(261021121427099003)(261009223027099003)(261022075727099003)(261102123227099003)(261026140227099003)(261028144727099003)(22082099003)(18002099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?hBa9VqcMOYZcd9cyTZnhPwN7GlMttnHGdCPHYoY4jci/820PpY79oscdhfdH?=
 =?us-ascii?Q?JQOJAsbb+Nmq0by6hXM7OI28E2QpM7rQmMhqmqYzDq56Te7PRgW4JgNZRbsf?=
 =?us-ascii?Q?wltyGehe7/JqbJ1t+vr+jnNMg3j4tIP+BQUxJ7XyDxZJnQpE8FXuwM5scwaS?=
 =?us-ascii?Q?dUe2vZcMbxYffQWYqHDJ4rhYfTx1t4LL9I6aZq9P1t4zaH8C+gRcmJ+Pgb1G?=
 =?us-ascii?Q?gFPpO0PPdI3X+s3RvKjkO/czAsO+i2dAbGv8bSnRbJ3rEu1kWvtR9tusOK0c?=
 =?us-ascii?Q?Iwv1XuWIiTPbOiCppvrzoRj1FmvjqH0DMdnf9NXhwBnkrsfIRqZ7Q328lubI?=
 =?us-ascii?Q?4F0tCnTW1bMlbihadwtszc5B7dHP6X20S8HqegJvD5zppFvTtTNOMbmSw0OB?=
 =?us-ascii?Q?E3S5p8XNGDjdeNtcjmq1Uvg5jIL2ve2zJkLPJBbI8nWP5pqH3AK1p/84YZas?=
 =?us-ascii?Q?ErfAaZ3v1R0q+FpjzSan4D+z+Swpe4S6Q9W6ObpbxTYIO26tOQRui1Pj6rtG?=
 =?us-ascii?Q?esEmOtGZslMI7n+iFAt4MvzCc8jbnC97vd2SICQn2dCzuGhHZxgMPBhhgdMM?=
 =?us-ascii?Q?/p1koaFYt2vMK31Ta/E5AqqkyO+LhprdbRoTdz+yY86wpqnDNTkukI2gT6+Z?=
 =?us-ascii?Q?u0tVHI01z0TGpAPDpXg03RlPmr7a0+rWszV8pF2mBzhBhWIUQulg4jueQD07?=
 =?us-ascii?Q?8FBGpGJBb7D7+bdgUUV8F7zRJSxGwQHCyIsv+judlriWQhX5AVO8qAcAsVqm?=
 =?us-ascii?Q?Ybx3WCJ5Hj1qwloYANYfcLhfuqWpi2PAcde9F8wIeECXHywLq+/j537xhjGs?=
 =?us-ascii?Q?ibU9Krnf+KajYVYyaz1t8tcTmql9Wssgc5YPyQMw/8bZjgRitLFOCqT7IMF8?=
 =?us-ascii?Q?krzm99bRTwem0T+toz6TtOlJX7zLUtOTkIQE8R+rb2z07ljmWnpjBr42r2bQ?=
 =?us-ascii?Q?xEhLDlxC6KUPebtktBBqsa8A241NxciE/GnHQG4+8DJcuuBpQkqRmiruXxXH?=
 =?us-ascii?Q?zfKL+JvtnR9M07gIqlHB6nR1JE/DBYnTmbmyxDXfgyDP1DVnKuMq7fnkX3Ls?=
 =?us-ascii?Q?leINgOx6SX67L8TQW3zKA6SpBaUyemwSwAz8D4lQYyZ+kmGn9Dzms8qAYCJV?=
 =?us-ascii?Q?zTdsr3gzIcvpRUoK2WjtAkj2uBykVo8ZT1jzDDGVooVljNB5QVyGm+Zp0h4t?=
 =?us-ascii?Q?/zdLNyxCC1rxRGuKVb1q1ZcupTkKswSWFCdLkti7L98mWZXvPpG1cuwAsjGF?=
 =?us-ascii?Q?8GHDNjNxf36QPHOchRfScFJl+U0akoCf7tlEZhwPsK+tFGTP3mTuULkGQjGZ?=
 =?us-ascii?Q?Bo734XBCbDeOvDGciarga243mwg1iiHeSP97xisNLuZHnZNlWF9kD15F6BGe?=
 =?us-ascii?Q?Nzpq2/47zIzeQSZL0gCrncZxWxCBVPADowShNXDee59m0Fz/Z/OiGlZc3NW4?=
 =?us-ascii?Q?+4lKs2KwvGWuIzIkOk+PcTGeq0SIS7FZ8pAUJrQ16j6dNetA9/Pb64TWZHmF?=
 =?us-ascii?Q?PcSaGXVhq8310djDp0C7zoRTrxAUxFMuB1FIIJF/wVbQBsGB0LK2m4JQNGzl?=
 =?us-ascii?Q?nMWBcIGWEOYxAakoBkQ08TgXzmw3bFd6lWUO3T2svL++G/qaQuYqi9v78CYw?=
 =?us-ascii?Q?xaFv+667hvvVgT0XLE2a0WLwYaDBWQfRDCjoG3PfAXzOKdmR7W06s1nmz/r4?=
 =?us-ascii?Q?qgCOXzrWNbTO+MdIFyLEkIs+1HlFDXzBwAV6WPDWLBsK8nTB?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 80809d76-5f01-4309-8941-08df50ab2be6
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 19:33:41.7141
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: q3OZqgpWRs/9a8gwvHziT5uDPi+o+frD4oNDIfeNX1784dFa0nF+/XgxPQKNfZfc
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4412
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_113351_423521_83298E9E 
X-CRM114-Status: GOOD (  12.54  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 20, 2026 at 01:51:53PM -0400, Jason Gunthorpe wrote:
> This is the first series for an implementation of ARM's DEN 0113
> v1.4b Dynamic Root of Trust for Measurement (DRTM) launch protocol.
> It is built on some generic changes to the EFI stubs that provide for
> a simple, direct DRTM launch directly into vmlinux.

Ard, I saw you picked up the efi_info series to your tree, thanks! Are
you OK with the remaining EFI parts in this?

> Jason Gunthorpe (11):
>   efi/libstub: Add generic arch callbacks for DRTM
>   efi/libstub: Use free_addr/size as the arg to handle_kernel_image
>   efi/libstub: Have efi_kaslr_relocate_kernel() handle extra_size
>   efi: Add a __efi_data_handoff section annotation
>   efi/libstub: Put the stub's writable data in unique sections for DRTM
>   arm64: drtm: Add macro definitions for DEN0113
>   arm64: drtm: Update the linker script for EFI_STUB_DRTM
>   arm64: drtm: Add drtm_entry point to head.S
>   arm64: drtm: Call UNPROTECT_MEMORY
>   efi/arm64: Add a way to detect if SMCC 1.1 can be used
>   efi/arm64: Implement ARM64 DRTM in the stub

?

Thanks,
Jason

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
