Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 036FC606A31F
	for <linux-riscv@archiver.kernel.org>; Thu, 24 Dec 2026 13:04:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0LAcc1b3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=PN8tntu3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cxqGzkk4bjWlp8WlAIo6G/hARPtbXSNC+f8D2to5pyY=; b=0LAcc1b3fNyliJG1dLSyHd4nmQ
	B+i80M+e/WzZE+HelSsSkOWTFBcmrE/syqTEpV2QZtb4A42ZDF7eWxZc/eDnhVIKZ1mn8N/OnnhlM
	x8WV6mq08V82IAxQwMoOjSH5UFonR/6gOcoqaFKHZT31IopLKTIX3AIDjxZC5kc86YysoA1VcT33L
	+V4neCLwHZ9B2KSwJAvm1Thad/sAU1/gsjq+gFuL9dU62m+h+dIFKhW/ai+SFeEgF9Fmzdr5n10IT
	KfvfxR/WfZyn8pjP36eAaD0GRj5HecyYaViRhb6sjsBt55sGQTdVUspo8wiodoLrveJHTBJq6ig7T
	z0rTYlEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiUz-0000000F9Lk-2vN9;
	Thu, 24 Dec 2026 13:04:49 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiUv-0000000F9J2-3ikm
	for linux-riscv@lists.infradead.org;
	Thu, 24 Dec 2026 13:04:48 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so16998775e9.3
        for <linux-riscv@lists.infradead.org>; Thu, 24 Dec 2026 05:04:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798117484; x=1798722284; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=42whbtP+WgI6elFzD2zOZiaDty3vxwMe+M7IddXo/g8=;
        b=PN8tntu36I3FfoPB4vF8WIv4ZFNUxTO47lpMBdsXbyCjxr+vK/g0LuKz7a+bKJvY7a
         bhQzsxuhQbbSujmqbRsonpvozYBRPuxXo7RAv9x5nASE/gRQglfj+UmWqhTjN/5Yg9lN
         lX5aKWZZ3TWVA2KB3Cb2f5tOLQwYutiIWZBqq8+OccnS0GdNm8jGE63k4wnQAI2UZTLK
         Vhik7ELYN9qcjZk0XeiuG/VtvfGb7cauYFxTClhMvpljADCeUX5qFjZOp1swIi4v2d9n
         vyrmDaeha4ppE3WS/deEeJiGl8jSZ7p7K2hLbO64TBldG8W9cPaMwh6XSCzX7o/CDXwb
         qpJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117484; x=1798722284;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=42whbtP+WgI6elFzD2zOZiaDty3vxwMe+M7IddXo/g8=;
        b=1myEYae+D3Qb8XPVDVvcqZoeHgTnTClb4mVIJDtU4sdOWP6e5V64Zb4xKKePorYqXz
         R7TPozM8gMX7FPhbadfOLiWbdHrMGJB0yDLK8su23WTF0LQbzdmNmdNGldsS+z0foJ9k
         /Me6TlIOvCTiyap3xjbZjcLZxU8JbapDfz8aUidpCvHyrohS1yNYN+3mrgYxMsqgUF4O
         W54Cm+aAKK+pdzImVXV2qyrDyWr+mRKTJL/qesqESMRGxUntZRHuATzY8RI+8gnguQBz
         7NtjDb6wGhoT7vKazVxKj2v8TqQW1rJa3pKAfewgG+BbVJEynZzVLWkWHquCft1Nk5YJ
         9Wvw==
X-Forwarded-Encrypted: i=1; AL+hErEKohxoldgdPsNj+4nXToYGGKKaEDISHNmg49QCNKFLK+tmb9pmjjM0dw+YdTTUuRXUH1TpmPqcMKqulg==@lists.infradead.org
X-Gm-Message-State: AB4q+uGmD3W8rA2TDGDIzEDRsjIE9KQDfuNPL0F5c2sbniU3Lona364y
	lFZU3WWgpxIFJ9NhB944Iwq+/cLJ5wSv5QoUfDE7qU9l4A6ZIK8CUUrVewYUdVrCFyE=
