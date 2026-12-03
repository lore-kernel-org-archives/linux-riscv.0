Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FDF6606A322
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 18:46:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ja9jzq5s;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=VMzKOLB6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3hxicRLtCDrhLVy3KU1wvDLdLaBocNYvLUOjIhdxfJs=; b=Ja9jzq5sZUMzyBwpyvWFUVvwTU
	Erk2aNFgWMEIG+o/xZEtbeTPuj/G121Fjc3OQpUMyxynhlQR1UQ3TyJ1Kov/LtMPSWdo9JAuao0jE
	HDmG7wXTNGvxFL4sMMyZOJkdF4DTGLTLOZlSsmn3frP77Vsc/OUFDpO3cyXn85NT9x7tGXCKKVKsM
	iL3sqTzzmBmhPBLu2bcvsLnJcQcLl2V+u8lyZDvkE3bz77YuIvCnfUzzvZXI/67jdoczpPaqUk5BW
	IAzjx51Sv4z20Ql6XB/VGqApiXw9zL++sp3+TO1yAmI1QMkq5AqhXeZ8fAt2YX46T8QLEPxnZc4fe
	eYShDBWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZBpD-0000000FcUt-3TCb;
	Thu, 03 Dec 2026 18:46:35 +0000
Received: from mail-centralusazlp170100005.outbound.protection.outlook.com ([2a01:111:f403:c111::5] helo=DM1PR04CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZBp8-0000000FcST-2aDC
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 18:46:32 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZuySCTi5lbn/6XfYVs3rKH21K7EwDj1bJ+0aUrYB+HbxsjhKuygrRm4NzquOF66N1nY0+KlTRIWeyWKuf1cuCBOUGATNtaXhnSiL3wf9HGroC2ru3xzNAgovEendjm/YYFwaQqaTGEyFwkI8CviGicTarH/iIe1lTOJ1geBdWxgOQjrmwhCavFL/KuYap9Z+w2wwbnKoHu1br7Rp+ssTAWqbLalyrxTdgPYrhKRLpm7ZpS3u8SNdG6oYVfXosRZ9mTdbZZ2RmcrpNQ6j8PkE8RfJjF3NIcvBhVVeSS8kJG7RQxDRz+if/oJy48jcYcgXp6W6b5HZKI75FfSv/EOKHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KHGF49QoC9bXIiRoECbBYmotFZw+PueXc9eMrvepCHQ=;
 b=fpXWZ333Pf089Kq20oS//n3C11+eZddn5BbMJvaNdB+pjFejoqgUGYauLYK78JMCvF+lc6RPrBftaG8IQJftHoVloVc7zWtu4gBnhdotqOcf5IoErWcBZvqXlphUsLbP7p9x74tGWBvj0j6Q94CyfU4xpgDXW+vXebObh7tKeDnRT35Ix1w13zAhB+66Q7ITu162mFFWfajhu636W0qyyHhpuwWRKQ5Grt/DZHnZFj0bdMQ83hZlsxuqQoBWu60H7d86m+Q6UIwXtIFL8+cvd28YwInx4HdWR4Y14NS/eVO4tlRn4AJb9LjITtmHDbzY0atXrte840vDYR+6n/ddpg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microsoft.com; dmarc=pass action=none
 header.from=microsoft.com; dkim=pass header.d=microsoft.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KHGF49QoC9bXIiRoECbBYmotFZw+PueXc9eMrvepCHQ=;
 b=VMzKOLB61rerW6AFGrp9mdZDpzO55adROWt/xj9HND+vPRJroOlsBQ1f4YlkM/7bOYzATZUX+qbNPC1aZJecoYihNrPnOy8JWTgrMrwScmY1GOeYwtUacSVnBlAZr1PG3XNY2Svp4aOEf4xucrtoN0alGV6wnySO5i2Hj1PaiFc=
Received: from BL1PR21MB3064.namprd21.prod.outlook.com (2603:10b6:208:385::14)
 by MN0PR21MB3336.namprd21.prod.outlook.com with HTTP via P2P; Thu, 3 Dec 2026
 18:46:18 +0000
Received: from BL1PR21MB3064.namprd21.prod.outlook.com
 ([fe80::2713:7be8:6761:3571]) by BL1PR21MB3064.namprd21.prod.outlook.com
 ([fe80::2713:7be8:6761:3571%5]) with mapi id 15.21.0709.003; Thu, 3 Dec 2026
 18:46:18 +0000
From: Gary Beihl <garybeihl@microsoft.com>
To: Pengpeng Hou <pengpeng@iscas.ac.cn>, Sunil V L <sunilvl@ventanamicro.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>
CC: Len Brown <lenb@kernel.org>, Paul Walmsley <pjw@kernel.org>, Palmer
 Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, Alexandre
 Ghiti <alex@ghiti.fr>, "linux-acpi@vger.kernel.org"
	<linux-acpi@vger.kernel.org>, "linux-riscv@lists.infradead.org"
	<linux-riscv@lists.infradead.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "sunilvl@oss.qualcom.com"
	<sunilvl@oss.qualcom.com>
Subject: RE: [PATCH v2 3/3] ACPI: RIMT: validate mapping references and ID
 arithmetic
Thread-Topic: [PATCH v2 3/3] ACPI: RIMT: validate mapping references and ID
 arithmetic
Thread-Index: AQKRyk/5V2/GOVkx/AhMTipVQ+In6QJYNJOqtdBUlzA=
Date: Thu, 3 Dec 2026 18:46:17 +0000
Message-ID: <BL1PR21MB3064D4525C3D83E0BA8C9B54A64B2@BL1PR21MB3064.namprd21.prod.outlook.com>
References: <20260813153851.47947-1-pengpeng@iscas.ac.cn>
 <20260813154432.57786-1-pengpeng@iscas.ac.cn>
In-Reply-To: <20260813154432.57786-1-pengpeng@iscas.ac.cn>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_ActionId=da5afe0a-f167-439a-a1f1-073d0301d3c1;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_ContentBits=0;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Enabled=true;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Method=Standard;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Name=Internal;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SetDate=2026-12-03T18:38:03Z;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_SiteId=72f988bf-86f1-41af-91ab-2d7cd011db47;MSIP_Label_f42aa342-8706-4288-bd11-ebb85995028c_Tag=10,
 3, 0, 1;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microsoft.com;
x-ms-traffictypediagnostic: BL1PR21MB3064:EE_|MN0PR21MB3336:EE_
x-ms-publictraffictype: Email
client-request-id: c977c65d-3d05-4e2b-b702-09df1984bd12
request-id: 7b310bf8-f918-4ce3-150b-08df516db778
x-ms-office365-filtering-correlation-id: 7b310bf8-f918-4ce3-150b-08df516db778
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|4143699003|11063799006|6133799003|7146999003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026140227099003|261102123227099003|261021121427099003|261022105027099003|38070700021;
x-microsoft-antispam-message-info: 5JlYRd/dcvb6JJt1/zr3kmFexk4MnqvbraOq8u6mIl5JW7cnTlVxvOhXFQqBXQQOB7S0DTlDA5+mJzFy0gCOrvYpKJSP+uQEmQws1XRT123MgsRofOhns8GkUkIuSQaW5gKcsIvYypVNngXIbMDTOXO7HJF4FopJPg395j5WTdQCUYArmBT/6Lvh9M2+SknnpsZlM2peh15h+U4GQUiv7x2ALhnZmk3fSIVe/uikZn1mnWcH33/Y4BqAQizNgRNjcssWHLJ/P06URVMuG1ooUTN3fr6QqKxYmHEbHq1oW+FVF1fukWdS6A+B6qruZA6GezAohYvAuirjjx1LqdfyJpAMtZgnh1IhayKNipYFb+PYvCMacJk+MNRvFxts59lxJR2wg1BFYG1IDs3buOdVtUl4rOApuBuFPZv9q0tMdhyb14nAIjsAnHadBLlH5S/otgbvzqZ0zlvQZKWqinjnI9go9ZKQ0gtqrSfe4PfhakonK9+njBVTTsyreyRRdRPHqXKGKNpkmpgOUWwZWBBc/TIK2JMTUlBV02FfZE0kP1xwm5XqIYRfvZaT104uPe7lmygA0Jg3wKhaUh7A3F2WzpeAzkO3vb44NFf5XNTLKV/oxwD9gRtF2Xg3IEhfgb6zbo/qLAl/UN6wEuc1yHvt1Q2ZXZIBVuoEEQ8UMASBqhxP6TtjWZRL5DbMIIFiPwSvtIjd0qOx3UP2z9S6yLtxBQ==
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(4143699003)(11063799006)(6133799003)(7146999003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261102123227099003)(261021121427099003)(261022105027099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?MjZQMElYSWo5SDliSzd0b0h0SmlTZ1pVNXdTZ0FBbmNzdTR4NHoyN3VZSTN4?=
 =?utf-8?B?NFY5THg5SWtkc0hVcG1HaWF3TitEbk9sY2JIb2tNWG5ISFJHanFzRHc4R05D?=
 =?utf-8?B?QnBUWWpZaGp1SVJ4NHpUallIU1hSODlCT1ZuRnlrRmRIbkd3S0wzWG5qTjQ3?=
 =?utf-8?B?clpvMnFsdGV2TGxaTzhNdm9IYzVUQjNzajNxUTdvakJISzBHVzU3NGp1cWxZ?=
 =?utf-8?B?UzdJZ3I2UHRvaXU0b0VLcGJObUJaamZGekZoRzBhZGVXZ1ErNkdXZC9vTllO?=
 =?utf-8?B?TllKSkJ4UDJnRmZjSUxLeGdLcDhWa2xKa2xWOVVSTVRMc1EvYzJOUWl0VmNa?=
 =?utf-8?B?emRubEwydXdKWmFWVk5zZGZrR2dqSzVadUx5SlNvSFVvM0l1K1l2dVZxeGdM?=
 =?utf-8?B?MlR0R3ZDei93K2xvZHVjUWg0ZUxJTFZXTWphSXNyZ3JBbVZnSDhwanhKeHps?=
 =?utf-8?B?MWh5eCtYekc2NVFUVGpXY2dnK0hKSkxSTHpIU3BYcWJWZ3gzeEtkUDBmbDB4?=
 =?utf-8?B?SXQwWjM4WGlEbDFrNU5KRmtCbWJheU9seGUxdU1oNXNlL3RBdk1qcDJSNFBZ?=
 =?utf-8?B?a2sxdGs5d2NnZkRtdWhwTGt3U1BmRUlqQ2xXMmswUlM1Zmc2SXd5Qk1vNmdo?=
 =?utf-8?B?STlwYXJpZFp6cjdBdmZJZE8wWSs4a3pLQUdIdnZ0ejlIRzZZWTVCVnRFVVpj?=
 =?utf-8?B?UTlmWkhSWk1mL1VBbTJsN1NYanEzc0cvSHVPaHlZVkFDSElLVkQwKzRMekg2?=
 =?utf-8?B?bUVrY0FnUWRES2xOWk9nNUx2QmNhRENrOU1OV3JGUit0MDgwVlNYOUpNVkcy?=
 =?utf-8?B?SEpxM0xhaTdITVQ4aEtzaVdaWkt1a1BINWR5dkFMM0hlcHAzM1FGRUZxeWVT?=
 =?utf-8?B?N3l6aW9yRUFUcTZDNVlrQXk0Q2VDWkN0R0lHWHg3RkpKNFhEYlo2TE5PM3Rr?=
 =?utf-8?B?NHNlNzdGRERxYVNiKzMxOGlOWkVoMzNYM1NPaVBFNFpUNEd5Q0Npc0l5Mk5p?=
 =?utf-8?B?cEVvUEx2SFArQkVpUTA2NnV4STlZSTZqcmd5L1N5RU1NNllaNjh5SGs3cVBi?=
 =?utf-8?B?U0VHM1dvRlhtZ0l3WTZNNEs2ZXlOTWlYR0FiWW45UmNiWWZMbGxLaW5jZ0xt?=
 =?utf-8?B?Qy9JMkErZXRWbEFOTDlJaUpoaHp5cENLd3NGMjlMWHJQVlFkSk1nQXZmRk00?=
 =?utf-8?B?dkxlUy9ESnpwbHRGditkZ24zYlJVVUJ5ZWVKWHpyWGgrTHpBUE5JY1RpenQx?=
 =?utf-8?B?YTFpcXJNTDJXWkZJRU5LQ1FsSEVPcWNJRXJLN2UrT3ZIc2xzcGdKRS9WMDRj?=
 =?utf-8?B?RU9DUTFDcjNUOTRDYmx4SCtLRHNqWWc2Ym1ta1BSTzFURnFtWGRZVFYxd0lB?=
 =?utf-8?B?dGFDS3ZiWHJvYzgwTkZuaUszdUs4Wk5jbnJLM1hHTjZkOFlGQ0FZOGJlYkdB?=
 =?utf-8?B?YXJoSzNlUDVXMU5lUDY4SWRJMjZKbUxkR2pwSXpJRkcwKy9SWkhUZFZKQ3Ur?=
 =?utf-8?B?bi9NZGc5ZWpZbjAyVjNZcngzK0dMekJTSGdpajk4QVJtaEF2aDFBWVFyM1Qx?=
 =?utf-8?B?ekhOcXROYjhweUJNR09zOHJiN1VlMEdsSTNqWStXb0Z0TkdFZi85a09pNDRQ?=
 =?utf-8?B?NmJ3cnIyK2VoVkM4Wis3ZGtxUDByRG9RUTNKdXM2cEJyZndrV2c1YW9GOGZq?=
 =?utf-8?B?alhaMHNwSVlYOUUzcXAzT3BGdy9jeW9TSVB2YTRvdlRJK3oyQzVTZy9VbW1V?=
 =?utf-8?B?VjJOQmR3NTFrTXdhZVAzd0xzcjlnMTZqVElJeFJ5YzNGOXdTbHBDTVhHdmdE?=
 =?utf-8?B?TldCaFZZcDh6M2lhN2N2SG40YXdZelhnMTcwK1Exa09DTEpHUXQrbE5yYmZs?=
 =?utf-8?B?NkFXY21LdG4xdkgrdTQ4MjNwVDU5M3UwdkxBR1FlZ0NoWXovQlZ4OTNjQ01v?=
 =?utf-8?B?dmJnSE9GZ0UxMG5GWHUyRzdiV0ZBYUFiNlpiRHM5Rk9aaTQxdVgyYTROdjZu?=
 =?utf-8?B?MFBPUjRCNEY0NVhaN2RGR1h3QUE2Ky9vcVZaVkFJUXpFNlhvVTlFYUd0RDc5?=
 =?utf-8?B?OG1yM0hqNEI0SnFDVjdJYTdXQUlXMWtWRHNCVUFlcHBUc1Mxdkx0VnZuQVRD?=
 =?utf-8?B?dWpNWktadXVtZFIrSDM0VSs5WDlJcTh2emloN1hNa2ZjT1hhbjVmRmNrVUFK?=
 =?utf-8?B?M2pMQlRjRlM1cUZqTEVFRHlrVVAxQVFhS0ZxUnA5VTQ0Q3dtdENSS09RRUVX?=
 =?utf-8?B?SkJHOSt3U2FXVDZSeFY4UFJLTTFRPT0=?=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: microsoft.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BL1PR21MB3064.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7b310bf8-f918-4ce3-150b-08df516db778
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 18:46:18.1129
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 72f988bf-86f1-41af-91ab-2d7cd011db47
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: u/8cO2NkKX+HH7CkpgtOF3uNuHjPgTJUhh/THn06d1QJx6TSn1ShjL1+3rKiLwv1Y0ybV+jkjFty1PJmSYyA5A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR21MB3336
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_104630_668262_7ED20D17 
X-CRM114-Status: UNSURE (   6.36  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Aug 13, 2026, Pengpeng Hou wrote:
> Treat num_ids as the number of IDs, use subtraction for source-range
> membership, and reject destination-ID addition overflow.

This also fixes a real failure, not only a malformed-table case.

RIMT v1.0 Table 6 defines Number of IDs as a count ("Number of IDs in 
the range"), but rimt_id_map() in mainline treats it as an inclusive
bound, so each mapping range accepts one ID past its end. With a PCIe
IOMMU at 00:02.0 (RID 0x10) and root complex mappings that skip the
IOMMU's own RID:

	Source ID Base 0x0000, Number of IDs 0x0010  -> IOMMU
	Source ID Base 0x0011, Number of IDs 0xffef  -> IOMMU

the first range also matches RID 0x10, the IOMMU is configured as
sitting behind itself, its probe never completes, and the NVMe behind
it never probes.

Tested on QEMU 11 virt (rva23s64, 4 harts, -device riscv-iommu-pci,
NVMe at 00:01.0) with EDK2 DynamicTablesPkg firmware that emits the
RIMT with the spec's count, on v7.4-rc5:

- v7.4-rc5 as is: riscv-iommu-pci and nvme both stay unbound, no
  /dev/nvme0n1.
- v7.4-rc5 + this series (1-3): iommu_pci binds 00:02.0, 00:00.0 and
  00:01.0 are added to IOMMU groups, nvme probes and the disk reads
  back correctly.

Tested-by: Gary Beihl <garybeihl@microsoft.com>

Thanks,
Gary

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
