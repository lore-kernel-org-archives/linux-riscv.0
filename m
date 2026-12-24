Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D86B6606A31A
	for <linux-riscv@archiver.kernel.org>; Thu, 24 Dec 2026 13:04:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Izl7BC3r;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=nl5J7sfF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Wkq72SlOOdU+5F9o0X8qHgphh4tfnmCJYiTmrxh2Tm4=; b=Izl7BC3rGN0irhd8s4I2W9qz1B
	B3MYy4+JiMNzDCkDS/tXAB9pHXrsxPmHr2+zMBA3ydKshEWibVhPv1nw6Rg4twiwyB04o9pLtemor
	ays90SOqXyw+oFTL7faoN9KN4NVq0DqcBKEEgtAhsb8GxUxSIEjlOxq/bQZ9bzICXkWQGfwqOcH0q
	ILTaP+hc/cuHeO6VEk05dnPw5zIYlxKAII6dVDEzmEkGC4/rLOyyvmyEf6EQtY94lXurAkKDUuF8j
	gBs+1YK910/zVHDOzibKyuIKRoweWs8hBxKSNvgF89H6EPOSZ33o2g22AwBDwdOJAm4yokXzQBYAr
	fJNGHjWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiUz-0000000F9Ld-2Tjy;
	Thu, 24 Dec 2026 13:04:49 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiUt-0000000F9IX-4BPY
	for linux-riscv@lists.infradead.org;
	Thu, 24 Dec 2026 13:04:45 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso17704805e9.3
        for <linux-riscv@lists.infradead.org>; Thu, 24 Dec 2026 05:04:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798117482; x=1798722282; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JWAj7n38Q71vCR1t98kzkLdk23+L9ZFW+qkgsna5wEY=;
        b=nl5J7sfFTlYuUuu/+j4BIpwltB7bBvk8nZ+E1NzoDG5HZlJFbYFLlTPrZul/68nSVW
         Nahgg0Fkat9dyRCmK2XQBIS6CLpYvE99COgpH39mILRFhaxqYnmj4cM/F/VysVC7lQdq
         S3dPanz5Rs/lq32ZPW1DBvjeKoXNJPkStsSLmrvEsf2KUuOz90otZCUD5xo2TwbCr6SZ
         J96C3Ve1cbTk9RsmIyJgpFpW8FKYKYWtOVpuPeHzOcNp/F2bm248csMyKHglTatmBGD4
         RpjwcVjibqsWXoEXX81SINil3ywL30KaKIBLsQQD8qoKJ3Lsc+0jAMA3TUxNmlnR/fdu
         UQaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117482; x=1798722282;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JWAj7n38Q71vCR1t98kzkLdk23+L9ZFW+qkgsna5wEY=;
        b=kHQMdV9BAN1Ua80afeOdpwmEHuP3kAcO78WU7M7u2dF37As2iJ67Gh+ZEWP95fp5wK
         UazQyJYRM1RkDhIUMwIQ8bFW4UKc/9wUQMo9kQ9PlpzrpV4kF6rU+EfnC7d3Xh9MdMkj
         Zxpcr9oigagmHJXwavn/U59YKaqJa60OIxF25rb+c7XwxiwSkH/qMm3KxHnP6rtbR53z
         yMH+nfZw5DAh3zUVLz8l8tzwES/4B75M+3qdGHHOx3j2tOx5vZK67FMR2t2mDMHIgKtG
         BkHl+eYw2PLMfWjQtuSeMtfEFXlnqzxofM7kGxMGnu1htIWgzQcjZlW37GFb5gwuKZQ0
         EPCQ==
X-Forwarded-Encrypted: i=1; AL+hErFr4gEXOrD7Ul8rFGdrXGuYkd4ZPA2d3o/ZuU18eNKcj4K9oV4l78hfSH/z9n/qWLA1XM0BK37UR+w7sA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGnqqfmeyHJbQlBtMxEwX5cIV6AjUxNszgNafeFOuIR500iSuIB
	jXergoPjrxVPGkjfGWCuan8K6DBq1SmFYlV/7Hl6E8xR9sbE0e/1hkQKwMWXSx2R/go=
