Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D48DE606A320
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 09:57:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GyUgXlbU;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=evz1VIUz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=3Km/1XkV8BM0eMmtFVTqZhRvLwtn4xFxNqphdPTLXys=; b=GyUgXlbUmv/CF27fagclQJr50b
	9ojx+H1ngmjHhxD6xn8ojK7DGlLZTkmBPo6v1mTZCbIR86Fv+vulAZYAuBkC50/KIQ19mLn/PwYmF
	C1M5wQ7tLaiaRqdrteLzs5ohFC/ENbxwK7+dB4/tInJt7z9MaXf6oicvi182v/qfzoeu6yCnHvrEt
	dtvgi6yTuvYiRRS2qc0hCMaS8y7bRynNg19+UFJ/aTkulvXcf5CgaA9z2+eojxpXzsIHeOKWlrryx
	B8r8JzzVE7hdyZ0639jrKlRvg26OHUwVb38BU3rjiYWtnnQEiU9rXOFwXZS7mmevrj2eZQIB1joBJ
	k6jIievA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKcP-00000007HaP-1seY;
	Tue, 01 Dec 2026 09:57:49 +0000
Received: from mail-australiasoutheastazolkn190100000.outbound.protection.outlook.com ([2a01:111:f403:d40e::] helo=MEUPR01CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKcM-00000007HZn-3gBQ
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 09:57:48 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rzmJHEihfJiVwH+Rr0/VrtVGxVtsGUktYXTaNYTrzrA8my6Gabmc+bwRF12LEyEiYcVr3bn9dD1iis3LCGubf7dwE2HYGc1sIvZXJFBYtB6S4l8QnO3cxJpqpc0UcqONr6X0I3QipK9l3z3p9WX8+qrylvgRJxtSlJrkOraJWqVHKbq4yfQbE0JM5mjKDrbjOSc4c15G44dG6Q1K7mgTJ5oHXlHE1fb/zLGBiiwUUHIDVQsYoIQh+2JA7iLheff78zp/KH1cL4esFvYbbIxpIR1iBymN/v7PglrTw0EG9sSbADtoMK2QwA9pPPqOzjgaHdGD5rsBn4gIP8OaWuuwyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=q/f07Gyi8hf2ceIjATxivGJbAlBn+8ANnIiVRJ/IU4Q=;
 b=OsQlse0YqvmfBN88zGag4TIVWTfqgHXSIHRZ+HqGX4rHvCjy2YSb4pTmei6Fu47myBUkfnCdIKxa40w3AxR1LpgNt4Jxkz7iUmQtG1ZXqZeI7zo3mkZzGZeBKQO0kOFNHdHXMH8+ZoJYzbNoiNz6rqK91obkc036kFo7kt2NxvIU5NlRLnMEA3Do2wX8gT6FciYIvEIYwxfDDxQZiKYMKfrwIk2kU3mNuiarxIhszse4BJKIUUxeNReTGycyXwkq07Zn36YFb0GDmol/PJRTKWa2itaJUUFUEY0JaRqj7tj1XMmv51Kw7hYi0jHHdfXXxcz7zE2eLtjMnYspWnXMuQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=q/f07Gyi8hf2ceIjATxivGJbAlBn+8ANnIiVRJ/IU4Q=;
 b=evz1VIUztUOgp+63ogcSTOHJSjWYYgfPoyi3UOQQFhKWnrp6p4WtoFTo5ouPESBoLUCOQP+sof77Stslo0FK6dF3upfnahkZGa85nX6gVlRpIrPYjGnyx62AXh+BbT2neFgly8P5dvzovYAkQI/Jo9rO0MHR1Tn2Ff8MKxZORs3hxn2t1oaPlYWfWmyiRepE5eXbUoX2IXskIRx9+XpL4Dm0ArKS0xJ2SikbQAz+yFZdF7IifkuoTQdtx6TkwrqOfqoyDyfV3C8AyWpDP09mLl1rlRSDa9mmRD1xFUSdEkl0BbPTmOfo3R3fBJ9OfDhiaZZa1Naxy6C50aJ8BSkoXQ==
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:261::8) by
 SY8P300MB0758.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:292::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.13; Tue, 1 Dec 2026 09:57:02 +0000
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222]) by SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222%3]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 09:57:02 +0000
From: Fengwei Tan <tfx2001@outlook.com>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>
Cc: Fengwei Tan <tfx2001@outlook.com>,
	linux-riscv@lists.infradead.org
