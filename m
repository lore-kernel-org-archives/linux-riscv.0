Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A7DD606A31A
	for <linux-riscv@archiver.kernel.org>; Thu, 24 Dec 2026 13:04:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n0w/bnKR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=e+nbGjpK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FSHXWYoX1ci/KaQ2nnEYERNItB0GRBsts7tPwj5YPOI=; b=n0w/bnKR5qr2GDIgJGkE0WUNIY
	Il1GquZrXCSW+OmuHr+xtLpXH852T3p4sqYO1LrdL4zjkvybao4uXceUW7x92SIQEvVEhla+knFto
	jCYhgraMPM2sIN3VVNPH+ad3kVb4YFzKqmZGH0hLn+Wfk1KIBi4gAF3MIJ1njDD5jf6GPWIS+vtae
	BEvSvIohC0MUUUsczWPeCD1r5mwWMypZAu9aTEUCeqD5Gwxqj9rscys9iAdn9WWV8BlAIkh7cSsza
	t3qlk+gdTe1V9s4Y8gpJ3Hzs55oSEoPVx7DK/J6O/XCqila1RoohxehkV6DLNZ6ggnS2qtnvcKX4R
	UTyXhqeA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiUu-0000000F9Iu-1a3s;
	Thu, 24 Dec 2026 13:04:44 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiUq-0000000F9HD-336h
	for linux-riscv@lists.infradead.org;
	Thu, 24 Dec 2026 13:04:42 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so19624255e9.3
        for <linux-riscv@lists.infradead.org>; Thu, 24 Dec 2026 05:04:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798117479; x=1798722279; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=weFrjEVWRkwoy7QmMCfeV/KXI3cuxGRoNuciPncx0N4=;
        b=e+nbGjpKyn6l+pwdzJiAkn+8PdhQRqC4Hihzswz4/filHriFTROHzCsZdyM5X2Skbo
         aShIXxiGsvoQHSg+bkKLN9bjSKoWCZh3EhyRjGy1i66sUlWLKeGhjitdkb/YqxX32CZz
         N8WQyc+5ETijy89VNR0j+Zm1YavV4Om5AY37IwYzmXbHk2jFpdGRqwCdjytnVgQZiAQR
         r4QRrxcxuNsTDMEKdcyqJ3A+AG6zFVLQTJ4KWRx2EF4/PwJaKd5Unmo3nq2c9o6t9rLV
         BdrmfwPRjork6flUmD1aE/5K8mafcgOXiTxhMInSWrnXrJtoDnirHpHk93fK/oFs6JlL
         YJzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117479; x=1798722279;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=weFrjEVWRkwoy7QmMCfeV/KXI3cuxGRoNuciPncx0N4=;
        b=UCMvj/+RfvuI1ITiUiRExvp/mt37eOzLZI75/D+mjt46pMY6fLgkceJhbOZdFW3kAx
         GsMvlWwFZKwI+5x1cpyl860h6vNtQjHg9ZVOJQYXicIcsdnj/7DXVMMD1mX/mXLHyFxg
         DNLieHwcbH4aPj8e/PgtrAFE79PTBHzNOQ+ZwuRm8QEEwECwSX581vSRV553f8/z2n5x
         07YkfBNXvh2SpUDutHycftMfSUnCMUPQxw4axI0J1B+TWOxWnNg6YThXMwr9n0yvATJ6
         AoKsx5EH3s+fY4d5zW/ngxEKwP0pOz/EM+wZSKY7egTUYnD4TUCHbLOfxa0X9n9aYdEl
         q4tQ==
X-Forwarded-Encrypted: i=1; AL+hErG9FIaJ8Cwz47Hpjq/7G21hk+8MAUQ4cCwB3uE3N5Ux8DL5ixcOD/tQawHGodBKytf/HXjf1Vg89MmM2A==@lists.infradead.org
X-Gm-Message-State: AB4q+uFaldcybde9ZgQscQv+/qJ5vskxA6pCCOWsu6G78YhdNAfvu0ci
	Q9kqwFHw0kcH56tW1CGhUiwT4EjDJHL5adKZRZCYZno+9nfcF9GL6dE7Ox03VWPFXc4=
