Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 127AB606A33A
	for <linux-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 09:14:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MCIO8dXd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=owGNKOjt;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=IMGTecCRM.onmicrosoft.com header.i=@IMGTecCRM.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-IMGTecCRM-onmicrosoft-com header.b=kzms/7KV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-ID:In-Reply-To:
	References:Message-ID:Date:Subject:CC:To:From:Reply-To:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hzGeX3Jl00qwW0oqNGWSkU40SI0wxO4cdFvSWbYfOYo=; b=MCIO8dXdloVsHvUeqqrQJPZ+Bx
	thTN9YOtSvsqfqDeyqJCv3MHnQhbiSoF7BNCsLfm/sZCfSNz+l1iqC3m3gBA0RQmwIjWmDKiRwKhh
	MPnyxFwK7Acr5qbbF2C7WomWjax8IZ00DSjeJq0iS2snTo7NcZwX3US/rrq0x4ckNyFfPDJSzN1te
	npxIEnMb4Gr+qvsx44dESxDC8RuP5nQSKSPe8MDHLYGoxrwXhj1Tj/wjgS+hGgKyQRuCAIyyFCd12
	x0hkXh8ZVUqbBkAxU3n3DBMLF394gInz2hrA4KbmHLR9UQokgu1nDsQFW3ATry3kRjY6It6fh++go
	5mkjgvAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZSp-00000007YRK-2djM;
	Mon, 21 Dec 2026 09:13:51 +0000
Received: from mx08-00376f01.pphosted.com ([91.207.212.86])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZSm-00000007YQb-04gQ
	for linux-riscv@lists.infradead.org;
	Mon, 21 Dec 2026 09:13:50 +0000
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
	by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6BL7bIdu3379682;
	Mon, 21 Dec 2026 09:13:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	dk201812; bh=hJx4UThu56ndM5m6G0TaHi5Nda9nQFDK4FdEYuqoB3U=; b=owG
	NKOjts2WxYcCoVQNHSlUUoqr4Lqn+7nKNzxLfdWYW0/kVt0lgQV8rWNQWZUmpDxG
	he/3J1okuA7QnwpN7UKA3BjC8qImObEi2wDF2zLm4y7Kk5ULnqHPYEBaO1Q111yv
	p3z+6sXVaQ87v1kbwkyCWwDn9vdG7UZhyzuy2UDpGMOARoNgI5Sin0lbODvHNkai
	F9FQmwTxQj6kVsMGz0wdYPwLEvtlfVNwCJfiuYe9rp6XL6GDMPY8iPzDzWvaFZj0
	Vw0nMbtV37fK1P6D9KcOujq6NbFFzlIfSQ3S88hKBcAXeW3P8YkUK8wWp1MaBXdp
	ItOYct/zjhM9w+epk0A==
