Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD7446071B72
	for <linux-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 16:10:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=V6nk2rcn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=Z14SnJ+R;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=IMGTecCRM.onmicrosoft.com header.i=@IMGTecCRM.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-IMGTecCRM-onmicrosoft-com header.b=DKeAhEtW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-ID:In-Reply-To:
	References:Message-ID:Date:Subject:CC:To:From:Reply-To:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kYOR1RiCP22eyNBvOXQn9Clm3JRpo+KMVvLdR3Iy8UM=; b=V6nk2rcnD4dOOg9vZo3T+5pEeh
	B2HaedRg6/Zt8TF88M3GqndbaOurF11KPGrLKjU4bAh/Cwf86RqAh6Nfwa0ulmqVkeG1KVf2tC9gp
	lrbbOn7JC9MS0fWtYwyELVwkmjhfNApzbeBdHblm3qha553SBMZuh1M4eykw15RXJoDIh9vMBk3Jc
	/7FSJWYmL/d1LSSEgGSRZwhJmU/ydx/f8ILW+xQquWu/SKjrVlE+5QdA25b59oiUyyQUyCIBMbzp+
	2bciRfhO+gJaB+kYZsS36a5eg2zAeSa1w4u3Bf3ryRNQp2EFxbu12pjxJA+FE1bq6Aj8Bg+DBatxi
	Ub2MKHjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2Rh-0000000B0dM-1WW7;
	Tue, 22 Dec 2026 16:10:37 +0000
Received: from mx08-00376f01.pphosted.com ([91.207.212.86])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2Rd-0000000B0Zi-2KiZ
	for linux-riscv@lists.infradead.org;
	Tue, 22 Dec 2026 16:10:35 +0000
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
	by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6BMG22GZ2756105;
	Tue, 22 Dec 2026 16:10:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	dk201812; bh=dL5K8vK3gKNoPW0PxA6bGUg1xZrzaP6MX2eXtPMGxvk=; b=Z14
	SnJ+RPdN0oHzpwNd+ofJ4sFTAjRzq4UINWpzBMHs4DHwijZxpESjXZj3LUysbEUA
	b8BUbgAjLxDuadJxX8QAnmLZWx7+YpvHe9cmMuUdbVei/3ly3BiKGSvDSrLI3253
	AvgKShNKgxi/6AIVb9jfCQOqIJCi/vvYJkPAVm+BK4TuwVJEqXSB00T2DpIjDttz
	KNMPBVO+PjVHCEjrvfdf4qgnzqh+DS6irsZtzxzLj1t1yhkOWASIomRzBb6ATmog
	KrIWMRtMdasTafjY5Zv6DTlkle+Q74GceV9g8FytDYmwQn/I8nTvtdJ5oydECzyp
	yD+/NTROCrZNLPs+KZg==
Received: from lo3p265cu004.outbound.protection.outlook.com (mail-uksouthazon11020141.outbound.protection.outlook.com [52.101.196.141])
	by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4jnh2wj51p-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT key_exchange=secp256r1);
	Tue, 22 Dec 2026 16:10:05 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hc3Khx/3uZeMb70T7Zdhunscai88iQOWV+dQ0Mk7NVjbIT7LCl7hVEyfM9zN2ll1bLaPHYxGmnBLd0lqgRHUMed2f7oYaA9mZdNsq0gXxDMvZdzFvMaU3xPHRWFGwb+MNhiD7h+aFnDAO3GOF3cuK7Wr4ImjkAkq3a8vmZSGUiSg1z2ELNJO0YxhBWixyGoSAhRPAphSUWQN5FaX0ETwKB+vBbQAYW1gqA0SDZTl2bKEHEQdKwDIHFoldMjKSyqd4PePp9uIvZge7T3ETGHQwyr3TxcO5OJhBnmQZG+VEBJdzd3TuQUJ9ViqGeFdUZyvY/9qu6LsfwL9/DfcIYE9GQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dL5K8vK3gKNoPW0PxA6bGUg1xZrzaP6MX2eXtPMGxvk=;
 b=mmEMFfJCo9jf0OKg4m/kqgXG2bzZ5HkGU/pGSyPUDZtcZpkCkDiWY5gHi1HgQpL+fzqRfGAjPqs5PK0ljTTfKKeZ6cSEutsLrptjbYGNC9ZOoHKdJfo8/L1oamkYGrcaUKcr4njDKxCDppQUwCUv4U3vpU5RoMv0DkvZfveOKDmpME6mHTxiokJeLcXE7+UcAjHwrgon5kIcWE7KTf1sa3ntgSBb1lrDzhuDJNIPoJVBn74aTUc3e84NhfBowFEdp2rO81o0YHbuPHmv8PaXPiUSQ//YaS0o1OwshzVgwBRDQQMJzqSSnE3TrzH0vXjGuUsuG35nZ7chZbuaGHK5RA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=imgtec.com; dmarc=pass action=none header.from=imgtec.com;
 dkim=pass header.d=imgtec.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=IMGTecCRM.onmicrosoft.com; s=selector2-IMGTecCRM-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dL5K8vK3gKNoPW0PxA6bGUg1xZrzaP6MX2eXtPMGxvk=;
 b=DKeAhEtWQmkk/LFyS/JvkjcwjamQC+5XwxYW9/4lR5dVrbHzq0QaEi32f2gUsqZo+8oUQNK/lGpwhd6DvrbQLDnkqbWgPVOgek5yEUDLMLVbKgEEGUci629ZxSy9DT6zrEW4icO8AhJqxCRvroE8nH0Mw0XRRerq3ntxUvvXbkw=
