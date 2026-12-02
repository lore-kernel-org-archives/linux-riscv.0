Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AD98606A68D
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 17:38:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3XtxN06A;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aheadcomputing.com header.i=@aheadcomputing.com header.a=rsa-sha256 header.s=selector1 header.b=VEYeW7cA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6bSQSR62VqCFnTVuDJ7F0qY8w0UkF8RxiWBwulJiaKI=; b=3XtxN06Ay1tK74yAqy5paZX10e
	noPm5Z6r7EAKkLirPUqTwvoNxsCPUzJ+vHwsjZ+wxCNAGwUT70sLSqGchTSwnXxpRX8ZujhDXY2BT
	LUfpYXTq5VLec5bSS5cZNzgvLJo0yp5LBLY26ekDjzEsmNX/gBLK6aOSC/iybK3++37DazZ/9aBMY
	48OTCwITIWXpcUezxhcPd354Z55vEdE/sv9XQjzj905KnugSBqZPFq3PWcaB1UwCTTr8mceb2AmHv
	467FolkOfgaq1CW9+IGyMQfxtKLBd7q6nVRXppP62N5FxOY1Am4rQ2Z3Nbpg1GT8Y7ir7B0uoaC0X
	uY3c5xCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYoHk-0000000CP8D-2xMJ;
	Wed, 02 Dec 2026 17:38:28 +0000
