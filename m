Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79EE9606A329
	for <linux-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 08:21:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bYFPFbjk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=lLNgWPBJ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=IMGTecCRM.onmicrosoft.com header.i=@IMGTecCRM.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-IMGTecCRM-onmicrosoft-com header.b=P96XKJ1q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-ID:In-Reply-To:
	References:Message-ID:Date:Subject:CC:To:From:Reply-To:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fphQBS6Fmboawi/iOEPfcjnyOzv+bFJPZ1Yd13Yzolk=; b=bYFPFbjkPlOf2UKPIyM5u7RjKt
	QUk4ewGpjaE2x8aquNpqA+ArBOJfLJQaK151Rk3/m91QTFjoTvdNxwu+drURYsSWpzyEXR9Px6/jc
	E31ucde9EleiBaMiGQTu+EVI+hhP4tvJgkLTYfWvdCAiDtGREONYpDymBbTd+oMNWhEqZJaide6ux
	jdB6aXOUIcPS2EEwSXXq5iSktxTc8kzAkVJ8gKfbMWXDT2QwPy3pPe8+pDD0+MJ1gJcwW09e4QXtT
	5lqh50RQL8AlOQARfg0TLnH/LXAN0XA9l4e5XKkrRGO6R9cMZeV6Sp5pMIMxdiy9tvjn81CUA5dti
	jr9lWHCw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwdh-00000003j5Y-2ili;
	Mon, 30 Nov 2026 08:21:33 +0000
Received: from mx08-00376f01.pphosted.com ([91.207.212.86])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwdd-00000003j4R-3Kt8
	for linux-riscv@lists.infradead.org;
	Mon, 30 Nov 2026 08:21:31 +0000
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
	by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6AU7UOlb2430632;
	Mon, 30 Nov 2026 08:20:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	dk201812; bh=Eff8p6kNp445OpPWStXy02GIz8Ws0iiwlocl+UecMeY=; b=lLN
	gWPBJFQJblO3LeTrJLkh/M+patodCbK/Gg6I6CYZoCMLG4c5hM+SOB1s3Hy1BkOU
	AYQM/5tWJ3In3KtzsmA2PSS/t4TYPkKEthOGCXmBxGZBK1ud0EoCY15Qw0gSttnv
	AGJXAHKAUP7N+k+AnEMDTyLNPiJleLxPWG+Gp0W5P31WbD6rHrhUt6zp/cyR8/Cc
	l5oxMygi6dG9N5IZGZ6bzoNnMMMy2PC748cdPmuTJmA6AVyvMss2UApnqFhQc2UO
	kyWrXefzYwB+jb+rpxexHwbuEpNkG44SbWu/0pVqkWTYd0io8pKqiwai+rc7zUvf
	VqZdBS9LTFBtTBqPMzw==
