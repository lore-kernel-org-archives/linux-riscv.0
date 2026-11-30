Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9416F606A320
	for <linux-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 11:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z7uqXkNh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=VUv0wqoNTO/D/1JAzTDJ9PDNWlIFphQqYCcHcMEaoTg=; b=z7uqXkNhEMUvD/lWed04rHSY8s
	SXL9Qc4Ois5/RaKGolIianajkilHU3VrAbUgD9ljPS/EP3AqdozOxnB781XAz+wF6T2wHU7RqW6sO
	GkH7kx03Dp6HALpwIe3bqSPFk22WlQMWdntX1KrZYMreC6rqKn7mNnyED9NU2GpVzwm6NXQZsyPAX
	ln6BsRoFTMn8Bwa+NKxUSC8wXkTDStk4eWyPIctlxacbECzcrbfdhb0lL6Qh8GdLRVGOSl2LaiN2x
	NqnpRiPIrHQF8SCKqr3DJKX2ql9/nbwXdNf0MDdeYDPYIuteLSQt4D2Wkzc4Sn35vfn7I3jEWeDAh
	i+cm+v9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzT0-00000004Jdi-3cL2;
	Mon, 30 Nov 2026 11:22:42 +0000
Received: from mail-sh0chn02on2072a.outbound.protection.partner.outlook.cn ([2406:e500:4420:2::72a] helo=CHN02-SH0-obe.outbound.protection.partner.outlook.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzSy-00000004JbL-2M9f
	for linux-riscv@lists.infradead.org;
	Mon, 30 Nov 2026 11:22:42 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=IHBO8WZa2f4n4vEPCNHVFeRAUIueih3u3oyzV2CIWg8ydMJNfCTTdyA9JGaFWNA7tGs7kiL0bTwwShV1a4cjTY8I48TVMCvS0iDTK0tjnH9e6H7bag9YurRTOnKyzRNsFgJL0VEDfGK/gKNcGYWMyjgC8zV5p0Y82ZFxl3VFALC7vbm4Tx/CMpYsw7jly76xBtsEJgREMSDIT1F9HTW/aRcQ99nb+0IA/za2oTHu0byAxxBSSklmmagk5yoyAMDuSj44i13++X8t4+bnKdN4ZfX8R+yEFzj0peF2Ftt5S4bBoDlSMJ1c+XdXBf/Od8mwzpy1Vo21gfNCQsM3wycEfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RnlnsmEe53I6fbqt+wiaXjSw5pnQdiSvpO3aI2hNqyU=;
 b=iWxixPiQ+r37l08zKhNGADMR0LE6h/eKQ+2UEJ0/b+qJYdsTD7FCYkVxwARXwt9ZnfsPOJaHNJ5kahkF2AOqTndebYueGPE9gNN1wW668dY4q794oih3MRDZ1OBarv232vZ2Vu8SZxmb4CI+26mbJ276knUfJL0Creo1PT2yszBLcy3cuQHrgpCvJgulJQ5LBfK/AFebLcExTqfZdclMUxW5xgDeRMNUlBLtbeHDTIpx/W1fYuXnCy7Au2crjJRcwO3irmXw0joVonTaayAPaN3+6eI4NEfcKi3umPsuWiV1w7y0FrwQicHsuzrJTAJhVtBQhtusrRzO9yES4AZLcQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0680.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1b::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.17; Mon, 30 Nov
 2026 11:07:50 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%7])
 with mapi id 15.21.0615.017; Mon, 30 Nov 2026 11:07:50 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu
Cc: alex@ghiti.fr,
	rkrcmar@ventanamicro.com,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH] riscv: sbi: Pass system failure reset reason on panic
