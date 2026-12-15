Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD8B5606A322
	for <linux-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 13:59:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aY8pc52j;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=LXIzPe5i;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=IMGTecCRM.onmicrosoft.com header.i=@IMGTecCRM.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-IMGTecCRM-onmicrosoft-com header.b=T1Fgnlpe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-ID:In-Reply-To:
	References:Message-ID:Date:Subject:CC:To:From:Reply-To:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Layu1SfPNhnoAmcOgaV5R6E1vpkZf7sIYN9IcjgrwEM=; b=aY8pc52jPvZV8BzzJ2UZ6EgHqO
	Ii+5u4HTepQeLRpo+VDuQEZXkdWRRcK8+M6/c+Ib4v9m/xZluY9j9C2jnvVQUsIWXLT17YXFTYlAU
	pwzc4s1vaDhVgGKzQ9KGdyIfmb74w6uaWtdYkroKXgO7HD/Xf9gRbcV6SVoli09M06FkAH3E+wF0w
	cjMDY1SvPjX4dFYxosVpgQvkup0BmB04hrWbqCPmFV7Hbiv6Dy8ZlF0sijJo0F0j1lIhzMTAQ6Wky
	fUaUsTJhrDJ59HPtaFZx8RZzvcoFDYnNHdq076CUHDDq+6PralFmqP7wvsriQ6lycNhGnw3mIlTyo
	zydQFR0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdT4E-0000000AlG5-30hk;
	Tue, 15 Dec 2026 13:59:46 +0000
Received: from mx07-00376f01.pphosted.com ([185.132.180.163])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdT4A-0000000AlEm-1OB1
	for linux-riscv@lists.infradead.org;
	Tue, 15 Dec 2026 13:59:45 +0000
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
	by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6BF8TADd348499;
	Tue, 15 Dec 2026 13:59:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	dk201812; bh=tZMyh6q4IWhSfZti2hjiIM9WRMBDM6EolesYryvI4+Q=; b=LXI
	zPe5iu6Ppiah1JyLIl5SuvZxWjSYAHvFar1oMpx20n1TaHsUjahAT6vI/bPqchnl
	1fqagZfxnaFdTIeo4epywuHlVKv7SDFdOHc3rybyNB5NJ71Bs1azzS4Sxz6Gnouw
	D2cLIyyP1m5iqiGOQvrZOgv5+63dRPctscrExSh2QpBgK2nPku31NnvCj+ooQ6Wb
	wCNb5d4osJqUCY5yqBSECd69SMwiYE/IgM9/AFUznFgPIR2KSZ7bgzVePKsJYVtD
	pIxn2DH4B5sjpmaekgQNv0tWb9OqaeVJLHuPGhO+EY6SZjCDlHacgohlIoid+NaG
	7zJt+tgFlrslKa3YMIQ==
Received: from cwxp265cu010.outbound.protection.outlook.com (mail-ukwestazon11022135.outbound.protection.outlook.com [52.101.101.135])
	by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4jgy80aqj0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT key_exchange=secp256r1);
	Tue, 15 Dec 2026 13:59:13 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=shJ84fVSCpqvm+3nVr50ekZxSGUcnGqARGi8qciPsaRw+J09aT4c90+6cbXuS4dPaLoQkiQZa6I8TNMucVBuZ9rCdthmDTDDILD6ExaqRKRu8rGJfH6eaj5TqClFoFRCMayJK2uFZQf1jEd7i2RwZ/knz4rEa2dIkhn4T2QWgpFhRXYMVqOhDuvyZQfk/S3qbmdUC0BxS4NUM6p7jFWw+Lh4lw3CgCA7ga9fw04TfKdkDXfdSpbvZZ2c8sDSl+JAHy7MKkeBeBTPVTZ8gqparkLkc+QacN6EqmyS3Jlfml/DPM0kfbrz5FbCrYndduBGxwISd9PjBpdeJ5au/X2hpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tZMyh6q4IWhSfZti2hjiIM9WRMBDM6EolesYryvI4+Q=;
 b=NMT0uTO9YaXI9D3LaSd8Y+ygSsNl6cKVr6Casn2KUZj7ToCNRZjwaD2PQwhEwRNirMow9TrZUP5Om7xSKcu224Nc9a5/9cbAumTg8ftLn0NXP2WK5stc6saAmUcqgFSazjj4pY51C4BmIPzhZT8ilEHLXrUCuAN7DMwPd6vIysT1JHSO7U3C4o/aK4gcWcjln7yXFGsWmyA/jDKjvS/kVMR5ESZDg63jm2sGNZDCArkd2+ZW+cgqImo7z3h55/t0jYbBH9vUkEu0pOHL1i8YlXZZbkaj0jHE5BfHRVrBpZOjCXKOuQKNacjczEfjWE80g14B5b6fpu+T0AOlP5YUYQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=imgtec.com; dmarc=pass action=none header.from=imgtec.com;
 dkim=pass header.d=imgtec.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=IMGTecCRM.onmicrosoft.com; s=selector2-IMGTecCRM-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tZMyh6q4IWhSfZti2hjiIM9WRMBDM6EolesYryvI4+Q=;
 b=T1FgnlpeaF/UBzfFxD3X1yolhHXsgUpbNmHf791GWzRLgjA+/dM5CidEotXJPboZF3RSmRcGcInQw6XQTCQlF/uBKCbUUUdrLKyv/lmH4S026YFPhoQZQHKL+HyWVJVbBs8cBixxGCUxfFeh4Sq5DP4a2xAqxDHPu+GQ82t3hUc=
Received: from LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:4b5::14)
 by CWLP265MB3395.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:e0::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 13:59:05 +0000
Received: from LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM
 ([fe80::6b99:94f7:a14f:a722]) by LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM
 ([fe80::6b99:94f7:a14f:a722%4]) with mapi id 15.21.0688.013; Tue, 15 Dec 2026
 13:59:03 +0000
From: Brajesh Gupta <Brajesh.Gupta@imgtec.com>
To: Luigi Santivetti <Luigi.Santivetti@imgtec.com>,
        "aou@eecs.berkeley.edu"
	<aou@eecs.berkeley.edu>,
        "tzimmermann@suse.de" <tzimmermann@suse.de>,
        "simona@ffwll.ch" <simona@ffwll.ch>,
        "gustavoars@kernel.org"
	<gustavoars@kernel.org>,
        "pjw@kernel.org" <pjw@kernel.org>, "alex@ghiti.fr"
	<alex@ghiti.fr>,
        "airlied@gmail.com" <airlied@gmail.com>,
        Alessio Belle
	<Alessio.Belle@imgtec.com>,
        "maarten.lankhorst@linux.intel.com"
	<maarten.lankhorst@linux.intel.com>,
        Alexandru Dadu
	<Alexandru.Dadu@imgtec.com>,
        "mripard@kernel.org" <mripard@kernel.org>,
        "palmer@dabbelt.com" <palmer@dabbelt.com>,
        "kees@kernel.org"
	<kees@kernel.org>
CC: "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
        "linux-riscv@lists.infradead.org" <linux-riscv@lists.infradead.org>,
        "opensource@mtcoster.net" <opensource@mtcoster.net>,
        "imagination@lists.freedesktop.org" <imagination@lists.freedesktop.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        "linux-hardening@vger.kernel.org" <linux-hardening@vger.kernel.org>
Subject: Re: [PATCH v6 3/6] drm/imagination: Save metadata from firmware
Thread-Topic: [PATCH v6 3/6] drm/imagination: Save metadata from firmware
Thread-Index: AQHdjJxx6H/4T+cv/0+ceJ7ZjO1BTA==
Date: Tue, 15 Dec 2026 13:59:03 +0000
Message-ID: <2b5b9dcc8b96aa1f14e3d449faa5e845000d4dc2.camel@imgtec.com>
References: <20261210-b4-commonize-fw-segment-loading-v6-0-0fa295634bfc@imgtec.com>
	 <20261210-b4-commonize-fw-segment-loading-v6-3-0fa295634bfc@imgtec.com>