Received: from lo2p265cu024.outbound.protection.outlook.com (mail-uksouthazon11021133.outbound.protection.outlook.com [52.101.95.133])
	by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4j7p3us6qa-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT key_exchange=secp256r1);
	Mon, 30 Nov 2026 08:20:48 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JH8qfhoCDjwXpMhNAS0WXsmipkqo3IA0v/f9lCTS4aZYaXShVv5uy7Auzdit1TsVoMYIpnEaO/1CP3BQnLdhwOjn28ADW6M2VqmZVNvIxy1L5gXE6kNTb6R5TSmWoArYFSxqA560/zD6XZZRBWf38ciyzR98/vjcDaYSkVKGMHKYqjuH5gi+W0XrtYrkh4srlTGfX86oEJIgUmTOLj9et+g+i2u9gEQvRZXJXObjjltvoA0KCX+jTjWvRUZQZNhjOYEOGSePGO55gcLUUVGwH3jOKdwDR1oHXIsVEJKzN+7W05kLwFUF3IuWYK+UReJg5NNymjP77CkTHKRwboAMCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Eff8p6kNp445OpPWStXy02GIz8Ws0iiwlocl+UecMeY=;
 b=qOVZbFWKqvPdY9wGSx7YyjgwicTsQ5TCFjRnPrANZ2q5KAHtYLEo0RZfk/pk4UR5T+Bgr5JYHtlBAzkzaDHCGLg1VqP4FG2dg5KKGtPUkbo6OaWozl5frHpzszQRsy7rq1K4Yd4JZJnK+an/cheOZmFloddOhV3P5aMtW1AVCrSmn88XOguOL+qTBEVyvQkFfpDCZwHonM4vwLTFuKhZWkscU5vcsb/vawbvdA6FQGX0MCfi/BSNb7k9flScQ0FR/TfMwrqme0dCrAPVvTfvMHPg5q41hJdf8PxfL4TdAc12VQc8m/8d6aQEwrItUS9JUAvQ3QYQGq06qsphre31ew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=imgtec.com; dmarc=pass action=none header.from=imgtec.com;
 dkim=pass header.d=imgtec.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=IMGTecCRM.onmicrosoft.com; s=selector2-IMGTecCRM-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Eff8p6kNp445OpPWStXy02GIz8Ws0iiwlocl+UecMeY=;
 b=P96XKJ1qBZ2g9Un+mVpZZk1FfMBvmPEV2ENdKjLhtDEW/8oWpuUPtNI3FJUrcoIEwL0mf+3JV3LAG+Blr8e2/2tX+2t+BboaugERoBtQf3GUiUcASmfCmEpbcuOM3FUUzJlngB+EUZidehPiHHVpRfsvpqQ6iJrfmKlt3FPt/W8=
Received: from LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:4b5::14)
 by CWXP265MB2727.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:ac::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 08:20:45 +0000