X-Gm-Gg: AZFdTZdN8zzmx/f7yiNdr7ltEYSkq25cQFfE2o63/bD5B7qI9GVdoIlJvoovuTg0KOh
	pl9xK7yMRL4pxpsRDj5ew2+LtJ92GA8lsmWpW4yS8/wMNk1+pnYFaOXT9CTh9KFXXI8n17RCpvv
	XGeIhvq+MKMdvVAVDLUq6gN2ZWJMwg/o/Aoy9Y+YgPKz1FFsxeB3IA7ZxzQVzccv9mYfYgFhad5
	RdJfmgCMGZCTSSGXSyeKlNxmn/Al7KV7QF41YzMlqN0vkAzCs49SYTw8h+3SF76GDib7WmgpWKT
	uHjD2ZyKyeSgYcnwLgHKOytn3UrvAfcBuNHvh19T7rJQO2OvALBGFmF6w8HsavOWnniqaazkltN
	Sz4E9+jd0okA1LoYflY5fclNI+ipNWgTLsKhNHiW0Bbh/Oq3Rc3diZSyecCFpowS3g0He/7nexQ
	AYpDAngZ5TNKK0/dh7cQlpgH43BTXR/7ll8TAGAIcM4qL7hEPMxqZ95y7PcpBFdfvUGroXgOA6b
	qmMRDQ4BheTyErxZ10c9wMJTsE0hmB9gyw4FZJvNR0lfK7d6lrALctzMoJr4YKfsVTovogVoTWs
	jzgP7bW7jrCs6YZpgFomtnMUk/0/F3n//SF+JSI7Yu6HkGIjB6bR/Bp0CQgKwL0SPWtd4ZO9TwP
	ZF+OJ4qZBjkhUmpxEfGov46lpDz7LK1qyh0ZOZsZsNjJRjtZw
X-Received: by 2002:a05:600c:8594:b0:4bd:c2a8:797b with SMTP id 5b1f17b1804b1-4bdcf8d098cmr135185525e9.21.1798117482139;
        Thu, 24 Dec 2026 05:04:42 -0800 (PST)
Received: from claudiu-TUXEDO-InfinityBook-Pro-AMD-Gen9.. ([2a02:2f04:6106:d400:dc87:53ff:bc66:8841])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm39817442f8f.53.2026.12.24.05.04.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:04:41 -0800 (PST)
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
Subject: [PATCH 4/6] arm64: dts: renesas: r9a07g044l2-smarc: Document CAN transceiver standby control
Date: Thu, 24 Dec 2026 15:04:20 +0200
Message-ID: <20261224130422.481754-5-claudiu.beznea@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224130422.481754-1-claudiu.beznea@kernel.org>
References: <20261224130422.481754-1-claudiu.beznea@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_050444_059046_F6DC955E 
X-CRM114-Status: UNSURE (   8.60  )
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
standby state control of the CAN transceivers on the RZ/G2L SMARC EVK. The
control is available only when the SW7 (CAN0) or SW8 (CAN1) DIP-switch is
set to the OFF position, which routes the transceiver standby pin to the
SoC GPIO.

No functional change intended. The defines are added only for documentation
purposes.

Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 arch/arm64/boot/dts/renesas/r9a07g044l2-smarc.dts | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a07g044l2-smarc.dts b/arch/arm64/boot/dts/renesas/r9a07g044l2-smarc.dts
index b36749f94ccb..2c9b10ad31b9 100644
--- a/arch/arm64/boot/dts/renesas/r9a07g044l2-smarc.dts
+++ b/arch/arm64/boot/dts/renesas/r9a07g044l2-smarc.dts
@@ -34,6 +34,20 @@
  */
 #define PMOD0_GPT	0
 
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
 #include "r9a07g044l2.dtsi"
 #include "rzg2l-smarc-som.dtsi"
 #include "rzg2l-smarc-pinfunction.dtsi"
-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