Received: from LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:4b5::14)
 by LO6P265MB6062.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:2a8::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 16:10:02 +0000
Received: from LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM
 ([fe80::6b99:94f7:a14f:a722]) by LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM
 ([fe80::6b99:94f7:a14f:a722%4]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 16:10:02 +0000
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
Subject: Re: [PATCH v10 0/6] drm/imagination: Commonize firmware segment
 loading
Thread-Topic: [PATCH v10 0/6] drm/imagination: Commonize firmware segment
 loading
Thread-Index: AQHdki7lafEjsr7SwEmRyxsFW1amIg==
Date: Tue, 22 Dec 2026 16:10:02 +0000
Message-ID: <d97af6ca7d0abe0a43579b440a351e178871fb98.camel@imgtec.com>
References: <20261222-b4-commonize-fw-segment-loading-v10-0-75e4b50c48e6@imgtec.com>
In-Reply-To: <20261222-b4-commonize-fw-segment-loading-v10-0-75e4b50c48e6@imgtec.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=imgtec.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LOCP265MB8661:EE_|LO6P265MB6062:EE_
x-ms-office365-filtering-correlation-id: 25008bed-b08d-4a42-8f1b-08df604608e5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|10070799003|366016|23010399003|376014|7416014|22082099003|18002099003|921020|38070700021|10067099003|261021121427099003|261022115727099003|261021123027099003|261022075727099003|261102123227099003|261009223027099003|56012099006;
x-microsoft-antispam-message-info: Nmvn/+Zf6xjQBWxjZMh1oofocTDhzoX72g1HFzZ0kgp8FZLpYKYJRS1o4XPwqYgimNyZIwRtx5NFssB9d06GRt1y6oawoDev5z/iORdy9bjVbpaz/ahnaRlWEMZE/weqgx8jZHoQQqt26qu1kpIcYL9oJ4N8BajVcDzhDzGAEULw9DdoQhoHtyjGA51MBOE5qqFmstzCyKW2ojsKEkUUYnEJKuGsCYSFSNWx723P+HN6AWn8WrodVOQ94EhtKJK82qszCsmsK6sTraO9SXZA0h+9z+qagVM+vPQf8TX/NgvjNe68UKOr7PN7nHTVtECeGP65lCBumRu5WYCovhTqPdnmoISCJVggVrvIEFoFbyjoJFmgSD/IdCeOxEz7jmJ01hINd5UBXLl19fym9eFD3TFKB+Zggu4WF1LTLO0jpU/QHeZqCNlCalCpI5hUQneIeFUIhp02N4XCdWVGXMc9mevt17tVuTtCBUYuADRel6el8GltZrUPIBdIbqwN/uiw4pm6AaEKYLzmi4eElDRx2vI/XVIJNadHZrEan7kITMrTnGMp7pTguWrqJ6/xoAl9yLnc6sY6mD3Yu9jW4eSxuay+P7Tnyl9Urjoek5LHLBbq5G2ykm7LxLMJgPti8G9Zk5JiRc7b+tE9nx7HtnrxvdmgsM/s7dONRPWiBh915bhqvGwBE20sgj1sV7W4LGxi
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(10070799003)(366016)(23010399003)(376014)(7416014)(22082099003)(18002099003)(921020)(38070700021)(10067099003)(261021121427099003)(261022115727099003)(261021123027099003)(261022075727099003)(261102123227099003)(261009223027099003)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?R1I1ZjJWMERqK0JXbmF6Um5MeFdldVM5OHB6a291Ri9NSkN2OUk1L3JNRm9X?=
 =?utf-8?B?cnNqWGMxbzRrdktmM3g3bnNnbkFqQW91V3Rtb3VsOG5ZM3QrRHZlcUxDc3FN?=
 =?utf-8?B?RWUvQWhsT3drQ1VtMDZVUjN4NUFwMzZlQjFCNUNuVU50UFd6SnVXVGljYlZL?=
 =?utf-8?B?aDNKUDUwRjk3QVJzeFhQQ2JxSC9zSnJLMitEOUcxQzlveURCcmNpUFBFb25R?=
 =?utf-8?B?Z2pGTVlQajhRTVJYOGFBeUJVbGIwSXNnT1c5L0ord2FSY3BNZEVqZDN5d1Mv?=
 =?utf-8?B?Q1pqaFhkajBONjBRbFRDUkYrVWZnMU1zVE81NWx3VklUdEcxeHFzNWwrU3pm?=
 =?utf-8?B?U0JiaWFvZm9IV1ZWUEpxVDVrWFZUL1VETUZaZTRTRVoxRXdsSzJxaVU5VkN0?=
 =?utf-8?B?K2h5WHhoaEVvTGJiNCs4NTRRM1FNd0VRRU1QNCs1MWFLbmdJUXdpWmVDVUVV?=
 =?utf-8?B?cFZRNVpqNHRTV3VNVjdJVUw2c1o1QmRXYnFzVVpjSHFpSC9Qb3V6elRBOUFC?=
 =?utf-8?B?ZytXMm9sTHJ0aU9WQnJzdTJNQzF0SmNIcExPeE02L2ZwZkM2UXB5NGdJeUtZ?=
 =?utf-8?B?ZGVZamxycWVkWS84THpiN2VvOW90Mm44Q2JDMmFzam1JT2x4ZEFYeG0vWXBR?=
 =?utf-8?B?V2x3Z2FJblVNay9md1RBM3poL2s1TkUwYkZsRjlRN2NBQ2J6bkxIS1VMTEVz?=
 =?utf-8?B?dkJRaEFxZzZRcE9Icy8vSlhIYit1TTFBN2xXd1kwZGtiM1ZSOWpQZkI5ZG4x?=
 =?utf-8?B?V1l1Y2x4eGZlNWR0Y2RRbXIySEtCMEd0eG12NG1EY2NBU043cXM0VW9DbEZ4?=
 =?utf-8?B?ek13aTM1ZUYyY1YyVFY3a0FvZWFuSjFGZ3BBSEZiaElBbjlVRkxyN1JIcGFP?=
 =?utf-8?B?SndoRDl4UGlPOFRRR09MMVVLVVRNZ2k4OWc0cmMvUFZUbHdPUm5KMHdmeUpB?=
 =?utf-8?B?WDlrVG16WGdIVzF1WS80NitIWnFmb0pGV0I1WVpwSkVOdDZST0FESjczVm5n?=
 =?utf-8?B?aVE3c3FYb3I0NUNaN3kzNFhpUVpVd0k2dGJsbnJadUNGTmFxQlZpeDFGazBw?=
 =?utf-8?B?amRVZlh6a3JhS1RSaXpuUjlER3NJdmxDMUhFdVh3aDUreHo4UEVYVGF2d2dT?=
 =?utf-8?B?RjRoZjRndGtzSUxwaFhpRDU2VVRyL29CS1IxSDNUWkt6ZUp3UUlaMTROeE5h?=
 =?utf-8?B?S3ZxbklOT2VOOHduOUdGRUM2V0xMT05GRTQrVTV6eTBhYW5oMmZib1E0cmdt?=
 =?utf-8?B?N1pKYzVEOThPQ2sveUEyVURscys3L0M4cFFrSWROWHUwU3VTTEVMbjF0T0hK?=
 =?utf-8?B?MFNyQWpxZnkveURQUDk4OUdkdVFHcDRBcFpyVUR4dHF2a1BDbjFqb2lvWGRU?=
 =?utf-8?B?d3psV1BvNHk1WERTaXRJSERZTmdYT1psUk9Tdjg2WlUzNTh4RU4vbzNlMThR?=
 =?utf-8?B?Tm82QmJyUjVhSlV3Q1ZWYkhrU3YwTzFwUW9SQkl2U2dIVWh4b2tXZXlqamJ5?=
 =?utf-8?B?cjdRUnBPRkUrZFhTUHQ0NzhxR2VyRkFSalMrcFkrY24wOTVhNUpUL1lPOWNV?=
 =?utf-8?B?UjB2dnZUdXRNTFJMYnNGNmF5L21mQXVuNE4xNEtzRkNQbURMSXFTMTZGcHpJ?=
 =?utf-8?B?Qm9wdm01OThCUXp3M2hHNTh1OUFpdGpkVC9zUkwzaGVIMnN4aEdub29aZnhi?=
 =?utf-8?B?RVZOdHh2TnBFbzVhcnc1SHFJQTNlMy9ZQ1JQUjJUa1JOcjRyRWpMeUNTNC9u?=
 =?utf-8?B?WU5UZkhEZkZ2WmdoT3ZPK1pLN00zcGdBZ1VGVjFhWFVsdW5EdTA4SEd1b0N4?=
 =?utf-8?B?NjhQNTJQNitKRU1BbjR4K21QWEpGVU5jaTlwT0tZR2JOV1EyTTErRkVtQk5E?=
 =?utf-8?B?VzIvR2FackFCZk5zYzFNYmQzc3IxKzNmdW5MSTduSk9WRi9PWDR1TWgwL1Vs?=
 =?utf-8?B?dXNySitOZUdyOS9oUU5YRkp3bm5CZTdrbTgxejBqZmdkUjNPcHFHenFEbW9U?=
 =?utf-8?B?c1lYaDhUaFdSdVpPV2lmWlNlQ1QvM0Vaa3dzY3c2TzFvWngxUS92M05VTXRo?=
 =?utf-8?B?dlNacnVocVVHQ09uc3Q3RFdEbmJTNk1lakR1RnZPTm5hMnBxY2Z2cjNzV1Jx?=
 =?utf-8?B?SHh6bkREeXBFTThrRkRNRFVjU3dyNXRSeFRwaWd2bkhLTWQ4SlJWaWc5SGlo?=
 =?utf-8?B?cVpvdUZiVHhFWnhZRVpPa0hSalkwV2dici8rV1k4VklSZ2VEUE9SWjFIcVdW?=
 =?utf-8?B?SEk3cW1MRDIwUkExbTJXSUhzQ0V6ZTJVMitYVFZ3QkhSWVgvQ0lwOFFFdVN6?=
 =?utf-8?B?WmM2MDdIYUpLcElaeGozR29lMGc4R1dNdXdDeVFYaXpzUCtJTkh0cjk2bVZh?=
 =?utf-8?Q?+BZcDHTGgSu4d91NE9Hl+l9wIRs76AbV6K194X7xbaBhy?=
x-ms-exchange-antispam-messagedata-1: upmSAEFJXmOE1U4HiCjZmdTOISZQ95ZDuj4=
Content-ID: <59CB25D400249E4E94B4201C20DFF72A@GBRP265.PROD.OUTLOOK.COM>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Cil78SM6Si6qEZBqm26WiyCijitIjags42GifSGkG/nqKNihLlodw9N4dZ2cpAV0KAzeNkb3azccnPvmTZxjLFbtjYgp0WXsDDAG78EOHnbzY1e+9Lf/1VXEpUD3N7/HvYCYEaL0MmN0b49v+TNvcrGabAVk5FP/wHhlcggp86w4QJuhL8B0O19IgkGNc44cUXLZ6sFbEZBiU6TYc1K44zqF9eHbjcnDzJdaZ3nMAMVW7B3Yh/NwiB+Jxqc8kDcvAGADnu+pY2l3zp973+T8YvHLXnTnAyaVwNc1rKyTqF96VTTRozQKjAsdNnsu89t2hu0DKnK6zJ1mzTH9xnwC7g==
X-OriginatorOrg: imgtec.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 25008bed-b08d-4a42-8f1b-08df604608e5
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 16:10:02.2921
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0d5fd8bb-e8c2-4e0a-8dd5-2c264f7140fe
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: JwbAGYnOVBroAp0EtLxrH5P8oVzS5+1pDVkjj8Jp5BxWuUdvedn43RW7f/WlKseRNwIFtErELlPsfMFUB2+YdpZyf5XdS8EVdWi3Xej+OJQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO6P265MB6062
X-Proofpoint-ORIG-GUID: hwFFk4Kgiu71-en5bVFiaz-GFstXHQLj
X-Authority-Analysis: v=2.4 cv=KdNHIgYD c=1 sm=1 tr=0 ts=6b2aa0df cx=c_pps
 a=24TVNYqU5DZ3pqMZOJjwaw==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=NgoYpvdbvlAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22 a=bC-a23v3AAAA:8
 a=r_1tXGB3AAAA:8 a=Xm-aJeLt4EJOVUroGTMA:9 a=QEXdDO2ut3YA:10
 a=FO4_E8m0qiDe52t0p3_H:22 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0OCBTYWx0ZWRfXyjgBzT8t/uXU
 qhbixY9U6edSR5snugi4Onim9VwnoL8QF0F89HpDSKKcumNlydkaKnnnjbzKNzKqz4B7VZDkTMa
 zTM9XKIICoxu0ZZSRBknxtdRaHH1Lao3mVqySbnup+luN0n1cdEI50UNpPd5/M/xr1CKN/2oMA1
 vQGGihzqkuewyF6uOEYg9Y9lUSLn/+zgx+Qu38E0N7JAya1Q8LXy3yC8yyiaceceg2Gg0ChmH6G
 Yl+Uw7dR3FNNo4SO0GZYDxxOKSLWLyOxda7Wtwv9xFoJ6/UEODodLUZJcChgbj23TTHwdNLNcRS
 uAGf8+fDqorWWtpCIAwVntH6mndw/dwpMSlXw1wbn1kbRK2tbjIeSWntn0PwHyyPhawQRZDwIWW
 Wo7fsDTmfT4T4zi5P47wn54GpF0yJ0T/Ak3DXFprieJm63QUEnqvVsG4F/Jn+XKyV1060JOAb+t
 XTIxHARME2ZsVTaQkRg==
X-Proofpoint-GUID: hwFFk4Kgiu71-en5bVFiaz-GFstXHQLj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0OCBTYWx0ZWRfX2hinEqoWmiVP
 vVoNPa1D6h3dpNMZCtDQJqOxa5O/D4IT/BEuf5n3fHEp7ECyZogrRq8vIdfRjEN9JDPzUmfkVOc
 PGENrKdUIG+gfX5O27t/+qP3xgd8m6M=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_081033_913074_DDA86263 
X-CRM114-Status: GOOD (  13.77  )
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 2026-12-22 at 14:55 +0200, Alexandru Dadu wrote:
Hi Alexandru,

For the series,

Reviewed-by: Brajesh Gupta <brajesh.gupta@imgtec.com>

Thanks,
Brajesh
> - Clean up and refactor the PowerVR firmware-loading path.
> - Remove duplications in segment-loading logic and removes the firmware 
>   blob after processing.
> - Save firmware metadata at runtime in a kernel-internal format.
> - Fix the sizes of firmware header fields.
> - Remove duplicate GPU-address helper function.
> - Implement a direct lookup when configureing the segment MMU.
> 
> Signed-off-by: Alexandru Dadu <alexandru.dadu@imgtec.com>
> ---
> Changes in v10:
> - Rebase on latest drm-misc-next
> - Link to v9: https://patch.msgid.link/20261221-b4-commonize-fw-segment-loading-v9-0-814d2f42b8a7@imgtec.com
> 
> Changes in v9:
> - Update the cast mentioned by Sashiko in pvr_fw_info.c.
> - Remove #include "pvr_fw_info.h" from pvr_fw_meta.c (Suggested by Sashiko).
> - Link to v8: https://patch.msgid.link/20261218-b4-commonize-fw-segment-loading-v8-0-bbb8791b2dfb@imgtec.com
> 
> Changes in v8:
> - Update the description for pvr_fw_load_metadata_and_device_info().
> - Link to v7: https://patch.msgid.link/20261217-b4-commonize-fw-segment-loading-v7-0-c114f4b61724@imgtec.com
> 
> Changes in v7:
> - Remove the partial implementation around pvr_exp_fw_support.
> - Link to v6: https://patch.msgid.link/20261210-b4-commonize-fw-segment-loading-v6-0-0fa295634bfc@imgtec.com
> 
> Changes in v6:
> - Rebase on a more recent drm-misc-next.
> - Link to v5: https://patch.msgid.link/20261209-b4-commonize-fw-segment-loading-v5-0-baa12b04ed20@imgtec.com
> 
> Changes in v5:
> - Use an already existing function to decode firmware bvnc instead of PVR_GPU_ID_ macros.
> - Fix stray closing parenthesis in some pvr_fw_info.c drm_err() messages.
> - Make pvr_fw_segment_descs static and move the struct pvr_fw_segment_desc definition in the .c file.
> 
> - Link to v4: https://patch.msgid.link/20261207-b4-commonize-fw-segment-loading-v4-0-54f2b4e114f2@imgtec.com
> 
> Changes in v4:
> - Remove ID field from pvr_fw_segment until it's actually needed.
> - Restore the original order of the function calls in pvr_remove().
> - Link to v3: https://patch.msgid.link/20261204-b4-commonize-fw-segment-loading-v3-0-84b4435fb634@imgtec.com
> 
> Changes in v3:
> - Unplug the DRM device before freeing firmware metadata (issue pointed by Sashiko).
> - Link to v2: https://patch.msgid.link/20261202-b4-commonize-fw-segment-loading-v2-0-45fd5153c040@imgtec.com
> 
> Changes in v2:
> - Added small updates to target some Sashiko remarks.
> - Link to v1: https://patch.msgid.link/20261125-b4-commonize-fw-segment-loading-v1-0-69657fa52ac3@imgtec.com
> 
> ---
> Alessio Belle (1):
>       drm/imagination: Avoid loop in configure_seg_mmu()
> 
> Alexandru Dadu (2):
>       drm/imagination: Fix size of FW header members
>       drm/imagination: Save metadata from firmware
> 
> Matt Coster (3):
>       drm/imagination: Remove get_fw_obj_gpu_addr()
>       drm/imagination: Release firmware after init
>       drm/imagination: Generalize FW segment loading
> 
>  drivers/gpu/drm/imagination/Makefile       |   1 +
>  drivers/gpu/drm/imagination/pvr_device.c   |  64 ++--
>  drivers/gpu/drm/imagination/pvr_device.h   |  15 -
>  drivers/gpu/drm/imagination/pvr_fw.c       | 542 +++++++++--------------------
>  drivers/gpu/drm/imagination/pvr_fw.h       | 182 ++++++----
>  drivers/gpu/drm/imagination/pvr_fw_info.c  | 349 +++++++++++++++++++
>  drivers/gpu/drm/imagination/pvr_fw_info.h  |  16 +-
>  drivers/gpu/drm/imagination/pvr_fw_meta.c  | 118 +++----
>  drivers/gpu/drm/imagination/pvr_fw_mips.c  |  44 +--
>  drivers/gpu/drm/imagination/pvr_fw_riscv.c |  43 ++-
>  drivers/gpu/drm/imagination/pvr_fw_util.c  |  17 +-
>  11 files changed, 762 insertions(+), 629 deletions(-)
> ---
> base-commit: a5986f1885c3c30d2b923ed20bc0def730b0c4e4
> change-id: 20261125-b4-commonize-fw-segment-loading-188d87ff5ec7
> 
> Best regards,
> --  
> Alexandru Dadu <alexandru.dadu@imgtec.com>
> 

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
