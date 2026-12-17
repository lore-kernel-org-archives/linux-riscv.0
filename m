Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B955A606A31D
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 04:50:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UfTBxEK5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=haW4xI5G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=fEPpTx8FHujd+MFWCs/O/Urh1WZpkEnNvt2Vk8mFm+c=; b=UfTBxEK5cDvlLrnpZNh+kG+7na
	j4bOotdevK+KCvFLR/9pGFpgFch0b2mI8dNz9gkaxv+5rCpN6zlHI912i1cNfzf5YhMRruex5A/Ez
	CJuHGKqeUj/3Uas8CnTsKfs+bcZj3NTsQoBubOipFPRsFL4MU2MQ+wfJ7S3Xvm0FRw2gP1kXAUWsB
	FGhPkHx/XeTBGzEFMS8tTemZ3jKedOr11oLhNSlJ5MN1SMFbdEoM6X3QY1JxluP1g3NwyeeHJ5kwX
	FgChYEiZyFFb0l094InFJMMTLW5YXch50hqLDczizrCsvPY6af5NRup+uAJacIxy0WM9V1e9N83Wi
	pU1CUjFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe3Ri-0000000FhGG-3kRh;
	Thu, 17 Dec 2026 04:50:26 +0000
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe3Rf-0000000FhFu-2spT
	for linux-riscv@lists.infradead.org;
	Thu, 17 Dec 2026 04:50:25 +0000
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-38a43c0b706so513076eec.0
        for <linux-riscv@lists.infradead.org>; Wed, 16 Dec 2026 20:50:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797483022; x=1798087822; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=l3A29F/vWnMAUbJQ/zQVdAPX8fhbsZwzbF3iTlKl0bc=;
        b=haW4xI5G1880xNyJfK5lRzu2JBQuqEwdpPF5NWk0bNEDqjk+bOgXvZ0M/u4vy50gu7
         BMx8fKU9CCvQMBbErZgSiKapsBAH74JzxVNq9GMKfWkeatg6JS8DhA/96Ft7Ha4eL/o2
         e9ZSQOi3rK5sBqw8PpabdP0Y1jFw2P3B0CuQIhvBlYnAMFgZoTT6rK1EggW3L1igm7mU
         jsu09YIKzsIM4bWAl59vbbOWDkJBNb8sZ+E/Fh4hP6HzDprj5/vkKI4oMlfmW5/NW35I
         n+2jMSmAm/kL/4ThU0+0YkcMW7GnZj7bXk0xgTKZQJgiaJROq6oReJ4zEZ6YUNTTgOru
         BSyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797483022; x=1798087822;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=l3A29F/vWnMAUbJQ/zQVdAPX8fhbsZwzbF3iTlKl0bc=;
        b=Pkt95IrmO/qW5i52B4BaIJrCl/0xR996sha5e0CrvHXd5s/vHEqiEo5twTbUBx6X6t
         bpdPpr55kMVnkPgYRa03LUBdx8TSAcSHt/qwTTJ4wV+pdvsYTEX500/eATlRnFji+V1g
         7qX6Bq9qFMdc3jyZuDCD8+radWpWZ9uV9ROpv4DYyjqxnXDhf42+eNd/xutiKnYccJuk
         80PYMJZDUqhnGXFsIvzJUfWV5oFXMVTk1Kry/KYQbkvSGo73CHE5nKSHnoGoboZR/hu8
         1knAcgkuoxA5RQCIXpH2rGJicWxm9/n07+3BbYuJeNFoSKrIE1q4wri6gk8rs88zfknl
         bCVw==
X-Forwarded-Encrypted: i=1; AL+hErF3YA4qoT4tEl3asUvBLgXOuis0v5ZISpO198QluhMMN93fijqOXmgbHzX2HqwN9pvWYJwyK30Q0RLrng==@lists.infradead.org
X-Gm-Message-State: AB4q+uH9DDYAU0bfuc6efV3t9MTnFKRIIqSCvgsN98OqILkxwu5NQPFe
	dtx8KyWjq610Zc/dIMbv4n6ZbJVzQ7sFDVJalZQaL+eCyMoEBxW7oxZ+sLwkGZhLoIQ=
