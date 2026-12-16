Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16DBE606A321
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 13:20:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m3VLCBUD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Rogz2qj+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Date:Subject:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yA+JtuqMqYdNSTYgzQF6nxLZlkGz1bqiQnTbONCK2XI=; b=m3VLCBUDT/q1I11X4jDvD98QB2
	PordMu6AECwSSh8elM+RTlJTs9Sj+O2Fo8sQBrwO9JO6hokp0MNDQBN2aMrtO/b3F2pwxsxH8sNWw
	MXUlgQquZLprL8mDtCSnP3cNjzypUv3vvan1vRzbvYgajD7wXw4+SLyuGPB2mHt74Mr0aBCsKpRHW
	kArZPVCH4fuUzOEJ+QWSTWKoLOr6oktBu10MNYgW8Gl72RNliwOnuhuuWNjdeHEXSPPcV/WE23coU
	yoFDClHWi8wGXH+cDA9QiCzR0aJ1JtBzyLmsMcySZAuNEM/0+aXp3PbWmwRC4yMVBaQFsv3yrBv7Y
	Kq3mZXDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdovz-0000000DqPa-21QF;
	Wed, 16 Dec 2026 13:20:43 +0000
Received: from mgamail.intel.com ([192.198.163.9])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdovw-0000000DqOI-0ZqF
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 13:20:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797427240; x=1828963240;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=V1K9DuG4vOOWoHkJ4qQ7f2A80pfLYWBA5lxD1BvcTFs=;
  b=Rogz2qj+3L42HD6eQZTmm4ODb7VKS7TP4o2MzwntoA7LG9H9qhQIO9+w
   au7CplqxTXhPSbBWqfDcjR7pwWH6iAYLsqM+GPz0NmPgZFKVqQ6mVexlt
   r+hhgH1Uwci/FtLGUpkJ5ntKmc/34FM0rYl3/kUKm+3mbVwpZlZr0pwoo
   UG0SwbW+ECza72wh8Mmzwq0XUdBj1rxGIu/BdKeFbxMyBa/H/0h9AqUfy
   qTLWMYlWwwY3gHykXwWeLAEekUPauWzCKMQrtIzhrjD70tclQdLkGOYSM
   gATYgOCAj3uIwiNhkWZQlpL7jcqrVVL/A0L6weJtW6Qu2a/gGe0xDVdcp
   Q==;
X-CSE-ConnectionGUID: P0aTWQqnTt+Ytfdgt2yOug==
X-CSE-MsgGUID: y3xpNZ4dSxitMQuWm7+omQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6388364"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6388364"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 05:19:05 -0800
X-CSE-ConnectionGUID: s5CDiFxuSN+QthmsUJOzBQ==
X-CSE-MsgGUID: aJPEOwJDREqb/wIEvpvi0A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17586390"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 05:19:03 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 05:19:02 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 05:19:02 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.61) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 05:19:01 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=t22C8hRr3P/Bxp6sZfVom4jkd54bh98distH0Q8zue4NLvz2nbNP/MBlV4mm027Hm5/qk2Y4yez7m2+n/WgdoZPlCPSeZcam9qj8lnVAqU9mtQyQKn/sn9Ux+BQba0Ko4mk4Swji9ndheoH335jqmutP/gwWPE2ByliYyQyA4BpUNnSylsHVaCOUzNHDnUbOZG5fsqgmRJvx06mQ7UBymjjYtS9PgHkBi3kRF4zDBqCWN7NI7/OfmOP63A9COWbErTxfgcHsL9rK4ZN9XwIk7p2cYs/9goBGX6Juxd0SE7sCkJ3Nk02pHpel1DFKWYDZ7uO7ruBWi7dsGWDoyRRbdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=V1K9DuG4vOOWoHkJ4qQ7f2A80pfLYWBA5lxD1BvcTFs=;
 b=sGLCO2yjTZn7ppFazxlKPF6pp2d7ILjiTQCkx6KM0tDpPkeEX4RDZVUNVdvgLbiT9yWplWRsfbFZQQkBGRVsOrMPaBQiitsicgsGHJ+vlMg2C2Ez9fXCSBYfqXxvjipYqqE1lx6K8ynOyWtU+j1UMFdX2+0dV63klVWWiu0bOjLASFRmQop8UmFZYb90it+qOcgknpxQcQ21iMW9DwW4Gtg6+Mwm1whUvsHUZh2zopc8IhU1HZjyEorTzFuHh+ynyQEVL50mYUIURbHkmJwnJKp8r3bnc5hYLQjh8Ku45LfmrD6rxeOU9rEX25+qe3h1gVDCnhe4krXZye+N6MPxhg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from PH0PR11MB5902.namprd11.prod.outlook.com (2603:10b6:510:14d::19)
 by PH7PR11MB7552.namprd11.prod.outlook.com (2603:10b6:510:26a::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Wed, 16 Dec
 2026 13:18:57 +0000
Received: from PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37]) by PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37%5]) with mapi id 15.21.0709.005; Wed, 16 Dec 2026
 13:18:53 +0000