Received: from LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM
 ([fe80::6b99:94f7:a14f:a722]) by LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM
 ([fe80::6b99:94f7:a14f:a722%4]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 08:20:45 +0000
From: Brajesh Gupta <Brajesh.Gupta@imgtec.com>
To: Luigi Santivetti <Luigi.Santivetti@imgtec.com>,
        "aou@eecs.berkeley.edu"
	<aou@eecs.berkeley.edu>,
        "tzimmermann@suse.de" <tzimmermann@suse.de>,
        "simona@ffwll.ch" <simona@ffwll.ch>,
        "dlan@kernel.org" <dlan@kernel.org>,
        "troy.mitchell@linux.spacemit.com" <troy.mitchell@linux.spacemit.com>,
        "liangbaihui@linux.spacemit.com" <liangbaihui@linux.spacemit.com>,
        "airlied@gmail.com" <airlied@gmail.com>,
        Alessio Belle
	<Alessio.Belle@imgtec.com>,
        "alex@ghiti.fr" <alex@ghiti.fr>,
        "maarten.lankhorst@linux.intel.com" <maarten.lankhorst@linux.intel.com>,
        "pjw@kernel.org" <pjw@kernel.org>,
        "mripard@kernel.org" <mripard@kernel.org>,
        "palmer@dabbelt.com" <palmer@dabbelt.com>
CC: "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
        "linux-riscv@lists.infradead.org" <linux-riscv@lists.infradead.org>,
        "gye976@gmail.com" <gye976@gmail.com>,
        "imagination@lists.freedesktop.org"
	<imagination@lists.freedesktop.org>,
        "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>,
        "spacemit@lists.linux.dev"
	<spacemit@lists.linux.dev>
Subject: Re: [PATCH v3] drm/imagination: re-check firmware idle state before
 runtime suspend
Thread-Topic: [PATCH v3] drm/imagination: re-check firmware idle state before
 runtime suspend
Thread-Index: AQHdfk4VihR+NZLITkCoA2xp/xJ1+7dGSsQA
Date: Mon, 30 Nov 2026 08:20:45 +0000
Message-ID: <d16e334b07ae9a1ee986767ed36f20e681e84382.camel@imgtec.com>
References: <20261127-img-pm-autosuspend-v3-1-3a65ee22d9b2@linux.spacemit.com>
In-Reply-To: <20261127-img-pm-autosuspend-v3-1-3a65ee22d9b2@linux.spacemit.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=imgtec.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LOCP265MB8661:EE_|CWXP265MB2727:EE_
x-ms-office365-filtering-correlation-id: 5b039117-f846-42c7-0628-08df4ebad4d9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|7416014|366016|23010399003|1800799024|6133799003|261009223027099003|261009221727099003|261009221227099003|261009220027099003|261009223327099003|18002099003|22082099003|3023799007|921020|10067099003|56012099006|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261022115727099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|38070700021;
x-microsoft-antispam-message-info: F37K78gMabovJ0szHQIxlfr2ppUbYQ3Esuhb1uhltFh3I2kgfZocbfg4hCO1xxq871JqyBu5pXoSm6Rw6cY53EJZpD/z2ReBEM2p7eBO+1nVfOU2KDOpMPZuj7/nxf5wFCnjEamC1Cg8XBtaXUJPXEUZntL3J4gNhiJ2oMRpEM+u4svWNXypmDa3E49qlH3IXWNB/qt0MBrcVry3ZR1IBSvnAPYMUDiJHpHuDG0v8pqrBkoqrITKcJpy4L2XMlRn4tZ1Du4e4B2BgJs99zppftm0dI3Avk2GUp1voiGcqjPo1eAqNQ2h9nue/hIxW/WV/DMwKeOSTYeFU3o9J4opHPFnGYvOc4jrN89ULX5eT6yTUEwK2R648MC3al4f4jRfaVizURSQB2lHFgTLkF9MshrIcQEc6AKdqOR+GQQAznUP85FZ0384rrDEukLRhapbZ4h8uq+28AofBitogG5NA64AliObnRCY1yStnZeYVmMMzkvUiy15x0fPJ0eqxFmM3A6VzbKETJUgtiGjvoXDz4w7BUhvu7l/abHcR/wffJMGcLNqoKoFFdFhCepsaUTjIQJiGcsaPFJz1vXy4JuC72adRrROcLwRYz8fxpRVIQyZVoPO2iYYjtWeimg7wqO8z/rQFs8wEMOdqDbXyat0YQvfPjIEuaMSlFpMhHebsjDzukmjvnKjKtmQDphbjnw/
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(23010399003)(1800799024)(6133799003)(261009223027099003)(261009221727099003)(261009221227099003)(261009220027099003)(261009223327099003)(18002099003)(22082099003)(3023799007)(921020)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022115727099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?VlRnMjJUVm12NUpVdHU5MnkzNmpGdFJLRTh5VFY1Y2ozWTQxdGZ5dlhsY0hr?=
 =?utf-8?B?d3h2aG5UVTFmSlNQR2pmSXJ2WXhVQUZvanBiMlBQaDNUUkZnSlhLZmpXeDJX?=
 =?utf-8?B?LzU2ZGtHSElFNXVNcTJZMlRUc0dKbWsveFFLdlNzQTlZUVBsN2lTb1REdEd3?=
 =?utf-8?B?VmxsdlBlVlA4akFxUkZFWHJhejlCTnI5cUl1eU00c2d4WkZEVXdzaDJCazRU?=
 =?utf-8?B?VW9nRzkrbWRobmpjQVdJaHFqM1ljWVNlOTVlRWM3aXU0OVlHYndscDRaaXVm?=
 =?utf-8?B?aHExaDI0RHBBbHNvbXY3U0crWTJWVXRGcDNxSVVIOEYvOGl4enBlc01Temk3?=
 =?utf-8?B?Mk53YUU4MFM0VEpmSmVkMzVXSW8yb3p2amtKYkZ2WWpSUUI1KzJValJOckRk?=
 =?utf-8?B?b3N1b2svdSt6ZithdzJ3RTlXenk3MnZZMldlN01XL2VpZW95d0VYU25sbmEw?=
 =?utf-8?B?UFNaczlROExRQUdNWjNBQS9qa2xwZHdldi9peHMwSmNmMVdUQThIVnJoaFhu?=
 =?utf-8?B?L0JrTEVlVzlGRzNJUWtnTGd2bjloa1hWTVA5akVFU2dCRHFjSTdNVWlXM1N1?=
 =?utf-8?B?Z3cwYWp1NUhQdnR1MUR6c0l3MEZpNFZpb2N6WFZmZVFlMm9yWUx2S3FSWVk3?=
 =?utf-8?B?Zk1ENllOMC9xRG02SU5Rb1RZNFQxTzlQQXI4L2VrQmZlR1IxYUxBZXI4cnRY?=
 =?utf-8?B?VmZNMUVZQmlxTTVBWHk5dmxrTUVmdGtodWJDWkNLZkw3T2FYb0VjdjE5NzNS?=
 =?utf-8?B?RTlXWmpBQWtNQmdBY29EOWY0ODY4QUNoRkpNMmcyVzVTU3p0b2hDalFvTnFs?=
 =?utf-8?B?MGFVZFNDayt5TENmS202Q3M1c2IyalFIbVovOUIzUmx3a0NnR3pVdnNaSzhB?=
 =?utf-8?B?NVFwT3pzSDdhWjV4YmtnK04rTnMrSFBHUDdyd2FsVTMzcy8yZnQ2VkcyUDFw?=
 =?utf-8?B?SFd5QnZOOWwxSUJmeFhKUHd3eWtOb0hML2IvL2hIRXIvdUFRY0Z5eE1vL1pF?=
 =?utf-8?B?dlp4ek9TK2dYQlUvNmE2dFlpaTliRW5NMElVVDFoc3llVXlvVnBIQ1owQ1dx?=
 =?utf-8?B?YnIyOGlJL1d5cTV6ejUvM1p0ekt1Yk1mQjZSa3hYSERpMnRmRnF0KzFGWkdU?=
 =?utf-8?B?WjZic3lpakY3clRnWXExL1JYV3k1RmthTHkrOTkzS2ZzTlRxYkpLOWo5ZWJ3?=
 =?utf-8?B?UHptZnFNWEFjS0UrN1FEM0lTYStSRXNmOW1hUFpWWEt6bDl5SnhnYkdLL29Q?=
 =?utf-8?B?UlhDWUZwS28zNStQd0dSYnNVa3ovZVlqV1liLzd5bDk5VDRyR0xZRU91akRv?=
 =?utf-8?B?a04wNDZVVVF5d2M3TXZUNDl6REJKeHBKdFoxMXY3VERMYkN6cVVzT2o1S2lk?=
 =?utf-8?B?dDA5TDczRUtXUXg3aHlyUkFLbk9CcExqbUhMV25zSTNqSnYxaWE0ZmNRZkhq?=
 =?utf-8?B?dUtvTzZCbkhQQngwRUhmc0xrSURSN2xLV1lLK0Fwd2RGQ0dpZ1ZuU0libmFT?=
 =?utf-8?B?cTYvU2IvMm5KdC9aYVdNdFN1NlIrdHFxbEtHZGdTcnFQWEZZMDdyd2RyeDky?=
 =?utf-8?B?VnBUWVJ2d0JrLzEvQWdCMzFwQVNyTy83ZHpid3Y3NExZT1N5VlFERGhyUy8v?=
 =?utf-8?B?R1JWcmxIbTkrVFlVYk1DblEyOUxCbG1Zc0JxMUdZNld2Z3ZHK3M1WTNzajFj?=
 =?utf-8?B?VlRJZ01ZZ0VHWHlvVUpBNllTMWlnblhTNEYwTGhJNXNQa1VBb1FnWFVFR2d4?=
 =?utf-8?B?aXhWQVFlczVydzdCQ05mbG96SDlVN2duRVFPd3Y5MEpnUDIvYzFlb3lqdFk4?=
 =?utf-8?B?S3ExVGF4N2wzVUM1YlBnQ2owRytSdEg5YVVqS1NFSlF5SmZ6ZkZYWXNEMktN?=
 =?utf-8?B?SDRzR09RM0gzcE0wSWk0RFFlNmh0SWp3U3RRclp0Q0pmMXZXZDh1YlE0Z3NK?=
 =?utf-8?B?c0pYTVlGTGZBMGVxdGxYSzRnTGw0Q0kveFJZQXh5emFVa0dVOHZrMGpsTjM3?=
 =?utf-8?B?KzJocXZCZ3pVZmlydXZuL3FxWlVwTHhxVkNxcnZjakp0dGh1UXF0dzJrZnZG?=
 =?utf-8?B?NmkzekdxNUhPYlpkVmp1NTIyWnZFY3o3QXp3eEo2Q2E0N1BvSU5nRkdJSFBU?=
 =?utf-8?B?NjJmOGlMRXM0THYrc216VG90ZXFKNzhwZk1FZUFjWFhSWGxGcW0xM1pIajVR?=
 =?utf-8?B?a3VjbWlLVUdNY3ZTaGIzY1Z2WlhQMjdaTC92QklOZm5XbDRJUERFa0MyaXZv?=
 =?utf-8?B?ZjdEQTBWaFJGbEp5QUNCSWY0NHZic0gycmZBbS8xK1dCdzB4bHdjeStOd2lB?=
 =?utf-8?B?Q1IyOXBtcVRDTTNkalRTN21zZDMweUVaSFpkdHl6UXkvV29tTXpNWGY1Zm95?=
 =?utf-8?Q?CrPvKlNgHVmeXvB0=3D?=
Content-ID: <9DB173524F5F1F428C33672DFD486088@GBRP265.PROD.OUTLOOK.COM>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: YKYqWh1XKs/2fDTh8b5nDkWenfEaOwdTXGY6tATQqScHzn4oWEzn/axw4EYJg6Y3iGLEqqaLBjaV4pxMdNlwlIn33nZrZkwqSrs7nNlqWTLn5RRETuLp5BXxEYXhgZpVP/ANPXuX9uPCaFgTKeSin79uCBBbgNwYlo92qUoz6lkCfGUung61nwjk77P3PCt1JIeLwUw6w1H8774a9zr0Hfc8K6mEy/ZKEfn7oTSxxGWas/XbSkxPbtOafZzMivKO1dS56x8WIVDm9V8SKDU6AvXipoy/GFrF7M88WIK0WxdrSyZdlULwA18hIHv9X6KDgKq5twJX01/v/iWkzBIFBA==
X-OriginatorOrg: imgtec.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 5b039117-f846-42c7-0628-08df4ebad4d9
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 08:20:45.1705
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0d5fd8bb-e8c2-4e0a-8dd5-2c264f7140fe
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: edPe+g965UqoD3se0lNm9seulC9DmqfSkro8uAZE7su3ZXRb4CjadzTpXxtH+n/3qivbyiKgx0YEGS8oG1uoLaUrkTOV5FpFDVDfV4c+anw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CWXP265MB2727
X-Proofpoint-ORIG-GUID: 18Li33DOICWE-ExcZFAaXU66akV1FEZp
X-Authority-Analysis: v=2.4 cv=HItWhYtv c=1 sm=1 tr=0 ts=6b0d31e0 cx=c_pps
 a=bKiAksUUuG6HAO+OrEcI0A==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=NgoYpvdbvlAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22 a=bC-a23v3AAAA:8
 a=lv0vYI88AAAA:8 a=vIZAVnubVBp_GRlqFsUA:9 a=QEXdDO2ut3YA:10
 a=FO4_E8m0qiDe52t0p3_H:22 a=9qqun4PRrEabIEPCFt1_:22
X-Proofpoint-GUID: 18Li33DOICWE-ExcZFAaXU66akV1FEZp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMyBTYWx0ZWRfX1KWAUg1nG8bz
 MMmE7Ko1D/kpUvsWsRUYcxMpM+8YWKwFDB2PjI2rP0Xrw5cjwH5JjTkDoghFS6Q7fEZsDw+azvQ
 sjws8HhkNPNaeqoqWSLevC4IgvhoZv5k2ZPm9G/tWMUR5Cxu0Tcf1ZQuoGPWr6CjIy2y44spxIl
 XcMvzn/oaizJQVr55zTPwAK/Usnni5brLVBPaF0gb/dD0afUl9QcSlAsqbIwmbOBkvBrPrZiIhi
 F325AIX8OTPmGHRYn/Ls2SVTvyHZ77WcEH/g+r3wb173g7cj8R4If5I6GzJytI6g55SV1ruYBj6
 gd0PTmIyKc/zXSc/IsY7npjtVYiqAn7g3qUVLoxJewQLUo4Gy+tnCd5vvrKHQZFDY8RFThZBSCp
 Vw+b7vZibZH1g1vg6WMugK/ROwSchfLBIOR6d9ClORT5Yd1KWsnotg8ZOvcOD1spfvDjEfDWjf5
 A1Fb9VY0ht0MKkx2ocA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMyBTYWx0ZWRfX0n1h7CluG16H
 LsSGK8Dz6JGxVRxlXp1UyiTZOmG9fNvRmCV6S1qgf2ETCCD8/osqzoa9cjfkx4kg1JLswRoX1QI
 X2Ys1uqOdC8IqjuYVcT34yPotYGo8jc=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_002130_123787_60E8CE75 
X-CRM114-Status: GOOD (  17.25  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 2026-11-27 at 11:39 +0800, Baihui Liang wrote:
Hi Baihui,
> pvr_power_device_idle() rejects runtime suspend while the firmware
> hasn't reached ROGUE_FWIF_POW_IDLE. The PM core doesn't reschedule
> idle notification after rejection, so no further pm_runtime_put()
> arrives on an idle GPU and the device stays powered indefinitely.
> 
> Move the idle check into pvr_power_device_suspend() and return -EBUSY
> after pm_runtime_mark_last_busy() so the PM core reschedules the
> autosuspend timer and retries until the firmware is idle.
> 
> Factor the power-off sequence into a helper and call it from the
> removal path with runtime PM disabled, bypassing the idle check.
> Power off before destroying the job and free-list ID arrays, since
> the IRQ handler can still process firmware commands during shutdown
> and look up free-list IDs.
> 
> Signed-off-by: Baihui Liang <liangbaihui@linux.spacemit.com>
> ---
> Changes in v3:
> - Factor the shared power-off sequence out of the runtime suspend callback.
> - On driver removal, disable runtime PM and bypass the firmware idle check.
>   Power off the GPU before destroying the job and free-list ID arrays.
> - Link to v2: https://patch.msgid.link/20261111-img-pm-autosuspend-v2-1-427689f6f2f9@linux.spacemit.com
> 
> Changes in v2:
> - Move the pvr_power_is_idle() check into pvr_power_device_suspend()
>   and return -EBUSY after pm_runtime_mark_last_busy().
> - Drop pvr_power_device_idle() and pass NULL in RUNTIME_PM_OPS().
> - Link to v1: https://patch.msgid.link/20261029-img-pm-autosuspend-v1-1-26851840a34e@linux.spacemit.com
> ---
>  drivers/gpu/drm/imagination/pvr_drv.c   |  9 ++++-
>  drivers/gpu/drm/imagination/pvr_power.c | 72 +++++++++++++++++++++++++--------
>  drivers/gpu/drm/imagination/pvr_power.h |  2 +-
>  3 files changed, 63 insertions(+), 20 deletions(-)
> 
> diff --git a/drivers/gpu/drm/imagination/pvr_drv.c b/drivers/gpu/drm/imagination/pvr_drv.c
> index 5c965ef0274..bf70cd5c6df 100644
> --- a/drivers/gpu/drm/imagination/pvr_drv.c
> +++ b/drivers/gpu/drm/imagination/pvr_drv.c
> @@ -1469,19 +1469,24 @@ static void pvr_remove(struct platform_device *plat_dev)
>  	struct drm_device *drm_dev = platform_get_drvdata(plat_dev);
>  	struct pvr_device *pvr_dev = to_pvr_device(drm_dev);
>  
> +	pm_runtime_disable(drm_dev->dev);
> +
>  	WARN_ON(!xa_empty(&pvr_dev->job_ids));
>  	WARN_ON(!xa_empty(&pvr_dev->free_list_ids));
>  
> +	pvr_power_device_shutdown(pvr_dev);
> +
We could potentially drop the interface pvr_power_device_shutdown by rearranging
code as follows (please check my other comments first for this one):

pm_runtime_disable(drm_dev->dev);

if (!pm_runtime_status_suspended(dev)) {
	int err = pvr_power_device_off(pvr_dev);
	if (!err)
		pm_runtime_set_suspended(dev);
	else
		drm_err(drm_dev, "Failed to power the device off (%d)\n", err);
}
pm_runtime_enable(drm_dev->dev);

Please add following comment from the description to the code as well.
"Power off before destroying the job and free-list ID arrays, since
the IRQ handler can still process firmware commands during shutdown
and look up free-list IDs."

>  	xa_destroy(&pvr_dev->job_ids);
>  	xa_destroy(&pvr_dev->free_list_ids);
>  
> -	pm_runtime_suspend(drm_dev->dev);
>  	pvr_device_fini(pvr_dev);
>  	drm_dev_unplug(drm_dev);
>  	pvr_watchdog_fini(pvr_dev);
>  	pvr_queue_device_fini(pvr_dev);
>  	pvr_context_device_fini(pvr_dev);
>  	pvr_power_domains_fini(pvr_dev);
> +
> +	pm_runtime_enable(drm_dev->dev);
>  }
>  
>  static const struct pvr_device_data pvr_device_data_manual = {
> @@ -1516,7 +1521,7 @@ static const struct of_device_id dt_match[] = {
>  MODULE_DEVICE_TABLE(of, dt_match);
>  
>  static const struct dev_pm_ops pvr_pm_ops = {
> -	RUNTIME_PM_OPS(pvr_power_device_suspend, pvr_power_device_resume, pvr_power_device_idle)
> +	RUNTIME_PM_OPS(pvr_power_device_suspend, pvr_power_device_resume, NULL)
>  };
>  
>  static struct platform_driver pvr_driver = {
> diff --git a/drivers/gpu/drm/imagination/pvr_power.c b/drivers/gpu/drm/imagination/pvr_power.c
> index eb4b6ecdf4f..a0537a888d8 100644
> --- a/drivers/gpu/drm/imagination/pvr_power.c
> +++ b/drivers/gpu/drm/imagination/pvr_power.c
> @@ -366,6 +366,50 @@ const struct pvr_power_sequence_ops pvr_power_sequence_ops_pwrseq = {
>  	.power_off = pvr_power_off_sequence_pwrseq,
>  };
>  
> +static int
> +pvr_power_device_off(struct pvr_device *pvr_dev)
> +{
> +	int err;
> +
> +	/* Caller must hold a drm_dev_enter() reference. */
> +	if (READ_ONCE(pvr_dev->fw_dev.initialised)) {
> +		err = pvr_power_fw_disable(pvr_dev, false, true);
> +		if (err)
> +			return err;
> +	}
> +
> +	return pvr_dev->device_data->pwr_ops->power_off(pvr_dev);
> +}
> +
> +/* Power the device off on driver removal, skipping the idle check done by
> + * pvr_power_device_suspend() as the device won't be resumed. Runtime PM must be
> + * disabled by the caller.
> + */
> +void
> +pvr_power_device_shutdown(struct pvr_device *pvr_dev)
> +{
> +	struct drm_device *drm_dev = from_pvr_device(pvr_dev);
> +	struct device *dev = drm_dev->dev;
> +	int idx;
> +	int err;
> +
> +	if (pm_runtime_status_suspended(dev))
> +		return;
> +
> +	if (!drm_dev_enter(drm_dev, &idx)) {
> +		drm_err(drm_dev, "Device is unplugged, cannot power it off\n");
> +		return;
> +	}
> +
> +	err = pvr_power_device_off(pvr_dev);
> +	drm_dev_exit(idx);
> +	if (!err)
> +		err = pm_runtime_set_suspended(dev);
> +
> +	if (err)
Change to 'else' part of the if condition.

> +		drm_err(drm_dev, "Failed to power the device off (%d)\n", err);
> +}
> +
>  int
>  pvr_power_device_suspend(struct device *dev)
>  {
> @@ -378,15 +422,19 @@ pvr_power_device_suspend(struct device *dev)
>  	if (!drm_dev_enter(drm_dev, &idx))
>  		return -EIO;
>  
> -	if (READ_ONCE(pvr_dev->fw_dev.initialised)) {
> -		err = pvr_power_fw_disable(pvr_dev, false, true);
> -		if (err)
> -			goto err_drm_dev_exit;
> -	}
> +	if (READ_ONCE(pvr_dev->fw_dev.initialised) && !pvr_power_is_idle(pvr_dev)) {
Check for READ_ONCE(pvr_dev->fw_dev.initialised) can be dropped from the
condition.

> +		/*
> +		 * The firmware has not drained the GPU yet. Refresh last_busy so
> +		 * the PM core reschedules the autosuspend and retries this callback
> +		 * until the firmware becomes idle.
> +		 */
> +		pm_runtime_mark_last_busy(dev);
> +		drm_dev_exit(idx);
>  
> -	err = pvr_dev->device_data->pwr_ops->power_off(pvr_dev);
> +		return -EBUSY;
> +	}
>  
> -err_drm_dev_exit:
> +	err = pvr_power_device_off(pvr_dev);
drm_dev_enter and drm_dev_exit can be moved under the interface
pvr_power_device_off to simplify pvr_power_device_suspend interface.

>  	drm_dev_exit(idx);
>  
>  	return err;
> @@ -427,16 +475,6 @@ pvr_power_device_resume(struct device *dev)
>  	return err;
>  }
>  
> -int
> -pvr_power_device_idle(struct device *dev)
> -{
> -	struct platform_device *plat_dev = to_platform_device(dev);
> -	struct drm_device *drm_dev = platform_get_drvdata(plat_dev);
> -	struct pvr_device *pvr_dev = to_pvr_device(drm_dev);
> -
> -	return pvr_power_is_idle(pvr_dev) ? 0 : -EBUSY;
> -}
> -
>  static int
>  pvr_power_clear_error(struct pvr_device *pvr_dev)
>  {
> diff --git a/drivers/gpu/drm/imagination/pvr_power.h b/drivers/gpu/drm/imagination/pvr_power.h
> index c34252bda07..dde765f18ce 100644
> --- a/drivers/gpu/drm/imagination/pvr_power.h
> +++ b/drivers/gpu/drm/imagination/pvr_power.h
> @@ -16,9 +16,9 @@ void pvr_device_lost(struct pvr_device *pvr_dev);
>  
>  bool pvr_power_is_idle(struct pvr_device *pvr_dev);
>  
> +void pvr_power_device_shutdown(struct pvr_device *pvr_dev);
>  int pvr_power_device_suspend(struct device *dev);
>  int pvr_power_device_resume(struct device *dev);
> -int pvr_power_device_idle(struct device *dev);
>  
>  int pvr_power_reset(struct pvr_device *pvr_dev, bool hard_reset);
>  
> 
> ---
> base-commit: 067c5c24cef23d913b67eaaf71ae67e7169a6620
> change-id: 20261029-img-pm-autosuspend-7772d83416f7
> 
> Best regards,
> --  
> Baihui Liang <liangbaihui@linux.spacemit.com>
> 

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