X-Gm-Gg: AZFdTZchUGJqJani6gSfOZg9+SbYOpaUKc/Jwto6jNpB8Kkrq+FV20s5ocLp24g2haM
	5PzpuyFzONJ7N98kZj0GORRhJYC8xR45T9sqkdi13nftWXaLHMqktLQbQvXPqql+IhLxwQ6gWko
	r3YwXAnJWcBpVQV5DZn+vjxpSlZ1FIclRAP0SokmcsshdDrtLDz7uHBiWm4m0ZZFfsf4sVE5SEV
	AHaSVOgIn32x1WLnlFOZnLEAXJHaEGo8D1HktQ0e1PH1z8oTw4VCP/eLYVsHvKSFS+OEcezgT4r
	a0uTvnPnBxUgTX47vtV/2wO18vSul6VkFQ/5cx62KNb7U70zDfQuicqMXtlm9P8x5UFqK0lapxF
	p2VD09TBRms/sNNBvvUoxbKJCwtM/MFLLcaljl+XKckOOAGnnqm1fsz/ORxMiAo34nbgEiAMAXd
	tNVCmN0/jZ40UwGOBwlSd24sI+mJHWvuoTHwFa3VHRHvQox/aMxX5/pcPQVPywcnLH+E4C70KM8
	kHGh9X4+LC65eisMKeR3HfLQ2qErVEg3iNjpnbjTxY0GX7bHeqgU3DJBYr22gi/4USWqC8gqrsM
	d/Fs7yxuoajp/OijUyMIqWm3Ou1O2zboPNSp4O0YJd6lVUJTO0TWuJXHEjp/tYXA/sug2hM=
X-Received: by 2002:a05:693c:23c9:b0:386:c6dd:261e with SMTP id 5a478bee46e88-38a725faf7bmr614558eec.19.1797483022146;
        Wed, 16 Dec 2026 20:50:22 -0800 (PST)
Received: from sw07.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a414b0710sm16450212eec.0.2026.12.16.20.50.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:50:21 -0800 (PST)
From: Yong-Xuan Wang <yongxuan.wang@sifive.com>
Date: Wed, 16 Dec 2026 20:50:18 -0800
Subject: [PATCH] riscv: remove --no-relax from LDFLAGS_vmlinux
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261216-rm-no-relax-v1-1-3cae68797270@sifive.com>
X-B4-Tracking: v=1; b=H4sIAAlqI2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Mz3aJc3bx83aLUnMQK3SRTA6MUc8MUY5PkRCWgjoKi1LTMCrBp0bE
 QfnFpUlZqcgnICKXaWgBBNAf+bwAAAA==
X-Change-ID: 20261216-rm-no-relax-b502d71d34ca
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>
Cc: greentime.hu@sifive.com, vincent.chen@sifive.com, zong.li@sifive.com, 
 linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Yong-Xuan Wang <yongxuan.wang@sifive.com>, 
 Craig Chen <craig.chen@sifive.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797483019; l=912;
 i=yongxuan.wang@sifive.com; s=20260424; h=from:subject:message-id;
 bh=1kuHDWr3QmsYUbDWh86lW8yGAnNkm2A5xgo5s6qMom8=;
 b=otlnvDcUZcd7rVPRNnFtmIUvgJCddc/dgOKuXOebQvYKEWHEmMZVkLXBtILFDtWE61t3zmB0f
 zTvE7Vip2yKDAOnbJBTWMdV326u1cC1DGiKbyHXxOpQu+jir1CrC+5Q
X-Developer-Key: i=yongxuan.wang@sifive.com; a=ed25519;
 pk=+8NCHB1ZJvZthQAmZspOAaqjo+/snaW8mFSiDx45HxY=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_205023_762543_1BA58964 
X-CRM114-Status: UNSURE (   7.48  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--no-relax was originally added to support MCOUNT-based ftrace,
which required disabling linker relaxation.

Since riscv ftrace now uses PATCHABLE_FUNCTION_ENTRY instead,
this flag is no longer needed and can be removed.

Signed-off-by: Yong-Xuan Wang <yongxuan.wang@sifive.com>
Signed-off-by: Craig Chen <craig.chen@sifive.com>
---
base-commit: 52318cf0fa6e095371c3a93715fb7634ce71ac46
---
 arch/riscv/Makefile | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/riscv/Makefile b/arch/riscv/Makefile
index 44f5a439741a..f69303e4b90c 100644
--- a/arch/riscv/Makefile
+++ b/arch/riscv/Makefile
@@ -12,7 +12,6 @@ ifeq ($(CONFIG_RELOCATABLE),y)
 	KBUILD_CFLAGS += -fPIE
 endif
 ifeq ($(CONFIG_DYNAMIC_FTRACE),y)
-	LDFLAGS_vmlinux += --no-relax
 	KBUILD_CPPFLAGS += -DCC_USING_PATCHABLE_FUNCTION_ENTRY
 ifeq ($(CONFIG_RISCV_ISA_C),y)
 	CC_FLAGS_FTRACE := -fpatchable-function-entry=8,4




_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