From: "Jagielski, Jedrzej" <jedrzej.jagielski@intel.com>
To: "gaohan@iscas.ac.cn" <gaohan@iscas.ac.cn>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>, "Chao
 Wei" <chao.wei@sophgo.com>, Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Stephen Boyd <sboyd@kernel.org>, "Brian
 Masney" <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?utf-8?B?S3J6eXN6dG9mIFdpbGN6ecWEc2tp?= <kwilczynski@kernel.org>,
	"Manivannan Sadhasivam" <mani@kernel.org>, Bjorn Helgaas
	<bhelgaas@google.com>, "Paul Walmsley" <pjw@kernel.org>, Palmer Dabbelt
	<palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti
	<alex@ghiti.fr>, Richard Cochran <richardcochran@gmail.com>
Subject: RE: [PATCH 04/12] clk: sophgo: sg2042: Watch the input divider for
 rate changes
Thread-Topic: [PATCH 04/12] clk: sophgo: sg2042: Watch the input divider for
 rate changes
Thread-Index: AQHdjVvqlyTFbzRmVEClIN65r/BO+rdfpROg
Date: Wed, 16 Dec 2026 13:18:53 +0000
Message-ID: <PH0PR11MB5902E90A8C92BCCB91B92FAFF05E2@PH0PR11MB5902.namprd11.prod.outlook.com>
References: <20261216-sg2042-pisces-v1-0-f0466c2bda53@iscas.ac.cn>
 <20261216-sg2042-pisces-v1-4-f0466c2bda53@iscas.ac.cn>
