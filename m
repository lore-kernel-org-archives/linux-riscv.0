Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76A44606A335
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 12:00:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gO/d2rJU;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=C+aNoRQW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Message-ID:Date:References:In-Reply-To:
	To:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EkyaLjsOHgHv9a12bkjp+WpHFp7pvFTnjn+dTiCboWY=; b=gO/d2rJU4TPpkuDaIrT81tm9sn
	011kCFJTELwKlKLEpshHrXWrTADc5qV4+kXdf8BxA3b+e7K04jDrFICeMnMNvPeIHIHmAUSMppD1s
	n4iBx5CyUupZ5x7NwLTyRTY2xV4L8coG5M9tJABAj71wBmmnhDENuhDID3/wzWYvC4txjG2qh2LBk
	idPKvBWtwkLwsYx6I98lg7VEhkGlROYNnp7w3zPU4Vupo6zh4cKOkC6vK4Q3z3uVlhrwS+u4UqdGw
	LlCr8//V5/SrP4h5gX4VHLz7GWSStREYaZqEpKCZ8CvpRvtN7xgFapNehJXJwtpV3rSM0Ww4+nmFv
	dqlPnxKQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRxB-00000000DMv-1L2O;
	Fri, 04 Dec 2026 11:59:53 +0000
Received: from mail-francesouthazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c207::3] helo=MRWPR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRwk-00000000DC5-3X3L
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 11:59:51 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jjE5ZJHeRuFtLjdyA15aIOrKN86/CeQJpKIS8pcm+AlpLOuX03aIn6JkArOlogrZR/vkgJwdVdd/1SoU8nlZcpaAZXfGTdk6fgf6ttE5DP0kqgUUnM5tdklisbA1GTaMiw03Qg2xlZ2EUe9GFKoCFVvy2J2YHMTD39cJ49xZNX4ZRevOi5SVAnztkbbKaETlVihsEeGZXVkTS1GF1rx0IOtpgIr7J/cDohY9opvXLg1fI0y9NRCqRsPukXyrzAwDNk3A2Y/lr7oOtCas0HMN8mojOE3AxZg39mQw+sq4SEly49IvTKwhcjAJYfjzoWvW1I3thWTgIM/QZwCBeRCzzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4IuvqV5S0e5Tei2w3j2Lf3LOE7VXGZb5+H19aZhAMZI=;
 b=xOc2zysNge8Wy+/+EOfOxE4NG/tgFyeW+4muh37HQ/5K02HdFs+fxeUmFkgnkoIJhni2DfDlZWq0nOCfVfCzorSMxZGMmcgrnPDOUqVjX+CwsPu8to8wdbFcBetxvP7skVCUAXTz71VhOTWFWqY/BkV6AVCHJSeKbkJMIzK+wd1rqqvpTYeIcA4J0d30auWDYAYrfhWsicFXu6YrObW9slNlkv6lrnY3ebwdenGdDA9inbpIvIUnZhcQLdfiO3Qysy+hyi9SUz2U3tzyozuYrnaAM7b1Ygv0eWGZWTwXoAeAYUFM8GSsglh/pz78OjbSF4BfWpRLuReIJpRKiZYEaQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=gmail.com smtp.mailfrom=axis.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=axis.com; dkim=none (message
 not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4IuvqV5S0e5Tei2w3j2Lf3LOE7VXGZb5+H19aZhAMZI=;
 b=C+aNoRQWdFSruBIPXTzG2X1vYjc2I7E5QIjkCACCn5apZlTQLXM/bbwhZnYJMCV1Yc5kh8rlw7PbMcqaaJ94BmGWrsPGBwWhnF7MuOy070YOyHyjl2zS9e6M1PvefyFZCp1gXhwet0SUpM8ld4aSF2ErpagsIlcL8pzEZKYMzCQ=
Received: from DU2PR04CA0181.eurprd04.prod.outlook.com (2603:10a6:10:28d::6)
 by VI0PR02MB10572.eurprd02.prod.outlook.com (2603:10a6:800:203::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 11:59:07 +0000
Received: from MAD0EPF000008AC.eurprd04.prod.outlook.com
 (2603:10a6:10:28d:cafe::53) by DU2PR04CA0181.outlook.office365.com
 (2603:10a6:10:28d::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 11:59:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 MAD0EPF000008AC.mail.protection.outlook.com (10.167.241.185) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Fri, 4 Dec 2026 11:59:04 +0000
Received: from SE-MAILARCH01W.axis.com (10.20.40.15) by se-mail11w.axis.com
 (10.20.40.11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.1748.39; Fri, 4 Dec
 2026 12:59:04 +0100
Received: from se-mail10w.axis.com (10.20.40.10) by SE-MAILARCH01W.axis.com
 (10.20.40.15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.61; Fri, 4 Dec
 2026 12:59:03 +0100
Received: from se-intmail02x.se.axis.com (10.4.0.28) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Fri, 4 Dec 2026 12:59:03 +0100
Received: from pc66231-2602.sto.se.axis.com (pc66231-2602.sto.se.axis.com [10.133.4.42])
	by se-intmail02x.se.axis.com (Postfix) with ESMTP id E99C2158C;
	Fri,  4 Dec 2026 12:59:03 +0100 (CET)
Received: by pc66231-2602.sto.se.axis.com (Postfix, from userid 21940)
	id D7C35305D587; Fri,  4 Dec 2026 12:59:03 +0100 (CET)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH] dt-bindings: mailbox: th1520: add compatibles for
 other mboxes
From: Kanak Shilledar <kanak.shilledar@axis.com>
To: Icenowy Zheng <zhengxingda@iscas.ac.cn>
In-Reply-To: <20261204-th1520-mbox-binding-other-mboxes-v1-1-4781f2658f52@iscas.ac.cn>
References: <20261204-th1520-mbox-binding-other-mboxes-v1-1-4781f2658f52@iscas.ac.cn>
Date: Fri, 4 Dec 2026 12:59:01 +0100
Message-ID: <179638554165.2008714.5002067533963413739.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=770;
 i=kanak.shilledar@axis.com; h=from:subject:message-id;
 bh=KV4qgjppzjpamQe6ejy2fDogheGdny5L6HtV+FrrWMs=;
 b=owGbwMvMwCV2JPnG7+2HZqUznlZLYsgWWs3+12j2zR1eXxnrH0y+UXk8IWIWn67NrOC7fLVtb
 AdNfW/87ihlYRDjYpAVU2Q5Z7Q9en/yP9050k6XYOawMoEMYeDiFICJTChiZLhzY9+rRS41J2a5
 +e420Zqzvm7CTzGZrITd+9s/vmLwZu5i+Ct0L61KWHr1SUsrV+Nqicu2iRZLDntc9wrO21SbcL7
 rCy8A
X-Developer-Key: i=kanak.shilledar@axis.com; a=openpgp;
 fpr=CDB0F1C8EAD5B522C7B3A77928221FF065DB55F9
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008AC:EE_|VI0PR02MB10572:EE_
X-MS-Office365-Filtering-Correlation-Id: c3dc08db-977a-4908-de8f-08df51fdfe6a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|7416014|376014|1800799024|23010399003|82310400026|10067099003|56012099006|11063799006|261026140227099003|18002099003|22082099003|261022075727099003|261022105027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: dUa2iR6x3s0F1pFyBMleIBFcqg6o44yC3MA+C/9N/reTMrhoveQZBnOas+pbD5ZhOUDN3ultZ83crVFf/PShPEDQGe/QTBJ9Ux8XPZJwBCYU5uP/0DrsiKW9jHZ1CXk0UuEGFSWcqtZRUsg/Ce2DhwV0vkmPH76gIbcpOYukWPV6snl39c87ht6b3x2bakhXOZnpi129zlxaWQ4MqzcWUBr0TsCTnNccpKPg+lPKRRZFZZLMQrKEXRhtHiIkiZve1KW8J2n9kQL28pK4HQ0ATnDbYhf73JznYSflZMSa2d+x87xlvYu9ImXGWFVGsWF/ZxtczcDi0XAsU9iehbdOwsUnRwK+cF4XVy5Lr2GmZZzpt+QtbVcwgzzgOcdH+mHSDA9XdsiGQNKN+sv+OHBNdt68NtrpPP+Yn2ZJHCGFoXSS/bNOy8K2eTuQh6eIJvf1cMG/Nk8O6rhPBLnoHAkXpMmCTDK1gkNPHCWtD881xVNYRXMAddxUDCY/HeTziyYFmEBzOdv/v05F+B6fvYHY5FI+AC+xqHYoiPfwatqQpU0NYB+kKHLdz5uDh5dGqOWSF2sLE4htSF1GP+JoT3rd7bIPQYWf1CLbEVS0zRJJ9mMVTr2RBUd7dEJuBpVI47NYLyxAsBUjAXZkKg1alpqzvCfm//ug+ZH7nRMBYz6wH+fF4eEKkh4Ni77z6+yPXWaBktAFxfWmARsCXwg0xZXuYw==
X-Forefront-Antispam-Report: CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(7416014)(376014)(1800799024)(23010399003)(82310400026)(10067099003)(56012099006)(11063799006)(261026140227099003)(18002099003)(22082099003)(261022075727099003)(261022105027099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: gE0mqCL9bfSSMOQb+9cr8vPggfmtBfmD8qzJTcTwR5Zfdu2kdsNXeshcJElzS/qD0ViqXwe4ijUkTtcmrHtGwV5vPBzPh06mcbmvNz0ozTjYeJlPRXZampXCq/+hwvhsJ6n9GjrqCbBDo/gSbVbDPB5ktCU87/0SGQ7jJPqfOMvaFv2GzMQalK9loBnAIuLIigWl4IYAZ0yo6r7QAa71k/heU+3f/4DGW6A7FSgPWGMQCu3UQ9jA3td5l8Mdm54vNe908JE24n6JDJucyiu7KrU5S10C/emOVLjJwfZ5aZPK8lN2qUYgbOLg6iIa7qMXIREiGOzX55tlG50A5tiZzod7QXCK0MGCKGHUlxzo6FPSjE6r/axioKYYYaz0jQlpUoNf/5lCe/iTbrsb6EZYfIgCZ7VTQzo/iH3ZaRlAAbhM9mEzWyQh8j6VVbN4To6P
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 11:59:04.6013
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c3dc08db-977a-4908-de8f-08df51fdfe6a
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource: MAD0EPF000008AC.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR02MB10572
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_035926_922036_144C1702 
X-CRM114-Status: GOOD (  10.54  )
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
Cc: Drew Fustini <fustini@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Rob Herring <robh@kernel.org>, Han Gao <gaohan@iscas.ac.cn>, Jassi Brar <jassisinghbrar@gmail.com>, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, Guo Ren <guoren@kernel.org>, Michal Wilczynski <m.wilczynski@samsung.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-riscv@lists.infradead.org, Fu Wei <wefu@redhat.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,
Thanks for the patch!

> The TH1520 mailbox has a weird design: for the Nth mailbox, the overall
> interrupt control registers is in the Nth 4K page, and the other 4K
> pages are 3 individual channels, so mailboxes with different ID behave
> differently.
> 
> As the user manual assigned names for all individual mailboxes, add
> compatible strings for the previously unsupported mailbox with their
> name at the end of the compatible string. The currently supported first
> mailbox, called C910T, has its compatible string kept unchanged for
> compatibility.

I think it will be a good idea to provide a link to the user manual if
it is publicly accessible.

Thanks and Regards,
Kanak Shilledar

-- 
Kanak Shilledar <kanak.shilledar@axis.com>

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
