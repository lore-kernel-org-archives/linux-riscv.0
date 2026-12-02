Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A4A3606A31A
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 14:56:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ziEwqX1f;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=FFqRR29o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Cc:To:Message-ID:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=36bzN6frl5z/RziIDD1X28MkK9MElalfHu2kx4NVKBs=; b=ziEwqX1fKzoTRgIrtIX60l74BX
	3bIgWBgczdwO04UOQYWo844I+33p3U7yUslvlAAxQIlr86g0MYQE1+B//5+FvD7YsxmYxc+Itp4gL
	/b0mYp1Ki3sIQVrG/YDANVd0izkblBsfMdvBMznz0zUdiljYIpb8Z2nitJwcGVGLf7tBQU/UdPPc5
	rX7+u/rIuadS4vuPqsysF6pJAHv10yHHK9lNTCjwfq2cXOdijGutHZ+jeu381zJN+LiNuuMYNvYCz
	o+bvAgwPIlgiQBUjpUJYN4clfB2iaDsTNC4E9WwMaRMSbmCJxXVcxkyt+0BPjvkaWlDnjGXeRF07Q
	L4wvIcvg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYllJ-0000000BpFz-3PMr;
	Wed, 02 Dec 2026 14:56:49 +0000
Received: from mail-northcentralusazolkn190120002.outbound.protection.outlook.com ([2a01:111:f403:d111::2] helo=CH5PR02CU005.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYllG-0000000BpFR-3KMF
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 14:56:48 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tEmvlZEyTFJxGd7lGo862FwcpVVvXujCsOnWkCHKGvK7F5/OBrH8gCMAG+ArInFYCpIcTQLR779G5H+9axFWzATLJ5EpG7Kk/KeXBNpXduXRPZsp0KmYo2IMiHNoKqhoTdpqcwdn8Y3ZXdgEbacFEmHiYylxRIjCVZQuTjyGzFzzQjUCTgOs7YOSjm/TPoXg4f5Q0vMeMsIZgOQrdukqCKJ3TICTG2XQwCCzpT0SrE+L4oIvwj5TRPYXaf/7yWNUeYtxMtaXFC+jpwGzwQcEnVwOVO2hMbBQgitxDK/GmuWcplZc+7MaPTGgMeYeBLMkV0WKTFhCdRUpJwpsg+H8YQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7aIyeFp2/MHnX4h4ggnob2M4SuSA6fIvRpAGAiseINw=;
 b=QDdMouq0JElN+a/G/hkNgmBYGhR8t+bHklcr0B0euYd1SzKBKgROgzTVfHgSwdl1V0w2yrDb5RRD+8B3vRPoLZgmg3msE4yMU4szomYCBaVgy8qwm/5WLjV8+OM8jzV7pj76wDxERYgnYpplCg1/HhNzwiIoVhV3npYdDrOtsC97Q08W8DPQcefiOjmQHREatERWTcgWM6Y9XxQnt90cuSDwvNh89Hlam0e/b44R24666bnSlYFLDtAjkeDt40JOiAmcfVwE20ltu4gyGZXTSsnc6r5zEaxMw9lqgSeuEDMAymYoKr1CY/eOCk5sDTwsnQcjw2CyPlfL3c2m8rGkqQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7aIyeFp2/MHnX4h4ggnob2M4SuSA6fIvRpAGAiseINw=;
 b=FFqRR29ovcQBcJuSN64Sr0n2/DoDayaiFMQIhDdJMzfypOgksg0vY9dPyxCYH9OB+72XcmQjav0Ll8l+AF139aBzPjF34+VlsBR0flLb4IE6HdtIvFE4eLv4pN2oGwmOfEDEAEKkcksFO8ErF1g4B53/iEXSg3RnoQ/5l58JODrBTStxwKFDvcOAUxkxycjVZ3M75RI6GMXQ2TQ5Oyxfbh7VzDKMyYRqCntjSa6wTIU178P1oi9lv7TNxnuo6BuXONF7vqbTjikP8JeABnWfoAhkYYXGIJBuKLqEJ9WyGuk4zLFXtKddw1Pwj3fZTn6Dc6WfDqePQfJDV3k6nbUhSQ==
Received: from CH5PR19MB997156.namprd19.prod.outlook.com
 (2603:10b6:610:2f1::23) by PH9PR19MB252270.namprd19.prod.outlook.com
 (2603:10b6:510:3f6::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 14:56:38 +0000
Received: from CH5PR19MB997156.namprd19.prod.outlook.com
 ([fe80::4f59:5a3e:6e0d:ee17]) by CH5PR19MB997156.namprd19.prod.outlook.com
 ([fe80::4f59:5a3e:6e0d:ee17%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 14:56:38 +0000
From: Liu Changjie <liucj1228@outlook.com>
Subject: [PATCH can-next v2 0/4] Add support for the SpacemiT K1 CAN0
 controller
Date: Wed, 02 Dec 2026 22:56:33 +0800
Message-ID: <CH5PR19MB997156F41FAD95AC9CE2D38588AC4C2@CH5PR19MB997156.namprd19.prod.outlook.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/zWM2wrCMBBEf6Xss4tpKvHyK8WHTdzYFVwlqaVQ+
 u9NFF8GzsxhFsichDNcmgUST5LlpQXsroEwkN4Z5VYYrLGuLYGB1OBkMbqj6Q5nF1tzgmK/E0e
 Zv089FAmV5xGuvyV//IPDWI+q6ykz+kQahlr97f2TRGFdN+QnEMiVAAAA
X-Change-ID: 20261202-can0-v2-f6703496f108
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: Vincent Mailhol <mailhol@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-can@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 spacemit@lists.linux.dev, linux-riscv@lists.infradead.org, 
 Yixun Lan <dlan@kernel.org>, 
 =?utf-8?q?Fr=C3=A9d=C3=A9ric_Mah=C3=A9?= <frederic.mahe@cirad.fr>, 
 Liu Changjie <liucj1228@outlook.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: SEWP216CA0135.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2c0::17) To CH5PR19MB997156.namprd19.prod.outlook.com
 (2603:10b6:610:2f1::23)
X-Microsoft-Original-Message-ID: <20261202-can0-v2-v2-0-07ca7f8b58a9@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH5PR19MB997156:EE_|PH9PR19MB252270:EE_
X-MS-Office365-Filtering-Correlation-Id: f7619460-4edc-48dc-b3b9-08df50847790
X-Microsoft-Antispam: BCL:0;ARA:14566002|51005399006|25010399006|24021099003|260925184616899003|8060799015|19110799012|15080799012|5062599005|6090799003|37011999003|5072599009|23021999003|12121999013|12091999003|1602099012|40105399003|10035399007|440099028|3412199025|4302099013|26104999009|1710799026;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?aGsxUHh2dW41bzQvSjBzVjJybU9uaEhrQnZYVXd2VFhBVGxIb1dhZTV2TnND?=
 =?utf-8?B?UDRWenhGY1ZhcmtDMHI4TEQ5QVg4WitmdWZ4OGNCNzlSRjcxNVp6MFZoQ2I3?=
 =?utf-8?B?b0Z4eFVCemFPR2s4T3dQcjhNQzd6NXFmK2JXY3BLNTJyclErMmJaNHBvQitm?=
 =?utf-8?B?NjJ0SWRWZTBUc2tiNlU3VEhlUWRFdWRQZTdUdG9TT3p5QnNJU3NuMXNPU3BL?=
 =?utf-8?B?bDhPbEVCZjhJa3JmNUYxbTJtUTRkc3VoZUFlcmxKTEFnTnF5Y2VWT08rbVIx?=
 =?utf-8?B?K3NUZktKOTBTb2hLYnd2THowRTE4ZDlBNDdiWklZVkRHZisxc2IvKytXbkw1?=
 =?utf-8?B?TnhhaXVrSHFEc3E2SExkSU96K01RUnFwSElCVytycVFFT0JMZ0ppVkllcGVl?=
 =?utf-8?B?ZGN2eFJDMmEycm5WWEtrN2VUK2VLd1NMa1pXbEE0ak1kMm1saVhYVFBkTEV5?=
 =?utf-8?B?eWw4d3plYmJMeU11WWg0dytGaVFOTVhpNjRhZ04vYTlLSW9HQ21iRkZkT1Nu?=
 =?utf-8?B?OFB3aDI1OFNWeGtqWS9KeFBVQllBREtsUkxHWXVPTjYyRkh4TXJNcXIxbXRY?=
 =?utf-8?B?RloyK3FGVlAxZGdzcHR1eCtYZ3krYk5CUjJndWVGT2NYM05kbXNVTFNIR2Ro?=
 =?utf-8?B?MDh3UGhZQkxJRkliVGh2K3JuMG5TWDZraWYxZmgyam9IZkowM2hKeEFsOXg2?=
 =?utf-8?B?R2R6dFdRU05XRjFQS3B2UTdUQ2N6bGNrZlYrWlBDQ1l2NWh2TWZ2ZlJPQlkr?=
 =?utf-8?B?OEx3TlYrU3hBcDhIdndRNFh6RU5ESXpUWE1rdFo5TjlsT05NUC9HVm0rbEpV?=
 =?utf-8?B?bHM0N1JIY2xSVjhib2JDUVI4U1ZkVWZFUDJkWWk3R0FFZjU4cGEvb1htTGdk?=
 =?utf-8?B?V3I2KytLYTBleWQ0SjNlQmd3UGlBQmNkQ2FTeWU1cEU3WnRuOWdmemF6K3k0?=
 =?utf-8?B?Q21EZ2ZCTlBwbDVmTFAyMzVjcHJiV2d4OXVKajJsKy95VUtrSitkRk1VekZZ?=
 =?utf-8?B?ejhHQ25pNWkraGpMdHVXa1RJTkVuQ0ZPUDFBU1NGS20rdThITW92SzNqeStV?=
 =?utf-8?B?bkpXOEgwTzcyNUUxRmVyelVjb1YrTitYQmN2aXlMRnR2SGJMVHdwSGE3WHhx?=
 =?utf-8?B?QXB6NXZSWEFneHRPNHV3K0RJT2VOTTNsN0dEUXYyc0dSalN4QlhOQlc0dFpO?=
 =?utf-8?B?T2FHbzVMQ3c1T1JDMUhSVDNlMWpObzNtTzZHRXdyMUlTdWNzOWFyaHpZMWpl?=
 =?utf-8?B?OVNocFhHNkdTUDNYTnFxUTFCMFpjWDBET21qQTR0MFdDZWhvZ2N2U2hqRzRo?=
 =?utf-8?B?TDNTK0pubzRxNWNUQ0tiWSt0UWN0MWtGeGZ5aGpLZzJVN2JlbDl2YXNqa0Yy?=
 =?utf-8?B?YngvSEY3V1BkVXM2MjBMa09IVGZtSDJKb0s0S1Vud1JUR3NJTVdoWTRQOS9j?=
 =?utf-8?B?Z2sxY0o4NFFPN2ExT09uZ21JMEJpa1dlanRUY0htT1Q4TWVrREg4UXVGaEVP?=
 =?utf-8?B?aVpWcm1qT3NsZWZVbE5kMSs1Z1N3Qi9QdncyaDUwZU1FT2tNU2FNTUQvK3Ar?=
 =?utf-8?Q?UAt8r7w4Bo6dnidjM41QHzako=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eWpFbWtveEJsL1IvOXV2ckJ0dnJRbWgrdzBldzdkZEVzQ0FCYmZNa1BlcmpH?=
 =?utf-8?B?emQ3bzlHK2t1NDRrQ0ZFa0tMYkErOERHenovVWcxSWFBbVhiMVpkWG5PS3lI?=
 =?utf-8?B?RmFpQjVIWXIxUTBwZ00wVkVYNWppdExpM2JRdU1TL01iTWRCeWVtM09pSnY4?=
 =?utf-8?B?L0FuTG13c1lqWW9HUW5EcGp3ZFkyVERoRVVEa3hPWUIrWXc5UGNSRVk0Y1pi?=
 =?utf-8?B?UzJKbGl4WHVUb1FBZXEvc0w4dEZTa3JHa3N3OWMwbHNXZjJWRDBwMGs1dEdv?=
 =?utf-8?B?bmtkY3V6S2ZxZTdTS21hZndYNUlndzZzV0ZyaHlMMnRZZExhaGlzTXRzcVpv?=
 =?utf-8?B?U1dDakRHVHByY1FRbXVpTndOMUdWc0xwbzRtSDkzMm5FajNOQWEzc20vdGEx?=
 =?utf-8?B?L2J4bGtnSFZtUFdXcURaK243bFhmNEQyUjk0RG1IUTR3ZUhzcGluS1NqOGJG?=
 =?utf-8?B?TmVNTEg0dFVZWVZsQklnVHRaaEF5VjNUYWY3ZWdRTjdxdnV4LzA1WCs1SEpl?=
 =?utf-8?B?OWExSUQzNWFuQ3p1b013M2phMkxoZnc1Zzh2NExEM2RSUjN3YVp0WWM1M0la?=
 =?utf-8?B?dVBCbkFaNkdpTTJ3bVF0TDl5WTZXdXVVa08zZHRyS3ZDNWJyYWJYZ0RIbUJS?=
 =?utf-8?B?K0VOaHpoaVpTVENjVXY4Mm8wNkY5VE52VkZjUVFVWE9uZ0czRWVpOGZOVVdO?=
 =?utf-8?B?d2ptREgvUEIvOTh4bG1BMjRCbGhNeXJrTnMzYzZRQXhHTHJHUlp5T1hxVnJa?=
 =?utf-8?B?NFA1SFEwNXMveVk0K0h6bit6RGkreFNSSmViTHRDU3ZXaGhicUNvZVcveHM4?=
 =?utf-8?B?WXptanc5T01ZQzV6MTBSYVpFWGgrZTMxUVZjclBlL081SlQxZUVXVDMySmFT?=
 =?utf-8?B?MlF4ZDltQ0x1K3ZGVTRieVVQU1YzaFZrU3FjZytHdjR3aHJiMmFwbjVhMURP?=
 =?utf-8?B?dFg2SkVpMkNMNlY1S2ZGc1M1b29kaW53bmpOK1F2MGl1a3RlQXlZNGZDM2FK?=
 =?utf-8?B?aFEvVUVjalRyU01NVTkvK2QxOFBxNlJ1VjJRKy9iWnZnZmczMWg3R1gwajZM?=
 =?utf-8?B?a25COHpVMWJvRkRDV2xlTmNrZ1VjMERIWmtJNTVDSWkwU25MZUtYdWxCN3BY?=
 =?utf-8?B?UFd3R0RCTFMwM1RHUkpWQjQ2UVd3L1JxQjc5QWl0SVEzbmRXT2VhRWFHdy9j?=
 =?utf-8?B?SHBDS2hhZk9oVGtHRm82aGRvQ3UxOExiWEFsRno4aFJGeS9xQ05EaW1SSEJu?=
 =?utf-8?B?TER6c1hQVmRwd25kZmo5K3VwU1dKV1lhNGNFME5lVlh3UnQvb0plVUVxaWNB?=
 =?utf-8?B?c0UyTVRqQjVLZUpTcTZYczZTRDJRTFRaaGlYeFBWZjhIL3NIM2wzK0p4Yzdt?=
 =?utf-8?B?b2ZENENLWmQ2cVVBZSt3eWJxKytRMFRIYU5zbVc3SjZod1A5dHJ2WldSbkZS?=
 =?utf-8?B?L2JhVVQyV0VKYzFrVWR6S1o2TmY1SXlNc0FXMmVPQnBoZ1dpKzZvOTZHMDRr?=
 =?utf-8?B?TkRTcTZkN29xV250ODNaYVFGU1hkVmxudjh1K0RpeC90cjhYUE5LcHM1THhT?=
 =?utf-8?B?b2t0NDRkQXpJL3BaT0pjTjBlL1ZINytvTDdyNlh4YmFjc2JFT3FRWElPeUVz?=
 =?utf-8?B?Yjg0Wm8zZ3BuczZXcHhNaXFTcHN6c2JWQjlxT0RPQ0d6OVlJQUNnUG5ZYkhL?=
 =?utf-8?B?V25URENNYUU3SXBwQmZ2UU5CdWdTYUdoZ3V5VGlLRzRTaytWTWZLL3IvclY3?=
 =?utf-8?B?eTFrRWp5Y3BsemZUWG84L3VwdUF0aStlbDEzR2puaEdRR1pIZzl5VVhoSklG?=
 =?utf-8?B?NDRIaXVvamRYZndmMGJhNUkvOFEyb1J2MDlFaE9ORkNBUkdmWW0xOFJ5ZVVa?=
 =?utf-8?B?VjFkVkRBVmNON1FJZ2ZaYTE4VVIwUUtxbWtZS2VEU0JIcEE9PQ==?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f7619460-4edc-48dc-b3b9-08df50847790
X-MS-Exchange-CrossTenant-AuthSource: CH5PR19MB997156.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 14:56:38.3635
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH9PR19MB252270
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_065646_844315_326509E8 
X-CRM114-Status: UNSURE (   9.12  )
X-CRM114-Notice: Please train this message.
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIGFwcGxpY2F0aW9uIHByb2Nlc3NvciBDQU4wIG9uIFNwYWNlbWlUIEsxIHVzZXMgdGhlIEZs
ZXhDQU4KaW50ZXJydXB0IGFuZCBtYWlsYm94IHBhdGhzLiBUaGUgSzEgYmluZGluZyBkZXNjcmli
ZXMgaXRzIHR3byBjbG9ja3MKYW5kIHJlc2V0IGxpbmUuIFRoZSBTb0MgZGV2aWNlIHRyZWUgY2hh
bmdlIHdhcyBzdWJtaXR0ZWQgc2VwYXJhdGVseS4KCkNoYW5nZXMgaW4gdjI6Ci0gT3JkZXIgdGhl
IHJlcXVpcmVkIEsxIHByb3BlcnRpZXMgYXMgY2xvY2tzLCBjbG9jay1uYW1lcywgcmVzZXRzLgot
IFVzZSAzMi1iaXQgcmVnaXN0ZXIgd3JpdGVzIGZvciBFQ0MgUkFNIGluaXRpYWxpemF0aW9uIG9u
IGFsbCBFQ0MKICB2YXJpYW50cy4gUmVuYW1lIHRoZSBoZWxwZXIgdG8gZmxleGNhbl9tZW1zZXQo
KSBhbmQgZHJvcCB0aGUgSzEgcXVpcmsuCi0gVXNlIGEgbWFuYWdlZCBvcHRpb25hbCBleGNsdXNp
dmUgcmVzZXQgYW5kIGRyb3AgdGhlIEsxLW9ubHkgY2hlY2suCi0gQWRkIHRoZSBLMSBoYXJkd2Fy
ZSBmZWF0dXJlcyB0byB0aGUgZmxleGNhbi5oIHRhYmxlIGluIHBhdGNoIDQuCgp2MSBjb3ZlcjoK
aHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL3BpcGVybWFpbC9saW51eC1yaXNjdi8yMDI2LU5v
dmVtYmVyLzEwNTQxNy5odG1sCnYxIHBhdGNoZXMgc3RhcnQgaGVyZToKaHR0cHM6Ly9saXN0cy5p
bmZyYWRlYWQub3JnL3BpcGVybWFpbC9saW51eC1yaXNjdi8yMDI2LU5vdmVtYmVyLzEwNTQxOC5o
dG1sCgpBZnRlciBhIHBvd2VyIGN5Y2xlLCB0aGUgcmV2aXNlZCBkcml2ZXIgYm91bmQgdG8gQ0FO
MCBvbiBhbiBPcmFuZ2UgUGkKUlYyLiBXaXRoIGEgWkxHIFVTQkNBTkZELTIwMFUgYXMgdGhlIHBl
ZXIsIHRoZSBib2FyZCBzZW50IGFuZCByZWNlaXZlZAo1NCBDbGFzc2ljYWwgQ0FOIGZyYW1lcyBw
ZXIgZGlyZWN0aW9uIGF0IDUwMCBrYml0L3MgYW5kIDE5MiBDQU4gRkQKZnJhbWVzIHBlciBkaXJl
Y3Rpb24gYXQgMS81IE1iaXQvcy4gQWxsIGZyYW1lcyBtYXRjaGVkLCBpbmNsdWRpbmcgdGhlCkZE
IGNhc2VzIHdpdGggYW5kIHdpdGhvdXQgQlJTLgoKRnLDqWTDqXJpYyBNYWjDqSB0ZXN0ZWQgdjEg
b24gYSBCYW5hbmEgUGkgQlBJLUYzIHdpdGggdjcuNC1yYzUuIEludGVybmFsCmxvb3BiYWNrIHJl
dHVybmVkIDEwMC8xMDAgQ2xhc3NpY2FsIENBTiBmcmFtZXMgYW5kIDEwMC8xMDAgQ0FOIEZECmZy
YW1lcy4gVGhlIGJvYXJkIGhhZCBubyBleHRlcm5hbCB0cmFuc2NlaXZlciBmb3IgdGhhdCB0ZXN0
LgpodHRwczovL2xvcmUua2VybmVsLm9yZy9yLzIwMjYxMjAxMTgxMTA0LjE0MzY0NzYtMi1mcmVk
ZXJpYy5tYWhlQGNpcmFkLmZyCgpDb2RleCBhc3Npc3RlZCB3aXRoIHRoZSBwYXRjaGVzLCBjaGFu
Z2Vsb2dzIGFuZCBsb2NhbCB0ZXN0aW5nLgpHZW1pbmkgQ2FyYm9uIGFzc2lzdGVkIHdpdGggYSBw
cmVsaW1pbmFyeSByZXZpZXcgb2YgdGhlIGZpcnN0IHRocmVlIHJldmlzZWQgcGF0Y2hlcy4KCi0t
LQpMaXUgQ2hhbmdqaWUgKDQpOgogICAgICBkdC1iaW5kaW5nczogY2FuOiBmbGV4Y2FuOiBkb2N1
bWVudCB0aGUgU3BhY2VtaVQgSzEgY29udHJvbGxlcgogICAgICBjYW46IGZsZXhjYW46IHVzZSAz
Mi1iaXQgd3JpdGVzIHRvIGluaXRpYWxpemUgRUNDIFJBTQogICAgICBjYW46IGZsZXhjYW46IGFk
ZCBzdXBwb3J0IGZvciBTcGFjZW1pVCBLMSBDQU4wCiAgICAgIGNhbjogZmxleGNhbjogZG9jdW1l
bnQgU3BhY2VtaVQgSzEgaGFyZHdhcmUgZmVhdHVyZXMKCiAuLi4vZGV2aWNldHJlZS9iaW5kaW5n
cy9uZXQvY2FuL2ZzbCxmbGV4Y2FuLnlhbWwgICB8IDIxICsrKysrKysrKysrKysrKy0KIGRyaXZl
cnMvbmV0L2Nhbi9mbGV4Y2FuL2ZsZXhjYW4tY29yZS5jICAgICAgICAgICAgIHwgMjggKysrKysr
KysrKysrKysrKysrKystLQogZHJpdmVycy9uZXQvY2FuL2ZsZXhjYW4vZmxleGNhbi5oICAgICAg
ICAgICAgICAgICAgfCAgMSArCiAzIGZpbGVzIGNoYW5nZWQsIDQ3IGluc2VydGlvbnMoKyksIDMg
ZGVsZXRpb25zKC0pCi0tLQpiYXNlLWNvbW1pdDogNTczYWY4MDE1NTI5OTk5NTRjYWE4MzQ3ZTQ0
OTBiMDRjZjQ3NjNmMApjaGFuZ2UtaWQ6IDIwMjYxMjAyLWNhbjAtdjItZjY3MDM0OTZmMTA4CgpC
ZXN0IHJlZ2FyZHMsCi0tICAKTGl1IENoYW5namllIDxsaXVjajEyMjhAb3V0bG9vay5jb20+CgoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtcmlz
Y3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xp
c3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1yaXNjdgo=
