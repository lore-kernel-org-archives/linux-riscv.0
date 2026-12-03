Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BC22606A68D
	for <linux-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 17:16:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KdNe7Zg/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=FpCFwhiq;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=IMGTecCRM.onmicrosoft.com header.i=@IMGTecCRM.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-IMGTecCRM-onmicrosoft-com header.b=q2tpvIHr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-ID:In-Reply-To:
	References:Message-ID:Date:Subject:CC:To:From:Reply-To:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=b3ARrfE8r53Kc5vDNR8O1acVzSeqk1rtdAVre+kI/nY=; b=KdNe7Zg/xi7Ur98VGVxj5VTDjs
	hvUg0cG8rt2mpgLvtPLWQwbZuEmzdznVRwBQOCl22HX0tvPt5qp0x9P/B71SxVYY7FrPxwG+IUlIy
	TGFsMjoHdt5eEgG/rEffUr0roswrSndGH8rwxAjd5RaCq05DrGPcokEI4tQRKbWy8IqeVPMnMHl8D
	436IXsgSMGL+Tn7zvMBl8No977owhxdrdjjml807V4Qe2URKPJ831T1Y3zjH1Rp23LNDVBlWipnBD
	fE6fJ/dtbIu0ec8RhQSFfYdzti6CgqCiVJlOR6vQXKSkm0lUjuTYK9+WIxqQEEPHbtfE8RBwzFs20
	s+8DxqHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAQ2-0000000FPeW-23Sr;
	Thu, 03 Dec 2026 17:16:30 +0000
Received: from mx08-00376f01.pphosted.com ([91.207.212.86])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAPy-0000000FPdl-2MNk
	for linux-riscv@lists.infradead.org;
	Thu, 03 Dec 2026 17:16:29 +0000
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
	by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6B35eUXN1769295;
	Thu, 3 Dec 2026 17:15:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	dk201812; bh=zBp7cKBtRIl+aeyHKDZX5oC78/At+iQhw2USzNFomHA=; b=FpC
	FwhiqB6a+R0Itun80yY8iZk2iDsCwqm+UuwVwKf9AtMeh4Od4oU5YIqlDqCRgZcF
	cpcgq73R6ue8lfh8UxNh+GFO7HsR2RyFST8GpZuwvTahHf6sMtGJDtZtJBeg7F1N
	uJFJFj+T2BhFCcdxFKx0E2gBqbRVzioBN8hW8Ti3GPFX/HmXqmRlmXmWTuN/xDNw
	g9uZy3vlKanhwYKmz2DAM06MqcnevFRz9gsiiVmxPZR0ocWVZYaUyhfzqJDw/tNo
	bHe0qTDHdI/EajlA1l2FKOXflG5K9aZpdpfo8SBjirt18Nr+731UcAFaLQn4P3ts
	W0G/0JOGIiIblP7axRA==
Received: from lo2p265cu024.outbound.protection.outlook.com (mail-uksouthazon11021072.outbound.protection.outlook.com [52.101.95.72])
	by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4jaud70n67-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT key_exchange=secp256r1);
	Thu, 03 Dec 2026 17:15:42 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QzUfsH1ggePtv8AxTATRuLLY9rXUYXE8ocQmEnurgAmGmuQ6C+SjJqbi3Jb53/3HQP9tK0Wy4tqv2dVGPsiHOkUeUmVF9ccpuGk6O01bgM6S2ojban7+5WgR2WCzRkHHL9uF/J7rB20uX8s1hXrZTcx02KPhFxE3+yPg1JFp/eJJ4BNfEFItHEFfUZdh61X53yfwqq74ARYnD6Y385vrunh13BiCkhYpOu4k3IE57YbZjg9JYNEAfGjIDShYUEVFBKgWeeMgc03FLk9G8UZddNoOFFrN1mSgV05yukYEtECaAca0Z3gl/OVWkyHLStjeHCRP/uEuq/NhzU3gy00ujA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zBp7cKBtRIl+aeyHKDZX5oC78/At+iQhw2USzNFomHA=;
 b=tZ5uDov4x3q+3FvlkpI/5BR+hQv/y5hNWzsdxvKuuGKya7y5l8G1/lrwqprkdF6DoRrxHQrHTYixMCAEyd7TysyefyWuJ+c8shFWlPh5ty+hIahQLPZ4g8FgnFP3oJ6Mw44w+UDr4zcHXJg3laWbvVLuD1XqpuT3nvqJ0ZwCkCe3SrM+nMuj+ivuDIGHBJGWtri3xKcHa6Hhgp19KB4HQ2c7sH5kfSi0yR22rgOYvWL1wzBLJIM/goiXNDuNX5MXfdJOm0LzfqdA5Njof9iwqzs03F0OvI9l375zviW9ODnZwYZSr162bOqYf5yP7jImeKFY/RjfqHioACS2IAwOWQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=imgtec.com; dmarc=pass action=none header.from=imgtec.com;
 dkim=pass header.d=imgtec.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=IMGTecCRM.onmicrosoft.com; s=selector2-IMGTecCRM-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zBp7cKBtRIl+aeyHKDZX5oC78/At+iQhw2USzNFomHA=;
 b=q2tpvIHrieicD4+DIvc63yHcRB/NqIfFo2jxfK8smYjBn4pvS+1k5tcwYOKNyqr4EGfA9/Oujhgj3S6Be32oIfGrDnz37PZHE9VeHbqP50BE+tbhAxRwMVEZalswgGvfJn2U31hRiUOVDkA7Rxw3lig+CMUz9X8QGs8jABeRo6g=