X-Gm-Gg: AZFdTZd+osGy/MCA0GtqXxvx8DGsdssaWRMwNbG5DcoxEUWkNdO9UdloT7L+JeI7vcW
	HS+DYqHtyZV/q5M/lQnz/fLOKzgiz3IQURPO0JrXitTs61fk8FN1wulCeZCeoSeokXUnKDTCcei
	CMTmVZHrmcU0ptHvVBBBcxLw7f0pMELDeP89vgb7uHe51GZE7d1gOF6klBkS0vKsMtX44pee2nO
	xVM8Cib245nwjJEhgS5kwmBrUA1O/tim0+daQlhurxOVO0QaIOwQVLifDHAFL3KMfFaPw88RFhn
	6XmfezvfcjqyiPyPUt1JmHR9rs8l6Oq1URgPz/WXES/K7cluRY3YIgiUnj+iZH1biiAXkxOI5OZ
	Ym5NpCPHAZANlXz2cP13pZ5yLkyeFJcJMYe3pw9IAMRJYJX5tDL72sOl0skCS89vdEGbpngRS/n
	f+yHML1V7G8K4HX9oGaqK9HFP5rsJbn+TQMN4FBmx4kL3GIesyHoqmvVrAY5rDrXrjz+RRjecHB
	dytpsbSvXInxOYUUjpzuuzKHypeITbt4CBb1sXV9dw8/CW+pAVpMyeppYFu/T7bnecRa1I0/nr2
	MdXqKwuEa21APPXeF+S+fmvXfoawmvxoYB7bLTo+O+nrybsdZ3jL4NhgMSyd8U5SgFskzAVFrOY
	RD/vfwWw5D51pSjOydrdiht8wJ+E=
X-Received: by 2002:a05:600c:470a:b0:4bc:23a9:d35e with SMTP id 5b1f17b1804b1-4bdcf8beb35mr156888485e9.10.1798117483800;
        Thu, 24 Dec 2026 05:04:43 -0800 (PST)
Received: from claudiu-TUXEDO-InfinityBook-Pro-AMD-Gen9.. ([2a02:2f04:6106:d400:dc87:53ff:bc66:8841])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm39817442f8f.53.2026.12.24.05.04.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:04:43 -0800 (PST)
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
Subject: [PATCH 5/6] arm64: dts: renesas: r9a07g054l2-smarc: Document CAN transceiver standby control
Date: Thu, 24 Dec 2026 15:04:21 +0200
Message-ID: <20261224130422.481754-6-claudiu.beznea@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224130422.481754-1-claudiu.beznea@kernel.org>
References: <20261224130422.481754-1-claudiu.beznea@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_050445_953634_0B06FC49 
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
standby state control of the CAN transceivers on the RZ/V2L SMARC EVK. The
control is available only when the SW7 (CAN0) or SW8 (CAN1) DIP-switch is
set to the OFF position, which routes the transceiver standby pin to the
SoC GPIO.

No functional change intended. The defines are added only for documentation
purposes.

Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 arch/arm64/boot/dts/renesas/r9a07g054l2-smarc.dts | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a07g054l2-smarc.dts b/arch/arm64/boot/dts/renesas/r9a07g054l2-smarc.dts
index 43c456ffa63c..cfeedb42abde 100644
--- a/arch/arm64/boot/dts/renesas/r9a07g054l2-smarc.dts
+++ b/arch/arm64/boot/dts/renesas/r9a07g054l2-smarc.dts
@@ -33,6 +33,20 @@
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
 #include "r9a07g054l2.dtsi"
 #include "rzg2l-smarc-som.dtsi"
 #include "rzg2l-smarc-pinfunction.dtsi"
-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
