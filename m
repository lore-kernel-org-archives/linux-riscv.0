Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26366606A32C
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 13:53:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KOwYjNJy;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=TCWubjU4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	MIME-Version:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5+3/92s2Vo42KP8pQre8FhOn76M/xeWYQJU4zMx2zQg=; b=KOwYjNJyKnE5i74ZKYv+agM2vg
	OzxgJHZO33F0y25ykNfpCtd61HIJpGvRJwiLrrk5BXtFBoQ9Rte7T9/LIb4Ih09v9Z7bJIFvY3WbN
	HI0KS+oVFRFwRBcUeLk1aqcEdlSIJjY3hXTryPMI563jLO5WhocRVwyWPjskfP1V0+8gdzCoUoXhL
	Rsgkz4uCbc149X2jfNW9Zt0mbfRfqCFn5yKDsQdSH5zBUWeK2JSNSOz3idWFlt380VXuyjkFZAIC0
	xE4+/bI8lYuMbIb/NXqLk6E2Eta8U6uNpkJ9jGrmoDNL8N/ZtaaUhU8gWzRvBa985vGnb1COteWTM
	fFwpgqjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTik-00000000U85-0gEd;
	Fri, 04 Dec 2026 13:53:06 +0000
Received: from mail-francecentralazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c20a::7] helo=PA4PR04CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTiX-00000000U4l-0cAL
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 13:53:02 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Gu5tCyu1HZ8o+V1hjdbGGAFnHl/onM1gQPM/fOhqUhPsvWzSdkSDnMbbbzFeHr+UTkYQBjSwPOMuY4mCSlolSPn+afzUfTqCHfVZ7GRAIn9YorxXPXFR3+6V8JakZYVS69XV2ZJv8L55djBhm2ShXU+VJGiVB5q9DTjYaFCvUASr5IUBq3CCOdit1aFlYaotr4irIooMHEZo3zjAw0a7zuH8NnPgpFJWL05xZviGBhwTaV3zQ3L7q/Usq8NzmSt4m8l1AYkDQ79C+zAbTcdmuBAp7UdZWyneSGK91LFHWRpMG4Hz/Wyee4ecNs0qAWvtebnNPO2tS4w99qZQCeJTGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sO2qIhESmuZia1HAOtuSNt9+sYzsmKbrGCN1gqOqTpE=;
 b=HFgyjjSIb40j/BIHI4NC/by/bG02VA+k3g6is0rFZnU3ghMFGV8XTQ/6AR/R83oBCF8yG5wRiGYK5UH4A/c2wtV4R60JSjyIr/UG5fWcnJsxZZDHz36nq/lDv1Y66hbQlg40G4MCfbB5cE/XyOROaeFrWwllbBxzQkZyU4bduD7pSgaYNVnKv6Fn7prTbgop4V6hHaKSHomjvIWLrS1/40UJrs57OP/dUERIgiTO5kqk9pCvjuyp83L47ZTcJ/EBEMsIyxJakmTEbDsrjcTI24UMpve03J0RkOadpVrsZYDYqRPvFMjangBZVG3sHHa0vZ2z+GzKg9dMDsUZe2yslQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sO2qIhESmuZia1HAOtuSNt9+sYzsmKbrGCN1gqOqTpE=;
 b=TCWubjU4tllexYqpOFShZ6H3V7DSL/A9juPcWNRnFMCOZ7/RPBKnQXq8+rkQMeqoS74+Lsq1ShvJx884GtHLG39NEPkB1kH7SVIwavruF4Zek/Hr4x1l3iZGRUXAo0RDIIVnTQf0/NNLb2qwTKjQ6OB4tFb87K2/1/gKwZAASOE=