Received: from LO0P265MB7076.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:2ee::7)
 by LOYP265MB2078.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:11c::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 17:15:38 +0000
Received: from LO0P265MB7076.GBRP265.PROD.OUTLOOK.COM
 ([fe80::3ee9:8c49:ba94:4237]) by LO0P265MB7076.GBRP265.PROD.OUTLOOK.COM
 ([fe80::3ee9:8c49:ba94:4237%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 17:15:37 +0000
From: Alessio Belle <Alessio.Belle@imgtec.com>
To: "ikerpedrosam@gmail.com" <ikerpedrosam@gmail.com>
CC: "alex@ghiti.fr" <alex@ghiti.fr>,
        Luigi Santivetti
	<Luigi.Santivetti@imgtec.com>,
        "robh@kernel.org" <robh@kernel.org>,
        "tzimmermann@suse.de" <tzimmermann@suse.de>,
        "simona@ffwll.ch"
	<simona@ffwll.ch>,
        "imagination@lists.freedesktop.org"
	<imagination@lists.freedesktop.org>,
        "mripard@kernel.org"
	<mripard@kernel.org>,
        "pjw@kernel.org" <pjw@kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
        "maarten.lankhorst@linux.intel.com" <maarten.lankhorst@linux.intel.com>,
        "troy.mitchell@linux.spacemit.com" <troy.mitchell@linux.spacemit.com>,
        "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
        "palmer@dabbelt.com" <palmer@dabbelt.com>,
        "krzk+dt@kernel.org"
	<krzk+dt@kernel.org>,
        "spacemit@lists.linux.dev" <spacemit@lists.linux.dev>,
        "dlan@kernel.org" <dlan@kernel.org>,
        "conor+dt@kernel.org"
	<conor+dt@kernel.org>,
        "airlied@gmail.com" <airlied@gmail.com>,
        "linux-riscv@lists.infradead.org" <linux-riscv@lists.infradead.org>,
        "aou@eecs.berkeley.edu" <aou@eecs.berkeley.edu>
Subject: Re: [PATCH v2] riscv: dts: spacemit: k1: add PowerVR GPU device node
Thread-Topic: [PATCH v2] riscv: dts: spacemit: k1: add PowerVR GPU device node
Thread-Index: AQHdg0nqL4DdZstJ20SI4JH/haDaHA==
Date: Thu, 3 Dec 2026 17:15:37 +0000
Message-ID: <d148927af0eecb9cbe564f53fbccfd9b0980daea.camel@imgtec.com>
References: <20261118-orangepi-gpu-v2-1-f68676f844eb@gmail.com>
In-Reply-To: <20261118-orangepi-gpu-v2-1-f68676f844eb@gmail.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=imgtec.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LO0P265MB7076:EE_|LOYP265MB2078:EE_
x-ms-office365-filtering-correlation-id: 012b0a48-a312-4c41-7f75-08df51610cd8
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|7416014|6133799003|261009223027099003|22082099003|10067099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261021121427099003|261022115727099003|261022075727099003|18002099003|38070700021;
x-microsoft-antispam-message-info: 6aoDemcHKfdg6I5A6DenRjIEH1b/AdipME09dLrVI9IjYAfIH5Wf3XOvt4AfcUrqqgyI75iAKyyrffSPhBunireZCglfv2ezkoIoLMURjRLqocIuXiUbFmvo/xaWCHZ+bn8ENV64R+7JCx+Y/rvgmRmCbiIco+Te38Rkuy9gEKfdkALruhJVDYE4YfktEMSy/wxbXG2kSmiMzNyAPJpYa6y1PAL2qYUeb5gyQmzddfLHx9gj5DWUMgEIwptJx7vPkgn2PiodyDZ6ni/iJKG86cjhpsZle9yBpQp7eQVIFrE+hKFrvveDOdCZ3J8Ri4nHAb/NLRKLMZcX78wjAO9ARaYwFdY1N/7kdUf8bzARX/rEQle2yk+Xa2kFeT1xkR40RaZ2qW1opskL2/fuLAHw59GVPd6afNiJ2vvPlSMSSPfiL0MssRdsl3gTe99gDyVVN7MRKg5GPqf2JEdpcnhxHkOuB6zyyeP2YABFy/d62tYacSngCG6ISxF0C1Bjvr601d1hYyguaAKVZtjcSSR0e3SFjddspkzR+nG6EqQqiEIqabC1vCJ6JHOnhjsY9gYMBActoyoAAsDYXZ5cfll62X88/4Rq0x0pEHD/ZR3ZVVLR4b0gkqorJZPWGkLl2Rwh8V17BUepAuZwlyiuoB1/GGOOjzhKg8PtbeWQ6H7far4=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LO0P265MB7076.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(7416014)(6133799003)(261009223027099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021121427099003)(261022115727099003)(261022075727099003)(18002099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?TDZ3NUxRUm1vam53WW05cVRBUDkybzJudjlHRnNPN205dE9DeXBXSmlMVUF6?=
 =?utf-8?B?TWNnNjN5V2pCcTVrMDJ0aFI4UlJlaHc0ZkhqYm9jUDM0L0xoRmJlQUpXVTVl?=
 =?utf-8?B?eUZrQjVhUEYrZ2JDdWdKcDdOSDZ2MndscGpjZzgzK0lZUDFxeWtwbG9UVGpZ?=
 =?utf-8?B?VDBWaTNlcnVMaExJRjNWMktrZi9zcXdqalJOTG1RQ1VOYkhlNEFEbDFOcHMr?=
 =?utf-8?B?aW1qWnlyUGJNaThleVhwd1huMTY0eVFRQjJRWWdGcFE5RlB3cUhXYnVpYlFO?=
 =?utf-8?B?a0RTbmxmSWhFb0NUK2hheVR3MjBBRFlTbW5ndFpmUmhwZlh4ZDMwVE81MUJz?=
 =?utf-8?B?K1dNK25UaVBQQWNTemg3REhoQzRlS2VIVXd6Ym90QzhxbXBoYWYycEMyUXFQ?=
 =?utf-8?B?WkN4cTJvOTdlY1cyMlJIWTVybTlpb3pUTk8zYnhNTFN1SXpuZ1AxOHlEaEM2?=
 =?utf-8?B?QlpTSlA0SmhYODhDRi9yakhGUTZ3ZDhQekJQSDVDOC9Ic0dpQ3hRR2VlODV2?=
 =?utf-8?B?Ymk4eWQ5NTBmRVBKc1d5STJBdGxHR2VLLzM1bm44MEN6eDhzVGVWaXY5QjNr?=
 =?utf-8?B?WDFGSmRWc1V0cHRSR2VhTm8yWVNrcUdwRTYrRGk4dkxscDlOdlh5em9qY3pU?=
 =?utf-8?B?S2tPWFJKUXppTUpCTlBRTC9Ydk5JQTRob2h5WEYxTWVsVWhZZDF6aXRXeXBC?=
 =?utf-8?B?cFRZT2Q2K25JVzVzWGNOLzNBUlBtTVg1WEFOUWw1UnRjdmNyeU5xZlQ2aGxT?=
 =?utf-8?B?VWxrVzR3UHZ2VFM2dzRTbkgySGJJaGV5V3Y3QTE1WW44VElldkdHT1hBWlVP?=
 =?utf-8?B?aVFOSHpsTHhSbythNU5YN2ZvaW1XOXJCQ3ZZRlhPc2NlWlpVMld6bmZIdVll?=
 =?utf-8?B?bVhIcUpEZHZXTE5PSGJJTnpYM2xoV0thNGFwR1RXNEhFSUIvemxxbjNITmYw?=
 =?utf-8?B?OTBEV3llNTlKSkZjYUlJdjhrK3FtcVN6UjVXamtPeEkyTHUrRENZdW9ZbDY1?=
 =?utf-8?B?ZWNPd05OWTBBQWdjc3BRbmNGcExkc3ZoVW1ZRkdrQ2lKUlBrNG8xTjU2L0VJ?=
 =?utf-8?B?RkZMbVoyc1V0OGcwMVFFWnhmVGNMWWRTbFVOM0dvZUZLZGdHa1MyMUh4M0Ru?=
 =?utf-8?B?N214cFRzblB0ZURBLzF3U3luVWJXS1B4UFpnVG9udmptd1VuSGd3b1REWG5H?=
 =?utf-8?B?ajlYWmVNVmVUbjRON0Z0K25sK052NDZrRGgzQW1odnBSUjdZbVlEaTl5MVVO?=
 =?utf-8?B?QzY4aE9oaE1nQ2RLUHE4emkxWWNqZEpvTXFmdXRrUzZJeDdaYy9oSWNDblhh?=
 =?utf-8?B?TG9CQjBvQ0orSy9SOW9RZDRQK0gySVgrSysrQUs0V1BkU2o2aWNFamUyZ2NY?=
 =?utf-8?B?NGU5RStFWXJ0NUdFYktXa1FGK0EvQ3VLZHVCNE1JZ0xsVXRWdmlLYXVPQXVM?=
 =?utf-8?B?c3pWbS9xWDg3amNmOEgrNlp2T3piSkF3VUJ4ZGQxbnFPczViYU43czluMlZK?=
 =?utf-8?B?Qk1BSk1LQTA4WmtPVHNCZVBZQ3Y0WG45QTFzUHBHRWFBMUJjM1VMOGVuYlEw?=
 =?utf-8?B?ZHVDSVdUelVmL05xR3lxR254TWVncXJ1d3NwNDcza2JBcVRpOU1jN3pkVlZS?=
 =?utf-8?B?VmxPMXFycCt4VHkwU0oyR2xqZFFGcWtJYSsyZDdvV2t5REpsd01uTGhFTE5B?=
 =?utf-8?B?cFBmRkxMMzh1dlo0OVpsWFlWcUltaEQ0OWFWQ0gwRDJnQktXOVlRb0M0ZVJY?=
 =?utf-8?B?WVFQNTJkbmNhdXlnSFNzT1hybmZVL0xvYjlxVjVQd0xmYytDKzJNcU5xRFJw?=
 =?utf-8?B?clptUmQ3bkdjTGFoS3pjZG1ESFI5Z1dGVFRwN3ZaVEprcDJ5Zzd2QUd6SkVk?=
 =?utf-8?B?VTlZaTVmTC9GbURocTdVanlaNzkvU1QvVjBwL0JHTDhSaU4xbVppTVBVWWYx?=
 =?utf-8?B?ZVdkQXdjTlJXLzlnWDNzcnZxR1E3NXdIT09KU21YNXh6NUFYYnJQd0VYZXJa?=
 =?utf-8?B?elY5Um5MQmdORXhsQXAxbzV1Z0N2RS9Hd2hMbFRhZDI1RnljS3E0cy9DRGxn?=
 =?utf-8?B?K2tIMXZJQzFrcUhrN3F6WUJKWS9yMElYdG9pUzJJRjR3eDhLVWZvLzQxc3Mw?=
 =?utf-8?B?aXNwai9ZRFB5elgzc24zUzJKVy80QzdCUG8wUUV3dzNtbFZHL0N0NmdlQjF4?=
 =?utf-8?B?d1pSYXprT3BVNXVCaUE2NDdzTU4rbFRtY3VuTjhhY2FBVU0ydFA3elJWQ2N4?=
 =?utf-8?B?aTFNWmR6SkVHaE1uU2Uva2xSTE9NV1ZGMlZ4WGhzS0FWQ1hSSWNJYkU5N2tK?=
 =?utf-8?B?dCt1YjJyVTZvZmp0cEpzMEFMOE4rOGF2YmNNclVyaEYyNEdiWFVtaFRJNWhq?=
 =?utf-8?Q?7WV7yLsGtBz0yb9Y=3D?=
Content-ID: <5FAC5D29E7FD80418322CF5C4D58B5E1@GBRP265.PROD.OUTLOOK.COM>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: NTZW+1PGeLjw2xmnrflU0f95SrWWkMuwDz58sM+fCSObmeAdLpI+IDOPqRs4C9FB0Q5BN2inJyW97UM6tEKhwpwfICoufIQ3TD6U/hffSqAqscs5x34X8Avwi+mXRbG1ZXyLwG+Hj30seD1OwFdEx+ooe50QKDplYmrSo6EUWBQMQBOqN2XtTctQknQBKAEbAKygRLOK32jZ9YctzjA57ci4reOc0wTwNsxAn6NyiFZH7jLRQLDXBsli5W5OVaJZ63YPLEsouBBXMu9O/u41FgtJKzxjXv7znATmZh3y/TG4TvHwgbJSlert6cbfEBXZeYY3b47GZxixa76mxiTQBA==
X-OriginatorOrg: imgtec.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LO0P265MB7076.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 012b0a48-a312-4c41-7f75-08df51610cd8
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 17:15:37.9042
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0d5fd8bb-e8c2-4e0a-8dd5-2c264f7140fe
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Kj+BXtkaJjU8bjz486K0o4HxOCArnxi7P2vwDI7V+A+fGky1TadkUoqRG1kWEkuUg1BYqH5JvupVRaX0OYfnExAWhj2X6GNo5SCfgA1t+M0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LOYP265MB2078
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2OCBTYWx0ZWRfX2Csc7FKMLaru
 5/Nj7opMxApXAzKU/QNDW20Mnok9oZihbMsDo+e9sSl5MCW20A4YVGXzbCKcpnpaOB2PRnt4Cai
 Ws3QzpP+6zZgxlRFb3iUQxVaBuhUKhA=
X-Proofpoint-GUID: kTDDLmHBGTqx3NJ7gzS0OKa9gfme394-
X-Proofpoint-ORIG-GUID: kTDDLmHBGTqx3NJ7gzS0OKa9gfme394-
X-Authority-Analysis: v=2.4 cv=f8fdl+yM c=1 sm=1 tr=0 ts=6b11a3be cx=c_pps
 a=MehfaShGWuQHChpsOzY9/g==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=NgoYpvdbvlAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22 a=VwQbUJbxAAAA:8
 a=lv0vYI88AAAA:8 a=e5mUnYsNAAAA:8 a=pGLkceISAAAA:8 a=7W0FQb5I_2OZ7fSHzPIA:9
 a=QEXdDO2ut3YA:10 a=9qqun4PRrEabIEPCFt1_:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2OCBTYWx0ZWRfXy3UdV3e9Y3XO
 IU5t1bLHIX4FGVHSOrD0o/xP6UUizZxFRUjKIYeG1VmgR7rSFBIP7DCeOK983OMTg2iXvlDBcHN
 efhs5qBPrTL4ldQ4q4DF1v/nSiij3WimHnnm4+oCZnSJoAQw+Nzb8e+EZiKSTml7VZtR3Fky095
 5F50GKRGWDL2u1XBZ1qQXeRiOVl8acE2cWjbkwhK6TZUKDEAWievaXX/N39CUG7yYmHnhza/rUT
 Qld71//hxd4rKgkAGaLGWAOeCZUayOlZQq0IghSOKH81na8fy8w8v+v3uMWYY4nM0NF5VFMAtRW
 zu5Vgo1ispmSOMWaWISHKodd3uRF9E8cvB5tjuLQAF5ZBSJZ4/C34DYjJJoizXViA6vXdRFGV4t
 1Bn/SfjOwYV45Xakb6ooCPW4K6i2hZZU69u++E+vEBa0sr3aVeYtIvVNC7Uo+gwSVkj/GK0gURX
 jldrVfyuMldXG4iFakQ==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_091626_877765_273875C8 
X-CRM114-Status: GOOD (  16.10  )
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

Hi Iker,

On Wed, 2026-11-18 at 19:59 +0100, Iker Pedrosa wrote:
> Add PowerVR Rogue GPU device node for SpacemiT K1 SoC.
> 
> The GPU is integrated within the SoC and enabled by default.
> 
> Signed-off-by: Iker Pedrosa <ikerpedrosam@gmail.com>
> ---
> Add PowerVR Rogue GPU (BXE-2-32) device tree node for SpacemiT K1 SoC.
> 
> This series depends on:
> - Yixun Lan's power domain series [1], which provides the genpd-based
>   GPU power domain driver required for proper power sequencing.
> - Baihui Liang's dt-bindings patch [2], which adds the spacemit,k1-gpu
>   compatible string to the img,powervr-rogue binding.
> 
> The GPU firmware is not yet available upstream. A copy can be found
> at [3].
> 
> With this series applied on top of [1] and [2], the full GPU bring-up
> path works end-to-end on hardware:
> - Power domain: GPU power island on/off via APMU
> - Clock: GPU clock enabled/gated through CCU
> - Reset: GPU reset line deasserted
> - Firmware: PowerVR RISC-V firmware loads and signals ready
> - DMA: dma-ranges correctly maps CPU-to-GPU physical addresses
> - DRM: kernel exposes /dev/dri/card0 and /dev/dri/renderD128
> - IRQ: GPU interrupt registered, firmware watchdog running
> 
> Userspace rendering requires Mesa's PowerVR Vulkan driver
> (imagination-experimental).

Is this Mesa version < 25.3.0 and if so, any particular reason for using that
version (one that still has the -experimental tag)?

Did you only do lower level testing like above, or also tried running complex
applications and possibly Vulkan CTS?
Do you have a vulkaninfo --summary to share?

Thanks,
Alessio

> 
> [1] https://lore.kernel.org/linux-riscv/20261008-04-k3-pm-support-v2-0-6f778a53dd2d@kernel.org/
> [2] https://lore.kernel.org/linux-riscv/20261015-spacemit-gpu-binding-v1-1-a7a23c7e7788@linux.spacemit.com/
> [3] https://gitlab.freedesktop.org/imagination/linux-firmware/-/blob/powervr/powervr/rogue_36.29.52.182_v1.fw
> ---
> Changes in v2:
> - Removed board-specific enablement (GPU now enabled by default in SoC)
> - Simplified commit message as per maintainer feedback
> - Dropped redundant status = "disabled" from GPU node
> - Link to v1: https://lore.kernel.org/r/20261015-orangepi-gpu-v1-0-03566a615660@gmail.com
> ---
>  arch/riscv/boot/dts/spacemit/k1.dtsi | 11 +++++++++++
>  1 file changed, 11 insertions(+)
> 
> diff --git a/arch/riscv/boot/dts/spacemit/k1.dtsi b/arch/riscv/boot/dts/spacemit/k1.dtsi
> index 3fabfd34114b..7f2573d869ca 100644
> --- a/arch/riscv/boot/dts/spacemit/k1.dtsi
> +++ b/arch/riscv/boot/dts/spacemit/k1.dtsi
> @@ -5,6 +5,7 @@
>  
>  #include <dt-bindings/clock/spacemit,k1-syscon.h>
>  #include <dt-bindings/phy/phy.h>
> +#include <dt-bindings/power/spacemit,k1-power.h>
>  
>  #include "k1-pdma.h"
>  
> @@ -1119,6 +1120,16 @@ multimedia-bus {
>  			#size-cells = <2>;
>  			dma-ranges = <0x0 0x00000000 0x0 0x00000000 0x0 0x80000000>,
>  				     <0x0 0x80000000 0x1 0x00000000 0x3 0x80000000>;
> +
> +			gpu: gpu@cac00000 {
> +				compatible = "spacemit,k1-gpu", "img,img-bxe-2-32", "img,img-rogue";
> +				reg = <0x0 0xcac00000 0x0 0x80000>;
> +				interrupts = <75>;
> +				clocks = <&syscon_apmu CLK_GPU>;
> +				clock-names = "core";
> +				resets = <&syscon_apmu RESET_GPU>;
> +				power-domains = <&syscon_apmu K1_PMDOMAIN_GPU>;
> +			};
>  		};
>  
>  		network-bus {
> 
> ---
> base-commit: be95fa81c04dd67616faaa2872babb9ac39d4251
> change-id: 20260413-orangepi-gpu-02d839d6506f
> 
> Best regards,

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