Subject: [PATCH] riscv: Fix comment placement in struct kernel_mapping
Date: Tue,  1 Dec 2026 17:56:37 +0800
Message-ID: <SY8P300MB00419E568561B9AF5F0E5500B54D2@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.56.1
X-Change-ID: 20261201-kernel-mapping-comment-dc3a2e03dd62
X-ClientProxiedBy: PH8PR02CA0024.namprd02.prod.outlook.com
 (2603:10b6:510:2d0::16) To SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:10:261::8)
X-Microsoft-Original-Message-ID: <20261201-kernel-mapping-comment-v1-1-1fc7b3a3951e@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SY8P300MB0041:EE_|SY8P300MB0758:EE_
X-MS-Office365-Filtering-Correlation-Id: ca705214-053c-415c-7ab1-08df4f9172b7
X-Microsoft-Antispam: BCL:0;ARA:14566002|25010399006|4140399003|39105399006|24021099003|8060799015|19110799012|22141099003|260925184616899003|5062599005|15080799012|5072599009|6090799003|41001999006|23021999003|22091999003|24121999003|40105399003|26121999007|3412199025|440099028|26104999009|1710799026;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?Ty8rcExlSldmdmI0Nk1OdVIrOVJhQ0l1Ym40Z2tuWFhzQnA0RU1zS1NheHFT?=
 =?utf-8?B?VEczRFZvTUJTandCWkQ0ZzJKSk9ReU80NXlTc3p4dzUwaU9ZUDhMLzl6RTJp?=
 =?utf-8?B?amVTcHN1ZkNnSXYrZnZxZTJjTWZhVFpUdjRvRmN4M0FPVVdrbkExQm9TTVQ1?=
 =?utf-8?B?V1p1YUF6MDA4TTJmeS9KbFhuTnJTTzJ0QjJXVGlYWDBmRlVNYWtmWHdkcUhu?=
 =?utf-8?B?aXFXaWZKWmE0cmlSWVlMWk54Q3BKVnZpbUpMcG5JQkdLa3JSOWg0S21SWGww?=
 =?utf-8?B?cHkzbXVJQUhKc3F2U3FJRXJKcmNWL2VkUWtkS0U2RXBNcjRWR1krYnlyLzFC?=
 =?utf-8?B?aTVNSkhBendHUzlLc2xWZnFOVSswWnZlejZVamM3ZWNIa2tBNWt1cm1PZHBY?=
 =?utf-8?B?MzEvczBQMVQ0TWVRR3FVWUFIaWx3MFVoK3BOQTE5cktKYlZjZHBSZXU4MTRh?=
 =?utf-8?B?WEU2UkZqM0hzOFRHVlMzY3ZJR0ZxTzRVNllrK1hyTUtaMVE2RkNFbXhCcm5h?=
 =?utf-8?B?K1hTdnZvcjlONy9JelZENFBDS2JCRGJUOVFZTWRabmcyZUV2elF0dm1icFdT?=
 =?utf-8?B?dHd5c2YzRHpEVEgweVIrT0ZUbEszdExaZHdpTHNSd3dzRjZ1dEhIUDN0VzJ5?=
 =?utf-8?B?dXRJM21TU21CUDlYS01ud2pZcjlhcTN4Mm81QW5mam1YalZOcFpDbUVMcDlv?=
 =?utf-8?B?YkZXdVlac2lXdHNnSWsvVXVWMUNQZEZiK1hxNkRITXkrZFEzM21Ec2RMSWgz?=
 =?utf-8?B?UE9pMXNtUVBVVUxWcnFmRWtwQjBhdTFsdlJYdVZSUUNveU1VVUp0TGs4VlpX?=
 =?utf-8?B?eVdYMW01YncrUDh3QXMyYkpwa2ZCVmRjQUNCU1M2aWZGelZLZUwwekJzeldM?=
 =?utf-8?B?c2JjaGFuMHEydGVWNzcxTVpFN2ltNDVUQnNrckwvQTVuQ0t0bDVNT1hDN3Iy?=
 =?utf-8?B?bWkxU3Y2ZnNHY3B0cUI0VkFVTzlQciswME5sUmdyaEJvdjB2SU1PTVBDVXJq?=
 =?utf-8?B?L0ZocWl4ampsa1FjanJUSFR3RU1LT2Z1TEM4dENKNUQ2VzI3Y2k3ZnVSdHZ5?=
 =?utf-8?B?MjdEUXNGb1VtSnVJU0VzVGxBVFYwYitWZGdhUEUyQTRybSs3N29YRmtaRGxS?=
 =?utf-8?B?eHNEOXM5ek80ZWJyUGt2ZStiSkFFenR3TnpHUld4MnhQc1VRWmxUTWJxdUZX?=
 =?utf-8?B?NnZML05IMkNHSmYzL1E1U3h4b3BKOCtTN1hJQTZRdU82cHhNSmVqTWdxMWp4?=
 =?utf-8?B?OGUrdFU3K2lFeEpiMmx4TytOV3dVakRYK3lLazFTekpXQ1Vxd2FkdG5MUWVM?=
 =?utf-8?B?MzdDQ2NqZXo4TXVjd3U3Mm1mKzhIYUV0U0h4eEVjU2pPaHhzdFVwbnpHVkVB?=
 =?utf-8?B?R3AvekN0YnFZS2R2T2JxV2tPSXdZMEhNM3o2QTZRdDh4U3hsY0RGZ2xFd05l?=
 =?utf-8?B?WjBZZCsvMVJTZlhqTVZJS3lsZ1RXWHcvU3R5dnRCVHk1T2pObkZUNGxvM0lI?=
 =?utf-8?B?TFY1SHhUZEhJL1B0cEdKOWlIUFFYWWphZHFkS1FFa21JVDFkRDN1eWxhMFJt?=
 =?utf-8?Q?ZVcchOuzBV8ToqpgFjcio6ltY=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bEIvNGFJR2g3UHYxWk1sVkpsQTZwTnAvL3hvUnlKT0ZDK2xIcTNZejZFeXpJ?=
 =?utf-8?B?bzZDWHhLVmNMaGpCWUZaZHU4bjB5VFRjdC9WY1BSZUFxaGlZT25jenl0K21x?=
 =?utf-8?B?WTZkUXdCQzkxSjZyaXJVYmI4RE1UeXJqKy9aY0xWQTVMUVU4ZUdCYVd5RlZJ?=
 =?utf-8?B?enA3ZkNKSVE4NmNqdlN2aGdkYkpnMXY5Z2VPWi9WTEt5aGZ4c0tKMDdmZGY5?=
 =?utf-8?B?cnF1UkRLc21wcmFVV1BwWCtmeEdwODdHMGo5UGc5STdxM3hJYUR5OERpSHkr?=
 =?utf-8?B?RmZUSlBKMkZhSFVuTXdjN29keWVQSVd3eCtKek9oOHRKRC9aSlBuMFhueXdz?=
 =?utf-8?B?RHY0dTgwMHd6bWdZbE1FdkRMZTBKZFFBaXh5ZmVnS2VtZUg3dkxMSlkrYTNh?=
 =?utf-8?B?VWxwN2RUYm5XMzBSczl2a3NHUWl3NDVxUTFIT09NdUhLcEVQQWJKV2piVHF6?=
 =?utf-8?B?SlZBYm5rZkJZTUF5OTFlVXUveHdvNHNVYzJ2TXVVVFIxajFFUFBEWDV5N1pT?=
 =?utf-8?B?STZhY0hpdEgvL0luZlBtNG8yREFqME96MSsyU1VVdmFXRWNyTFhsWEtxc29n?=
 =?utf-8?B?amR1MkNUUUR6S2xydGV6NC9GYmVLY2ZLSmxNWXZXdnJNTlpNcGhxREtENjJY?=
 =?utf-8?B?b2p3a01xU28zOXZOV3U3a09lOVczeWtsbUE2ckp5aFM2eHFjYmd4UCtVVWl4?=
 =?utf-8?B?aHBLaTkrVnhMREkwY0FLL05DVTZxaXNWUWc1VDlBbTFzVW1TVEdXeGtKcVBU?=
 =?utf-8?B?Nm8rTzJWcW5WaGlkWEFycEZtZE1MQnQ4QjhZby9CRm5IK2pvT3MwNFNjS3gw?=
 =?utf-8?B?WisxSWFHSTBiZEVmMWEyV0tGcHFMOEpMNDgvVFlGUmRScDdrWDNKL2RwL3Jw?=
 =?utf-8?B?RjVJdTY5WUV1RlpsYWJGcGdMeXYvcDhGYUZ5c3dremxva1MzR0pEaU5wWHhS?=
 =?utf-8?B?dU5XdmtodUlxN0dSajg4THZtVyt2U1BDazhpZlBBWEh2SWFpcUlsOURCMk13?=
 =?utf-8?B?cDdhcGF4ZnhEM1c3YVRneVgxMXpJODhZeTE3cVB3bVlENjNLdkc4S1krdDhl?=
 =?utf-8?B?Z1lXZEIrZjVrQjlvRmZwV0cwN29HV2E4LzVDSmJYbHJWQ2NoYlNJYk9mZUc4?=
 =?utf-8?B?N0tyMVZiTVRsVklBUkhLY0w2VFJIUklBVEwrMEVBaGVQVFlUUjBya2ZDZ0RM?=
 =?utf-8?B?VkVrZ0lNR1A4R3d1U21DcUlCbnVhelB5alpWNDNYd3VicDQyVG1WZWh5aGtP?=
 =?utf-8?B?V1IxZkZZdytSamtSMmJDSGVsNW1VWW5GaHQ4TElteWZkbE55b0ZiYzl3em04?=
 =?utf-8?B?TVRMNFo0ZEFBdGZNL1hxeUZRQ3FBSXI0SlFQWlZpK09kZ3FiSmcwREQvTU5x?=
 =?utf-8?B?Y1B4VG8zSkVJY2FxeE1YdjRwbXdlbjE2ZHFuQkc2Z2NZZzJEdjI5a1k3aGtD?=
 =?utf-8?B?QUJSbG9xL01xZG9wR1V0azBuSGh0THZJS0xmSmRZc2hTSlZZbmU4eWpmRjFU?=
 =?utf-8?B?Vy9oS3VJSFFWVHcxS1F2STUrb2tHQm55Tm5IRDlkWWMyUXR6MXRvQ2hEK0xt?=
 =?utf-8?B?QnFTQnJjMHp1TzlRM04yYS9VOENCQmdKL2ZVazFwRFIyRWYrV3VYNzFZOEdh?=
 =?utf-8?B?VStlZ1hmeVAxTHZnazg3S3lUMmZmVXFFWnNKWW1OUk15Q1BmTm1POWt5Q1ZZ?=
 =?utf-8?B?eHY3WE5mcVhZYmswcjlBK2tpTTRWdzhNTERPVmQ2b3IvRXFYTlZ6bkMzUTU4?=
 =?utf-8?B?RGN1eHZ0bFk1Ynl2WXVHM0RmTFJjOFBLUTM2NVZlRmFOaTNMQmZpYUhia0Zu?=
 =?utf-8?B?ajJrOXNQcytBNkZsQ1J5RjFvam5ZbHE5aVBoWDlHMjZCT1Q3SDQzSkFUc2Z0?=
 =?utf-8?Q?zS7oMPt9CgvB/?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ca705214-053c-415c-7ab1-08df4f9172b7
