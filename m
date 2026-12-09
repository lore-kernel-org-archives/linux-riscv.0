Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 992D8606A68D
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 15:07:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TS6qQUOM;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=htecgroup.com header.i=@htecgroup.com header.a=rsa-sha256 header.s=selector1 header.b=DBJMj6JT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-ID:In-Reply-To:
	References:Message-ID:Date:Subject:CC:To:From:Reply-To:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iS90Wp2ALqL2Wzet4oDZa73tUCwQy2g0cHypu8uVzig=; b=TS6qQUOMAd9fMGlQdDfS1It9uW
	7gQKT+bIedKK8gZupuIBZpNfKu1kddvFQ7iHZIMyFVmrzXoEbSSRRewtMuEKmRrQzoWYovTDPyHw+
	6vCv8Cbk//wlXwLX/cDySrApD71M0cHBl6SN5iFOc5jCDzG8lhxGKJ9CNxugap6LvNBLq4BQJIhzX
	mYZfdGfdLz6hk4j1MLvWukssQgBRI2amrzkNLHHBsDdc7I/qRD2Ph9Gt9kTg3sLXWJvutfgBy7PAG
	z9iXsg35lk0xFyzB9feJbkBxs+ACA2OasJeGMZGD+GNXwPTqinAY23/B0YLKiWNntBX2hlDoz4iex
	8dhV3iLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJGG-0000000CNjP-0dgq;
	Wed, 09 Dec 2026 15:07:16 +0000
Received: from mail-norwayeastazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c20f::7] helo=OSPPR02CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJGD-0000000CNig-1BUH
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 15:07:15 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Sl0ivbstnhP8LwlmQt0lFU90iyXPL3gHDJ+dVCGF6kUisjwjjSz7gVdMOdZm8vQPom7CEfMmxWNWh2RXyVjaG1USk1o46R7ppETJ+E8oTARFcPqP115hXpJPNWAIbGfsa32KCp9eSHcTcp2qmXkoUtrDfxtcFBK72FaovADQLYCKTdInX3oQDfd+KkIwWw0WE43tOoEj6WDq4LiwtoYKwduJx5HY01LGrJsQhcl5Z3HH3SLHdps7LlUcCp3V/5dncxov47qw6jo3+itDGPM3rudFiKs3DNmoH1Xinf8aQTaBVfMAti4epPVVcpco3MmKRWnhqAOhi7U8esQRvE18CA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OTQRAH9Hpbw4MNweN+tBh/t6kSq6sv1jPURGose8FQk=;
 b=G90BAdqwYRhXS2IHpONgTR9QR/sIAmR5ZA88Xn0F2ejcOnecOkZtjyQkiuwShQ2XKVvbm0MRA56L4U23nQPZNtLQmepymUQpMB9CeQ6KkVzV7TgHYytJDDqSh+hl0d57lYLaPyUgpFWMKhuTE8V6tt5/hvHaM4kj829T7pBueXRihjB+atYzRp0nKJ6Wd49bKEI3KjcCfWH3qthqMja/n00CkwLloj4TM+R2hL8vVbUqIHTvbbKGxPSk/xCkon0ZFibaojXny1plGpHld9nu1xDBjH0piOd6BA1ZBaAAxAbhJjKYQ7vw8v+J39Ux9Y0L4EZhpdmajK26DhdSB8QJ8A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=htecgroup.com; dmarc=pass action=none
 header.from=htecgroup.com; dkim=pass header.d=htecgroup.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=htecgroup.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OTQRAH9Hpbw4MNweN+tBh/t6kSq6sv1jPURGose8FQk=;
 b=DBJMj6JTXFMoVGOT14L4vZzWuMLPlQkSXL5UXBAuQL2QLKwLwR3QdsIsohxG7BaDi54QXkyhpjTxRXdkL/s9VXxJQcRRzm24iFE1IHSJu+lEsFQnwM379hfVIt4YIUMIhcQjz4uszllaLBsa9Qtjc+dHo4ZN5KZs0URjpBh/TnhdIO/kVRqZuPb6nr2lVvLu4/Gj3FIAyp2Y21fyk2kFSTCEd1jvTJidpAb7bCQJ2UfdfOXmCi7qSD37j6ARPqvjbROubQX826sfnNhz/qIskYf1FcKe8F4dbBtkOs0+3aMH9lRJkI0JDMhrYVGh8hfzE7T147vc9hlAMoX0FyEqzA==
