Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16520606A31A
	for <linux-riscv@archiver.kernel.org>; Thu, 24 Dec 2026 13:05:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1Cvatuop;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=UAgGUem7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tosY6oybzdoWyI7Xtq50DitJOs/mLvA2TiJlydxC0aw=; b=1Cvatuop/vsr2Z6v4yGrynEfar
	meyQHt8B3NXCajxIyKBHR//kXoYkNvtNDp+pAvg9MYPup2VLj72fh9mwCRPkUVe3uW5jbWeAnYZcS
	hvRoDS6ZUMCdSoQSyGDVt/PCreffMpZMOO/PUm6vD9+93XpVIj95b8H6VTzPDu4u7OK4Hu8z3tOaV
	ggxDyph+vZ47+5eDGGpC62jpTftHfMiyNO7qSlKMPPn8tMOLKnmcL87H9Leq/GpLSIk8wm3JAiR4+
	A+HngCBsCCMq0uzJ8H43AVw5iV1EzSiQJDkDQacpO6SJ5zR8O9fqQojAOYxwMQREEhWOdUTwWW4nO
	p0ccZOkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiV3-0000000F9P6-3QdV;
	Thu, 24 Dec 2026 13:04:53 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiUx-0000000F9Jh-1PtI
	for linux-riscv@lists.infradead.org;
	Thu, 24 Dec 2026 13:04:49 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4efa7b71a17so2341697f8f.2
        for <linux-riscv@lists.infradead.org>; Thu, 24 Dec 2026 05:04:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798117485; x=1798722285; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FB3cwtuKhj9zHBMTS8cquzOjH7E8haFxkVXkkZXllRk=;
        b=UAgGUem7aV7Vw2HPfWNsdhwOzDEGfdxsHH7ys/fJ+l+IuwDcZfi1BvnfV5lDGmzaIZ
         +y8wvB9G/6C+yiSlwWHa+pn2f+eKvmx20wLDeGk489Q4JmL0ESUqwMmpQu7VZ9IBV4fS
         gnz6kiHbWxjo2BV07vLKE0fwViPCdSQQN0kmWMEgX79VYop4dGmfSs8LRsUMdr4epMgb
         6iqTl3A/GG077qCXuyMiSr4NjdNAMQHF3LQ5rqP9OM6AmjRiDFSThmKF54l/20OD0GyZ
         UipZT1/PpG3sOU6lcbxRiucXwd2h9Vwz8rpuTrvY6XhvPGBH5xDCGvh0H2TBQvtEq0L4
         1FoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117485; x=1798722285;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FB3cwtuKhj9zHBMTS8cquzOjH7E8haFxkVXkkZXllRk=;
        b=edpwMUage+HtArxNRjOGlN+IAmVB6s+UieWwpsf6dRaTZ2sdmGYnfPYp3B8ErtXJq/
         00l0YVu336NEaQgqmnBBuin8ztC2V91YTT3Jl1YP5lKjnr7tr/Iy9uO3I19xHBqIokuV
         W1nlSmCHtvpMcs0tKyHe0Bc5E8f/vxNx0KF2NZ7zRqdJ/LCDcj5pPKwblYsjkNKKSM0S
         1ZGuFVOwFOIDO+YHS3YDfghEriu+lC/8SxmXHjOga2UtXHvSoCw/7F7LKfZqAlqgoQXk
         kMryWaSf2TcwbulGCSralrJiksTn2nAFPqftyHaTj3YzzEQjIfYcQIS/N2A5m62Hm84D
         3AKA==
X-Forwarded-Encrypted: i=1; AL+hErFnU/KviIHss9dQpGgfDmNgs3j8Ox+vH4WCUIKK+45vVKgFtDDgHks9fQ+AuCaBDhrnhB/Z/GFN6ahbaw==@lists.infradead.org
X-Gm-Message-State: AB4q+uFKIKSYCssMZyIKrMG6ZWHaxbBjsYnUQCqO04KO9DZtGwjUD4y3
	8OauUZhR+RxiTHLtYGLRBKe/rw/zYhybZmBOwMI1ybjQ/jkKqbLzjwnsnSnYP3RzxSI=
