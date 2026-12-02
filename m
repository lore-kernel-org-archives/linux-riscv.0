Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E352606A31A
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 13:29:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QeWQ+0sO;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=picoheart.com header.i=@picoheart.com header.a=rsa-sha256 header.s=feishu2604151535 header.b=FQvm7Fe3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Mime-Version:Subject:From:
	Message-Id:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	References:List-Unsubscribe-Post:List-Owner;
	bh=ZSpLNhb5/0dSmncw/PsFRI9Gr5/MmBCVIes49V7A/eQ=; b=QeWQ+0sO0IUDagIHGllCNVrgNa
	x+x+PsERunk9J3FlDF829qfsm+lAKcjxdvF/COqznGgessqBR/2Yhnud9KWwPfdEl4iC1ZjuxVyFk
	tzsjZg3/RK4Z1Te60iKA6N2x+ZprSs9dQNJbAKgYrQOatASxkFrpzFix/5ZiFHvktOqfOXpEZxgBg
	6Gfy3TpPZUVFiYpReJaI70qkx/F/nmMeOuISXE5MQGUWFSIpUJlm29fWC+IXm7CD8rw96+FlLFigo
	MRbVNblWMzB7tisssqLRZLPMX73GWIsZMosMWipts+m2FA7zB0KBc2z2tyVRe02K427PcKRLAxOHi
	UKRqaxbg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkOG-0000000Bb4C-1NDo;
	Wed, 02 Dec 2026 13:28:56 +0000
Received: from va-2-30.ptr.blmpb.com ([209.127.231.30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkOD-0000000Bb31-2ymQ
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 13:28:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2604151535; d=picoheart.com; t=1796218124; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=/hHkqkk6nie2dl3gtwNbtF69v6bir+kNjQ4LNmK77II=;
 b=FQvm7Fe3tCcbmd7Uw/Lsf0c446t9QnqnedOuSMQkdMNOSKT9mmC4hnzJSU7qh8PzmR4rfi
 exzAzVC4LB5Rq01iQccbceIMiicQavPu1s+JKTFYYm2/Yunvt7EcMSRp+UxELGy+KrYWbQ
 gFKWYpUUC1HyFY1ok4zXi1ZX3vC+G/t9u7JdGmMKB91n9uUOCezLvpFgME6s3ehi5u8V7T
 EpdhVW4EZN3rH6IkUYn14FPuNFMjULHcxQfW9PTv27tYGTPVBxeEVB1Or7hOCU469znzz/
 b5cvytAYrRTdXwX2ntqc5nEQEmKStDcydnGOzwjZolrT8Z2zRe0NxvUr0JcKfg==
X-Original-From: Yicong Yang <yang.yicong@picoheart.com>
X-Lms-Return-Path: <lba+26b101d0a+1ce484+lists.infradead.org+yang.yicong@picoheart.com>
Date: Wed,  2 Dec 2026 21:28:36 +0800
Received: from G9WYR9K0VW.ramaxel.com ([211.95.64.138]) by smtp.feishu.cn with ESMTPS; Wed, 02 Dec 2026 21:28:41 +0800
Message-Id: <20261202132836.28843-1-yang.yicong@picoheart.com>
X-Mailer: git-send-email 2.54.0
From: "Yicong Yang" <yang.yicong@picoheart.com>
Subject: [RESEND PATCH] riscv: Decouple the NR_CPUS from RISCV_SBI_V01
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
To: <pjw@kernel.org>, <palmer@dabbelt.com>, <aou@eecs.berkeley.edu>, 
	<linux-riscv@lists.infradead.org>
Cc: <anup@brainfault.org>, <alex@ghiti.fr>, <geshijian@picoheart.com>, 
	<yang.yicong@picoheart.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_052853_965381_3DCAA907 
X-CRM114-Status: UNSURE (   9.22  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently the NR_CPUS configuration is highly coupled with
RISCV_SBI_V01 as SBI v0.1 has a limitation on the maximum
support hartid. This doesn't make sense as enable
RISCV_SBI_V01 only enable the build of related functions
but the platform could use a higher SBI version which
doesn't even have v0.1 function, or have v0.1 functions
that doesn't use hartid e.g. SBI console. Add this doesn't
solve the problem for out-of-range hartid as NR_CPUS only
restrict the maximum CPU number kernel can support but
not the maximum hartid, see __sbi_v01_cpumask_to_hartmask().

Disable RISCV_SBI_V01 for larger NR_CPUS is not reasonable
as platform may choose to use certain v0.1 function e.g.
SBI console, but not others.

Break the tie between NR_CPUS and RISCV_SBI_V01 to allow
>64 NR_CPUS along with SBI v0.1 build for high end server.

Signed-off-by: Yicong Yang <yang.yicong@picoheart.com>
---
 arch/riscv/Kconfig | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/arch/riscv/Kconfig b/arch/riscv/Kconfig
index d2db8f40c616..a893ad7ecd9e 100644
--- a/arch/riscv/Kconfig
+++ b/arch/riscv/Kconfig
@@ -450,10 +450,8 @@ config SMP
 config NR_CPUS
 	int "Maximum number of CPUs (2-512)"
 	depends on SMP
-	range 2 512 if !RISCV_SBI_V01 && 64BIT
-	range 2 128 if !RISCV_SBI_V01 && 32BIT
-	range 2 64 if RISCV_SBI_V01 && 64BIT
-	range 2 32 if RISCV_SBI_V01 && 32BIT
+	range 2 512 if 64BIT
+	range 2 128 if 32BIT
 	default "32" if 32BIT
 	default "64" if RISCV_SBI_V01 && 64BIT
 	default "256" if !RISCV_SBI_V01 && 64BIT
-- 
2.54.0 (Apple Git-157)

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
