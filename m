Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FBDF606A329
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 08:22:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xGpImjiT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=B0mp43bbAv7Xox2lC4gnFnXsuKZ3Y195rzQaUigp1TI=; b=xGpImjiTyfVrqypiPAri3NaJ7P
	ie/uNRH86RooWZaJWazGgTZiDDgdGN1/cGRti/f/6xNEQuZJiUmK7mWbxMVkl7hcv9rYII5Onk5rA
	f5yJFM29DuRIou5swm6o8Zw8YaSeQwJKkqiAw343y8+pbbmTOQXQzPzC+yyvQCZgkskVVkJbL3kYM
	eT6UtuNxWocTlFPZb443/jiHGMGeKBlww2880hfDieP0jBwGdIijPuFrEO+0GI114iww3lFR7Xc3y
	0gK4xOSouvl1rCPhLtjr5juSXZl9ilLGZy2KwTM+H5BACWm/kWUO8cdSJa8h+Exa/T+xAEL3zT8Tg
	tFGAz2vQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe6ke-0000000G2sJ-0K0O;
	Thu, 17 Dec 2026 08:22:12 +0000
Received: from mail-bjschn02on2071c.outbound.protection.partner.outlook.cn ([2406:e500:4440:2::71c] helo=CHN02-BJS-obe.outbound.protection.partner.outlook.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe6kZ-0000000G2qe-2gDX
	for linux-riscv@lists.infradead.org;
	Thu, 17 Dec 2026 08:22:10 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=XEpdMj7sQkFJdnd9zBlyuquc+oBB4xbR9lcOO3DdY1DefcocTAP3TMIao8Ksv4jaYLg9BiL1/X7B3ajfBG7H/KVCG5JWWqkC6B1XOCSG4zILkIf2/KyZw3M2Dbt++LrM6Wx7w9cyCJUUnx3yju7DZt1wxjAmYbNWZqRDPnz4wZ0bVa8dGwI70DYsM5Et7ZhQShyyWKb0Qw2cBb0RC1VqPknioYW9mpzzK+fN2ytCUmloBAxuzg3jUXD9fGo2Ei6qthTdH0eMniGAZhJHmYwzhlEdFh18KC52Xr3t4REU/rxtSzPmgUyu7d1ziANP0b6M2sI6+kl8DmU9k01rseQhhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tPzwsu9o8Gnix/ZcK7VBYEVBLBvCXgvA612pvA3urNA=;
 b=Vp61gXq3SxZ6LKYNXTkP6fjhJAYcb2xk0BTGP+JNOWGReUL8j/Tc3zrluZpcJVhnzpO1+vDztVM2pzLej6L4Oimvf2zdKq4eTMCFpIvexJjuev/n+49sES7TEAJ1L9uSt1qXWoMbg0sc0EsmLe94DKvlZ1SOiOJhXVN5r3hXC0zsJcMqEfU5drqobGY/VFfVxVSEKY/7f9lGGU6paycfruIrcZ3VyK011fe6bVmPptGKgeNpSgfBkxYbysfKfVmbUl2fgyyuXMK0bwzPlb8WVx0l38cX28pdy61Oqe8y3DgLcXq2UYfagkoKH53L8KY1YPjbs9rD9zLMUHdVZyemuQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1f::11) by BJSPR01MB0755.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1c::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Thu, 17 Dec
 2026 08:21:38 +0000
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 ([fe80::d75f:eae6:f1d7:efe9]) by
 BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn ([fe80::d75f:eae6:f1d7:efe9%4])
 with mapi id 15.21.0688.018; Thu, 17 Dec 2026 08:21:37 +0000
From: Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>
To: Drew Fustini <fustini@kernel.org>
CC: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Borislav Petkov <bp@alien8.de>, Tony Luck
	<tony.luck@intel.com>, Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt
	<palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti
	<alex@ghiti.fr>, "linux-edac@vger.kernel.org" <linux-edac@vger.kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-riscv@lists.infradead.org" <linux-riscv@lists.infradead.org>