Received: from cwxp265cu009.outbound.protection.outlook.com (mail-ukwestazon11021078.outbound.protection.outlook.com [52.101.100.78])
	by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4jnh2wh6rp-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT key_exchange=secp256r1);
	Mon, 21 Dec 2026 09:13:13 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oKV3PZc+xj5ZS60MpeF/zEr6+bKlfPDL0+UtSwQgQvZpR+jrf3Hv9nzkByzq3dnh5k/6VmI3MAeHTDgGt/p21L420n+ezgioaNophblAPXVh95n8MVV1aoRybbFHXA3CTHsvs7YRayh58+5f5RDj0sZ/wNcBbGOhFzNSB0J+FPbaGIS3m4ZcEyE888tJfze2hNn3kUH2BAr6vbN6yAdj2nvpF7rqy+YHLlzd0khO7ft3Hb4vQZVaneGH2PAvjh/0K+ugJ05ONC4JyQBQ+cXnSm5zjMb/KsfiuOeIdVPsJDa8Bb4pIwE5VB5ZLTFfwV0/uQm67EC7FZcfZPYMZOC2mw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hJx4UThu56ndM5m6G0TaHi5Nda9nQFDK4FdEYuqoB3U=;
 b=iMh+eUo171tBURcwDdEFjr+SvPMbOKeNuwwyS17UtqI/v/6pAC22AAx8cf1M51vlrHEWJHoQ+ZGOZ0kP3faIuH6tYVtJMpMx00Bg4lVV83QNxOvOJyMG/cDEjWEQtkjE9KgonrLEjD+8BkjTOh7ljavRPDLIH42jbw7BvTdkI3ctooWYf6SvI55a4W4tKoTsunvQU+8UfMxJu1RlJbXKjxIXRudIbBHZPtjUBpDVpgN18RthuAF3/uKLTaTHGT4QOVP86wsx2W3IT0/ztFsWfMJokaGrgLTJqTAz5sqj6CISmvtYqfEbWQTq1M6TST+SJ9ECNu9HKdxq+BGvz2uwZA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=imgtec.com; dmarc=pass action=none header.from=imgtec.com;
 dkim=pass header.d=imgtec.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=IMGTecCRM.onmicrosoft.com; s=selector2-IMGTecCRM-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hJx4UThu56ndM5m6G0TaHi5Nda9nQFDK4FdEYuqoB3U=;
 b=kzms/7KVlT0+vJCxMzcdO0dkkCdq7lMQyfAGw8HY2LP76xo/Ux4wBWauCzzhCWroD/v7O3TZOGu/kzgn/l2UAfNjPuWX6H0rmaUz2oefLi1POGiJ+KQfOPFeNriO4eyVR45MvHZMksveKMlkhnzSgtDTT9P2s7QGxg1FvobCEJY=
Received: from LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:4b5::14)
 by CWXP265MB2181.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:85::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.11; Mon, 21 Dec
 2026 09:13:09 +0000
Received: from LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM
 ([fe80::6b99:94f7:a14f:a722]) by LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM
 ([fe80::6b99:94f7:a14f:a722%4]) with mapi id 15.21.0755.012; Mon, 21 Dec 2026
 09:13:08 +0000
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
Subject: Re: [PATCH v8 0/6] drm/imagination: Commonize firmware segment
 loading
Thread-Topic: [PATCH v8 0/6] drm/imagination: Commonize firmware segment
 loading