Received: from MIWPR09MB510283.eurprd09.prod.outlook.com
 (2603:10a6:290:de::18) by DB8PR09MB4234.eurprd09.prod.outlook.com with HTTP
 via P2P; Wed, 9 Dec 2026 15:07:05 +0000
Received: from MIWPR09MB510283.eurprd09.prod.outlook.com
 ([fe80::b132:b89e:3800:bc14]) by MIWPR09MB510283.eurprd09.prod.outlook.com
 ([fe80::b132:b89e:3800:bc14%5]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 15:07:05 +0000
From: Aleksa Paunovic <aleksa.paunovic@htecgroup.com>
To: "devnull+aleksa.paunovic.htecgroup.com@kernel.org"
	<devnull+aleksa.paunovic.htecgroup.com@kernel.org>
CC: Aleksa Paunovic <aleksa.paunovic@htecgroup.com>, "alex@ghiti.fr"
	<alex@ghiti.fr>, "anup@brainfault.org" <anup@brainfault.org>,
	"aou@eecs.berkeley.edu" <aou@eecs.berkeley.edu>,
	"chao-ying.fu@globalfoundries.com" <chao-ying.fu@globalfoundries.com>,
	"conor+dt@kernel.org" <conor+dt@kernel.org>, "conor.dooley@microchip.com"
	<conor.dooley@microchip.com>, "conor@kernel.org" <conor@kernel.org>,
	"daniel.lezcano@kernel.org" <daniel.lezcano@kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>, Djordje Todorovic
	<Djordje.Todorovic@htecgroup.com>, "inochiama@outlook.com"
	<inochiama@outlook.com>, "krzk+dt@kernel.org" <krzk+dt@kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-riscv@lists.infradead.org" <linux-riscv@lists.infradead.org>,
	"palmer@dabbelt.com" <palmer@dabbelt.com>, "palmer@sifive.com"
	<palmer@sifive.com>, "paul.walmsley@sifive.com" <paul.walmsley@sifive.com>,
	"pjw@kernel.org" <pjw@kernel.org>, "radu@rendec.net" <radu@rendec.net>,
	"robh@kernel.org" <robh@kernel.org>, "tglx@kernel.org" <tglx@kernel.org>,
	"vladimir.kondratiev@mobileye.com" <vladimir.kondratiev@mobileye.com>
Subject: Re: [PATCH v5 0/8] Add support for MIPS P8700
Thread-Topic: [PATCH v5 0/8] Add support for MIPS P8700
Thread-Index: AQHdgnDauPFQ+KGSwUK33df0t+tl1rdU2P6A
Date: Wed, 9 Dec 2026 15:07:04 +0000
Message-ID: <6e9699b5-d98f-485b-9f3f-4c18ae2da053@htecgroup.com>
References: <20261202-p8700-dts-v5-0-9d8829ef4841@htecgroup.com>
In-Reply-To: <20261202-p8700-dts-v5-0-9d8829ef4841@htecgroup.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=htecgroup.com;
x-ms-traffictypediagnostic: MIWPR09MB510283:EE_|DB8PR09MB4234:EE_
x-ms-publictraffictype: Email
client-request-id: 3bf69436-e976-4f90-8892-e00563a803db
request-id: 302543dc-240f-4528-8564-08df56061613
x-ms-office365-filtering-correlation-id: 302543dc-240f-4528-8564-08df56061613
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|7416014|18002099003|22082099003|38070700021|10067099003|261026140227099003|261022105027099003|261021121427099003|261022075727099003|261026121527099003|261028144727099003|261102123227099003|56012099006|11063799006|6133799003|3023799007;
x-microsoft-antispam-message-info: 658nIGZLp7qFqn+wpVomWnYE6+z/WbuCe30jf/S9JAgbYy+1n+9xoDVRFaBlqMFvIrL7CP+UCBwSpAczYY0WQ7Z6T1H8fqWx4xOlsnskPhsKdKutjq6vmj1KAtzdO3oT0CgY4o3d1fGMJMH6nDUiDHpJMjH2kpIUi/SucEB0lwYx9TNyEWaShiPW38xeEN7qeVYu+5CNIONwL10BkfdvDsj0BohxfmrVrLDWCwy84cQcpQePzFtO2kDT1NLipWe1D4+7epppdB3abSkSWUNRTKGzmkVpiPaJRxbXttBiMflJbWq34CeS7/zD57srISyKY3mMPwNCKR33bHmSh6D0Fxa6VEJQQ9n5Dq19COwPk7YR5wi6AEKSvOetp3pTzJhj83P6924Wq98YYN+tm2XpqiT3g7BB+2WL0eeC8LgWiGNevl3ytXlK07w4fPtRA4W2gnCTvA8qRQqIujO2YeoV8K6Pbkw0seNXIg1k3OrWrrVb7T0u5lJFh57Q7wq6uP3r8apNI4qYSiOeYXQoPfvDPHUbB1XmghkUdfln865rbt02uO0Mw6KT72RH4Rl25KfWBgHKOTeqVzFRGOBRmyeH1rWHsFXDZAC28Ib3Khtd+UkEJIRvrHEGB0jk6DXeFteZxnpS1jKTMORTkbUHAp5b0UuorFxbL9p51IbU3KpmTKsW6msW8TyEIB79Z+CPt/J1wAAyjnJ9jAjbrxiUbEHMyRXTOVX8UTQvYHiblJzfdqY=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(7416014)(18002099003)(22082099003)(38070700021)(10067099003)(261026140227099003)(261022105027099003)(261021121427099003)(261022075727099003)(261026121527099003)(261028144727099003)(261102123227099003)(56012099006)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?NWV0RDFBWktqclVWbFo5RmExVWgwWU1aVnBkc3lvWkxaaXdhVFNkWWtzKzJS?=
 =?utf-8?B?VTEzeGFCNDA4UUlTT3gxTEsyWnVIcUN2U0pLUzlsaHI0dHFtbnpGalc0Q3hx?=
 =?utf-8?B?WWhxY25tZWIzRittSjlyUlI5ay9jeEg1cm9hWEhFWDdSeVRKTVNtVHBYQTJL?=
 =?utf-8?B?Rkg1VXBXVVZaRGpWaG1qRTZXYmRzRGZxc3UvdUN0ODJ3WmpxODVvTC9PMUNN?=
 =?utf-8?B?OWUrU1o5N2lVMDFFdWhGaEZkN2phbXloY0lTaHArSVA0VTd6ZlM1MVd0YUtV?=
 =?utf-8?B?STlQVER1c0ZMV0o0d3AvWjI1QXBOMkd6U1ZNRjRWY3B6SWVBcWYwOHlzMFJu?=
 =?utf-8?B?cWQ1SFNLVTZVcURKN2NXQWh6UkVDdTdRaHJiRXd6OXFyaEtmWTlLRlRwZldQ?=
 =?utf-8?B?Ly9ObmltQkQxaEg0VGs0cEgzQjBjY3I3b3VIeXJSaWlCUE9tL2xyWnBrN2Qx?=
 =?utf-8?B?blpUYXUvcElxQkhQWXJiZE1XRVhPTSs2Ti9wSVpPQjYrTStJdHNScHJWcTl6?=
 =?utf-8?B?ZnpwTDBKT28vWmFuckVCamh3MlI5UTAzTm1hTDBMUTQza3hqRnpjbEp1Nzhn?=
 =?utf-8?B?SU1US05ZbDNvQ2NodG5mZWpJUHVmSUdtK1lLRURiQ2g2aHZ4YjVMbUUyYXhs?=
 =?utf-8?B?ZkZTUGRuSUJpSElRSzVrYXlwSytnR3R0VEEwTTVPelJTbTA3OHlUOXlaWUND?=
 =?utf-8?B?RkVEY3RadFYzTHkxQXRkdzdYWUp5REJURnBMM3Q3TnplM0k3OFpUM3Q5QlNK?=
 =?utf-8?B?WFBoeFBIZTFZeWRTL2pTa0kwaEgwUkVZOVUxOWVjbkxaQUJaR3gycDJKUjlZ?=
 =?utf-8?B?LzFBWFZrNVFzZk5wSStFbHhRY2gyN05PSHFEeTBrNXBIQ1pRMzFlRWpJeS9q?=
 =?utf-8?B?UDJPbGJWeS9OdGpGcXY4UFVtRitUWXVQUXlxcERLTzJsK3ZhMnZZNnh2K0g0?=
 =?utf-8?B?dVc5TmJ3WCs0WnJNdFVWeTl3b3l5M0FEMnl4ZGUwS0tlWS9hejZ6ZHpuMGlY?=
 =?utf-8?B?UTNhV3NOaHRhdVlwanczOEpTTEk2aEpwaXB6eEEvSDU4OGZCVkU1eHNVa2Ey?=
 =?utf-8?B?TGoybUI5L21oUURmQ3I1eGJCbE9DK3diYzAvRU5NZmJJSm1jalVqc3gzUWhk?=
 =?utf-8?B?SWk4NzhuU3JGZ0Y1dTNMNzR1NEUxMzBJWTM1dWZCaUFCRWRrTllZVGpKbWR2?=
 =?utf-8?B?S2I1L09NQ1RtbWdtdW0xV1V4RU1tS2dReXAydUZYMTNNMER6U01RUE1oRU1E?=
 =?utf-8?B?dVE1Nkw0dWlJSVJBckUvU0puQ1hCbDQ1TkYyalA4UEFQamYvenFsVkkrZXVx?=
 =?utf-8?B?VHdHMi81T0ljZ2VBa0lNd09FYTlWZy9EdU01NlMxS0ZjZFZPeTltQ2RrNnR2?=
 =?utf-8?B?MUtCMWlUMkFyaVRsUkxCaU9NRHFDdm9sNnBWY1ZMVVJuZHZQWk1VT3Jwbzlh?=
 =?utf-8?B?U0NicW51MmpxVlRiT3ZEbTZNOHZmZXFjY3FtTS80Vk9uUU5NTFVlZVZ6Mk1S?=
 =?utf-8?B?OHBYRkRWK2RYbHRVT3I4bTZiVW5KNmFFbXNCcHJFNG5TdFIwMXhUTTBselJn?=
 =?utf-8?B?Vkl3bUJ1bllWTmZINUVINkNZcFl2VzFZNEhIekZnZFV1T3BnWHAxVGNRMHd5?=
 =?utf-8?B?Mm53b1RkNDRHYzFjcGVhRC9OcmpLdm0zZTVNTElJSFVtN3loNEppUmo1dlBR?=
 =?utf-8?B?Y21Cd1lqcmVrbENMSTV1YkZkSTJuNmE0d2pnbkhmTmZNMHJpcEkwTVJaY0Fn?=
 =?utf-8?B?VDZrSXJOdjZtNzFBTTRiR0hvajVBM1l1Ti9nK29GakVVRXRwaXR0Z2tSRmVn?=
 =?utf-8?B?djcrOXJWeEZLRkk3NEpVaW5jcTdlSnNxMEJzMDVSK1hOMmdJeWRIM0RtVFdS?=
 =?utf-8?B?ejlUaDI1ZGpWTGpQdE1BeEJ6Ykp0cUM1Qno1K082Rk11OFBsYmYwUlpxbFhZ?=
 =?utf-8?B?clhlMElFRnMxbVJHSXU4ZlVYYm51MHl2dEwvb0NIR0s0Wk1RYUZ2dkk2NC9q?=
 =?utf-8?B?RDJrVkNQTXhYeGJ3bU9sVFNveEJ6L0NtdTNMZUhxVFQrNkZXVFlTZEhOanBU?=
 =?utf-8?B?L0hSUVNhVUQreUhoWlpGRWw4K3dXa2tSYzB3OTB5SzF4bWZHa1FFN3pCQlc4?=
 =?utf-8?B?MzdDN2llR1BsSjVJM3JDclZvTlNubFZaeW52MGlSVDJLdDdiYVR5Y25GZXRB?=
 =?utf-8?B?czIxWE5GNkVWZ0lEZmlHblFJWWtxR0l6NWhCMisvTTROWFF4bzNvWVRTekwx?=
 =?utf-8?B?ejNLdzkxQnpCVXBGNy9rcnZiaGNEempGYy9GYzJtenM0TXFyM3g4UUptb3JD?=
 =?utf-8?B?dXRqVEdBUkFaQXRqSWVYbHVmaFlqOHhrMGVrb2s2eStQbVVrVGZVdC9zSHNV?=
 =?utf-8?Q?9OC+6vVQbfpmOT9U=3D?=
Content-ID: <2ABBB55316D6BE4E9CEE89C6E89C599C@eurprd09.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: htecgroup.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MIWPR09MB510283.eurprd09.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 302543dc-240f-4528-8564-08df56061613
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 15:07:04.9718
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 9f85665b-7efd-4776-9dfe-b6bfda2565ee
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: iVluI/mkonPxq/vmocH5WNYynS+qqOxeVDTqh6T/6ycUOf8zpCp+wKH1/I952fTrwNTLiPkhweQ//6zixEifV3hTrSqDdUE/kZUQjNLAULo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR09MB4234
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_070713_333257_651D8D10 
X-CRM114-Status: GOOD (  17.63  )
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMTIvMi8yNiAxNjoyMSwgQWxla3NhIFBhdW5vdmljIHZpYSBCNCBSZWxheSB3cm90ZToNCj4g
VGhlIE1JUFMgUDg3MDAgaXMgYSBtdWx0aS1jb3JlIFJJU0MtViBtaWNyb3Byb2Nlc3NvciBzeXN0
ZW0sIHN1cHBvcnRpbmcNCj4gYm90aCBzaW5nbGUtY2x1c3RlciBhbmQgbXVsdGktY2x1c3RlciBj
b25maWd1cmF0aW9ucy4gWzFdDQo+IFRoaXMgc2VyaWVzIGFkZHMgZnVsbCBkZXNjcmlwdGlvbiBv
ZiB0aGUgcGxhdGZvcm0sDQo+IGluY2x1ZGluZyB0aGUgQm9zdG9uIEZQR0EgYm9hcmQgY29uZmln
dXJlZCB3aXRoIGEgUDg3MDAgYml0ZmlsZS4NCj4NCj4gVGhlIFA4NzAwIGNvcmVzIHN1cHBvcnQg
dGhlIFJWNjRHQ1piYV9aYmIgKEcgPSBJTUFGRCkgU3RhbmRhcmQgSVNBLA0KPiB3aXRoIGEgY2F2
ZWF0OiB0aGUgQSBleHRlbnNpb24gaXMgb25seSBwYXJ0aWFsbHkgc3VwcG9ydGVkLCBhbmQgYWxs
IFpBQU1PDQo+IGV4dGVuc2lvbiBpbnN0cnVjdGlvbnMgYXJlIGVtdWxhdGVkIG9uIHRoZSBTQkkg
bGV2ZWwuIFRoZSBkZXZpY2UgdHJlZQ0KPiBpbnRlbnRpb25hbGx5IGRvZXMgbm90IHJlZmxlY3Qg
dGhpcyBmYWN0LiBWbGFkaW1pciBLb25kcmF0aWV2J3Mgc2VyaWVzDQo+IGltcHJvdmVzIHBlcmZv
cm1hbmNlIGJ5IGRpcmVjdGx5IHN1YnN0aXR1dGluZyBBTU8gaW5zdHJ1Y3Rpb25zIHdpdGggTFIv
U0MuIFs0XQ0KPiBUaGUgdHdvIHBhdGNoc2V0cyBkbyBub3QgZGVwZW5kIG9uIG9uZSBhbm90aGVy
Lg0KPg0KPiBUaGUgYm9hcmQgaXRzZWxmIGlzIHRoZSBzYW1lIGJvYXJkIGFzICdpbWcsYm9zdG9u
JywgY29uZmlndXJlZCB3aXRoIGEgZGlmZmVyZW50DQo+IGJpdGZpbGUgWzNdLiBUaGUgQm9zdG9u
IGJvYXJkIGhhcyBiZWVuIHN1cHBvcnRlZCBzaW5jZSBjb21taXQgNmU2MmE4ODgwMjliDQo+ICgi
TUlQUzogZ2VuZXJpYzogU3VwcG9ydCBNSVBTIEJvc3RvbiBkZXZlbG9wbWVudCBib2FyZHMiKSAo
dGhhbmtzIHRvIE1hY2llaiBmb3IgZmluZGluZyB0aGUgcmVmKS4NCj4NCj4gSSB0ZXN0ZWQgdGhp
cyBzZXJpZXMgYm90aCBvbiBRRU1VIGFuZCBhIEJvc3RvbiBib2FyZA0KPiBjb25maWd1cmVkIHdp
dGggYSBzaW5nbGUgUDg3MDAgQ1BVLA0KPiBhZnRlciBhcHBseWluZyB0aGUgbmVjZXNzYXJ5IFUt
Qm9vdCBjaGFuZ2VzLg0KPiBXZSBhcmUgcGxhbm5pbmcgb24gdXBzdHJlYW1pbmcgdGhlc2UgYXMg
d2VsbC4NCj4NCj4gRm9sbG93aW5nIHRoZSBkaXNjdXNzaW9uIGluIFsyXSwgSSBkZWNpZGVkIHRv
IGRyb3AgdGhlICdnZicgcHJlZml4IGZvciBhbGwgY29tcGF0aWJsZXMNCj4gYW5kIHRvIHJld29y
ayB0aGUgYWNsaW50LW10aW1lciBiaW5kaW5nLg0KPg0KPiBJIHBsYW4gdG8gYXBwbHkgdGhlIHdo
b2xlIHNlcmllcyB0byB0aGUgdHJlZSBpbiB0aGUgTUFJTlRBSU5FUlMgZW50cnkuDQpIaSwNCg0K
QXJlIHdlIGV4cGVjdGluZyBtb3JlIHJldmlld3Mgb24gdGhlIGR0cyBhbmQgTUFJTlRBSU5FUlMg
cGF0Y2hlcyAocGF0Y2ggNiBhbmQgNykswqANCnNpbmNlIHRob3NlIGRvbid0IGhhdmUgYW55IHRh
Z3MgeWV0PyBPciBzaG91bGQgSSBnbyBhaGVhZCBhbmQgc2VuZCBhIFBSIGFzIEkgbWVudGlvbmVk
IGFib3ZlPw0KDQpCZXN0IHJlZ2FyZHMsDQpBbGVrc2EKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJp
c2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1h
bi9saXN0aW5mby9saW51eC1yaXNjdgo=
