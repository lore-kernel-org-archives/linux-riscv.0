Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2DA3606A31F
	for <linux-riscv@archiver.kernel.org>; Thu, 24 Dec 2026 13:04:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2VXztlDw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=ngEuMcqP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8vnoS5PJl72fwgmQogVgFmEvBfBaOxqsMnNb20OAgvY=; b=2VXztlDwu7lDgWT7CCgfIXTuBc
	XZTghD1W4m0frZjPLwFfBNDZb7aSybAL8Sah9f48hABLxjdZ/OukxzoRG4UjMJE9C0wAFa8uuOeOP
	clPv7oGng35L5NfrBG2V+rfR9c90aKa+Q/cN67IQm7sXF5cnO8CrPedH6lPQ1Ig4jXEezqYYDLQpr
	gw8DeRLMRb6yz/sGgyRpTrOdD81OB65k+Xs4IG66a/Ic1GeEoP7tkwqYqTgKjphSqjq8Q/494V29S
	Bx2WscfCK629W5ffkrQHunlQkdh7bjha+O4fmMFWdUlTeFUt+x82369cW2Y/svSUCOD9w1uOCYsxO
	089wZOWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiUu-0000000F9Iy-1x8x;
	Thu, 24 Dec 2026 13:04:44 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiUs-0000000F9Hj-27Yh
	for linux-riscv@lists.infradead.org;
	Thu, 24 Dec 2026 13:04:43 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso1651078f8f.2
        for <linux-riscv@lists.infradead.org>; Thu, 24 Dec 2026 05:04:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798117481; x=1798722281; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p4QrhBUqUb3LYLN09NdEWucTaE2UVqcbDBpcxJV+j2o=;
        b=ngEuMcqPRM06dm15t9OpgkPnvoI/nch/oJfhbezfCqGsBYapDGjTTS1CgrIUxszIkx
         8rEglrSdc29k7TESgCSpJVF2geoBPLI6LRm+BO+zPfsN4G8umhlyWurFbKapPnpyKYmo
         f6NH0oJez7A23VNCsiBQ0yH72XxGSYDYWkDi4qOQARBwaJIeRssE+DqBhFhsAuHG+2aT
         j35eiiVw9R68vcivsEcWbGh/grc7r1KzzWG0AH6nhuIZ0zxeqY9vx+ObxIZGQhwmrwo6
         ogHJK8pTNZkedP8+S85qrMcU/VkPl8ZU/mSD58OW76dEbS8/S7+KxFWFBuOf8B5rkn7B
         +Wcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117481; x=1798722281;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p4QrhBUqUb3LYLN09NdEWucTaE2UVqcbDBpcxJV+j2o=;
        b=JjAV1OWYApOjcBEOzhLjV8XuN3mAprUW10FaFNKvOGwYYKaKxe6Eb50yjSsQlIp8zH
         J7EJqT5TcmJ7sL+QxOwFm9g+o6PQiNANo+9guM6qawjLUKwY69O48gK5Qd93u584gorP
         xby4WU4Vm4MySL3dv0s8G8DL287kpvYmB4h6y2W/5nvl1sOBbVWws5owT8Wuz98f74EM
         K+tC8DGvbs3UUS1x87PaQfdnxIXROQdJ613tWb17deZcY1chUywoiwnQgPlnrBeJVN5S
         jXb7GtzALvgMoQbw+tb/YjwWtKjltdDrdwd/rVyhFeP67rYca2zJSthHDlWT+U0pZmc2
         e4Hw==
X-Forwarded-Encrypted: i=1; AL+hErGCR2lYlboNQVoX6C5sGkHTW/1u1vS0ryeq98saLUBfEfn0r4CD59V1BSdwh1cJNc/fSG6b5BBBhI5GNg==@lists.infradead.org
X-Gm-Message-State: AB4q+uFA+rYdNEziOe+jqPUFLVWqO3d9ruJtgxvlXwYTkkonxax3KJPD
	sEoTX9J4AOz8bf9Xq5rn3L5dp9E1qvhfAao36SX93CtHPSN1nQSuEqao+XEfPTxbIQk=