Date: Mon, 30 Nov 2026 19:06:43 +0800
Message-ID: <20261130110643.2414998-1-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
X-ClientProxiedBy: ZQ0PR01CA0034.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:2::12) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0680:EE_
X-MS-Office365-Filtering-Correlation-Id: fe5b54fb-d508-433f-7a55-08df4ed22c0d
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;ARA:13230040|52116014|376014|366016|1800799024|23010399003|38350700014|10067099003|56012099006|261021135927099003|261021121427099003|261026140227099003|261026121527099003|261022105027099003|261021123027099003|261009223027099003|261028144727099003|261102123227099003|18002099003;
X-Microsoft-Antispam-Message-Info: hkf/+vQcv2A97QOFvt8gy+gBv1vnBqdzLODK2cIWxSWp0OOEWToWFdMVN4TAN3j2C5ihjb8PfMScA/leb2bffbK2uVpDpAgvfCbpWM5CQZoPpacoujGPgKQj1Q1KbMPU6LrVSjAEiuE243JMyAtUZ2bsbDOtZFJzzgTkd3XKCnTIUtXMbVPKzkhHoaUlRSwjowz4sb1U6eZN3LiqvYqmvn5vkB4eaCc1/bgDF7As84NuVFqAwoNAVc4lOkg4tPFb2RrkbqyfvT2c7h0xHY1UWxTH2oM798y5+1jWT2tySV5S/+lkuQ5REkHDEavEXQTrrIxvmThOP5oAlsyGT7uCg2Jmf4T0FiCZsmplppxFdtSjtDD6DlOmQftyQExjrb/4dXqGoDHV7AqOFEpKS52hx7ZHEbcU9ZMXMqGUjJo+uvKWlL68DtOUircSVZ3dLondo+G7gLUOF2xtupU+thsHoLShy0WpfbeZ9Z+u1br+2S4mj3PGpdNds2PdTySeQ9YwCi1WQArLPmInLmiocowhX/fQiyzVdfSGihUTbY8RqCDs8jXGf7uihk6Pw4yLac+l
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(52116014)(376014)(366016)(1800799024)(23010399003)(38350700014)(10067099003)(56012099006)(261021135927099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021123027099003)(261009223027099003)(261028144727099003)(261102123227099003)(18002099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?PTRXRbbsEti8y8318UaxgbYoiL3aDZz2ENg630fYoy/ktWJorvy2fxIoDXs6?=
 =?us-ascii?Q?d5KgiIELhw0rU3GZZfIWzk12fK13ZizpmwnD098htnvbD8rA6hffecsgjIz+?=
 =?us-ascii?Q?HBT3KSvBNgid7h6z6Yqlkf55vDnExNaDlqKW0sowjp/eosd9xRBn0F0k/9sN?=
 =?us-ascii?Q?u6p8e1Zw6L9H8rR+r8G4xEB7kKN2EW6ryhp81Q8Y8HNGYruQyIIavyTxBiXf?=
 =?us-ascii?Q?MD2BOUzU7IGxH3a86Rj+V9xudzzpLXzv5fkW2NKcEr9LAziP2Yf4C/tdQH3o?=
 =?us-ascii?Q?zUwmnOdsAGBdW5zv0PpE1a2erj3j97FVtfqrZu0CoLGU1pr0etX5vRTJ8VIN?=
 =?us-ascii?Q?J9gjLz+FL9sOxGu5r97DwQvxrh9kavN0CXfkNMnVHogES1YKu3EyaCmc49Rw?=
 =?us-ascii?Q?e0IESv7BOCD7++d3/PWmDJ3CkUxeA5ccV/pBOuZHBVy4tEvwzTUqmPOEbZGh?=
 =?us-ascii?Q?LxL1mlmJGAS4R377yP+UVmF/fxeWahCj+uMeKp+Sf3p/SmZRisrrw2+DJkci?=
 =?us-ascii?Q?V//0OgVrLO6qUga3nX/Q6fydiuoWNaBYT5Q8p6QSViOxSNEvrN10oGYS1iIy?=
 =?us-ascii?Q?bHQ9Bp5Z+PB4mMnxgTxE7j0s43Knpg1y6l2yTssNt9yWLD44kL2nYdQb0CHH?=
 =?us-ascii?Q?OZad/Vgph+pmHKSOugMSSByFxEfnC/6CvDVciOQTDY3m+caFTvOUfmgOKfc9?=
 =?us-ascii?Q?ZAmYIuGwe3skY3GSSjtAOqTTp/caDOsEN4HEnoN/B4lML9k/j+22cqHDT6Vg?=
 =?us-ascii?Q?SJFSFTRMq3NnYNMQkduP+OlWh0af2M3IkBQjCD2st/GE9OHutF3aiQY3gKOf?=
 =?us-ascii?Q?L8oC7eWfiHiXu8mt/FSi7mTVZxk2kboMtnRxy0WofhTTDWRypfX7TR+lonZD?=
 =?us-ascii?Q?Lf42V7WZwVPEWmIxkRZ04tneffPyxp5lEOocEGvRz1dnk1sGMl+KRGKQ2EGy?=
 =?us-ascii?Q?cCeQooSiOUaN74AkQMSTcJ62sE+sUhb/qtnWQyt93YwDjVJT+RB3Dn9rQWLn?=
 =?us-ascii?Q?s4bGJ7GeMZhvIy+bJbRTIBTjEMQzw3WcUL2Moql3aGhuM4opdKQqpZ23dm4L?=
 =?us-ascii?Q?NGX82yXohZaQoLCNG9JGXTpLypirzDtvl1z6cJ5wqYipC8qGqZjXH67c/9JY?=
 =?us-ascii?Q?3CEVlvWhgReAeS5PC61Dh1uLyEPbT+uOEuEh5wFW4xoDVlg/cMdVA4rT7RkO?=
 =?us-ascii?Q?BRHAtXfSdsuHATFB5pt8lju1ZGWcYfZ98vcDZnyM77lt0D5PkgStt+DYMWeL?=
 =?us-ascii?Q?rDU75FD+CCOghJAdAklIKnsjn0Ked1LVYgHj6u70wMW8YFQsdYk2abSaAM1B?=
 =?us-ascii?Q?a779V42v8RDxk4KbXYEskxALb7sEUcKyXLC4rGciXWztPuUagos3PyeSX3G8?=
 =?us-ascii?Q?lNhGe+JN08ExZNk/m4xpKVTd3WvIWBxwj88eua0xqdlK5QB2nv8aKOZ6paYK?=
 =?us-ascii?Q?0fwChJ/WEL/TbSQkDSTPS2j96DFvxuFIOycPNLZDOFEfRkYp95ClfWt9oKnx?=
 =?us-ascii?Q?CK8qPEC8O0tDisixrC2ybir+JDQsaoT4XAAzGOqUWmEap0oTrRaGc0oQDOMw?=
 =?us-ascii?Q?4lMoaVMx3T4O6YfcR0ivwFKZjFbFi1em6DiIxzBqVpqHlhbBx33GGZ8RQmKp?=
 =?us-ascii?Q?QfNpaVSFTBGzu8S8v+bYg48i90Y95KaMdD+1ia2rSJ0oK6Yb8A0SQTa83HXL?=
 =?us-ascii?Q?xY350BEjKfEtyQZ9Az9Q8b1no3zNgStmMYVJn+7fdoiGJrtShRHllLgm6CCn?=
 =?us-ascii?Q?3Sjy09DiTzhMZsg74mGHjYdjvTPiPs4=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fe5b54fb-d508-433f-7a55-08df4ed22c0d
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 11:07:50.1586
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nO+0c96aww+Y27MdcdLEHqdVON2VIHMxGzQBv/uPSvl85Gn8YWVMDia53SBwEQJLQCTQ+fa2DCMBQuWMlJQPmAPu7goW3PhLBDLHueqYjqU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0680
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_032240_598043_994540D5 
X-CRM114-Status: GOOD (  10.84  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A restart from panic() is sent to the SBI SRST extension with reset
reason NONE, the same as a normal reboot, so firmware cannot tell a
panic reboot apart from a requested one.

Pass SBI_SRST_RESET_REASON_SYS_FAILURE when the restart is requested
while a panic is in progress.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 arch/riscv/kernel/sbi.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/arch/riscv/kernel/sbi.c b/arch/riscv/kernel/sbi.c
index af1ccea222f1d..e44f23c5ded8d 100644
--- a/arch/riscv/kernel/sbi.c
+++ b/arch/riscv/kernel/sbi.c
@@ -8,6 +8,7 @@
 #include <linux/bits.h>
 #include <linux/init.h>
 #include <linux/mm.h>
+#include <linux/panic.h>
 #include <linux/pm.h>
 #include <linux/reboot.h>
 #include <asm/sbi.h>
@@ -515,10 +516,16 @@ static void sbi_srst_reset(unsigned long type, unsigned long reason)
 static int sbi_srst_reboot(struct notifier_block *this,
 			   unsigned long mode, void *cmd)
 {
+	unsigned long reason = SBI_SRST_RESET_REASON_NONE;
+
+	/* Restart requested from panic() */
+	if (panic_in_progress())
+		reason = SBI_SRST_RESET_REASON_SYS_FAILURE;
+
 	sbi_srst_reset((mode == REBOOT_WARM || mode == REBOOT_SOFT) ?
 		       SBI_SRST_RESET_TYPE_WARM_REBOOT :
 		       SBI_SRST_RESET_TYPE_COLD_REBOOT,
-		       SBI_SRST_RESET_REASON_NONE);
+		       reason);
 	return NOTIFY_DONE;
 }
 
-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