Subject: =?gb2312?B?u9i4tDogW1BBVENIIHYyIDEvMl0gZHQtYmluZGluZ3M6IGVkYWM6IEFkZCBS?=
 =?gb2312?Q?ISC-V_RERI_error_bank?=
Thread-Topic: [PATCH v2 1/2] dt-bindings: edac: Add RISC-V RERI error bank
Thread-Index: AQHdi53ahM/25fyXO0mPrdrYs3V5rrddrkeAgAM5kaA=
Date: Thu, 17 Dec 2026 08:21:37 +0000
Message-ID: <BJSPR01MB0756EC70E9947ED674639317825D2@BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn>
References: <20261214073629.3042-1-lianfeng.ouyang@starfivetech.com>
 <20261214073629.3042-2-lianfeng.ouyang@starfivetech.com>
 <ayDm34BWgoYMiDqv@thelio>
In-Reply-To: <ayDm34BWgoYMiDqv@thelio>
Accept-Language: en-US
Content-Language: zh-CN
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BJSPR01MB0756:EE_|BJSPR01MB0755:EE_
x-ms-office365-filtering-correlation-id: 79ea5fc5-ed65-4fa8-84ea-08df5c16c52f
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam: BCL:0;ARA:13230040|7416014|376014|1800799024|23010399003|366016|4143699003|261022105027099003|261009223027099003|261021121427099003|38070700021|18002099003|22082099003|56012099006|261102123227099003|261028144727099003|261026121527099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info: AJnbovAJNS0cAsYNIiNQWFMrBWQpA+24bjDBI68iFOdJMOOWg2fkhJ0kVhtMmzHMlb73F3uswmLTvN8d14TlBRDRmve4wRRQ4CN6rsqfEH+5pv9XeXO6xnBk/aqWyQf1ymDKoV5HHUbF7lECIGmUBycUqpZF3lvKB+6aHgT9jpyqJDeY6h2PlGEQllLHPSXRY6NpJx4CtprlINTuUrp1Y20ZP+MRDqYjL/F6z3DpRhXX86NBzC83dngvLUvAoBDuo1YbQaCzsemlUTbmh+YXrvOuozIEE/F3tLRsP9ec6fLMLl/0/ngLiSNED+exGm2mOL1ZzKGFdrNlPjT2iH1SDcPmXSgWGvNdPz5TcBpf/MlzzNFfO4sHfA/BsaDaBcPc4NGraVKR4aTr/3oV9P6HAz1aSIWpwsHAs/M/qyTSQ5gq4W7WxHhb0Bh6YG+1772U1CcRRLvuIWebVXUJ/rsOkJW4NKug3ZwE5+c02/rTNsdea2+nk06BPcxbF8W4OPyTJJhvU9oTEmltKjfBz7ahf31VHqPpSm22j74Wk3kRRpXnb/cDdBxEJgjOh7aC8fcC
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:zh-cn;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(23010399003)(366016)(4143699003)(261022105027099003)(261009223027099003)(261021121427099003)(38070700021)(18002099003)(22082099003)(56012099006)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?gb2312?B?VE9IaUNaaE5zWUJ4V3FGdEN1STdZaGRFOEZTNU9mRys3cVJoR0FuQWFwbEdS?=
 =?gb2312?B?c0l4bDh1dlJYTTd2a0Y0c0VSckoxTHRTZFN6QTdNT1d3YjVteCtPK3h5REpR?=
 =?gb2312?B?TlIyOUZHOFdhR2hWdDNldEU1Lys4Y2pZVDZTZmw4eVVacUowdmQydGgwUENT?=
 =?gb2312?B?ZU9WS3ByVmdGUUFUdXM0R2pnYzFXREs4YnorQ1I3OTNiRTRzUkNIdGRtbDBw?=
 =?gb2312?B?RTBoTDI4d1RPQnU3U2JzS1RsWkJ6cjVVZk9IczdqREt6SlI0em1Zb2d1UjZF?=
 =?gb2312?B?TlB6VkQrcHRkci91T290Sk9yRDc2TlU4YXRuY3EyZGY4MnQ0U3VhckFjek9z?=
 =?gb2312?B?QU5ZeUx3enphYUE4T1hDWFN5djF0elU1dVFDYnRiekNrWHBWdXhzL0RFKzVw?=
 =?gb2312?B?VVkvd0o1RUhlRXUwcHhZSm1NMnlLckJ4ZDlnZGQ3c2RaZlZ6R1N5UnBwdDFC?=
 =?gb2312?B?bHFCV3Y2TkVRTklIS0t4dHNnaHNvWHRwQS8xeTI4N2V1NWpXc01CaUdSbExZ?=
 =?gb2312?B?YTY3VjhEaldrc2dRd3lzaW5lR2gxNFZFL3RieXhPZDJ0ZHRoN0hNVndLazhp?=
 =?gb2312?B?RUwxaWlhVzZ6Zm1kWjl3RjJ3b09sSllYQmkzSnVoSHpHb1BpTDRqOXdOOFcz?=
 =?gb2312?B?R3F2UWNHS1lSRkxlQmpJcm4rVmhwTThpeXlLK0cwaTBRS1N5cGlUWEw1dGtR?=
 =?gb2312?B?S0x0MVJDUmx6c0ZldXdRUXVEVlo4ZG5JRzM0YUhIK0FxVWd0dEhnWHViTC9U?=
 =?gb2312?B?Zm94V2NheWFiVThtZlVCaWNMU0U0RXU2SlJxN3ZBazVVVm85bjBpRzNhY042?=
 =?gb2312?B?eVNBa2RaWUh2WDhWZisrczF6MDZlU2c2WGpVZ2l6dkVianRadFMzTmNNcE9N?=
 =?gb2312?B?eU1KeDdYN1VHSmNCL3Z3RklsL25qclU4Sy8vWmoxeUx5ZlRGWDFZZU5qK3Rm?=
 =?gb2312?B?Vm1xUHBXNzBmYU5FOWU1NUpsdERtV3l3YklpZDQ3SXdnSDVTRnlKbktjL1kz?=
 =?gb2312?B?WFJhT3d6VDAyZjFoNitkT1VETlI0M2ZUOERoVm5PczVia1FiUGd4OVRYekVI?=
 =?gb2312?B?WW94alpka0V0MmdEYzNGdUtDc0x5ZU12dUt4Sm9RRHlPZUhwZmNxeHkzSzV0?=
 =?gb2312?B?UEpoT0h1a2VrMjY4WmVGQUZrekNoVGtIY1U0VjVQQUU4SmhUK1BmRG9lUWNN?=
 =?gb2312?B?SEcvd0VNRExnNUozYzN1RytDMW9QMW0waFhwZlp5RDdpbXR0bDZWamd6eHRv?=
 =?gb2312?B?cGU1dXBkSW8xUXdoOWhrQTRHMjNYMlNwTWRrb3lUMjVWZkE5dGJoeVY2eG83?=
 =?gb2312?B?QUVPNmlHMnE0cDUwaUQ2RlVtcWlIOUdsSFppN21hcUp2bXd4Q2VVWUNGWUcw?=
 =?gb2312?B?UGZWWWp4MTBHVmprSmlPc2dyUDVWdC9lLzhyViszR1NraW9mTndoNjNjTktB?=
 =?gb2312?B?RURnQUk1RmZuTW1yM1NRTVVlYVlpQjVoT3NPb0t1eUNGWkVvRkJ4T0taeVpa?=
 =?gb2312?B?N0x1b0pBN25qZnEzc3Y2LzRpTlErUk9PNWNtU3NRQUc1aUIvYUphZjJZbUNF?=
 =?gb2312?B?L0xKNGtvNnN3Z2FKRXYxK1FVYnFELy95TDltVXJQWFhwT21KN0MrQlRLYk8r?=
 =?gb2312?B?ay9ueXl4NkZlbWNWTjYxTTRHTjBmVGZ6WWExdDZnbG96KzBVVnRRZmJpUzRy?=
 =?gb2312?B?ODRuZVlQeUtwS0lHa2hRRFFNN2ZyVzhFRjVNTzBZcGRPWVVEZWpRQjQyb3Fq?=
 =?gb2312?B?NDBDL3MvcTNhTW1wVldtR3ZFTjNvL2ZMTXpoK0txeTRhcjdNOVJLcUtkWGhR?=
 =?gb2312?B?UThDMkdzTnhUcXdtQ3hTVmpHMjNLU25MKzczUVk3OTM2MXVFbDA0a0c0Y3VD?=
 =?gb2312?B?YlZBZ1F3OWNRL29RaVg1c1RSUEcrMWU4ckg5UFpuTTRRcXFZVEN1RUVRMExJ?=
 =?gb2312?B?cVozd1lLa3p2RHpOdUJ3K3JHS2NMRnQ5ZjdyMlA2bkZZRlVrRU1KalNtbloy?=
 =?gb2312?B?cnVkZ3FwR0ZoZC9QenY4eHhnV3ZzR0RQR3lpbGVsTk51U2M5M1lIc3Y4TGh0?=
 =?gb2312?B?YjBKV2RHLzZZQzlyTjNPSGdaTXBPdCtJVTRkRm9KVG40NVcrLzJuZ2NXRDRi?=
 =?gb2312?B?cmpYMUVnN0hIMHFLWFNicWVvKzMwd3AyZEdYTmtFelRzSnZSOTM1bEdlMUVE?=
 =?gb2312?B?djhlTHNiQTZZUE1RVTVxZzBncVhMaUtlQVJ5YjdvQ2xvWEY5Z2JkVlRUbmh4?=
 =?gb2312?B?NnhPd0ZaaXRRS2szZklpeVpkRjFadk5uQ0xCRVBVczQybnZYQ0sveXRxcEk0?=
 =?gb2312?B?Q3l3dEwrNEg1SEV2TUN0Zm1qNi9kUjZBenF1T050VEtWalM5UHpMNEdCR0Vt?=
 =?gb2312?Q?qdst3H3REEKXKT1E=3D?=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-Network-Message-Id: 79ea5fc5-ed65-4fa8-84ea-08df5c16c52f
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 08:21:37.7140
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 5hgpOAJQmdfVb+IvLqXv5wNb8tu6cbVq/qcZX5bRUA3sC3wMqyspx+Pcu1dwu+RP3RaD1bftnC6/HsfjvqgMoRAmTWzYCu9kdr/68WdDV1JFOTb0hJHQlSJUaO3ud6Rr
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJSPR01MB0755
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_002207_685320_17BDFFD6 
X-CRM114-Status: GOOD (  27.15  )
X-Spam-Score: -1.9 (-)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="gb2312"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQoNCj4gLS0tLS3Tyrz+1K28/i0tLS0tDQo+ILeivP7IyzogRHJldyBGdXN0aW5pIDxmdXN0aW5p
QGtlcm5lbC5vcmc+DQo+ILeiy83KsbzkOiAyMDI2xOoxMtTCMTXI1SAxNTowNg0KPiDK1bz+yMs6
IExpYW5mZW5nIE91eWFuZyA8bGlhbmZlbmcub3V5YW5nQHN0YXJmaXZldGVjaC5jb20+DQo+ILOt
y806IFJvYiBIZXJyaW5nIDxyb2JoQGtlcm5lbC5vcmc+OyBLcnp5c3p0b2YgS296bG93c2tpDQo+
IDxrcnprK2R0QGtlcm5lbC5vcmc+OyBDb25vciBEb29sZXkgPGNvbm9yK2R0QGtlcm5lbC5vcmc+
OyBCb3Jpc2xhdiBQZXRrb3YNCj4gPGJwQGFsaWVuOC5kZT47IFRvbnkgTHVjayA8dG9ueS5sdWNr
QGludGVsLmNvbT47IFBhdWwgV2FsbXNsZXkNCj4gPHBqd0BrZXJuZWwub3JnPjsgUGFsbWVyIERh
YmJlbHQgPHBhbG1lckBkYWJiZWx0LmNvbT47IEFsYmVydCBPdQ0KPiA8YW91QGVlY3MuYmVya2Vs
ZXkuZWR1PjsgQWxleGFuZHJlIEdoaXRpIDxhbGV4QGdoaXRpLmZyPjsNCj4gbGludXgtZWRhY0B2
Z2VyLmtlcm5lbC5vcmc7IGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnOw0KPiBsaW51eC1rZXJu
ZWxAdmdlci5rZXJuZWwub3JnOyBsaW51eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnDQo+INb3
zOI6IFJlOiBbUEFUQ0ggdjIgMS8yXSBkdC1iaW5kaW5nczogZWRhYzogQWRkIFJJU0MtViBSRVJJ
IGVycm9yIGJhbmsNCj4gDQo+IE9uIE1vbiwgRGVjIDE0LCAyMDI2IGF0IDAzOjM2OjI4UE0gKzA4
MDAsIGxpYW5mZW5nLm91eWFuZyB3cm90ZToNCj4gPiBGcm9tOiBMaWFuZmVuZyBPdXlhbmcgPGxp
YW5mZW5nLm91eWFuZ0BzdGFyZml2ZXRlY2guY29tPg0KPiA+DQo+ID4gQWRkIGEgYmluZGluZyBm
b3IgdGhlIGVycm9yIGJhbmtzIHRoYXQgaW1wbGVtZW50IHRoZSBSSVNDLVYgUkFTDQo+ID4gRXJy
b3ItcmVjb3JkIFJlZ2lzdGVyIEludGVyZmFjZSAoUkVSSSkuIEFuIGVycm9yIGJhbmsgbG9ncyB0
aGUgZXJyb3JzDQo+ID4gZGV0ZWN0ZWQgYnkgYSBoYXJkd2FyZSBjb21wb25lbnQgaW4gaXRzIGVy
cm9yIHJlY29yZHMsIGFuZCBzaWduYWxzIHRoZW0NCj4gPiB3aXRoIGEgaGlnaC1wcmlvcml0eSBh
bmQgYSBsb3ctcHJpb3JpdHkgUkFTIHNpZ25hbC4gRWFjaCBlcnJvciBzb3VyY2Ugb2YNCj4gPiB0
aGUgY29tcG9uZW50IGlzIHdpcmVkIHRvIG9uZSBlcnJvciByZWNvcmQgb2YgdGhlIGJhbmsuDQo+
ID4NCj4gPiBUaGUgUkVSSSByZWdpc3RlcnMgZG8gbm90IHRlbGwgd2hpY2ggZXJyb3Igc291cmNl
IGEgcmVjb3JkIGJlbG9uZ3MgdG8uDQo+ID4gRGVzY3JpYmUgdGhlIGNvbXBvbmVudCB3aXRoIHRo
ZSBzdGFuZGFyZCAibGFiZWwiIHByb3BlcnR5IGFuZCB0aGUgZXJyb3INCj4gPiBzb3VyY2VzIHdp
dGggInJpc2N2LHJlY29yZC1uYW1lcyIsIG9uZSBuYW1lIHBlciByZWNvcmQsIHNvIHRoYXQgYW4g
ZXJyb3INCj4gPiBjYW4gYmUgYXR0cmlidXRlZCB0byB0aGUgaGFyZHdhcmUgdGhhdCByZXBvcnRl
ZCBpdC4NCj4gPg0KPiA+IFRoZSBmaXJzdCB1c2VyIGlzIHRoZSBTdGFyRml2ZSBKSEIxMDAgU29D
LCB3aGljaCBjb2xsZWN0cyB0aGUgU1JBTSBFQ0MNCj4gPiBhbmQgZGF0YXBhdGggcGFyaXR5IGVy
cm9ycyBvZiBpdHMgcGFydGl0aW9ucyBpbiBSRVJJIGVycm9yIGJhbmtzLiBJdHMNCj4gPiBlcnJv
ciBiYW5rcyBhcmUgY2xvY2tlZCBhbmQgcmVzZXQgYnkgdGhlIFBlcmlwaGVyYWwtMSBjbG9jayBh
bmQgcmVzZXQNCj4gPiBnZW5lcmF0b3IuIFRoZXkgZG8gbm90IHJlY29yZCBlcnJvcnMgd2hpbGUg
dGhlIGNsb2NrIGlzIGdhdGVkIG9yIHRoZQ0KPiA+IHJlc2V0IGlzIGFzc2VydGVkLCBhbmQgYXNz
ZXJ0aW5nIHRoZSByZXNldCBjbGVhcnMgdGhlIGVycm9yIHJlY29yZHMuDQo+ID4NCj4gPiBTaWdu
ZWQtb2ZmLWJ5OiBMaWFuZmVuZyBPdXlhbmcgPGxpYW5mZW5nLm91eWFuZ0BzdGFyZml2ZXRlY2gu
Y29tPg0KPiA+DQo+ID4gLS0tDQo+ID4gQ2hhbmdlcyBpbiB2MjoNCj4gPiAtIE1ha2UgaXQgYSBj
b21tb24gYmluZGluZyBmb3IgUkVSSSBlcnJvciBiYW5rczogcmVuYW1lIGl0IHRvDQo+ID4gICBy
aXNjdixyZXJpLnlhbWwsIGFkZCB0aGUgInJpc2N2LHJlcmkiIGZhbGxiYWNrIGNvbXBhdGlibGUg
YW5kIHJlbmFtZQ0KPiA+ICAgInN0YXJmaXZlLHJlY29yZC1uYW1lcyIgdG8gInJpc2N2LHJlY29y
ZC1uYW1lcyIgKERyZXcpDQo+IA0KPiBUaGFua3MgZm9yIG1ha2luZyB0aGlzIGEgY29tbW9uIGJp
bmRpbmcuDQo+IA0KPiA+IC0gQWRkIHRoZSBjbG9ja3MgYW5kIHJlc2V0cyBwcm9wZXJ0aWVzLCBy
ZXF1aXJlZCBmb3IgdGhlIEpIQjEwMA0KPiA+ICAgKFNhc2hpa28pDQo+ID4gLS0tDQo+ID4gIC4u
Li9kZXZpY2V0cmVlL2JpbmRpbmdzL2VkYWMvcmlzY3YscmVyaS55YW1sICB8IDk2ICsrKysrKysr
KysrKysrKysrKysNCj4gPiAgMSBmaWxlIGNoYW5nZWQsIDk2IGluc2VydGlvbnMoKykNCj4gPiAg
Y3JlYXRlIG1vZGUgMTAwNjQ0DQo+IERvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9l
ZGFjL3Jpc2N2LHJlcmkueWFtbA0KPiBbLi5dDQo+ID4gK3JlcXVpcmVkOg0KPiA+ICsgIC0gY29t
cGF0aWJsZQ0KPiA+ICsgIC0gcmVnDQo+ID4gKyAgLSBpbnRlcnJ1cHRzDQo+ID4gKyAgLSBpbnRl
cnJ1cHQtbmFtZXMNCj4gDQo+IFRoaXMgcmVxdWlyZXMgYm90aCBpbnRlcnJ1cHRzIGZvciBldmVy
eSBlcnJvciBiYW5rLCBidXQgUkVSSSBkb2VzIG5vdA0KPiBzYXkgaG93IHRoZSBSQVMgc2lnbmFs
cyBhcmUgd2lyZWQuIEkgdGhpbmsgaW50ZXJydXB0cyBhbmQNCj4gaW50ZXJydXB0LW5hbWVzIHNo
b3VsZCBvbmx5IGJlIHJlcXVpcmVkIGZvciB0aGUgSkhCMTAwLg0KPiANCg0KQWdyZWVkLCBSRVJJ
IGxlYXZlcyB0aGUgd2lyaW5nIG9mIHRoZSBSQVMgc2lnbmFscyB1bnNwZWNpZmllZC4gSW4gdjMN
CmludGVycnVwdHMgYW5kIGludGVycnVwdC1uYW1lcyBhcmUgb25seSByZXF1aXJlZCBmb3INCnN0
YXJmaXZlLGpoYjEwMC1yZXJpLCBpbiB0aGUgYWxsT2YgYmxvY2sgYXMgeW91IHN1Z2dlc3RlZC4N
Cg0KVGhlIGRyaXZlciBubyBsb25nZXIgcmVxdWlyZXMgdGhlbSBlaXRoZXIuIEl0IG9ubHkgcm91
dGVzIGVycm9ycyB0byBhDQpSQVMgc2lnbmFsIHRoYXQgaXMgd2lyZWQgdG8gYW4gaW50ZXJydXB0
LCBhbmQgdGhlIHBvbGwgcmVwb3J0cyB0aGUNCmVycm9ycyBvZiBhIGJhbmsgd2l0aG91dCBpbnRl
cnJ1cHRzLg0KDQo+ID4gKyAgLSBsYWJlbA0KPiA+ICsgIC0gcmlzY3YscmVjb3JkLW5hbWVzDQo+
ID4gKw0KPiA+ICthbGxPZjoNCj4gPiArICAtIGlmOg0KPiA+ICsgICAgICBwcm9wZXJ0aWVzOg0K
PiA+ICsgICAgICAgIGNvbXBhdGlibGU6DQo+ID4gKyAgICAgICAgICBjb250YWluczoNCj4gPiAr
ICAgICAgICAgICAgY29uc3Q6IHN0YXJmaXZlLGpoYjEwMC1yZXJpDQo+ID4gKyAgICB0aGVuOg0K
PiA+ICsgICAgICByZXF1aXJlZDoNCj4gPiArICAgICAgICAtIGNsb2Nrcw0KPiA+ICsgICAgICAg
IC0gcmVzZXRzDQo+IA0KPiBBZGQgdGhlIGludGVycnVwdCBwcm9wZXJ0aWVzIGhlcmUuDQo+IA0K
PiA+ICsNCj4gPiArYWRkaXRpb25hbFByb3BlcnRpZXM6IGZhbHNlDQo+ID4gKw0KPiA+ICtleGFt
cGxlczoNCj4gPiArICAtIHwNCj4gPiArICAgICNpbmNsdWRlIDxkdC1iaW5kaW5ncy9jbG9jay9z
dGFyZml2ZSxqaGIxMDAtY3JnLmg+DQo+ID4gKyAgICAjaW5jbHVkZSA8ZHQtYmluZGluZ3MvcmVz
ZXQvc3RhcmZpdmUsamhiMTAwLWNyZy5oPg0KPiA+ICsNCj4gPiArICAgIHJlcmlAMTMwZTAwMDAg
ew0KPiANCj4gVGhlIG5vZGUgbmFtZSBzaG91bGQgYmUgZ2VuZXJpYyBzbyBJIHRoaW5rIGVkYWNA
IHdvdWxkIGJlIGJldHRlci4NCg0KV2lsbCBkbywgdGhlIGV4YW1wbGUgdXNlcyBlZGFjQDEzMGUw
MDAwIGluIHYzLCBhbmQgc28gd2lsbCB0aGUgSkhCMTAwDQpkZXZpY2V0cmVlIHdoZW4gaXQgaXMg
c3VibWl0dGVkLg0KDQo+IA0KPiBUaGFua3MsDQo+IERyZXcNCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXJpc2N2IG1haWxpbmcgbGlzdApsaW51
eC1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21h
aWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YK