X-Gm-Gg: AZFdTZcnLXBs8M7t1ge3BjU4gD/P82rvyeaR+akC+jFHQTjUHggHXp1jm71kJ6C4jXk
	EN/ogFPi5HHfbqMBPRxIxNPswKTa10zjBR7X809ybvEt3TvNNclXOJ6TKzB0oz/s/t0vWLFKXJC
	PS3gA+uG4ZxfTa2dLM4btyiqRWyDx9yl2ygz25tn0jSkroYHiAE2cotHGK5gY0V4MhCAtH0ZiAr
	ARD2YgKQOI49h+vs5Fz81+0w4SSs2srySb9E93Iu2rJ0W/HvRbLlxtNvc913X1y+zONm1gzIf+P
	Vo1IiPN6vVEnfJ2dTf4Emz7BPAb1RF5vTnc0mdIA3Y9mp+y4GffBKLpNf53NUyie808ctenV8fB
	lPxOuD/wKJMKDSfCMRhZaZ8BEd39TSm0TZtbkfXTSs5vJKof7rXykCjAhVR4/GaZIqDXFGwVen5
	zu4coQhOO7G3fylsVqY1RNC6+aoGw8qrlUz0qDwIyPKs25XrQta/ebyD3oN37fg6SZuY1W97W9p
	nnyojT1GsB9AqVIX0AmN8cNltffovfhw1lZolSyXlZJ61iq/J0YNgXYYYOyoJijwERdhnZbb+0X
	hqQttkJJJALxM1wRMMLgFU+qlxbPHdfcxieL8C6zlV5OFfpwFDtFWJT7Cn+aoiGaCUIL88RvzxL
	Uuo6JpY5+ZNxyNtuNGgW2CxD7R/6m
X-Received: by 2002:a05:6000:2997:10b0:4b7:760c:70db with SMTP id ffacd0b85a97d-4effb7a700cmr12168811f8f.4.1798117480611;
        Thu, 24 Dec 2026 05:04:40 -0800 (PST)
Received: from claudiu-TUXEDO-InfinityBook-Pro-AMD-Gen9.. ([2a02:2f04:6106:d400:dc87:53ff:bc66:8841])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm39817442f8f.53.2026.12.24.05.04.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:04:40 -0800 (PST)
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
Subject: [PATCH 3/6] arm64: dts: renesas: r9a07g044c2-smarc: Document CAN transceiver standby control
Date: Thu, 24 Dec 2026 15:04:19 +0200
Message-ID: <20261224130422.481754-4-claudiu.beznea@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224130422.481754-1-claudiu.beznea@kernel.org>
References: <20261224130422.481754-1-claudiu.beznea@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_050442_593008_950F23B2 
X-CRM114-Status: UNSURE (   8.46  )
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
standby state control of the CAN transceivers on the RZ/G2LC SMARC EVK. The
control is available only when the SW7 (CAN0) or SW8 (CAN1) DIP-switch is
set to the OFF position, which routes the transceiver standby pin to the
SoC GPIO.

No functional change intended. The defines are added only for documentation
purposes.

Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 arch/arm64/boot/dts/renesas/r9a07g044c2-smarc.dts | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a07g044c2-smarc.dts b/arch/arm64/boot/dts/renesas/r9a07g044c2-smarc.dts
index ee5bf2c58051..7fca19232308 100644
--- a/arch/arm64/boot/dts/renesas/r9a07g044c2-smarc.dts
+++ b/arch/arm64/boot/dts/renesas/r9a07g044c2-smarc.dts
@@ -50,6 +50,13 @@
 /* Please set SW_I2S0_I2S1. Default value is 0 */
 #define SW_I2S0_I2S1   0
 
+/*
+ * To enable CAN transceiver standby state control for CAN channel 1:
+ *  - Set DIP-Switch SW8 to OFF position
+ *  - Set GPIO9_CAN1_STB to 0
+ */
+#define GPIO9_CAN1_STB	0
+
 #include "r9a07g044c2.dtsi"
 #include "rzg2lc-smarc-som.dtsi"
 #include "rzg2lc-smarc.dtsi"
-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