X-Gm-Gg: AZFdTZeOc1RpY5uzHQIn79DGgkJPaEZNc6QCxMyIrC1SgE+31LOPsbYe9fPhIaAVNSk
	+KDKpxsd2dyHXEhsSDa23kBRJANymvsWn+6Bi15d9ArcEEWugWxuK7tWNv6vmX8jaNP7CNTf6bQ
	Gk3wtk/UHoudWcwmXY17wSFxubxKGhhsQyLSWVIXmXe5a7fhQVwIfhHLlOjk/AcrG+VRPOWXDcA
	ANijxTuiP1SfUm1ZQq+XJjj3GpTbW9DZQ+1ApZPF/E7YFWMEF5J54ECuKDSvFGT6rnv7bd4VWuP
	19pXG5DbC/niNbrSRU2yUU7M5FTm0IG03k6CJhjyGwspZSlqTSEfesu7sh9jINfOvE4iNXMH00O
	pcBvUmZDWxhugijXECL0x98dfbVQ860M60NJIH9Gm7f4FNGoOhlQR37IhXWbldDdMu7+55AP3mO
	N4gmGSpH5dDaxXjYRhJjl18ub+2Lnu6HsheaHaALU/dViXJmz3SwvmyFrBlFyT5JCSTAE8HCOCn
	MFVCrCLhmL8u/0lrIusojd+CyktxUWiPbntnP7zC/sBWQ94xH+XOO2wj26vptKVdpzFCxrGUkYe
	zn9XaTN69otXdZjoCl77W03ETUl8xvoWqLlJgh1769goyhWF2vtdtqFxDGX/zGNt/9iwvPZ4Evg
	yYjV+M4/bVo/eNSpl3/WlMkS5uY8=
X-Received: by 2002:a05:600c:a00e:b0:4bd:98d7:bc3e with SMTP id 5b1f17b1804b1-4bdcf8b222bmr174801425e9.24.1798117478984;
        Thu, 24 Dec 2026 05:04:38 -0800 (PST)
Received: from claudiu-TUXEDO-InfinityBook-Pro-AMD-Gen9.. ([2a02:2f04:6106:d400:dc87:53ff:bc66:8841])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm39817442f8f.53.2026.12.24.05.04.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:04:38 -0800 (PST)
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
Subject: [PATCH 2/6] arm64: dts: renesas: r9a07g043u11-smarc: Document CAN transceiver standby control
Date: Thu, 24 Dec 2026 15:04:18 +0200
Message-ID: <20261224130422.481754-3-claudiu.beznea@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224130422.481754-1-claudiu.beznea@kernel.org>
References: <20261224130422.481754-1-claudiu.beznea@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_050440_786828_A827BCC3 
X-CRM114-Status: UNSURE (   9.23  )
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
standby state control of the CAN transceivers on the RZ/G2UL SMARC EVK. The
control is available only when the SW7 (CAN0) or SW8 (CAN1) DIP-switch is
set to the OFF position, which routes the transceiver standby pin to the
SoC GPIO.

No functional change intended. The defines are added only for documentation
purposes.

Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 arch/arm64/boot/dts/renesas/r9a07g043u11-smarc.dts | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a07g043u11-smarc.dts b/arch/arm64/boot/dts/renesas/r9a07g043u11-smarc.dts
index 8e0107df2d46..8213c05176d9 100644
--- a/arch/arm64/boot/dts/renesas/r9a07g043u11-smarc.dts
+++ b/arch/arm64/boot/dts/renesas/r9a07g043u11-smarc.dts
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
 /*
  * To enable MTU3a PWM on PMOD0,
  *  - Set DIP-Switch SW1-3 to On position.
-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