Thread-Index: AQHdkSt+5iJDv5nSNkqpHyagHmEKDA==
Date: Mon, 21 Dec 2026 09:13:08 +0000
Message-ID: <889b3279045190b03bd261fd96d3e5dbccf47325.camel@imgtec.com>
References: <20261218-b4-commonize-fw-segment-loading-v8-0-bbb8791b2dfb@imgtec.com>
In-Reply-To: <20261218-b4-commonize-fw-segment-loading-v8-0-bbb8791b2dfb@imgtec.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=imgtec.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LOCP265MB8661:EE_|CWXP265MB2181:EE_
x-ms-office365-filtering-correlation-id: b63cd36e-0bf3-4923-6610-08df5f42a151
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|22082099003|18002099003|921020|38070700021|10067099003|261021123027099003|261022075727099003|261021121427099003|261009223027099003|261022115727099003|261102123227099003|56012099006;
x-microsoft-antispam-message-info: Q1r0+D7+TxOV0y3aDypHMYUvG/R1ZarAPhFHj1l8kuGh88HWeqn8Q7Vv1chpC1xwgDeo2X+kAqIme199oVbBQyjAwLufgKTdCjLGhUYL9eGNGSDzIB2NEdnueik9Eomh/uaVIqucgqJ4zkFYP1mnyKENfDsq9/D9ZaDHfhloZ8OwsAH5L/TY0Lv9IldJ6evzarW/1TRUycPCdt/Wdg5OcCHKb9AYA6Db8rJaoVLxkVDw0KXlHBLMUQ9vg2cdQ3SVBT63uPXyFWQotW5npS1oQEQmDd1zUHQN3MnhB7KG9B6eS25JlXRltC/S+BfdOqzcLcLo6CmNkvaqJaL//Uux0MDvpr/ZNXVSjxnIb+4df5ImvTz+1FndiV6yuIi15etRsoNcCWX/XsnjlckoAetJ09YlMzT4hitBpEO/kCmZ9Y3oTSAFwBy0J239LegnwykvT0e7g1OSO9BgINX1/zep2ByC9i9d4zEzRAHR7qg9+DXbwn4SOk6XaFkSZ+fVBmFoI+Mt9/wDiVLwU2TGqS619Az+UjEGmmaZTDLgeSm6uUS4z9xz5Hl+CO/4r8fznj6vw14qq61zeiM9/Vn+fPcFbow6kNIAyvBGfew01THIfDJ8/UQrXHqok3BCZckPpeLxHPbLs7YMlmE72bRg9pMXo40TNAqimI0NpC4vPp1NHROdlcHJLHlk6pMmrKeJFnig
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(921020)(38070700021)(10067099003)(261021123027099003)(261022075727099003)(261021121427099003)(261009223027099003)(261022115727099003)(261102123227099003)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?c1g5eStBVDY0Z1pjT1FiZGx6R1loZ09HVUNtdWY2UVAzaUVERThucTIxeDFk?=
 =?utf-8?B?OUp6NWgxRjJqdXlVYzZCVFpUaEhUdXFEMTJzWVRWWWlFakNUNllpR3RRNWNG?=
 =?utf-8?B?eDUvSU9rOFA4VWlSRzI3NzVxUkg3ZnhiZWlZQUtBRUgvdzBrSjMxeW5vVlJS?=
 =?utf-8?B?SXBCa2ZYS1I5Q0NKNFFha2krSHFvODA3eGlvMmUxK0dQN0N0MTFsTUpUamZ3?=
 =?utf-8?B?VmI0L3ZVbjRtUG80NTU1N01pSnJCNnluZXhTVVdVQkF6bHpUa0JuOXFpTW11?=
 =?utf-8?B?eFBmV0ptMmJYMlgvMS9TdFBrRm96V1BONXc1SSt4TjRnSTBHSFJ4ZUwza21E?=
 =?utf-8?B?M04weVM5SGNka0VkYmdYenUweG1GaGtVMlU0ekFnU2dwOFpzb3ZsQTVFcDJE?=
 =?utf-8?B?NU9pTHVjSW5GeTQ3ZzVlNlhwSkZRT3BXaUg1MHdUMTYrcmRISzhYRmZhOXNR?=
 =?utf-8?B?UEdMZ3Y5Ukl3WkNVNUEyNWVEMXV5N0gwMTZQeWI0TlpDY0UxSFcvUlBFOXJx?=
 =?utf-8?B?MXlneVpPb3o1REt6QnJRL1VMakJVZHNPL3haYjJHYVlXVWE1UnFSR0ZQRG9m?=
 =?utf-8?B?QTZ6OE5LNmRxd2xUK0l6SEhTSFJEVHd5MWVxeC84V0pmSzRpVUVsZGR4RWtW?=
 =?utf-8?B?Yk5BbTkrUG9UcGM0ZHBid0paaGhUWlhjOVZERnd6Wk5lZnNlamtLczJabDFI?=
 =?utf-8?B?aUFNbjM5Zk1lZDFkd1lJWnBBMWl5OHZpdjhUWjZ2c1VkRis3czZRanRXalBJ?=
 =?utf-8?B?VEhwUWIxVE1Xc3lwYnNjSTZtSUp2SUhSSUEreGt1MWZoL3ZBVUQ3TUI4aGhP?=
 =?utf-8?B?eVhmSlBwTm5oWTdnMG1OWEk2ZG52VUZEZFBoZDczby9CRmJjbXhPaWcxM2sw?=
 =?utf-8?B?UGdNS1BKcEtVcVhadkhIRjJ5RkN0dzBZTXVPRmdKQlpHM1JoMWREd2txVDUr?=
 =?utf-8?B?aTdFamVjREJqSjB4dkJ5dnpKeXRnOG5tMnhyN21vVDZOc1JHNEdTM0FtL29s?=
 =?utf-8?B?NXluRlBXZVQ1OHdBMVRJWXkvMXRWUFhpMTRnQUkweTZuSkgwejZsQXpmZktM?=
 =?utf-8?B?S0FHcUVmdGR5QnJJMXlYTGlvUTBaaGJyLy80eGkzL1dGSmZmeVA0RW9FanBa?=
 =?utf-8?B?clBqZDRTUHlIMFEvU3NsMlVQL25UZmhTTzdoSjVXM0lGKzFLQlQyYndYUWxj?=
 =?utf-8?B?OE9JU1BXejZTdzZQaFc2eWdHczdGbEI1SVphWTZIbytBcmwzL0pPU0lNaFZK?=
 =?utf-8?B?RTV0NnBac3RrMXJzelhTaVBZdWwxTVZIdEpQbDF3QjkyM2d3V1d0QjRnVUVF?=
 =?utf-8?B?VmY4dVlFK21XOG84Tk5kZEZEQTVSY2hlaWNZMFZJV3drQ05sWnZjNGR2aGZ3?=
 =?utf-8?B?MVpqMmFVOWJKckE0T1k5RHZBZnZqMWJ2THNYRlRadFhZV2Y5cHpHUlBma2s3?=
 =?utf-8?B?NzFmSkUzU3dwbnBhcm5wZU9kS0RFYS9nWDZyYVZTOWhoOVBFVWRuUWxIM0d1?=
 =?utf-8?B?N2R2cm5lK04veEU0SzIwaXZvMmRUaEo4QnZHM3RaVUYyU3FnY3I1TGRCVGlO?=
 =?utf-8?B?dTNGV08yNmhWRXh4eUNGMUxacitrYUh4akkzSEVXZmloNllzSjhNMVhTdHdM?=
 =?utf-8?B?QlhNRUFkSnVuQ3dsUWVXdHhqVnVSazNhSHRHUy9EVGllNWNYY3ZFVHI1U0pB?=
 =?utf-8?B?R2xoNEFmOWZWNVR1SDZ6czlUS1NFRUFPeDQxZ014SXZZQnN5TlcxWlZOR3Z0?=
 =?utf-8?B?bkNDRWxxMDR4YkJrSHJFbnQvRlcxQTljd1Y0c1NIZHc5dWcvNGdNSEVPWGxS?=
 =?utf-8?B?ZElwNEx5d1VvTjZBT1Z3bEtDR0ZmOW16RnBJYVRvY01BYjdjMlhLcFNQSzVE?=
 =?utf-8?B?ajU2SEE4NlJPeUtNb3E4enFISEtWdVo4S3NUTnBrYlB4VzBZd2dBazk1WVB4?=
 =?utf-8?B?SmpUZlIvQVVqV0RKR1lQL1FwQ002NWFZK2xVZEc1ZWZ1b0c2bGxSVDFYRUVL?=
 =?utf-8?B?SjRhTUZ1RVJTNjlsQVpTRWxBc05wUUluSGRVcVJMc0haS0lNRHFZV2hCcVMz?=
 =?utf-8?B?czNtVklIWGU2NC9Kcm4zNTk2R1hIN240M2tRakVmRVRscFRQd3NoTm5GTHV1?=
 =?utf-8?B?R3RMZDlreXpxSnluR2hwMVp0NkF5bXh2dlVsV215REFEZWhJVUdJQlJoMUk5?=
 =?utf-8?B?N0h6L0dQRkVOREh6cDk2U21jSUluWjRBcDZzWDhWRWxQZVJzMjRJVkhVMlNy?=
 =?utf-8?B?L1pQWFI5c3JwdGcvV2J4VHdZenl5ckN6RndmTDdHVENNOXREVmFKTk9pcm5G?=
 =?utf-8?B?T2o1WVJBY1BZcjFvRjRaUmp1eS9zZ29qcWY3R2VSRGRsYlE5Ym84UlluSWtl?=
 =?utf-8?Q?5Gy18J9K8wxV4pzU=3D?=