Received: from mail-westus3azlp170100009.outbound.protection.outlook.com ([2a01:111:f403:c107::9] helo=PH7PR06CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYoHf-0000000CP6V-2VE5
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 17:38:26 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iQd052YRbzGFnLNF1DwlZnAh2QK7tZKMgHa+R76UBX2iHBFDHdjZNqrp0KCoyHqXaDBuJef8+n6gj3nsJVp3jy1R1LGrPDD1c4U55MkToRNNmk8o1BDG/r0inbLWabxbwI4fSE+ikvPrEAbQQy5KHOWrIhjzi3huXFZeUDtkyOihfcEayiTP1qiUSWP4JJVR3alP9R9HgSIKOCozY0ni5/O53cZuKPtrr+wpwSTTorDnOxjGwoxfAeJUOJ3UWycsxcipEiuBK8195NIeOa+bFjhKGl76Z2lY6OJamH20siRbZC9M4K26GkRj7NyovvAI0ubrZWjizL1YI1emA0cFdw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2Y+xp4iNd2LOJ3wBq25ALXLTZ2OrdM59SRx6mqpNT+4=;
 b=jZxVgsLN1xBFrmr79Q/8pWCc3ZCBODWCWUsNx0bFDGH23CUByNCDMkbSJkM4n2HUmvDsznxW91Vn6S4oxGAj+zm8LEFFJb/ftEhZdAXvBXZVhrjEb9g/0i7RDpvPU6QGXHwAC2SkKZwOsRrx996n31m9eK5Lh16f6JxnbwD4njMQjR8JF62q5u7R8FLQlxxEVwQ2o0gBXbgirXZRxZhzyQR52dmbpkqJW/jJjG5D5fX9JdyC1fKKEECuDCA3bnLnkC3lRIJutyNHv+x0DGCYPpFtjOPi+Cw4nv1D6eUIc04p19IrilTLLtxkdY0W3O4lfanwCUexttmBITj45ZbsiA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aheadcomputing.com; dmarc=pass action=none
 header.from=aheadcomputing.com; dkim=pass header.d=aheadcomputing.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aheadcomputing.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2Y+xp4iNd2LOJ3wBq25ALXLTZ2OrdM59SRx6mqpNT+4=;
 b=VEYeW7cAhCMNWL8lKs0qQSMeTEFKZACbg3xwJ3wLNqfT1/yYvCS6GbAB421sx3hKcSZdavgIzYgi/wiUVkTQU8emvHEQgdsFAnPoUxMeO8xzB/bZ4OR7QnuW6vfxOh3jx2eaUjZn4ncu7Hc4URmtKjG/ih1ohexutH8ruS5vjFZscoi3XIFozge8Md7TeFrpdUU6D/DkkXBheVz5JbANF4NXbKfBpyVdRxQEj1/9KuplzGH8lqYvX3BjcknHLolNnhNbwMfcwxt8Y1EaVNyvPRLOtExYDwwKyQY9Ry2phSu6GYCVZ9Hq1Xwr3JSxLopyqNj91JPsjpq/j7PqTSJ+WQ==
Received: from MW4PR22MB3048.namprd22.prod.outlook.com (2603:10b6:303:169::11)
 by DS3PR22MB331467.namprd22.prod.outlook.com (2603:10b6:8:43d::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 17:38:14 +0000
Received: from MW4PR22MB3048.namprd22.prod.outlook.com
 ([fe80::a118:97a7:4de3:3d6c]) by MW4PR22MB3048.namprd22.prod.outlook.com
 ([fe80::a118:97a7:4de3:3d6c%4]) with mapi id 15.21.0662.007; Wed, 2 Dec 2026
 17:38:14 +0000
From: Andrzej Mialkowski <andrzej.mialkowski@aheadcomputing.com>
To: Andy Chiu <tchiu@tenstorrent.com>
CC: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Oleg
 Nesterov <oleg@redhat.com>, "linux-riscv@lists.infradead.org"
	<linux-riscv@lists.infradead.org>, "andybnac@gmail.com" <andybnac@gmail.com>,
	daichengrong <daichengrong@iscas.ac.cn>, "gdb@sourceware.org"
	<gdb@sourceware.org>, "dfustini@oss.tenstorrent.com"
	<dfustini@oss.tenstorrent.com>, "greentime.hu@sifive.com"
	<greentime.hu@sifive.com>, Yong-Xuan Wang <yongxuan.wang@sifive.com>,
	Aurelien Jarno <aurelien@aurel32.net>, Anup Patel <anup@brainfault.org>,
	Guobin Zhang <guobin.zhang@intel.com>, Troy Mitchell
	<troy.mitchell@linux.dev>, Deepak Gupta <debug@rivosinc.com>, Sergey
 Matyukevich <geomatsi@gmail.com>, =?iso-8859-1?Q?Bj=F6rn_T=F6pel?=
	<bjorn@kernel.org>
Subject: Re: riscv: vector: vcsr (vxrm/vxsat) across syscalls
Thread-Topic: riscv: vector: vcsr (vxrm/vxsat) across syscalls
Thread-Index: AQHdgoPoe7e2G7RpTkqE3+42abTxOw==
Date: Wed, 2 Dec 2026 17:38:14 +0000
Message-ID: <MW4PR22MB30487108026288F424216C2DE54C2@MW4PR22MB3048.namprd22.prod.outlook.com>
References: <MW4PR22MB30489A40B8E92102F2C9EF17E54D2@MW4PR22MB3048.namprd22.prod.outlook.com>
 <CAP14cnLegvZWX0qXGxZwfE4hY=d9iXLqOT_gH8P54yJS-rL=pw@mail.gmail.com>
In-Reply-To: <CAP14cnLegvZWX0qXGxZwfE4hY=d9iXLqOT_gH8P54yJS-rL=pw@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aheadcomputing.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4PR22MB3048:EE_|DS3PR22MB331467:EE_
x-ms-office365-filtering-correlation-id: 20f6c1f8-8774-43e1-d0a6-08df509b0af8
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|7416014|10070799003|1800799024|366016|23010399003|11063799006|4143699003|55112099003|22082099003|18002099003|56012099006|10067099003|261026121527099003|38070700021;
x-microsoft-antispam-message-info: gRtAtZeWCt0frhqJ0zVTsRqZuP/jwGp/cFH+OBsj+/ziqp9CLtr6KyHWNmOXmukU3Ay1yO5Xdr+gViokSpPcvGy/a+dF7/FgVTs8FK5swmuLNrQNKyI7wM1hkDolEHGhg0osAWgwrf+HTPki/VdvvktNAitYYj0H/f/FzKlVWvlWcHkgadhshp13tx5nx9oJ88KOUZ3NRpPn63rxt1xkAX//5kpnjIVoAcPFlIZOupoRo6UUQ9xGuJUhqoYxZMKGKJX/xo4F0zxy0PDVPxrzxOp9TVlcraBkoEwzP/XimNli6mZB/MK/Aq5xn09gsraLJ1S2smy0DkRvW68uv4u0tY5nxblBXdgHqsbG1ribj9vg4iWEmR5Oh1Fzu7NPPQ78sdPlIZeRq39o/e88il60ZXLAyEWwwrRxFFGkLTCvFgaPUVApeU9Qn2uGF6wfks77W4Zl2002d+X5DDjJSQxpgVt5kZBviSCl93TJay3ydXojC8Jrx0gPHVw/oTTV2Kr1JzfHB81V6oY+0/O8AEMXElTQE6w2URYTyRPMNkO6IOqpOUu4AWX+AMbsuW/21VLRxpC4UnoIx70WqOJFEbz9F1/s91MOC8yYL8kWts3z5zBIIP8FHLxMjSDaSr88R7BmPNChXnC8Jl9qKbkmh2KBWEC0OsQSx1mOTtNB+knSRSrkoC6xtluQOgNYyyy/PW66ewDzGBHENf5qfW1UR9umGA==
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR22MB3048.namprd22.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(10070799003)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(55112099003)(22082099003)(18002099003)(56012099006)(10067099003)(261026121527099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?nDper0Y7ODkVRjM33dyEX7PZuyedDmIxCNzmc0kZLN9kZPJczAXdcyYLFC?=
 =?iso-8859-1?Q?h1qeIzIuvISA2PoekUEw09GkkbrPWpqvJmTLNAv+HKp54uWiJQGCNf3TOw?=
 =?iso-8859-1?Q?Wu4Rt+Rguz1fhmWbL2dznLJbUnvGockeC13vKuNzSKoc6raFEwtOQKpYLF?=
 =?iso-8859-1?Q?2rA786sjD8pF/o5hWaPar3OtY0KGPvXUkbU8WQKkZSWhpHf/XlON1V+gfQ?=
 =?iso-8859-1?Q?dRQtMn5RntLColn1zAMDcMQNdDO/4rAwmt1i5K0fk5bFi0QVwIZclFbwUl?=
 =?iso-8859-1?Q?RQexVYPe/eg4TZTbGUMZA0z4S3mN5+ZTbNu6YHxIJYMZAmSa4crRECKiVc?=
 =?iso-8859-1?Q?jnqwGsXMNqH1ub0dMP8h0SmcirUk2j5CfPbqG+4+Jdg8KeVWigbxe21gvB?=
 =?iso-8859-1?Q?vlDqytvtqIxVmjYn77ZCk0ANmAJAk+f9DBoPt5IFyL0sELga8RSHQO+2GB?=
 =?iso-8859-1?Q?mXPTaTI4Vo4SOnuNfg30dxPwmK/fxSNKmrkOwpYiOjRDeQIGpc2A0E+53D?=
 =?iso-8859-1?Q?QgD14ltt6DydH/cr+CSsu9q5zoqcBsbgYganObwR+BtC4er++ZfSsdFo6v?=
 =?iso-8859-1?Q?BkXnT03TIRlwebY7gQQk8YrxPnzSQpm1hEXcss0Sqg0NaRYSPpjkpdfV/C?=
 =?iso-8859-1?Q?E/LWufaHN0byFXdV+tjQQCnRfuHtuboUj7AFNA90tKwSd6a+xgfAdGqaEE?=
 =?iso-8859-1?Q?y5Y3H9sQNoPHoVlsBitoHvo3FPTwEFNobHP+PoLvasUaDCqVFkkRw5Znkb?=
 =?iso-8859-1?Q?C/OpdGKmBMnr7efVI1eygUhLe0iqrGGE5CoYGpVSsGNKShCxnM8wRMsyj9?=
 =?iso-8859-1?Q?FsNDvKgN3BGLMzmqFDhL24Nvi+W5ww1n93j4zqI3PHsPYTx1epQ+pHf/B1?=
 =?iso-8859-1?Q?+a0OGl8pXMwD2C/W4MEgpZNMKfZyklLcy8xm7RmqdgZZfTSuIeqDLAd2ua?=
 =?iso-8859-1?Q?nmtLQpg/plygjZIOjilajlWb9AWo+7dAM+uSe7QP8qvoP6GBs5hCGkidKT?=
 =?iso-8859-1?Q?jb7BSpDvu1FPjZgpvj5MARj0+rCDx9daUXUMiUIF84WegU7SoXiK0o0SuI?=
 =?iso-8859-1?Q?X71xRwUr5KWY/JMuUxmeChMfhx/dn8K1srNrwn7Ho/ErAYPP8Lj0SugWp0?=
 =?iso-8859-1?Q?DDRHsbnd6bDgprDEu8Vc2BUZ5/nITgdo6Jtn/KDU2jdU6vAmGOJgpQTFU4?=
 =?iso-8859-1?Q?Q/8lWaF+udq7KP70BIbV/xnKdVo9BXTIv/M4GCb38Hkw18PhDmXRXwmTvd?=
 =?iso-8859-1?Q?K6RJ42uHMZ+BLwd5X4xnUisU7cXqIYa1QGouTGBeA7yVH9hCPiWp6PE84U?=
 =?iso-8859-1?Q?SWHmxTLUfdID9HYQVxzMp2UTO8OV7TJOqNH4R4l9EtkWaW2tQ/Qw/wVXHU?=
 =?iso-8859-1?Q?Z7SBrUbByow883EEOjBYl3dvZeW/BnlZ1JiaIPdjn1ByHCk9caekXlqhlj?=
 =?iso-8859-1?Q?4CJOC1I7FaetAu5uQh1hmOdm0UaV2nExz+LvW6dNI8SxIIEIAopetg3iOo?=
 =?iso-8859-1?Q?pbcoJk2bnyUKMCgwWdHH9C3Z3Lw/D+DwhJemb6Lxq6YZ6n/vC7yKco4h+T?=
 =?iso-8859-1?Q?nAt4oumLJrgQ2m+hsSD3gxdnzID/mdurHdsVRs9U+5QUk2/x+RvPYDyUzw?=
 =?iso-8859-1?Q?x9KDj74NpYrIhanIW3u1qE3dzenFHs7QISWJ+lRyW3+66JE3vkHUp6MJQm?=
 =?iso-8859-1?Q?QZWpkbbCRZvV19EjnW/imjXQ7DfXBy3FOFzGWCHbFf4v+4hbCHn46DyK3v?=
 =?iso-8859-1?Q?H0MokRxIeUhvXFPuDldbb3v1PNOhBPG7UDjOhqtMC8hE5XHRb2vh7dCobX?=
 =?iso-8859-1?Q?9jVXDBz/ZTtrtGwmtTGlG8KRrmx30/3+58zM/GsF70OI0ogVUCLFwUdZcu?=
 =?iso-8859-1?Q?xU?=
x-ms-exchange-antispam-messagedata-1: JDTyPf0ImAg4zP6gdXyo+rqLkRN5+xJoUCJuGNosczR//uqy6lz064xY
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: aheadcomputing.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4PR22MB3048.namprd22.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 20f6c1f8-8774-43e1-d0a6-08df509b0af8
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 17:38:14.3830
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53cf747c-7b8f-4d06-8b1e-b22383a3fabf
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: AYXdh4REDOKpqN/FaFEWtDJMVAJztttWVpEMbfkKJMm2v9jvUORoXxAggJG3s21T+g3RkaXBa5tEgbouYluXRRcFJg4AoDT/6zmPf4a2B/GxaXiGJZayPNM55GKYk6rZ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS3PR22MB331467
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_093823_634675_31984361 
X-CRM114-Status: UNSURE (   8.51  )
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andy,

On Tue, Dec 1, 2026 at 2:05 PM Andy Chiu wrote:
> +       if (has_xtheadvector()) {
> +               csr_write(CSR_VXRM, 0);
> +               csr_write(CSR_VXSAT, 0);
> +       } else {
> +               csr_write(CSR_VCSR, 0);
> +       }

Thanks for the quick reply. I ran the regression on RVA23 QEMU.
I'm also happy to see no extra branch in disassembly.
There is a potential issue with the T-Head path. I don't have
hardware but see the comment in __vstate_csr_save() saying:
T-Head cores need FS enabled to access VXRM and VXSAT, entry.S
clears SR_FS. Something like this should be safe:

	if (has_xtheadvector()) {
		unsigned long status = csr_read_set(CSR_STATUS, SR_FS_DIRTY);

		csr_write(CSR_VXRM, 0);
		csr_write(CSR_VXSAT, 0);
		csr_write(CSR_STATUS, status);
	} else {
		csr_write(CSR_VCSR, 0);
	}

Thanks,
Andrzej
_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