X-Gm-Gg: AZFdTZdodQ7FpZ1Cs7eLJzRrw3BlEzZ1kKrFCPQP6DEqWy/KwDJ3NXhiIyT1lQG2VIx
	YyOCdNDZhvlMaCbNSAObO3nA7PXr94hnSX5jVhHwY7S8FtLS1ObEMzHpGWmtOyofOODXqbbxXVF
	Y1i3IKwdoqxWKEnV849/ShrK/UtFlFOIaaf11l85/ln9cWkHgDH8In8z7+GtIq1DTMxSOpISOfz
	14wivcHs0ibUbrBr+z1OeUpeIBOxZJlJPvQq1tzw73QQNZVHz94ZmIqanHt4hhFLlgwTZca5sNJ
	ougtCtjbfypI/JkOB8mX9ZQc1HUDTiUdcWLU/d8idJJ79K8Smg/P64zFpyk60uff1jJOqRVfW8J
	vzBulCpMMSbC6+dgNLafd/mleyfJtqFgCX5X4N8tRToDUc7JKDB9979jvW77C94VQF4nzvAjkdQ
	z+ZBdbJSTV9Qroxp/cQ8XgYof+4VnX1oExHLWiXz1BtshRgm1sSnjPlqUeDs972G81v+BvmiwZt
	FrteEFHWzOV7Ig81x2qZiI6DYoIrMIHcHH9SAWR2cax7s9zwiMrsWLI7Mw9EUy6EMEWVCO0hIJP
	n56h9xHvYhUo/SB6051RkJyo9RzToLD1xl/nhUArPrjkfDWSA1M7GlGlsue2sfVUL/pi7QcrDFh
	bvL7JtjNGZyj81aOd6grUUwndCsU=
X-Received: by 2002:a05:6000:248a:b0:4f1:3f79:2dd0 with SMTP id ffacd0b85a97d-4f13f792edamr9911096f8f.18.1798117485444;
        Thu, 24 Dec 2026 05:04:45 -0800 (PST)
Received: from claudiu-TUXEDO-InfinityBook-Pro-AMD-Gen9.. ([2a02:2f04:6106:d400:dc87:53ff:bc66:8841])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm39817442f8f.53.2026.12.24.05.04.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:04:45 -0800 (PST)
From: Claudiu Beznea <claudiu.beznea@tuxon.dev>
X-Google-Original-From: Claudiu Beznea <claudiu.beznea@kernel.org>
To: geert+renesas@glider.be,
	magnus.damm@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr
Cc: claudiu.beznea@tuxon.dev,
	linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
Subject: [PATCH 6/6] riscv: dts: renesas: r9a07g043f01-smarc: Document CAN transceiver standby control
Date: Thu, 24 Dec 2026 15:04:22 +0200
Message-ID: <20261224130422.481754-7-claudiu.beznea@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224130422.481754-1-claudiu.beznea@kernel.org>
References: <20261224130422.481754-1-claudiu.beznea@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_050448_263874_653A8F5B 
X-CRM114-Status: UNSURE (   8.61  )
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
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

Add GPIO8_CAN0_STB and GPIO9_CAN1_STB defines to document how to enable
standby state control of the CAN transceivers on the RZ/Five SMARC EVK. The
control is available only when the SW7 (CAN0) or SW8 (CAN1) DIP-switch is
set to the OFF position, which routes the transceiver standby pin to the
SoC GPIO.

No functional change intended. The defines are added only for documentation
purposes.

Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 arch/riscv/boot/dts/renesas/r9a07g043f01-smarc.dts | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/riscv/boot/dts/renesas/r9a07g043f01-smarc.dts b/arch/riscv/boot/dts/renesas/r9a07g043f01-smarc.dts
index 2aa8515451d3..123f6e3fafad 100644
--- a/arch/riscv/boot/dts/renesas/r9a07g043f01-smarc.dts
+++ b/arch/riscv/boot/dts/renesas/r9a07g043f01-smarc.dts
@@ -17,6 +17,20 @@
 #define SW_SW0_DEV_SEL	1
 #define SW_ET0_EN_N	1
 
+/*
+ * To enable CAN transceiver standby state control for CAN channel 0:
+ *  - Set DIP-Switch SW7 to OFF position
+ *  - Set GPIO8_CAN0_STB to 0
+ */
+#define GPIO8_CAN0_STB	0
+
+/*
+ * To enable CAN transceiver standby state control for CAN channel 1:
+ *  - Set DIP-Switch SW8 to OFF position
+ *  - Set GPIO9_CAN1_STB to 0
+ */
+#define GPIO9_CAN1_STB	0
+
 #include "r9a07g043f.dtsi"
 #include "rzfive-smarc-som.dtsi"
 #include "rzfive-smarc.dtsi"
-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