In-Reply-To: <20261216-sg2042-pisces-v1-4-f0466c2bda53@iscas.ac.cn>
Accept-Language: pl-PL, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH0PR11MB5902:EE_|PH7PR11MB7552:EE_
x-ms-office365-filtering-correlation-id: 42be7afd-dff1-4dc6-0a83-08df5b772202
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|376014|7416014|366016|1800799024|4143699003|11063799006|6133799003|921020|38070700021|22082099003|18002099003|56012099006|261026140227099003|261102123227099003|261021121427099003|261021135927099003|261022105027099003|261026121527099003|261028144727099003|10067099003;
x-microsoft-antispam-message-info: FBE5UowP/m70PyV9Gz9lw9rlbZCIj5gOLzSJc5ZU4ypwL1mMQZxbXvcc+tGkF63+sjIi0/MUhKwyaJgmaH51mfjWb29SgN9wfpllgmpIfirXSSHItcglrSxWkvtfj4+A0KxcH4G2IdhXxDwNvDyLuPYOcJ7WL5pP3Ep0TE8w/IpbodlOwZMxW/F+fD01pxeerfRFDIQ8eeFQ4/jgY8yudS8OA0TadJaD8cOmasR5gZq1rxMo/xfYDMfrkyzlct44Wy/CL5si9R73caiDduZAVPxzkgSDjlA3w0zikszh8Z+DbHmkWYMRB56jhV3z4a6tMzQfX0KxrKElmTvhbdrO+q0/+8ZutT/65WlFIe+zGf42zw+HaMPqyxKpx65yKR8iYgMgQlQXPzzudczrtsJEhJHYSqhfkKHf294y0uQjLlcJ5DEsDxpSxNyZUTmJqQtj3ZhrrAPNyT//cvZVxLEc/yuTcNcQBmeRlJJRA64X2SJmYgPPNYbN+bumNcTEsVCRo6EDG3OVt6mM8PuBSRjM+lft5pdLtZg5pPnFFf0ieIP1qkgP8s4yLvuLZSeRAeJOQ97M+hy6PTJRh/EU4F1kCim7OeCkK/hUJKujb/N5iL6cogth85Pa1C3zyzo27WL9hg/QBtXZqwINu4IRzjNoSpZPJa9UCteBcXUcfttrG6walaGX/KZc8GaSVS62uBa3OQB0U5PuOwfghowSmhBItDNyi5Eg2psGve5Yy5wJ+OHifH5+iVvvm8ACcBVNcm0m
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB5902.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(7416014)(366016)(1800799024)(4143699003)(11063799006)(6133799003)(921020)(38070700021)(22082099003)(18002099003)(56012099006)(261026140227099003)(261102123227099003)(261021121427099003)(261021135927099003)(261022105027099003)(261026121527099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?eWRGeHdVYjViMGVWeFdkV3FWY3dKQTEzdUs3TnZQVFJKOGRhOEwvZmJyd1dM?=
 =?utf-8?B?d2pnelBVTHBydWZhN3FwSFhhSDZIQjUrUDZ0MUpnb1RPVDlUMFJySDM4MWgy?=
 =?utf-8?B?eWNtSmw3c0p5L0dBRG8wRWpSVlNXUEV0VWxPb1RGVVAwTHJwdU9EemF6SXph?=
 =?utf-8?B?aGkvbCt4RWtLOEpPdDJtSThZd1A4a1FjMC9SSGtWbzhmSGRaZ3FuZDMrY2Vo?=
 =?utf-8?B?WEwveHNnQUpMZGlWNlRXd1RvV1NwNGl2K0NtNXFHdE16R1o4amNNK3owUlpM?=
 =?utf-8?B?MEwvSDlYcWFaenpxSC94RTB5a3ptOFZZRDh3YzRFMk1wUXpRMHpUQWVpUTQ5?=
 =?utf-8?B?cDlrS25EZkZSRnNkdlB6eUNZTmJYK1ZreWpGN055ZEVjb0FKelpJeTNYUVAx?=
 =?utf-8?B?RGdUMU1Kb3lFQURPRU9qeUhyZ09kbnp2TnZWcWtZNTZqeE9wU0NCbkM1YjZK?=
 =?utf-8?B?a3V5TzdjR2FQeEU2MkhVVXBJOGdkdmFxczdYYVlSZ0NEMnMwSVFNOGRMVlhx?=
 =?utf-8?B?NzIxS0V3R3JBUW5UYzZ2aDFjZzZVR05TVDJGS3drVUd2NFZwMW56cERMR2Js?=
 =?utf-8?B?em1XYnluZWtBMXNLQlFqdWloMEsrZW96OFB2cVhObFdmYmZ3UENxeU1iZUM0?=
 =?utf-8?B?WU5FTzZ4QVlYR25SN255N3ZvL1pQRG1DK0s0MkVQc2UvYzh1cHZBSzMrZzNh?=
 =?utf-8?B?Vk1INkwzak9uNzZmWG1CK1BvKzNzazMzNTdtcTV0UWpsWktoZkV5dk00bGJ6?=
 =?utf-8?B?akp6OE1YaG0zZ1J3YnFJMU1oY2VNeVplOGpwbFZ2WEZCOEdybG9tbWJPQ2dF?=
 =?utf-8?B?NkNIUkd1eHdCeWJ1K1F4ditIU3NFamRlWEQ3UUxVVU9yMXp5WkhUQ2FRUFFN?=
 =?utf-8?B?M0dqcUlKMHMxbU0vWEs3WWVYeEpYSGRYd2NiemZ5YjZtL0N5MzVDZHdIODNI?=
 =?utf-8?B?NjZBQUFVaU5Eai94VUIvM29ZUTI3RE4wOTRRd0RUUEplNWFxL05jd1VCTzdL?=
 =?utf-8?B?V0pHSDg1L3NNT3FBZk0zNGxVMkYxZ1JmbmlRRmgxQnA2MlQ2YnJROEhCQ1po?=
 =?utf-8?B?ZHNRcURRandlazBRbHF2bStrb2FjSytnQTIzbi9TVFIvSnZjbkxHalBxWTEv?=
 =?utf-8?B?YlJZcHhKUUxMajUwL2JCdzZRZHJNQ1VsaHdKbldpWkwwYmtmYTgvMTdXelFC?=
 =?utf-8?B?VllPcWhqU3Rqd1RJMFBOaVZ6SjY4YmpVanZybTl1Rm1TbzJ3cFpndmovZlh1?=
 =?utf-8?B?ajRMa2FOV1VDUTUyNEFBN3BTclpKNUZCb2ZxdmFRbFI0QVQ5OFBleE5XQTlD?=
 =?utf-8?B?RUF3Zm1OZzk5OUVDRXQrd0I5aU1QWjM5RnFHalFCT0JudUR6YzVOK1d3cVNl?=
 =?utf-8?B?RUtGSlo3dVZLenZlWW9PK0tGZmhDOUxqalllSlR0cTBRclo4Q2t3cDRvaGZL?=
 =?utf-8?B?Z3A5bGkwNmxMWHNzLzlTOCswVG9taFpsOUVMd25HVzdvRW5vOUVvTTZPQzI1?=
 =?utf-8?B?Q2R0eXExcXU4SElsY2JpVGpJR2t0SmNhcXJLNGVOaFUxRHlZUW1raXZJVVkz?=
 =?utf-8?B?Y0tYQVdNRm0vbHdaczFZWWlDRktxNGcvS2RhU293ZXhHRUxJSk84R3c5WHlN?=
 =?utf-8?B?Si9tbjB4dGZaN0ZFZGkxOVRlMVhKS0hQMWxGZG4vK1l3bG1FM1hDYUFYS3RC?=
 =?utf-8?B?eW1jK3lINWJOY0g4NVNZZjZDZjc3a2VNSjhjdENNenkvN1AvNEhzK3E0Ymg3?=
 =?utf-8?B?NDBCRi9vRSt1TkpqMmhmTzdVUk8rVGJia2NVSXcyZUtpZHJrRUFxTFRmMFhH?=
 =?utf-8?B?d3VUMk1xSC9VQmNVYnRZZmphdmFGTVlwdjRBY0R4MkZpejllVHFoeE00Z2NN?=
 =?utf-8?B?QVZIdkd2NUNodXlFSnRjSjh1R0I2dHE4ZU1jdHdra0VBWG5xbmYvQ1gyUUFu?=
 =?utf-8?B?RklhaW9rKzlhd010M2xueXRhWk92ZWp5djE1VWYwNnBSb0tlRFVqUlhweHFQ?=
 =?utf-8?B?aFdoOXA2Qjl0djc5Z1JpSW5EUzk2NU80aDYyTnM5YkFhOWJ6a1pGZ3NzWTRy?=
 =?utf-8?B?WWwwRWRjVlBheFBpVURoWWdOVnNLeHFCVTZ0dXprV3dXbG1EN2NiWEQydzN3?=
 =?utf-8?B?a1ZjdGpwZmdtSE5DOVVtS3lSUjJtOXllbzQ5RFFiNWFiR0tOWmNLRit6NFh1?=
 =?utf-8?B?SE5iaFQwNTA3d0hKMVNVbVc4ekZaeEwyR3dhRjcyd0FCeFhqNjgvR0MyMHI4?=
 =?utf-8?B?M3l0MGFoT1FjZHZKcFUwQ1BzRmQ1MzR6aHI1cXlNU1V2VEdwS3VxOWc1cmNz?=
 =?utf-8?B?azFxc1JxYUx1VlRSNUUyQmorV2ttYXZqb0lmTzQ2d3YvaUVkb1oyQT09?=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: fPHRKN43PTZSquHwxg5Gls9jONQ0jbbQCPTnD5UwwSqH57dvJqZwtqDRpSpcZx1ZdTxFYlm41t3JifGqOK4hSjjzQGMQJVh7mtC+EyKcNKOokCwky/OnraZ7nsNwH7fyMKNWUXC3SD4o5RYfkQfEnAoazSNhm1ab4MrQipWqbv+ifi/IUad+X3Zn+eEbnX0nVhEz+AUbw4y2D/ZGZdg4ngR37N9RzeSsARNiwOl87V4yL2nuDspOGJgbjs+Ad+Xoc68EVbNF06kX0QdIKeNqDk3xi6SHjAXY+e9PnT2ipg0lyz5HwxrtjXMpuv/SakDhW7a/QSwfJ9h+oC9ZcEJG9g==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB5902.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 42be7afd-dff1-4dc6-0a83-08df5b772202
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 13:18:53.8780
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: jl4P0iHSh2k4BuaSCE/i1ZHXlT/AI+cO/LiWboiiDfZv5eOIGV2viuRICHYC2+HqASAYH7gGEmT4dSGOgqbtzFuGrSbSNRln2n1swP+TDGA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB7552
X-OriginatorOrg: intel.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_052040_243055_E0D36A40 
X-CRM114-Status: UNSURE (   8.29  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -5.7 (-----)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Cc: "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>, "linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>, Chen Wang <unicorn_wang@outlook.com>, Han Gao <rabenda.cn@gmail.com>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>, "sophgo@lists.linux.dev" <sophgo@lists.linux.dev>, Yao Zi <me@ziyao.cc>, "linux-riscv@lists.infradead.org" <linux-riscv@lists.infradead.org>, "linux-clk@vger.kernel.org" <linux-clk@vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org> 
Sent: Wednesday, December 16, 2026 1:46 PM

>From: Han Gao <gaohan@iscas.ac.cn>
>
>A rate notifier on the mux also runs when the caller changes its
>parent. Restoring the previous input then undoes the requested switch.
>
>Watch the main PLL divider instead. Switch to the fixed input while
>the divider rate changes and restore the input on completion or abort
>only if this notifier switched it. Pass CLK_MUX_READ_ONLY to the mux
>helper for the two read-only muxes.
>
>Fixes: 48cf7e01386e ("clk: sophgo: Add SG2042 clock driver")
>Signed-off-by: Han Gao <gaohan@iscas.ac.cn>

Hi,

assuming the series goes to net-next, shouldn't this one be excluded
and go directly to net?

Would be also nice to add target tree tag to title

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