Content-ID: <478145007301054A8F18F856BA6980A8@GBRP265.PROD.OUTLOOK.COM>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: jor0cEG7ceUVStLcxENH7/ZL2nJjgUu0+DHv+xz1xxg+z09BdEx65/qENc0MNi7vrlf+e43Vl6fAM1xhbI75SnOa3uZE9N5Rdk9bH++dry/+8gZkmj0vWHdWQIZQ6s7S9K6Q/WP4ssqiQkQQJNTVEG1ZDuYDutXG39LXRy20juITLlOmhh4K/6piBIWn4WugHv76CkS3k/ZQuGalQo8LzNqIOpQ69vsY1ZOT0igGE3RP6gMwpFn2LHaygt2qDnCmhjQPwscBKf4tZG6hwtH6AjcORuYw9aEAC6ghoFxxVx2H+drbiSmxgFd3qiNDenvV4JXXyFrIRsEa8u96NFO7lw==
X-OriginatorOrg: imgtec.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: b63cd36e-0bf3-4923-6610-08df5f42a151
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 09:13:08.7755
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0d5fd8bb-e8c2-4e0a-8dd5-2c264f7140fe
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: eR93qipQvAOXxxEn3YyfWQT+VoNZJhq8wV6HkEK/wknrH9Lvif29DbS6ruAeo1qMjbPK4CAO+3Mc3Sf0wR8RW819qi0drWBpj5Np3G+d2JQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CWXP265MB2181
X-Proofpoint-ORIG-GUID: EnmpaP-ANKnwpXyEMtswRD5UunBJyM0w
X-Authority-Analysis: v=2.4 cv=KdNHIgYD c=1 sm=1 tr=0 ts=6b28eda9 cx=c_pps
 a=l5p3AuXUpg/vBj1XWVQXfg==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=NgoYpvdbvlAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22 a=bC-a23v3AAAA:8
 a=r_1tXGB3AAAA:8 a=1hi86Bd9beEr1Q8nSUIA:9 a=QEXdDO2ut3YA:10
 a=FO4_E8m0qiDe52t0p3_H:22 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX8AUxE6J/lsUf
 D+N+O4W+q2nF6+bbyBtvQEPGxMzmHnUpccmgai1X4s3fhgaFAcZiWdTI208G1C2zokyvX80eAiJ
 WUBp3fAAC2ffaB5G1DACja0WLFnA2QMeHYLgWCQYggYH+cpIwdzJJdvijQF6dsQ1CVFAprLZXmP
 DXSQqeuElgQ5d0viUf+g8rYubPs3GVr55sGNKLgPc9qH62c0FDol3xpB1YAjN/Php2ebqLOPCT0
 SrlNMvKtUkjaI8N+YxT5IKZ3i4/8j9Vg013iwYndQ/zzxiVXkqLYQuvR5GLKE96ua11r1cKAzKm
 m3ScakFAISu9XZ2S5bIod8nJgpmL2QRMthLzUj1hI757mE0SeLbZc9qFDLiSL2mcL0AQBf16r7H
 8po3Gzzqh6K/IwAOlKEzVuluJaZ+UXO2inNn2F2bvES/oDz6kddGRGFLHufVvV5LQu/IxCEuVXR
 I3bTmVHVrCpPfebaLRA==
X-Proofpoint-GUID: EnmpaP-ANKnwpXyEMtswRD5UunBJyM0w
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX8tQDliUrsGaU
 nUV59hToU3Kx5jQei5Mu7wr7sgJHMcH0Jt2qhZXm15sLWdzjKg01SePUV6XXDIsZ+dr8An/kwMj
 qXg/OdkKxZEJClPoO9XVNl93oewFKpc=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_011348_361509_74C4816C 
X-CRM114-Status: GOOD (  14.08  )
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 2026-12-18 at 17:24 +0200, Alexandru Dadu wrote:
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
>  drivers/gpu/drm/imagination/pvr_fw_meta.c  | 117 +++----
>  drivers/gpu/drm/imagination/pvr_fw_mips.c  |  50 +--
>  drivers/gpu/drm/imagination/pvr_fw_riscv.c |  44 ++-
>  drivers/gpu/drm/imagination/pvr_fw_util.c  |  17 +-
>  11 files changed, 765 insertions(+), 632 deletions(-)
> ---
> base-commit: 92722c4470ba3407aceacbe7ef1a489ae72477d7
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