In-Reply-To: <20261210-b4-commonize-fw-segment-loading-v6-3-0fa295634bfc@imgtec.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=imgtec.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LOCP265MB8661:EE_|CWLP265MB3395:EE_
x-ms-office365-filtering-correlation-id: bdd820c4-95ec-47e8-b363-08df5ab393d5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|7416014|10070799003|376014|1800799024|23010399003|366016|56012099006|4143699003|261009221227099003|261009223027099003|6133799003|38070700021|921020|22082099003|18002099003|260925021911599003|260925021311599003|260925022911599003|261022115727099003|261028144727099003|261102123227099003|261022105027099003|261021123027099003|261022075727099003|261026121527099003|261021121427099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info: Ac/FZ+++jpfETYFDx6ofr4XFKfBtJLLde08soJcaLfk4urOy7tPJp+EAK6Y564aRB+TQc57/pJlJWc0mMp9JOr45qpD9zByBo3R8UGrXx3JtYwV/TSMAySkOgFMcEsnYtfnHqAD5ymLDum1bhVTxSp9fRR8rqcLGzLYliTj6xtppVlJCjlPl7QV0nfUPvBrUqmrQogAWiWAcxpic4tWP/wR+rGmRLRdnP8d0OM37XUnGxg/EbcFHo47B2llHNZb+dIm+wcNTdHPuoBxcAJ9mLm2MXIwYdkWX1reerVSKDBwEWRr9UbxMUG+ADoDJyRfIVygGcn5qM9RYRUNKo5j0IeqpLlenMq5eDIpwCse6u00YhKzQCitDDiPR1lqAZAzFLE+yx7xz0vJJQ86uNhbqmCvp+hbEtLhBVEd8HmibGFDixvDuL/DoAcgQwU/4F1AT1E6yicj/avEa9rtfyL6MuHaBx9PodvOOEAXEjJHewtshPV3mC4GUSXXyEtDylSkw4uLi5yB+Da4AjO6UAI+ORwQaa/S6UYjjB/X2t1MZfJaSyNYaMtDcIOdp/LmBGVG1GiGCtOWC5CP131//zhTC3gJ5XnlRxroyRyRTsGDykL/QjVGnonrayhPcMuBrT+rs8dcnBsdsRO9zH+G2EvGcqvbdD7/rvH9Lc+u6qix2l3aghJutIznxp4D3WlIQ6Z+FhCUxdgV4aSgiFwJJuAqz+SbxWT8rum9benN2ka3JU4iI/Icbdlk7kK0508r9nWXz
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(7416014)(10070799003)(376014)(1800799024)(23010399003)(366016)(56012099006)(4143699003)(261009221227099003)(261009223027099003)(6133799003)(38070700021)(921020)(22082099003)(18002099003)(260925021911599003)(260925021311599003)(260925022911599003)(261022115727099003)(261028144727099003)(261102123227099003)(261022105027099003)(261021123027099003)(261022075727099003)(261026121527099003)(261021121427099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?ODZ4YVF0L0IvenBhMVd6bit0aVdJT0ZaZnlCOVJ2ZU1WT1ZiaUlzMnhQWC9l?=
 =?utf-8?B?emJQYlYyeEJOUy9PUW11dlM1aU5iaDdqTFRtTCs1bGsrYTZRZXhwUmlub1dp?=
 =?utf-8?B?WVlOTjNhYXpIeFZCYWN2R2xabDZmUW85dW1HN1lTZ2tYK25weVhCd2YySmEw?=
 =?utf-8?B?STgxMWY5c1FNM1VQVDJnNU1Pb1FBQ3d0OE90Rk9BSkRxbTJrWHlaME9zOXhI?=
 =?utf-8?B?ZG04WWJyemcwc1p4MEtpN2ZqbjZvekVVNkRRMTlIeGE2MUNBUWpXOUgzTXVn?=
 =?utf-8?B?LzM5WkdRNVRhN2xQa09aakFpbnFhRmc5N2ZETzNTSG5DbDA1NVBkbDlTcGZN?=
 =?utf-8?B?MGFnL0xWVGg0QVhFTEJERDFHaHRNMnVrblNoVW5qYXVQMUxEblk3cFJGbXZa?=
 =?utf-8?B?SG4wMHg1Tm1LaStpWkpNWFpaN0dvcGF5cmNWN01VcURUeDd5THVQMHlpN3Y5?=
 =?utf-8?B?SWJQclc4QTlMaUtNZlNTdUErT2p4ZUViZERJaXUrSGRsTnlPZ1JNTDFaTVBN?=
 =?utf-8?B?ZkVBWkc3SHVWWDNtVVJXN3V4Ty90czkxRSttNXZ0OW5kWHJqcHBqMWhaUzMy?=
 =?utf-8?B?MGZ2T25uZE15MGxyczFwcDN1NlFCZXhpNHA0R0tUSHA4eFVmZzcrMlhqVjNZ?=
 =?utf-8?B?Y3dlR1ZsWkVsc2dTQzZDZ2Jleit4Z050WGRRSUcyR0tZNEttUjBTTWk4N0pJ?=
 =?utf-8?B?TUFaWjJ1UmRMMEtDOUxNNmx5blYyR21PQml1K2E4QUxvdjNzZVo3K3liSDNR?=
 =?utf-8?B?NEgrUE10WW51M2lsemQ2UG9acDVwdlpPSUJkeHNxYkF6SmI3Y1RsK1R2V1ls?=
 =?utf-8?B?d3FwdEVQb0RHMVRlQytiZFgxenRLNmNhRkpRbWZ4NFc3K00rbitYNFdjb0dN?=
 =?utf-8?B?OE0xem84dnZiREFiQjVIQm5kYktvYmZXUkswdDZsamxucEl3cVIvSEZENW0r?=
 =?utf-8?B?cWk3cDNRK3lVUW1vNjgvLzJCUE9ZSklSV1dyVzNaWTJtNmtnZE9JTHI5MU9B?=
 =?utf-8?B?alZUVXJhNm5ScWVOanhSSFZONXVJblk4MUxUSTBoSXViN0hjM200UHFNWXVs?=
 =?utf-8?B?UHBEYWNUSUloS2FRWnFRUW1GQndxdlBhc3VJczZZTk5xZCtwMGVrWEp5MW8v?=
 =?utf-8?B?SDJabFlwSFFiTUpGSjdjMmVoRURXdDB4Q1A3UnZrMCs1cjNPcXFIeExPamtN?=
 =?utf-8?B?M29IVmgvWmRDZjNGZ1hBRlFhajJoTnpYR3NkbG5KcE1uWUJzbkF1SVdlVENL?=
 =?utf-8?B?ZjJjd2FXaUdpZVJCbDVDVWdtQWJ0Q1h2L0NvV1kxKzE2MGsvRUxPVXo5anQ3?=
 =?utf-8?B?c1V4c2JUdzhVYW9LQkVYZ210ZWVacXhUVjFNUEpPYnpqTWlJbENvTUk4MW00?=
 =?utf-8?B?a2NzNnNVUUdIbjRMVy9qd1ZDOFJWckFLaDE0MUw0T1pVZWxnR1UyMlZKSnc2?=
 =?utf-8?B?RWVWeHlLNDZLR01ZUll3Z2R3VnI2dVNVc0RlR2F3VGQyODhUR3dkZzVkOTY3?=
 =?utf-8?B?RG9Wdi9RdlYreHJKNFZqcE4xV2UxdkdWb1BiYktQM2h3S2lCUmxoVDhmUS9y?=
 =?utf-8?B?UktZWXZ5dVFkU2Q4OVpXM3hZbFVjaHVybllkTEZlbzFIeWxmTjliTmNTdXdq?=
 =?utf-8?B?ajVaWXdENUhGVHVVbzhmS042U2dYeXY1dlJFRWtFVERGbTN6N1NreFYxR0Z2?=
 =?utf-8?B?WGtEa3ZGeXJDSHBZZmp4bTdvbU1VRlAxSTF3K0Yvem01WTNFbHdIQWkwTlEr?=
 =?utf-8?B?UXFtNldCaU5lQW40UFdKL1VyYll1VGtieWM4NTg0S0JpMjdFV1FWQTI0ZktO?=
 =?utf-8?B?cFlJcks0dmJMSWl3YTd2LzBXTWFYSUZSRGlqRmxMcGoxOTcvbXRsdTNTNjBY?=
 =?utf-8?B?ek1iTkZ1a0I5R3VEQmVRQ0VZQVhwRi9GSHJqK1gvT0w5NS9uZEJLYjcrMFZk?=
 =?utf-8?B?ZFRrY2NpT1hPdHd4UDhWWFBQV0FhY25ldklDd3VFdVJqa0JqdWxXSkNSWnpD?=
 =?utf-8?B?RTlKdkZMWVE4QkVYUW11RGFKb3VPYWRlWnNtbytGSnByS2p5dXZvM2xtdkNG?=
 =?utf-8?B?VUk4b01LMC9TS2NtYnQ4V3d0RS9aSWxyNGNDNFZCYXBGR0tXUEFyYWZiWFRs?=
 =?utf-8?B?SWEwRlg4cnBML2hOUDUvU29KaG1TVEMxWW5JOElpMkdibDdBL1NEWU5jN2sz?=
 =?utf-8?B?MVJDcGdzME40SEFVa2pheUsyOGRFZ2t3QjhEd3dvMGdFYmp3RE84emVCdE5T?=
 =?utf-8?B?VmJnemQ4Y2hlS2habjBtMXM3dGhpYjk4bHZXMFh4cnlSTlJhTmFDWVluQlZV?=
 =?utf-8?B?V3cxYUUwaHRDbFphUklPQURLQStYSTlNdEpyRGZJV2xWK0loUWJ5b1gwRGJw?=
 =?utf-8?Q?rGVB3w/qFshLKorSxkW6REIQXuUeiTKF1FK3FDUPDwQNk?=
x-ms-exchange-antispam-messagedata-1: 4uTotopwFEQYKGXxNnvGxbaVTVtgBMXV2VY=
Content-ID: <30600B48701D784F9DD2E4399D48263D@GBRP265.PROD.OUTLOOK.COM>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: J6iOqx0lkkvssdhaq7XRaYVxOi9INRcDHqJCOX3biM4X5zj4dGXJ6Dk2r+XEvBA9IXLVYr0/7iAbvNuZYePO6IIINwdrKB22NqumWuIo+P48F46PwacybAiAw4Opf0v0RwuQrG9Smrh1ewr/L1vIcOsmRZm4Guwv1T/BxDiFoewFUefjXIyH+fuTLN5R1qf9VO/JOwndhrdT0kf1+YrxF/R1whA1B/DzkruW50O9fk6i/oZoQBHa/hzxpB1E4Dqt4s1z4jNhc1JjZpcPeqWTk0EBb6AfUQP3IUaWXHyDwZzNdHimjo5v67RwM8xLTpR10dEZ6SYdsUtoRaC6Ko6KoA==
X-OriginatorOrg: imgtec.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: bdd820c4-95ec-47e8-b363-08df5ab393d5
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 13:59:03.5501
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0d5fd8bb-e8c2-4e0a-8dd5-2c264f7140fe
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: vUJKTO8qCTvrTXvx6A+v71bfPn7nibUChxlXMrr/fbCCGC5NVLrx2D32t/qZBa1//9+OUU7p8gIZkZC1EGxsm2BxMVSj9LPGRXkHdfruwqM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CWLP265MB3395
X-Authority-Analysis: v=2.4 cv=UfLE26SN c=1 sm=1 tr=0 ts=6b2147b1 cx=c_pps
 a=UYAS5Y+JTUobGwHaaXLbyQ==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=NgoYpvdbvlAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22 a=r_1tXGB3AAAA:8
 a=Mt_lEBV2YbdhXYT2BwkA:9 a=QEXdDO2ut3YA:10 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-GUID: GbHann8ifViGsLvWB92SNF6IIjLk4PaJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX8Nx/RO6GtR1N
 HEMeCjl0FuJlnyh0R6MjORewqOdS6YLfzet7lKvvK0EyU4cyCU1Ldv3ADPuI3E/njC9G+HIv+Pq
 j+vKpUNWwxG8J+Nk/KoKd1HUoLl9PWYKUfhAx/z0tSMNm7Kf5jgwyxLHU4ap9yCRvSvMqcylF+D
 tcFvnhlyI+P6TwtBJMZhQaQA+PyOuQ6wkxK3dllKmYkfNEiMbTGdxpk6Y2NIMGb23f/C5gl1LYE
 jscsXeJjsPfB1g0JOBDpvB9uelIgs5j5DQGgBiE7Dsno+5hGEDW4VU+rDI/+kYzgMd6Nq5WzNhl
 P0MDsCGwbaPLV9RnBOuWGtZDrlJ5NLKn6eNE06vKTvGpFq84SXFaSg/rmIcXZ3LSevdQ9C7j4ER
 retwSJ4h9HL9tMn5l5abV3E3w3p404jqn6zHqPxzNJzbG2QQ140CsCjTMuK9yJJzfKwrH4tsJh8
 1knoHwmco5+ByUafLZg==
X-Proofpoint-ORIG-GUID: GbHann8ifViGsLvWB92SNF6IIjLk4PaJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX0XcZWpFPNAh9
 a6qoSTaSCU5bxTpTkCVL9XT9SA7l7gmwQfDRAellHR5IxgwN+eN9Z+nAaiN3UjS84zlJ3BFOYGs
 /llYxwNBvTEg7DsSKhviZXXMsyvXw0o=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_055943_265798_E96A0A9C 
X-CRM114-Status: GOOD (  15.69  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 2026-12-10 at 16:25 +0200, Alexandru Dadu wrote:
Hi Dadu,
> We only need a small amount of metadata from firmware files to stick
> around (besides the actual loaded code and data segments). To prepare
> for supporting multiple versions of the binary metadata format used in
> the firmware headers, extract this information and store it in a
> kernel-internal fashion.
> 
> Signed-off-by: Matt Coster <matt.coster@imgtec.com>
> Signed-off-by: Alexandru Dadu <alexandru.dadu@imgtec.com>
> ---
>  drivers/gpu/drm/imagination/Makefile       |   1 +
>  drivers/gpu/drm/imagination/pvr_device.c   |   5 +-
>  drivers/gpu/drm/imagination/pvr_device.h   |  15 --
>  drivers/gpu/drm/imagination/pvr_fw.c       | 228 +++----------------
>  drivers/gpu/drm/imagination/pvr_fw.h       |  96 +++++++-
>  drivers/gpu/drm/imagination/pvr_fw_info.c  | 348 +++++++++++++++++++++++++++++
>  drivers/gpu/drm/imagination/pvr_fw_meta.c  |  18 +-
>  drivers/gpu/drm/imagination/pvr_fw_mips.c  |  26 +--
>  drivers/gpu/drm/imagination/pvr_fw_riscv.c |   1 -
>  9 files changed, 491 insertions(+), 247 deletions(-)
> 
> diff --git a/drivers/gpu/drm/imagination/Makefile b/drivers/gpu/drm/imagination/Makefile
> index a5c5e386f16a..9ff9694b2235 100644
> --- a/drivers/gpu/drm/imagination/Makefile
> +++ b/drivers/gpu/drm/imagination/Makefile
> @@ -11,6 +11,7 @@ powervr-y := \
>  	pvr_dump.o \
>  	pvr_free_list.o \
>  	pvr_fw.o \
> +	pvr_fw_info.o \
>  	pvr_fw_meta.o \
>  	pvr_fw_mips.o \
>  	pvr_fw_riscv.o \
> diff --git a/drivers/gpu/drm/imagination/pvr_device.c b/drivers/gpu/drm/imagination/pvr_device.c
> index 992509d95d28..0c4832d2cce1 100644
> --- a/drivers/gpu/drm/imagination/pvr_device.c
> +++ b/drivers/gpu/drm/imagination/pvr_device.c
> @@ -693,7 +693,7 @@ pvr_device_info_validate(struct pvr_device *pvr_dev)
>   *  * 0 on success,
>   *  * -%ENODEV if the GPU is not supported,
>   *  * Any error returned by pvr_request_firmware(),
> - *  * Any error returned by pvr_fw_validate_init_device_info(),
> + *  * Any error returned by pvr_fw_load_metadata_and_device_info(),
>   *  * Any error returned by pvr_device_info_validate(),
>   *  * Any error returned by pvr_set_dma_info(), or
>   *  * Any error returned by pvr_fw_init().
> @@ -711,7 +711,7 @@ pvr_device_gpu_init(struct pvr_device *pvr_dev)
>  	if (err)
>  		return err;
>  
> -	err = pvr_fw_validate_init_device_info(pvr_dev);
> +	err = pvr_fw_load_metadata_and_device_info(pvr_dev);
>  	if (err)
>  		return err;
>  
> @@ -745,6 +745,7 @@ static void
>  pvr_device_gpu_fini(struct pvr_device *pvr_dev)
>  {
>  	pvr_fw_fini(pvr_dev);
> +	pvr_fw_free_metadata_and_device_info(pvr_dev);
>  }
>  
>  /**
> diff --git a/drivers/gpu/drm/imagination/pvr_device.h b/drivers/gpu/drm/imagination/pvr_device.h
> index c246122b4caf..30b101bb0a49 100644
> --- a/drivers/gpu/drm/imagination/pvr_device.h
> +++ b/drivers/gpu/drm/imagination/pvr_device.h
> @@ -33,9 +33,6 @@
>  /* Forward declaration from <linux/clk.h>. */
>  struct clk;
>  
> -/* Forward declaration from <linux/firmware.h>. */
> -struct firmware;
> -
>  /* Forward declaration from <linux/pwrseq/consumer.h> */
>  struct pwrseq_desc;
>  
> @@ -53,15 +50,6 @@ struct pvr_gpu_id {
>  	u16 b, v, n, c;
>  };
>  
> -/**
> - * struct pvr_fw_version - Firmware version information
> - * @major: Major version number.
> - * @minor: Minor version number.
> - */
> -struct pvr_fw_version {
> -	u16 major, minor;
> -};
> -
>  /**
>   * struct pvr_device_data - Platform specific data associated with a compatible string.
>   * @pwr_ops: Pointer to a structure with platform-specific power functions.
> @@ -108,9 +96,6 @@ struct pvr_device {
>  	 */
>  	struct pvr_device_enhancements enhancements;
>  
> -	/** @fw_version: Firmware version detected at runtime. */
> -	struct pvr_fw_version fw_version;
> -
>  	/** @device_data: Pointer to platform-specific data. */
>  	const struct pvr_device_data *device_data;
>  
> diff --git a/drivers/gpu/drm/imagination/pvr_fw.c b/drivers/gpu/drm/imagination/pvr_fw.c
> index d620141b5df0..29b84e72488b 100644
> --- a/drivers/gpu/drm/imagination/pvr_fw.c
> +++ b/drivers/gpu/drm/imagination/pvr_fw.c
> @@ -3,10 +3,8 @@
>  
>  #include "pvr_ccb.h"
>  #include "pvr_device.h"
> -#include "pvr_device_info.h"
>  #include "pvr_drv.h"
>  #include "pvr_fw.h"
> -#include "pvr_fw_info.h"
>  #include "pvr_fw_startstop.h"
>  #include "pvr_fw_trace.h"
>  #include "pvr_gem.h"
> @@ -22,10 +20,9 @@
>  #include <linux/firmware.h>
>  #include <linux/math.h>
>  #include <linux/minmax.h>
> +#include <linux/overflow.h>
>  #include <linux/sizes.h>
>  
> -#define FW_MAX_SUPPORTED_MAJOR_VERSION 1
> -
>  #define FW_BOOT_TIMEOUT_USEC 5000000
>  
>  /* Config heap occupies top 192k of the firmware heap. */
> @@ -46,153 +43,20 @@
>  
>  #define PVR_SYNC_OBJ_SIZE sizeof(u32)
>  
> -const struct pvr_fw_layout_entry *
> -pvr_fw_find_layout_entry(struct pvr_device *pvr_dev, enum pvr_fw_section_id id)
> +const struct pvr_fw_section_desc *
> +pvr_fw_get_section_desc(struct pvr_device *pvr_dev, enum pvr_fw_section_name section)
>  {
> -	const struct pvr_fw_layout_entry *layout_entries = pvr_dev->fw_dev.layout_entries;
> -	u32 num_layout_entries = pvr_dev->fw_dev.header->layout_entry_num;
> -
> -	for (u32 entry = 0; entry < num_layout_entries; entry++) {
> -		if (layout_entries[entry].id == id)
> -			return &layout_entries[entry];
> +	pvr_for_each_fw_section_desc(pvr_dev->fw_dev.metadata, desc) {
> +		if (desc->name == section)
> +			return desc;
>  	}
>  
>  	return NULL;
>  }
>  
> -static const struct pvr_fw_layout_entry *
> -pvr_fw_find_private_data(struct pvr_device *pvr_dev)
> -{
> -	const struct pvr_fw_layout_entry *layout_entries = pvr_dev->fw_dev.layout_entries;
> -	u32 num_layout_entries = pvr_dev->fw_dev.header->layout_entry_num;
> -
> -	for (u32 entry = 0; entry < num_layout_entries; entry++) {
> -		if (layout_entries[entry].id == META_PRIVATE_DATA ||
> -		    layout_entries[entry].id == MIPS_PRIVATE_DATA ||
> -		    layout_entries[entry].id == RISCV_PRIVATE_DATA)
> -			return &layout_entries[entry];
> -	}
> -
> -	return NULL;
> -}
> -
> -#define DEV_INFO_MASK_SIZE(x) DIV_ROUND_UP(x, 64)
> -
> -/**
> - * pvr_fw_validate() - Parse firmware header and check compatibility
> - * @pvr_dev: Device pointer.
> - *
> - * Returns:
> - *  * 0 on success, or
> - *  * -EINVAL if firmware is incompatible.
> - */
> -static int
> -pvr_fw_validate(struct pvr_device *pvr_dev)
> -{
> -	struct drm_device *drm_dev = from_pvr_device(pvr_dev);
> -	const struct firmware *firmware = pvr_dev->fw_dev.firmware;
> -	const struct pvr_fw_layout_entry *layout_entries;
> -	const struct pvr_fw_info_header *header;
> -	const u8 *fw = firmware->data;
> -	u32 fw_offset = firmware->size - SZ_4K;
> -	u32 layout_table_size;
> -
> -	if (firmware->size < SZ_4K || (firmware->size % FW_BLOCK_SIZE))
> -		return -EINVAL;
> -
> -	header = (const struct pvr_fw_info_header *)&fw[fw_offset];
> -
> -	if (header->info_version != PVR_FW_INFO_VERSION) {
> -		drm_err(drm_dev, "Unsupported fw info version %u\n",
> -			header->info_version);
> -		return -EINVAL;
> -	}
> -
> -	if (header->header_len != sizeof(struct pvr_fw_info_header) ||
> -	    header->layout_entry_size != sizeof(struct pvr_fw_layout_entry) ||
> -	    header->layout_entry_num > PVR_FW_INFO_MAX_NUM_ENTRIES) {
> -		drm_err(drm_dev, "FW info format mismatch\n");
> -		return -EINVAL;
> -	}
> -
> -	if (!(header->flags & PVR_FW_FLAGS_OPEN_SOURCE) ||
> -	    header->fw_version_major > FW_MAX_SUPPORTED_MAJOR_VERSION ||
> -	    header->fw_version_major == 0) {
> -		drm_err(drm_dev, "Unsupported FW version %u.%u (build: %u%s)\n",
> -			header->fw_version_major, header->fw_version_minor,
> -			header->fw_version_build,
> -			(header->flags & PVR_FW_FLAGS_OPEN_SOURCE) ? " OS" : "");
> -		return -EINVAL;
> -	}
> -
> -	if (pvr_gpu_id_to_packed_bvnc(&pvr_dev->gpu_id) != header->bvnc) {
> -		struct pvr_gpu_id fw_gpu_id;
> -
> -		packed_bvnc_to_pvr_gpu_id(header->bvnc, &fw_gpu_id);
> -		drm_err(drm_dev, "FW built for incorrect GPU ID %i.%i.%i.%i (expected %i.%i.%i.%i)\n",
> -			fw_gpu_id.b, fw_gpu_id.v, fw_gpu_id.n, fw_gpu_id.c,
> -			pvr_dev->gpu_id.b, pvr_dev->gpu_id.v, pvr_dev->gpu_id.n, pvr_dev->gpu_id.c);
> -		return -EINVAL;
> -	}
> -
> -	fw_offset += header->header_len;
> -	layout_table_size =
> -		header->layout_entry_size * header->layout_entry_num;
> -	if ((fw_offset + layout_table_size) > firmware->size)
> -		return -EINVAL;
> -
> -	layout_entries = (const struct pvr_fw_layout_entry *)&fw[fw_offset];
> -	for (u32 entry = 0; entry < header->layout_entry_num; entry++) {
> -		u32 start_addr = layout_entries[entry].base_addr;
> -		u32 end_addr = start_addr + layout_entries[entry].alloc_size;
> -
> -		if (start_addr >= end_addr)
> -			return -EINVAL;
> -	}
> -
> -	fw_offset = (firmware->size - SZ_4K) - header->device_info_size;
> -
> -	drm_info(drm_dev, "FW version v%u.%u (build %u OS)\n", header->fw_version_major,
> -		 header->fw_version_minor, header->fw_version_build);
> -
> -	pvr_dev->fw_version.major = header->fw_version_major;
> -	pvr_dev->fw_version.minor = header->fw_version_minor;
> -
> -	pvr_dev->fw_dev.header = header;
> -	pvr_dev->fw_dev.layout_entries = layout_entries;
> -
> -	return 0;
> -}
> -
> -static int
> -pvr_fw_get_device_info(struct pvr_device *pvr_dev)
> -{
> -	const struct firmware *firmware = pvr_dev->fw_dev.firmware;
> -	struct pvr_fw_device_info_header *header;
> -	const u8 *fw = firmware->data;
> -	const u64 *dev_info;
> -	u32 fw_offset;
> -
> -	fw_offset = (firmware->size - SZ_4K) - pvr_dev->fw_dev.header->device_info_size;
> -
> -	header = (struct pvr_fw_device_info_header *)&fw[fw_offset];
> -	dev_info = (u64 *)(header + 1);
> -
> -	pvr_device_info_set_quirks(pvr_dev, dev_info, header->brn_mask_size);
> -	dev_info += header->brn_mask_size;
> -
> -	pvr_device_info_set_enhancements(pvr_dev, dev_info, header->ern_mask_size);
> -	dev_info += header->ern_mask_size;
> -
> -	return pvr_device_info_set_features(pvr_dev, dev_info, header->feature_mask_size,
> -					    header->feature_param_size);
> -}
> -
>  static void
>  layout_get_sizes(struct pvr_device *pvr_dev)
>  {
> -	const struct pvr_fw_layout_entry *layout_entries = pvr_dev->fw_dev.layout_entries;
> -	u32 num_layout_entries = pvr_dev->fw_dev.header->layout_entry_num;
>  	struct pvr_fw_mem *fw_mem = &pvr_dev->fw_dev.mem;
>  
>  	fw_mem->code_alloc_size = 0;
> @@ -201,23 +65,21 @@ layout_get_sizes(struct pvr_device *pvr_dev)
>  	fw_mem->core_data_alloc_size = 0;
>  
>  	/* Extract section sizes from FW layout table. */
> -	for (u32 entry = 0; entry < num_layout_entries; entry++) {
> -		switch (layout_entries[entry].type) {
> -		case FW_CODE:
> -			fw_mem->code_alloc_size += layout_entries[entry].alloc_size;
> +	pvr_for_each_fw_section_desc(pvr_dev->fw_dev.metadata, desc) {
> +		switch (desc->segment) {
> +		case PVR_FW_SEGMENT_CODE:
> +			fw_mem->code_alloc_size += desc->size;
>  			break;
> -		case FW_DATA:
> -			fw_mem->data_alloc_size += layout_entries[entry].alloc_size;
> +		case PVR_FW_SEGMENT_DATA:
> +			fw_mem->data_alloc_size += desc->size;
>  			break;
> -		case FW_COREMEM_CODE:
> -			fw_mem->core_code_alloc_size +=
> -				layout_entries[entry].alloc_size;
> +		case PVR_FW_SEGMENT_CORE_CODE:
> +			fw_mem->core_code_alloc_size += desc->size;
>  			break;
> -		case FW_COREMEM_DATA:
> -			fw_mem->core_data_alloc_size +=
> -				layout_entries[entry].alloc_size;
> +		case PVR_FW_SEGMENT_CORE_DATA:
> +			fw_mem->core_data_alloc_size += desc->size;
>  			break;
> -		case NONE:
> +		default:
>  			break;
>  		}
>  	}
> @@ -228,34 +90,32 @@ pvr_fw_find_mmu_segment(struct pvr_device *pvr_dev, u32 addr, u32 size, void *fw
>  			void *fw_data_ptr, void *fw_core_code_ptr, void *fw_core_data_ptr,
>  			void **host_addr_out)
>  {
> -	const struct pvr_fw_layout_entry *layout_entries = pvr_dev->fw_dev.layout_entries;
> -	u32 num_layout_entries = pvr_dev->fw_dev.header->layout_entry_num;
> -	u32 end_addr = addr + size;
> +	u32 end_addr;
>  
>  	/* Ensure requested range is not zero, and size is not causing addr to overflow. */
> -	if (end_addr <= addr)
> +	if (!size || check_add_overflow(addr, size, &end_addr))
>  		return -EINVAL;
>  
> -	for (int entry = 0; entry < num_layout_entries; entry++) {
> -		u32 entry_start_addr = layout_entries[entry].base_addr;
> -		u32 entry_end_addr = entry_start_addr + layout_entries[entry].alloc_size;
> +	pvr_for_each_fw_section_desc(pvr_dev->fw_dev.metadata, desc) {
> +		u32 entry_start_addr = desc->base_addr;
> +		u32 entry_end_addr = entry_start_addr + desc->size;
>  
>  		if (addr >= entry_start_addr && addr < entry_end_addr &&
>  		    end_addr > entry_start_addr && end_addr <= entry_end_addr) {
> -			switch (layout_entries[entry].type) {
> -			case FW_CODE:
> +			switch (desc->segment) {
> +			case PVR_FW_SEGMENT_CODE:
>  				*host_addr_out = fw_code_ptr;
>  				break;
>  
> -			case FW_DATA:
> +			case PVR_FW_SEGMENT_DATA:
>  				*host_addr_out = fw_data_ptr;
>  				break;
>  
> -			case FW_COREMEM_CODE:
> +			case PVR_FW_SEGMENT_CORE_CODE:
>  				*host_addr_out = fw_core_code_ptr;
>  				break;
>  
> -			case FW_COREMEM_DATA:
> +			case PVR_FW_SEGMENT_CORE_DATA:
>  				*host_addr_out = fw_core_data_ptr;
>  				break;
>  
> @@ -263,8 +123,8 @@ pvr_fw_find_mmu_segment(struct pvr_device *pvr_dev, u32 addr, u32 size, void *fw
>  				return -EINVAL;
>  			}
>  			/* Direct Mem write to mapped memory */
> -			addr -= layout_entries[entry].base_addr;
> -			addr += layout_entries[entry].alloc_offset;
> +			addr -= desc->base_addr;
> +			addr += desc->alloc_offset;
>  
>  			/*
>  			 * Add offset to pointer to FW allocation only if that
> @@ -617,7 +477,7 @@ pvr_fw_process(struct pvr_device *pvr_dev)
>  	struct drm_device *drm_dev = from_pvr_device(pvr_dev);
>  	struct pvr_fw_mem *fw_mem = &pvr_dev->fw_dev.mem;
>  	const u8 *fw = pvr_dev->fw_dev.firmware->data;
> -	const struct pvr_fw_layout_entry *private_data;
> +	const struct pvr_fw_section_desc *private_data;
>  	u8 *fw_code_ptr;
>  	u8 *fw_data_ptr;
>  	u8 *fw_core_code_ptr;
> @@ -626,7 +486,7 @@ pvr_fw_process(struct pvr_device *pvr_dev)
>  
>  	layout_get_sizes(pvr_dev);
>  
> -	private_data = pvr_fw_find_private_data(pvr_dev);
> +	private_data = pvr_fw_get_section_desc(pvr_dev, PVR_FW_SECTION_PRIVATE_DATA);
>  	if (!private_data)
>  		return -EINVAL;
>  
> @@ -879,28 +739,6 @@ pvr_fw_heap_info_init(struct pvr_device *pvr_dev, u32 log2_size, u32 reserved_si
>  				    (PVR_ROGUE_FW_CONFIG_HEAP_SIZE + reserved_size);
>  }
>  
> -/**
> - * pvr_fw_validate_init_device_info() - Validate firmware and initialise device information
> - * @pvr_dev: Target PowerVR device.
> - *
> - * This function must be called before querying device information.
> - *
> - * Returns:
> - *  * 0 on success, or
> - *  * -%EINVAL if firmware validation fails.
> - */
> -int
> -pvr_fw_validate_init_device_info(struct pvr_device *pvr_dev)
> -{
> -	int err;
> -
> -	err = pvr_fw_validate(pvr_dev);
> -	if (err)
> -		return err;
> -
> -	return pvr_fw_get_device_info(pvr_dev);
> -}
> -
>  /**
>   * pvr_fw_init() - Initialise and boot firmware
>   * @pvr_dev: Target PowerVR device
> @@ -1548,8 +1386,8 @@ pvr_fw_info_get(const struct pvr_device *pvr_dev,
>  	if (fw_info._padding_4)
>  		return -EINVAL;
>  
> -	fw_info.major_version = pvr_dev->fw_version.major;
> -	fw_info.minor_version = pvr_dev->fw_version.minor;
> +	fw_info.major_version = pvr_dev->fw_dev.metadata->version.major;
> +	fw_info.minor_version = pvr_dev->fw_dev.metadata->version.minor;
>  
>  	err = PVR_UOBJ_SET(args->pointer, args->size, fw_info);
>  	if (err < 0)
> diff --git a/drivers/gpu/drm/imagination/pvr_fw.h b/drivers/gpu/drm/imagination/pvr_fw.h
> index e9a802be45b2..85940491d8d6 100644
> --- a/drivers/gpu/drm/imagination/pvr_fw.h
> +++ b/drivers/gpu/drm/imagination/pvr_fw.h
> @@ -4,7 +4,6 @@
>  #ifndef PVR_FW_H
>  #define PVR_FW_H
>  
> -#include "pvr_fw_info.h"
>  #include "pvr_fw_trace.h"
>  #include "pvr_gem.h"
>  
> @@ -23,6 +22,30 @@ struct pvr_vm_context;
>  
>  #define ROGUE_FWIF_KCCB_NUMCMDS_LOG2_DEFAULT 7
>  
> +extern bool pvr_exp_fw_support;

Can you check pvr_exp_fw_support usage? Commit description doesn't mention about
it. If not required for the series then can be moved out.

> +
> +/**
> + * struct pvr_fw_version - Firmware version information
> + * @major: Major version number.
> + * @minor: Minor version number.
> + * @build: Build number. This is informative only.
> + * @open_source: Whether this firmware was built with open-source driver
> + *               compatibility enabled.
> + */
> +struct pvr_fw_version {
> +	u16 major;
> +	u16 minor;
> +	u32 build;
> +	bool open_source;
> +};
> +
> +#define PVR_FW_VERSION_FMT "v%u.%u (build %u%s)"
> +#define PVR_FW_VERSION_FMT_ARGS(fw_version) \
> +	(fw_version)->major, (fw_version)->minor, (fw_version)->build, \
> +	(fw_version)->open_source ? " OS" : ""
> +
> +#define PVR_FW_MAX_SUPPORTED_MAJOR_VERSION 1
> +
>  /**
>   * struct pvr_fw_object - container for firmware memory allocations
>   */
> @@ -59,6 +82,57 @@ struct pvr_fw_object {
>  	struct list_head node;
>  };
>  
> +enum pvr_fw_section_name {
> +	PVR_FW_SECTION_CODE = 0,
> +	PVR_FW_SECTION_PRIVATE_DATA,
> +	PVR_FW_SECTION_RODATA,
> +	PVR_FW_SECTION_COREMEM_CODE,
> +	PVR_FW_SECTION_COREMEM_DATA,
> +	PVR_FW_SECTION_EXCEPTIONS_CODE,
> +	PVR_FW_SECTION_BOOT_CODE,
> +	PVR_FW_SECTION_BOOT_DATA,
> +	PVR_FW_SECTION_STACK,
> +	PVR_FW_SECTION_UNCACHED_CODE,
> +	PVR_FW_SECTION_CACHED_CODE,
> +
> +	PVR_FW_SECTION_COUNT,
> +	PVR_FW_SECTION_INVALID = -1,
> +};
> +
> +enum pvr_fw_segment_name {
> +	PVR_FW_SEGMENT_CODE = 0,
> +	PVR_FW_SEGMENT_DATA,
> +	PVR_FW_SEGMENT_CORE_CODE,
> +	PVR_FW_SEGMENT_CORE_DATA,
> +
> +	PVR_FW_SEGMENT_COUNT,
> +	PVR_FW_SEGMENT_INVALID = -1,
> +};
> +
> +struct pvr_fw_section_desc {
> +	enum pvr_fw_section_name name;
> +	enum pvr_fw_segment_name segment;
> +	u32 base_addr;
> +	u32 size;
> +	u32 alloc_offset;
> +};
> +
> +#define pvr_for_each_fw_section_desc(fw_metadata, name) \
> +	for (const struct pvr_fw_section_desc *name = (fw_metadata)->sections; \
> +	     name < (fw_metadata)->sections + (fw_metadata)->num_sections; \
> +	     name++)
> +
> +struct pvr_fw_metadata {
> +	/** @version: Version of the loaded firmware file. */
> +	struct pvr_fw_version version;
> +
> +	/** @num_sections: Number of section descriptors in @sections. */
> +	u32 num_sections;
> +
> +	/** @sections: Section descriptors loaded from firmware header. */
> +	struct pvr_fw_section_desc sections[] __counted_by(num_sections);
> +};
> +
>  /**
>   * struct pvr_fw_defs - FW processor function table and static definitions
>   */
> @@ -312,11 +386,8 @@ struct pvr_fw_device {
>  	/** @firmware: Handle to the firmware loaded into the device. */
>  	const struct firmware *firmware;
>  
> -	/** @header: Pointer to firmware header. */
> -	const struct pvr_fw_info_header *header;
> -
> -	/** @layout_entries: Pointer to firmware layout. */
> -	const struct pvr_fw_layout_entry *layout_entries;
> +	/** @metadata: Metadata loaded from firmware headers. */
> +	const struct pvr_fw_metadata *metadata;
>  
>  	/** @mem: Structure containing objects representing firmware memory allocations. */
>  	struct pvr_fw_mem mem;
> @@ -411,7 +482,6 @@ extern const struct pvr_fw_defs pvr_fw_defs_meta;
>  extern const struct pvr_fw_defs pvr_fw_defs_mips;
>  extern const struct pvr_fw_defs pvr_fw_defs_riscv;
>  
> -int pvr_fw_validate_init_device_info(struct pvr_device *pvr_dev);
>  int pvr_fw_init(struct pvr_device *pvr_dev);
>  void pvr_fw_fini(struct pvr_device *pvr_dev);
>  
> @@ -425,8 +495,8 @@ void pvr_fw_mts_schedule(struct pvr_device *pvr_dev, u32 val);
>  void
>  pvr_fw_heap_info_init(struct pvr_device *pvr_dev, u32 log2_size, u32 reserved_size);
>  
> -const struct pvr_fw_layout_entry *
> -pvr_fw_find_layout_entry(struct pvr_device *pvr_dev, enum pvr_fw_section_id id);
> +const struct pvr_fw_section_desc *
> +pvr_fw_get_section_desc(struct pvr_device *pvr_dev, enum pvr_fw_section_name section);
>  int
>  pvr_fw_find_mmu_segment(struct pvr_device *pvr_dev, u32 addr, u32 size, void *fw_code_ptr,
>  			void *fw_data_ptr, void *fw_core_code_ptr, void *fw_core_data_ptr,
> @@ -511,6 +581,14 @@ pvr_fw_obj_get_object_size(struct pvr_fw_object *fw_obj)
>  	return pvr_gem_object_size(fw_obj->gem);
>  }
>  
> +/*
> + * Declared in pvr_fw_info.c, these functions represent the entire bridge
> + * between the types defined above (and in pvr_device_info.h) and the ABI types
> + * defined in pvr_fw_info.h.
> + */
> +int pvr_fw_load_metadata_and_device_info(struct pvr_device *pvr_dev);
> +void pvr_fw_free_metadata_and_device_info(struct pvr_device *pvr_dev);
> +
>  /* Util functions defined in pvr_fw_util.c. These are intended for use in pvr_fw_<arch>.c files. */
>  int
>  pvr_fw_process_elf_command_stream(struct pvr_device *pvr_dev, const u8 *fw, u8 *fw_code_ptr,
> diff --git a/drivers/gpu/drm/imagination/pvr_fw_info.c b/drivers/gpu/drm/imagination/pvr_fw_info.c
> new file mode 100644
> index 000000000000..6a177548594b
> --- /dev/null
> +++ b/drivers/gpu/drm/imagination/pvr_fw_info.c
> @@ -0,0 +1,348 @@
> +// SPDX-License-Identifier: GPL-2.0-only OR MIT
> +/* Copyright (c) 2026 Imagination Technologies Ltd. */
> +
> +#include "pvr_device.h"
> +#include "pvr_device_info.h"
> +#include "pvr_fw.h"
> +#include "pvr_fw_info.h"
> +
> +#include <drm/drm_print.h>
> +
> +#include <linux/err.h>
> +#include <linux/errno.h>
> +#include <linux/firmware.h>
> +#include <linux/overflow.h>
> +#include <linux/slab.h>
> +#include <linux/types.h>
> +
> +/* Forward declaration from <drm/drm_device.h> */
> +struct drm_device;
> +
> +static enum pvr_fw_section_name
> +pvr_fw_section_for_section_id(enum pvr_fw_section_id section_id)
> +{
> +	switch (section_id) {
> +	case META_CODE:
> +	case MIPS_CODE:
> +		return PVR_FW_SECTION_CODE;
> +	case META_PRIVATE_DATA:
> +	case MIPS_PRIVATE_DATA:
> +	case RISCV_PRIVATE_DATA:
> +		return PVR_FW_SECTION_PRIVATE_DATA;
> +	case META_COREMEM_CODE:
> +	case RISCV_COREMEM_CODE:
> +		return PVR_FW_SECTION_COREMEM_CODE;
> +	case META_COREMEM_DATA:
> +	case RISCV_COREMEM_DATA:
> +		return PVR_FW_SECTION_COREMEM_DATA;
> +	case MIPS_EXCEPTIONS_CODE:
> +		return PVR_FW_SECTION_EXCEPTIONS_CODE;
> +	case MIPS_BOOT_CODE:
> +		return PVR_FW_SECTION_BOOT_CODE;
> +	case MIPS_BOOT_DATA:
> +		return PVR_FW_SECTION_BOOT_DATA;
> +	case MIPS_STACK:
> +		return PVR_FW_SECTION_STACK;
> +	case RISCV_UNCACHED_CODE:
> +		return PVR_FW_SECTION_UNCACHED_CODE;
> +	case RISCV_CACHED_CODE:
> +		return PVR_FW_SECTION_CACHED_CODE;
> +	default:
> +		return PVR_FW_SECTION_INVALID;
> +	}
> +}
> +
> +static enum pvr_fw_segment_name
> +pvr_fw_segment_for_section_type(enum pvr_fw_section_type section_type)
> +{
> +	switch (section_type) {
> +	case FW_CODE:
> +		return PVR_FW_SEGMENT_CODE;
> +	case FW_DATA:
> +		return PVR_FW_SEGMENT_DATA;
> +	case FW_COREMEM_CODE:
> +		return PVR_FW_SEGMENT_CORE_CODE;
> +	case FW_COREMEM_DATA:
> +		return PVR_FW_SEGMENT_CORE_DATA;
> +	default:
> +		return PVR_FW_SEGMENT_INVALID;
> +	}
> +}
> +
> +static int
> +pvr_fw_section_desc_for_layout_entry(struct pvr_device *pvr_dev,
> +				     const struct pvr_fw_layout_entry *entry,
> +				     struct pvr_fw_section_desc *section_out)
> +{
> +	struct drm_device *drm_dev = from_pvr_device(pvr_dev);
> +	enum pvr_fw_segment_name segment;
> +	enum pvr_fw_section_name name;
> +	bool invalid = false;
> +	u32 end_addr;
> +
> +	name = pvr_fw_section_for_section_id(entry->id);
> +	if (name == PVR_FW_SECTION_INVALID) {
> +		drm_err(drm_dev, "Firmware section with unknown id (%u)\n",
> +			entry->id);
> +		invalid = true;
> +	}
> +
> +	segment = pvr_fw_segment_for_section_type(entry->type);
> +	if (segment == PVR_FW_SEGMENT_INVALID) {
> +		drm_err(drm_dev, "Firmware section with unknown type (%u)\n",
> +			entry->type);
> +		invalid = true;
> +	}
> +
> +	if (entry->alloc_size == 0) {
> +		drm_err(drm_dev, "Firmware section is empty\n");
> +		invalid = true;
> +	}
> +
> +	if (entry->max_size < entry->alloc_size) {
> +		drm_err(drm_dev, "Firmware section size mismatch (max=0x%x < alloc=0x%x)\n",
> +			entry->max_size, entry->alloc_size);
> +		invalid = true;
> +	}
> +
> +	if (check_add_overflow(entry->base_addr, entry->alloc_size, &end_addr)) {
> +		drm_err(drm_dev, "Firmware section size overflow (end would be 0x%llx)\n",
> +			(u64)entry->base_addr + (u64)entry->alloc_size);
> +		invalid = true;
> +	}
> +
> +	if (invalid)
> +		return -EINVAL;
> +
> +	*section_out = (struct pvr_fw_section_desc){
> +		.name = name,
> +		.segment = segment,
> +		.base_addr = entry->base_addr,
> +		.size = entry->alloc_size,
> +		.alloc_offset = entry->alloc_offset,
> +	};
> +
> +	return 0;
> +}
> +
> +static bool
> +pvr_fw_load_version(struct pvr_device *pvr_dev,
> +		    const struct pvr_fw_info_header *header,
> +		    struct pvr_fw_version *version_out)
> +{
> +	struct drm_device *drm_dev = from_pvr_device(pvr_dev);
> +	bool invalid = false;
> +
> +	struct pvr_fw_version version = {
> +		.major = header->fw_version_major,
> +		.minor = header->fw_version_minor,
> +		.build = header->fw_version_build,
> +		.open_source = header->flags & PVR_FW_FLAGS_OPEN_SOURCE,
> +	};
> +
> +	if (!version.open_source) {
> +		drm_err(drm_dev, "Firmware is not open-source compatible (found version " PVR_FW_VERSION_FMT ")\n",
> +			PVR_FW_VERSION_FMT_ARGS(&version));
> +		invalid = true;
> +	}
> +
> +	if (version.major == 0 ||
> +	    (version.major > PVR_FW_MAX_SUPPORTED_MAJOR_VERSION && !pvr_exp_fw_support) ||
> +	    (version.major != PVR_FW_MAX_SUPPORTED_MAJOR_VERSION && pvr_exp_fw_support)) {
> +		drm_err(drm_dev, "Firmware version is unsupported (known range is 1..%u inclusive, found "
> +				 PVR_FW_VERSION_FMT ")\n",
> +			PVR_FW_MAX_SUPPORTED_MAJOR_VERSION,
> +			PVR_FW_VERSION_FMT_ARGS(&version));
> +		invalid = true;
> +	}
> +
> +	if (invalid)
> +		return false;
> +
> +	*version_out = version;
> +	return true;
> +}
> +
> +static int
> +pvr_fw_info_header_validate(struct pvr_device *pvr_dev,
> +			    const struct pvr_fw_info_header *header,
> +			    struct pvr_fw_version *fw_version_out)
> +{
> +	struct drm_device *drm_dev = from_pvr_device(pvr_dev);
> +	bool invalid = false;
> +
> +	if (header->info_version != PVR_FW_INFO_VERSION) {
> +		drm_err(drm_dev,
> +			"Firmware version is unsupported (known version is %u, found %u)\n",
> +			PVR_FW_INFO_VERSION, header->info_version);
> +		return -EINVAL;
> +	}
> +
> +	if (header->header_len != sizeof(struct pvr_fw_info_header)) {
> +		drm_err(drm_dev, "Firmware header size mismatch (found=%u, expected=%zu)\n",
> +			header->header_len, sizeof(struct pvr_fw_info_header));
> +		return -EINVAL;
> +	}
> +
> +	if (!header->layout_entry_num || !header->layout_entry_size) {
> +		drm_err(drm_dev, "Firmware layout table missing\n");
> +		invalid = true;
> +	} else if (header->layout_entry_size != sizeof(struct pvr_fw_layout_entry)) {
> +		drm_err(drm_dev,
> +			"Firmware layout table entry size mismatch (found=%u, expected=%zu)\n",
> +			header->layout_entry_size, sizeof(struct pvr_fw_layout_entry));
> +		invalid = true;
> +	} else if (header->layout_entry_num > PVR_FW_INFO_MAX_NUM_ENTRIES) {
> +		drm_err(drm_dev, "Firmware layout table is too large (found=%u, max=%u)\n",
> +			header->layout_entry_num, PVR_FW_INFO_MAX_NUM_ENTRIES);
> +		invalid = true;
> +	} else if (header->layout_entry_size * header->layout_entry_num >
> +		   FW_BLOCK_SIZE - header->header_len) {
> +		drm_err(drm_dev, "Firmware layout table is too large (computed=0x%x, max=0x%x)\n",
> +			header->layout_entry_size * header->layout_entry_num,
> +			FW_BLOCK_SIZE - header->header_len);
> +		invalid = true;
> +	}
> +
> +	if (pvr_gpu_id_to_packed_bvnc(&pvr_dev->gpu_id) != header->bvnc) {
> +		struct pvr_gpu_id fw_gpu_id;
> +
> +		packed_bvnc_to_pvr_gpu_id(header->bvnc, &fw_gpu_id);
> +		drm_err(drm_dev,
> +			"Firmware built for incorrect GPU ID %u.%u.%u.%u"
> +			" (expected %u.%u.%u.%u)\n",
> +			fw_gpu_id.b,
> +			fw_gpu_id.v,
> +			fw_gpu_id.n,
> +			fw_gpu_id.c,
> +			pvr_dev->gpu_id.b,
> +			pvr_dev->gpu_id.v,
> +			pvr_dev->gpu_id.n,
> +			pvr_dev->gpu_id.c);
> +		invalid = true;
> +	}
> +
> +	if (!pvr_fw_load_version(pvr_dev, header, fw_version_out))
> +		invalid = true;
> +
> +	if (invalid)
> +		return -EINVAL;
> +
> +	return 0;
> +}
> +
> +static const struct pvr_fw_metadata *
> +pvr_fw_load_metadata(struct pvr_device *pvr_dev, size_t *device_info_offset_out)
> +{
> +	const struct firmware *firmware = pvr_dev->fw_dev.firmware;
> +	struct drm_device *drm_dev = from_pvr_device(pvr_dev);
> +	const struct pvr_fw_layout_entry *layout_entries;
> +	const struct pvr_fw_info_header *header;
> +	struct pvr_fw_version fw_version;
> +	const void *fw = firmware->data;
> +	struct pvr_fw_metadata *meta;
> +	size_t header_offset;
> +	size_t device_info_offset;
> +	int err;
> +
> +	if (check_sub_overflow(firmware->size, FW_BLOCK_SIZE, &header_offset)) {
> +		drm_err(drm_dev, "Firmware is smaller than one block\n");
> +		return ERR_PTR(-EINVAL);
> +	}
> +
> +	if (firmware->size % FW_BLOCK_SIZE) {
> +		drm_err(drm_dev, "Firmware size is not block-aligned\n");
> +		return ERR_PTR(-EINVAL);
> +	}
> +
> +	header = fw + header_offset;
> +
> +	err = pvr_fw_info_header_validate(pvr_dev, header, &fw_version);
> +	if (err)
> +		return ERR_PTR(err);
> +
> +	if (check_sub_overflow(header_offset, header->device_info_size,
> +			       &device_info_offset)) {
> +		drm_err(drm_dev, "Device info is outside firmware image\n");
> +		return ERR_PTR(-EINVAL);
> +	}
> +
> +	layout_entries = fw + header_offset + header->header_len;
> +
> +	meta = kzalloc_flex(*meta, sections, header->layout_entry_num);
> +	if (!meta)
> +		return ERR_PTR(-ENOMEM);
> +
> +	meta->version = fw_version;
> +	meta->num_sections = header->layout_entry_num;
> +
> +	for (int i = 0; i < header->layout_entry_num; i++) {
> +		err = pvr_fw_section_desc_for_layout_entry(pvr_dev,
> +							   &layout_entries[i],
> +							   &meta->sections[i]);
> +		if (err)
> +			goto err_free_meta;
> +	}
> +
> +	*device_info_offset_out = device_info_offset;
> +
> +	drm_info(drm_dev, "Loaded firmware " PVR_FW_VERSION_FMT "\n",
> +		 PVR_FW_VERSION_FMT_ARGS(&meta->version));
> +
> +	return meta;
> +
> +err_free_meta:
> +	kfree(meta);
> +
> +	return ERR_PTR(err);
> +}
> +
> +static int
> +pvr_fw_get_device_info(struct pvr_device *pvr_dev, const void *device_info_ptr)
> +{
> +	const struct pvr_fw_device_info_header *header = device_info_ptr;
> +	const u64 *dev_info = (u64 *)(header + 1);
> +
> +	pvr_device_info_set_quirks(pvr_dev, dev_info, header->brn_mask_size);
> +	dev_info += header->brn_mask_size;
> +
> +	pvr_device_info_set_enhancements(pvr_dev, dev_info, header->ern_mask_size);
> +	dev_info += header->ern_mask_size;
> +
> +	return pvr_device_info_set_features(pvr_dev, dev_info, header->feature_mask_size,
> +					    header->feature_param_size);
> +}
> +
> +/**
> + * pvr_fw_load_metadata_and_device_info() - Load firmware metadata and
> + * initialise device information
> + * @pvr_dev: Target PowerVR device.
> + *
> + * This function must be called before querying device information.

Can you fix this comment to reflect what interface does?
Also update return statement for interface pvr_fw_get_device_info().

Thanks,
Brajesh
> + *
> + * Returns:
> + *  * 0 on success, or
> + *  * -%EINVAL if firmware validation fails.
> + */
> +int
> +pvr_fw_load_metadata_and_device_info(struct pvr_device *pvr_dev)
> +{
> +	const struct firmware *firmware = pvr_dev->fw_dev.firmware;
> +	const struct pvr_fw_metadata *metadata;
> +	size_t device_info_offset = 0;
> +
> +	metadata = pvr_fw_load_metadata(pvr_dev, &device_info_offset);
> +	if (IS_ERR(metadata))
> +		return PTR_ERR(metadata);
> +
> +	pvr_dev->fw_dev.metadata = metadata;
> +
> +	return pvr_fw_get_device_info(pvr_dev, firmware->data + device_info_offset);
> +}
> +
> +void
> +pvr_fw_free_metadata_and_device_info(struct pvr_device *pvr_dev)
> +{
> +	kfree(pvr_dev->fw_dev.metadata);
> +	pvr_dev->fw_dev.metadata = NULL;
> +}
> diff --git a/drivers/gpu/drm/imagination/pvr_fw_meta.c b/drivers/gpu/drm/imagination/pvr_fw_meta.c
> index 7b29c2f4257e..7d2396dfc8fd 100644
> --- a/drivers/gpu/drm/imagination/pvr_fw_meta.c
> +++ b/drivers/gpu/drm/imagination/pvr_fw_meta.c
> @@ -359,32 +359,26 @@ configure_seg_id(u64 seg_out_addr, u32 seg_base, u32 seg_limit, u32 seg_id,
>  static void
>  configure_seg_mmu(struct pvr_device *pvr_dev, u32 **boot_conf_ptr)
>  {
> -	const struct pvr_fw_layout_entry *layout_entries = pvr_dev->fw_dev.layout_entries;
> -	u32 num_layout_entries = pvr_dev->fw_dev.header->layout_entry_num;
> -	u64 seg_out_addr_top;
> -
> -	seg_out_addr_top =
> +	u64 seg_out_addr_top =
>  		PVR_FW_SEGMMU_OUTADDR_TOP_SLC(MMU_CONTEXT_MAPPING_FWPRIV,
>  					      PVR_FW_SEGMMU_META_BIFDM_ID);
>  
> -	for (u32 i = 0; i < num_layout_entries; i++) {
> +	pvr_for_each_fw_section_desc(pvr_dev->fw_dev.metadata, desc) {
>  		/*
>  		 * FW code is using the bootloader segment which is already
>  		 * configured on boot. FW coremem code and data don't use the
>  		 * segment MMU. Only the FW data segment needs to be configured.
>  		 */
> -		if (layout_entries[i].type == FW_DATA) {
> +		if (desc->segment == PVR_FW_SEGMENT_DATA) {
>  			u32 seg_id = PVR_FW_SEGMMU_DATA_ID;
>  			u64 seg_out_addr = pvr_fw_obj_get_gpu_addr(pvr_dev->fw_dev.mem.data_obj);
>  
> -			seg_out_addr += layout_entries[i].alloc_offset;
> +			seg_out_addr += desc->alloc_offset;
>  			seg_out_addr |= seg_out_addr_top;
>  
>  			/* Write the sequence to the bootldr. */
> -			configure_seg_id(seg_out_addr,
> -					 layout_entries[i].base_addr,
> -					 layout_entries[i].alloc_size, seg_id,
> -					 boot_conf_ptr);
> +			configure_seg_id(seg_out_addr, desc->base_addr,
> +					 desc->size, seg_id, boot_conf_ptr);
>  
>  			break;
>  		}
> diff --git a/drivers/gpu/drm/imagination/pvr_fw_mips.c b/drivers/gpu/drm/imagination/pvr_fw_mips.c
> index ec0dad1692c3..ff1bb31b2879 100644
> --- a/drivers/gpu/drm/imagination/pvr_fw_mips.c
> +++ b/drivers/gpu/drm/imagination/pvr_fw_mips.c
> @@ -35,11 +35,11 @@ pvr_mips_fw_process(struct pvr_device *pvr_dev, const u8 *fw,
>  		    u32 core_code_alloc_size)
>  {
>  	struct pvr_fw_device *fw_dev = &pvr_dev->fw_dev;
> -	struct pvr_fw_mips_data *mips_data = fw_dev->processor_data.mips_data;
> -	const struct pvr_fw_layout_entry *boot_code_entry;
> -	const struct pvr_fw_layout_entry *boot_data_entry;
> -	const struct pvr_fw_layout_entry *exception_code_entry;
> -	const struct pvr_fw_layout_entry *stack_entry;
> +	struct pvr_fw_mips_data *fw_data = fw_dev->processor_data.mips_data;
> +	const struct pvr_fw_section_desc *boot_code_entry;
> +	const struct pvr_fw_section_desc *boot_data_entry;
> +	const struct pvr_fw_section_desc *exception_code_entry;
> +	const struct pvr_fw_section_desc *stack_entry;
>  	struct rogue_mipsfw_boot_data *boot_data;
>  	dma_addr_t dma_addr;
>  	int err;
> @@ -49,21 +49,21 @@ pvr_mips_fw_process(struct pvr_device *pvr_dev, const u8 *fw,
>  	if (err)
>  		return err;
>  
> -	boot_code_entry = pvr_fw_find_layout_entry(pvr_dev, MIPS_BOOT_CODE);
> -	boot_data_entry = pvr_fw_find_layout_entry(pvr_dev, MIPS_BOOT_DATA);
> -	exception_code_entry = pvr_fw_find_layout_entry(pvr_dev, MIPS_EXCEPTIONS_CODE);
> +	boot_code_entry = pvr_fw_get_section_desc(pvr_dev, PVR_FW_SECTION_BOOT_CODE);
> +	boot_data_entry = pvr_fw_get_section_desc(pvr_dev, PVR_FW_SECTION_BOOT_DATA);
> +	exception_code_entry = pvr_fw_get_section_desc(pvr_dev, PVR_FW_SECTION_EXCEPTIONS_CODE);
>  	if (!boot_code_entry || !boot_data_entry || !exception_code_entry)
>  		return -EINVAL;
>  
>  	WARN_ON(pvr_gem_get_dma_addr(fw_dev->mem.code_obj->gem, boot_code_entry->alloc_offset,
> -				     &mips_data->boot_code_dma_addr));
> +				     &fw_data->boot_code_dma_addr));
>  	WARN_ON(pvr_gem_get_dma_addr(fw_dev->mem.data_obj->gem, boot_data_entry->alloc_offset,
> -				     &mips_data->boot_data_dma_addr));
> +				     &fw_data->boot_data_dma_addr));
>  	WARN_ON(pvr_gem_get_dma_addr(fw_dev->mem.code_obj->gem,
>  				     exception_code_entry->alloc_offset,
> -				     &mips_data->exception_code_dma_addr));
> +				     &fw_data->exception_code_dma_addr));
>  
> -	stack_entry = pvr_fw_find_layout_entry(pvr_dev, MIPS_STACK);
> +	stack_entry = pvr_fw_get_section_desc(pvr_dev, PVR_FW_SECTION_STACK);
>  	if (!stack_entry)
>  		return -EINVAL;
>  
> @@ -81,7 +81,7 @@ pvr_mips_fw_process(struct pvr_device *pvr_dev, const u8 *fw,
>  		u32 src_page_nr = (page_nr * ROGUE_MIPSFW_PAGE_SIZE_4K) >> PAGE_SHIFT;
>  		u32 page_offset = (page_nr * ROGUE_MIPSFW_PAGE_SIZE_4K) & ~PAGE_MASK;
>  
> -		boot_data->pt_phys_addr[page_nr] = mips_data->pt_dma_addr[src_page_nr] +
> +		boot_data->pt_phys_addr[page_nr] = fw_data->pt_dma_addr[src_page_nr] +
>  						   page_offset;
>  	}
>  
> diff --git a/drivers/gpu/drm/imagination/pvr_fw_riscv.c b/drivers/gpu/drm/imagination/pvr_fw_riscv.c
> index ef2801276252..06ea74b8c0e5 100644
> --- a/drivers/gpu/drm/imagination/pvr_fw_riscv.c
> +++ b/drivers/gpu/drm/imagination/pvr_fw_riscv.c
> @@ -3,7 +3,6 @@
>  
>  #include "pvr_device.h"
>  #include "pvr_fw.h"
> -#include "pvr_fw_info.h"
>  #include "pvr_fw_mips.h"
>  #include "pvr_gem.h"
>  #define PVR_FW_RISCV_INTERNAL_H_EXPLICIT_INCLUDE
> 

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