X-MS-Exchange-CrossTenant-AuthSource: SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 09:57:02.6215
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SY8P300MB0758
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_015746_933973_D0DB744C 
X-CRM114-Status: UNSURE (   9.47  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The comment "Offset between kernel mapping virtual address and kernel
load address" describes va_kernel_pa_offset.

Commit e1cf2d009b00 ("riscv: Remove CONFIG_PAGE_OFFSET") moved
page_offset into the non-XIP branch, and commit 9b3a2be84803
("riscv: Remove support for XIP kernel") subsequently removed XIP kernel
support. This placed page_offset directly beneath the comment, making it
appear to describe page_offset instead.

Move the comment down to va_kernel_pa_offset. No functional change.

Signed-off-by: Fengwei Tan <tfx2001@outlook.com>
---
 arch/riscv/include/asm/page.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/riscv/include/asm/page.h b/arch/riscv/include/asm/page.h
index b4bbae55e931..b67bba2e070a 100644
--- a/arch/riscv/include/asm/page.h
+++ b/arch/riscv/include/asm/page.h
@@ -93,8 +93,8 @@ struct kernel_mapping {
 	uintptr_t size;
 	/* Offset between linear mapping virtual address and kernel load address */
 	unsigned long va_pa_offset;
-	/* Offset between kernel mapping virtual address and kernel load address */
 	unsigned long page_offset;
+	/* Offset between kernel mapping virtual address and kernel load address */
 	unsigned long va_kernel_pa_offset;
 };
 

---
base-commit: 2359fc3f3501b9de725c1f5699344c3ad11ac607
change-id: 20261201-kernel-mapping-comment-dc3a2e03dd62

Best regards,
--  
Fengwei Tan <tfx2001@outlook.com>

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