Received: from AS4PR02MB8766.eurprd02.prod.outlook.com (2603:10a6:20b:58e::17)
 by AS8PR02MB10244.eurprd02.prod.outlook.com (2603:10a6:20b:628::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 13:52:44 +0000
Received: from AS4PR02MB8766.eurprd02.prod.outlook.com
 ([fe80::17a0:c606:109c:7dc5]) by AS4PR02MB8766.eurprd02.prod.outlook.com
 ([fe80::17a0:c606:109c:7dc5%5]) with mapi id 15.21.0688.010; Fri, 4 Dec 2026
 13:52:43 +0000
From: Kanak Shilledar <Kanak.Shilledar@axis.com>
To: "uwu@icenowy.me" <uwu@icenowy.me>
CC: "linux-riscv@lists.infradead.org" <linux-riscv@lists.infradead.org>,
	"gaohan@iscas.ac.cn" <gaohan@iscas.ac.cn>, "guoren@kernel.org"
	<guoren@kernel.org>, "robh@kernel.org" <robh@kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"krzk+dt@kernel.org" <krzk+dt@kernel.org>, "jassisinghbrar@gmail.com"
	<jassisinghbrar@gmail.com>, "m.wilczynski@samsung.com"
	<m.wilczynski@samsung.com>, "conor+dt@kernel.org" <conor+dt@kernel.org>,
	"fustini@kernel.org" <fustini@kernel.org>, "wefu@redhat.com"
	<wefu@redhat.com>, "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>
Subject: Re: [PATCH] dt-bindings: mailbox: th1520: add compatibles for other
 mboxes
Thread-Topic: [PATCH] dt-bindings: mailbox: th1520: add compatibles for other
 mboxes
Thread-Index: AQHdg+nmOV6XeOctUUe/3Gec7TFZw7dM5ZsA
Date: Fri, 4 Dec 2026 13:52:43 +0000
Message-ID: <f57b21b9b3cb1798df27f14bf7cb09b473884fe9.camel@axis.com>
References: <20261204-th1520-mbox-binding-other-mboxes-v1-1-4781f2658f52@iscas.ac.cn>
	 <179638554165.2008714.5002067533963413739.b4-review@b4>
	 <d9c0291e65d4d058314b638e3fbfac26115ee909.camel@icenowy.me>
In-Reply-To: <d9c0291e65d4d058314b638e3fbfac26115ee909.camel@icenowy.me>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AS4PR02MB8766:EE_|AS8PR02MB10244:EE_
x-ms-office365-filtering-correlation-id: 16f8b82d-8d2b-4d14-10f5-08df520ddf02
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|366016|7416014|23010399003|1800799024|6049299003|11063799006|4143699003|261009223027099003|4053099003|4013099003|22082099003|18002099003|261022075727099003|56012099006|10067099003|261028144727099003|261026121527099003|261022105027099003|261026140227099003|38070700021;
x-microsoft-antispam-message-info: LkhzkJD8olQ+yH5/o2RdBHvpe/iyjjLR7iEaEiUlXszFfoOnf499Q9FfpFR5iYcE6eM3W3yrRcecMMPvA0lCFso3vW77e9Ym4pCLBVKJczXzwShrW0T3994eZkF5eH6EdFkzuO5g+yfgP2q77i4eXArO2smdwfIr7SRDSYiz9d5EsdLTRBRWZgjlH7W1Jg3MpeSt9YDdYVGDrW8wlWpiYRkO6UfR35VsVMXyI5VdNWgHZY+DWZMS9nDY/8RtQZYtC8qjDBHBHpg3QY2A2FnMaJjlPQElgfdJBfHlulbo/4RfAmPXuPtc+gGX/dYRsaprKbtbg1k9ZSRtSH2nm7JhTZ+O1BIIvFwvROxSRu0JttB7+1bFbtev6xJAUeE7StF3n83Q9lEyk826FdFdTIOy6VyuCCSYQcK/ITLvdko/3SO2orpMjcPX8IsTuCgQyjQ1vtpZKPN1gYBpNzeRlqv1aigzGrIqN4Bldo0SIn7EcrdjdaMhnZ9i8zvXRRJiS37SVeiBvvZpVvkHXfn2sm+p9+XfychPVQ6y7jqvJJ6z9RDeYowWoio0tsURcAqmx8w9SzlhRa5GZqHhkkcwA5zwNFmdXMGWmSPKTNWX8mwph/SYenOkwm6oUfsURy/vYKDYa2vcYnVRnUwBkpY2SkkGZYiCp8zw5Nz2H4oMcSYBth8=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS4PR02MB8766.eurprd02.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(7416014)(23010399003)(1800799024)(6049299003)(11063799006)(4143699003)(261009223027099003)(4053099003)(4013099003)(22082099003)(18002099003)(261022075727099003)(56012099006)(10067099003)(261028144727099003)(261026121527099003)(261022105027099003)(261026140227099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Vll5YU5yKzhIVEcvWUxtWlFGL2R1b2hOazdZZDBOQzVrTkJSeVhCK2Y5V1Fx?=
 =?utf-8?B?L3FHUmk2S1lnQi93NUt6eHdzNzI4MmFOQzZQdXBxa0kzSFdKRzZhRW1rSnBj?=
 =?utf-8?B?MDR3UzVid1MzYkxDaTQ3OTE1Z0JJN1l4bFVZaVFvQk11VW1NdDZpUm5PUkpi?=
 =?utf-8?B?T2w0d1Zkckl4M1BDSXlINUVpVkpNR09NRnMwL1NDdmlVQU8yUkdCZFNxUzly?=
 =?utf-8?B?Q2xPbEZPM2VTck5kSWUxa1hod1lBaW02TzJ2RENKT0VWZXd4V051ZmRyY1dJ?=
 =?utf-8?B?bmVmb0NmcDhlTDZlRmFaQ1IydUI4bnU0aUxWKzlyQUFEM05pcWtRY2s3c1Vy?=
 =?utf-8?B?TXA3Mk1QdUVpejVkRGlobm9jM2JrWEtFaUI0YjF4RkRHbjl3NTFlTWpoZW5I?=
 =?utf-8?B?VFkxMUk1ejAxY0VwWndvclJuV2RHb3FiWWQ1UWxkTWkza0d0RXZmZXI1MDZ0?=
 =?utf-8?B?eUI3UjFselFDcHJsc3V3K1NteTBFMzNkeG5xdW9JZ3N2NHRWQW04WTJFYjZ6?=
 =?utf-8?B?RDc5dTB3RkRjbU83OVEyNFpEeTdoK3lhTVpjUzRPYmttQm03WGkvMEpzRDAr?=
 =?utf-8?B?ei9QMk0rdlJtNkRFbTQ0dzFLRHUwMFVEeWVhS1dFYm4wcTdHV2FaRlFJNVJJ?=
 =?utf-8?B?eC9SNVNjaWZwazR4ek9MOTkrOUNNTVZmdlg3RG9QeFdnVmE3bXBhd3hLL0pZ?=
 =?utf-8?B?UG9CNG96QjFNTHFrQ3owQ0M3SVpQL1dudmV5YmVxdFBrYTBTUjRjRE5uWkVk?=
 =?utf-8?B?R3EvSjE1aUhyaGpqVnRqZmdUc0tSK0p2Q0loVFV1a0dNZjk0eHhEcExOL205?=
 =?utf-8?B?RkQvYmJGd1N4QWRnSXhBVGxVN2NuekFUMG5lSzQzMnhMblVzY1kvSzFlb2N5?=
 =?utf-8?B?SW8vZGhZdC9hSWQ5VlRQTXE2Mit2M2pMQ3ZQblBld2U2WWEzTmNxVm9KTmNa?=
 =?utf-8?B?Rng3MHlqTVMxN0FxZkJvVThHZllCbmczVUNLZys5bTVSdXR2NTdxMDBGbDVO?=
 =?utf-8?B?Wm5MNFlnY0kzUDZETFRTMW5QNW0wVUlFejUyM3AybnV2R0Q1MW9HMWVWOE9n?=
 =?utf-8?B?SDlxVzViUS9jZHA3TUJmbU9mSGNZcXQ1dlA4eUZZdG5FTnFvTmxUTXN0cWx5?=
 =?utf-8?B?eGdzQ09wcVNwRDBOL0RrcnZURmJ4emJTb2R1aEtuMFdkZkNNNCtrbTlCSkhz?=
 =?utf-8?B?dTRzdmpyMStqQitZNWpjYlhmRGR4eDJPOUNjaGlTNmlWWW9acVBGeFJGbWFY?=
 =?utf-8?B?cVFsVy9OdTRJWS9TcXpsaVJUczIxNUxhaVVaU3Z5eTYwV1h6Ymx4NklBNnFQ?=
 =?utf-8?B?NkhVdE1nMnVSNVBqaXlNMDZCZ2FYR1NxclVFbzUxSitRVmNvQUYwelFyZHdH?=
 =?utf-8?B?ZHhOMnhJQzg1d1RwVWJZQ3FOTnZuZktVVk02WUFNbFpoa0hUV3N5WEhNQjBI?=
 =?utf-8?B?ZGwvUDhrcmFPa1NJVlRHRXlQRTYyUXQ4U0FVRjlNb2pEMlBlbnd6RjNsbGRU?=
 =?utf-8?B?Z0ZyRVRCNDhscWdXUE5kNEJRNjlzc3poYjBpUE1kQzhHU2NrNUdjNXpkZHVm?=
 =?utf-8?B?N3lwb2kvaUkra3lsRDd3Nm9qU1JlYUZvQW4xVERNVExrU3E1ZEpxYmhWRGhv?=
 =?utf-8?B?RHJKREhBVDZpUjhWcndZbXVtTzNxOHhMdjd4QURGcThzT1h0YldXQmxxWmZv?=
 =?utf-8?B?TWFpbmViNjk2WHlPT2czUThPdm5zUmhiZmMwU2k3ZW85SjRoSGxVb2NaSEtn?=
 =?utf-8?B?YjlVU0dxZjdQejd1NGt3REE3TCtHMHBtWTJucm9pK3dPMVVVRU9TUDR3RjlQ?=
 =?utf-8?B?ZjdPekRkajlIZWhINXZuOWdoVGFzWnA0UTBCNHFLT0xiZ0hKaUlLM3Z3TDZj?=
 =?utf-8?B?cW1UUEpTbFpyYiswZjVUM3Q2Q1BaOVl1TE5jQmttZTVFcU90TGhxNGc5MGx2?=
 =?utf-8?B?dHBreXZSejI2ODVtU3hTM2lzelNiQlE0LzY3SmVsZzBXTXIzMkN2QnFnd1ZW?=
 =?utf-8?B?QzFjQWlUOHJpTUpiK3M5QXV3bjB3YVBUSFFlSVVzTVFnNXBtM2o4d0FrOGVI?=
 =?utf-8?B?dUhGbDZWSG1LN0xzQVp5Q3hLQlhSelBtaGlQbHlSb2pYRkRTd040d2xUSzM1?=
 =?utf-8?B?UWFad1FSaEVWNjhkY1lwUHZtWWtpaWh1dnJOOC9oelJSeFNDTy90OGR6SjMy?=
 =?utf-8?B?b3lONDVWcGJUYjBDQ0ZIbTJpSDg0UlBHVTBxaGM0NVR2WEZuc2U4ZlBOajMw?=
 =?utf-8?B?T1Rhdm53T2RlTmIzSGp2ZVlTRU1BQXNzMlNNdlBJNW1ZazcxUkdWQ0pLc0Zy?=
 =?utf-8?B?UFBadWZhb2xmUkpVdnljN3lQc1AyWEx5dHpWRk1GeVp4a1VuVjRZdz09?=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS4PR02MB8766.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 16f8b82d-8d2b-4d14-10f5-08df520ddf02
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 13:52:43.8771
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: MrmwtDewFOexUoeRUlKf0XqfY1zSrWZEYCpSV4u3I4t3APHWol5vx5WNk9lyn3rW
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR02MB10244
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_055254_534588_430B29C9 
X-CRM114-Status: GOOD (  22.57  )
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
Content-Type: multipart/mixed; boundary="===============7234513269830224236=="
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7234513269830224236==
Content-Language: en-US
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="=-/KjIn3/HNl2Urd95uGvv"

--=-/KjIn3/HNl2Urd95uGvv
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Fri, 2026-12-04 at 20:19 +0800, Icenowy Zheng wrote:
> [You don't often get email from uwu@icenowy.me. Learn why this is
> important at https://aka.ms/LearnAboutSenderIdentification=C2=A0]
>=20
> =E5=9C=A8 2026-12-04=E4=BA=94=E7=9A=84 12:59 +0100=EF=BC=8CKanak Shilleda=
r=E5=86=99=E9=81=93=EF=BC=9A
> > Hi,
> > Thanks for the patch!
> >=20
> > > The TH1520 mailbox has a weird design: for the Nth mailbox, the
> > > overall
> > > interrupt control registers is in the Nth 4K page, and the other
> > > 4K
> > > pages are 3 individual channels, so mailboxes with different ID
> > > behave
> > > differently.
> > >=20
> > > As the user manual assigned names for all individual mailboxes,
> > > add
> > > compatible strings for the previously unsupported mailbox with
> > > their
> > > name at the end of the compatible string. The currently supported
> > > first
> > > mailbox, called C910T, has its compatible string kept unchanged
> > > for
> > > compatibility.
> >=20
> > I think it will be a good idea to provide a link to the user manual
> > if
> > it is publicly accessible.
>=20
> Well it's available at [1].
>=20
> Should I add this to the commit message in the next revision?

Thanks for the link. Yes please add it to the commit message.

Best Regards,
Kanak Shilledar

> Thanks,
> Icenowy
>=20
> [1]
> https://git.beagleboard.org/beaglev-ahead/beaglev-ahead/-/raw/main/docs/T=
H1520%20System%20User%20Manual.pdf
>=20
> >=20
> > Thanks and Regards,
> > Kanak Shilledar


--=-/KjIn3/HNl2Urd95uGvv
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTOMrdbv2P+LZwbQtLEY9j7t8KaZwUCaxLFpAAKCRDEY9j7t8Ka
Z8vUAP4n9O2JDLW/CF1rvKhSXUjP8JZ6l8D2uBwxdC34xpGYyAD/agk/pg+3QcMy
uawWlZqEscvLHENALcqIQ9t1idDU/gs=
=RDF0
-----END PGP SIGNATURE-----

--=-/KjIn3/HNl2Urd95uGvv--


--===============7234513269830224236==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv

--===============7234513269830224236==--

