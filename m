Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3749F606A31F
	for <linux-riscv@archiver.kernel.org>; Fri, 25 Dec 2026 17:50:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ykCS1FGg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=dcreRF3f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yVRRuSLAw9SJ4Eu7WWjb0CPoWcg0ZI3c90HtBZ2zxAE=; b=ykCS1FGgOXCzTgZkZdMYnUfYIw
	UbQVNbzRI98EjhGDdYnokTJHwy0jnrvzT8pAltne5j6Z5mQEQiIZAvEcfOV0gRu+wJxpD8sZh6fH2
	JRgLBUP6WM7P8oAi/bB6jDiM9QCoc6UpLdHrSHcYIabGFiG1RMxomOExzB3V0Y4cdp8YTW0f5eN5t
	ZZ+4E0syRpjtkDoTIPC7TbaZbbVVwTh5+myBgw9N5avrLa3J21tzCStE9eRMiioJoD1KebSHiHZur
	HUmsJCkLl3Niq5uRYAyENU+ULPn6FUnj5Mv3sMhTDBiPG1yC+DMvxiIVPTXQgqgaLZm5fFpbMNpay
	34IiBR+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh9Qs-0000000GcJ2-24O6;
	Fri, 25 Dec 2026 17:50:22 +0000
Received: from mout-p-101.mailbox.org ([80.241.56.151])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh9Ql-0000000GcHp-1QUQ
	for linux-riscv@lists.infradead.org;
	Fri, 25 Dec 2026 17:50:18 +0000
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jwtYH5tpbz8vcQ;
	Fri, 25 Dec 2026 18:50:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1798221011;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Xxy/RM7zgubrO302c3NGWlBU4RLYEVh5tvSraKQ/SjQ=;
	b=dcreRF3flDnxnpAwFLQYJoH8JIu5ZxAUtHpMf497wad6MuRW9CydeQGU2YK2sEA9RZPLnD
	k6uKAdXN/TsPe/gU6pvKX0UXum7Xf5EzDWIYnV+w3JIi53sK1tfbfIfPYmTp/xqVO+N4C1
	fje0f70UPt6PXvR1KZPS9wIccdzl49cNt21REFLkG/n/jT9j8muPuMPpZ8jlF4eBcmiEoM
	pfGNw4zRZlVhrwFiqIn6g7GDozzkIJiRzI+PgpG2ibWxnPWyvl5iGqBLn/hwAovLBIQUdl
	kbqtVltXZLjH9KWqIO8BKOc2j4RYpMQ2t81y6A/TAYzKv2CToCOtiBLIMR5U6g==
From: Shuwei Wu <shuwei.wu@mailbox.org>
Date: Sat, 26 Dec 2026 01:49:40 +0800
Subject: [PATCH 1/2] riscv: dts: sophgo: sg2000-milkv-duo-s: Fix pin
 power-source voltages
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261226-b4-sg2000-duos-uart4-v1-1-a3468112b067@mailbox.org>
References: <20261226-b4-sg2000-duos-uart4-v1-0-a3468112b067@mailbox.org>
In-Reply-To: <20261226-b4-sg2000-duos-uart4-v1-0-a3468112b067@mailbox.org>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>, Joshua Milas <josh.milas@gmail.com>
Cc: devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
 sophgo@lists.linux.dev, Shuwei Wu <shuwei.wu@mailbox.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798220997; l=2191;
 i=shuwei.wu@mailbox.org; s=20251125; h=from:subject:message-id;
 bh=FcuEtvvjmwwsf1KaQeA/4Ef79Sl244eU3oL0X15ShDo=;
 b=Ap01l3i2WJBXMqaBuQnulDAjzFwaGhgJQZ859OrWctj1Ezc5tSewJNOTxtfbcQQ3jtUis579f
 Q+USa0sGdOlBu8btoD2iOEjS2zZfkX4v/L/yAha8bupN4AoaZTx9HlR
X-Developer-Key: i=shuwei.wu@mailbox.org; a=ed25519;
 pk=qZs6i2UZnXkmjUrwO5HJxcfpCvgSNrR4dcU5cjtfTSk=
X-MBO-RS-ID: 5d52430a9e42ae36831
X-MBO-RS-META: a9rkiwwzaairpmt4if1uutop7d945gm7
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_095015_660092_EFCC6336 
X-CRM114-Status: UNSURE (   7.55  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix the power-source values to match the Milk-V Duo S v1.1 schematic,
where VDDIO_EMMC and VDDIO_VIVO are 3.3 V and VDDIO_RTC is 1.8 V.
This avoids a voltage mismatch when probing mmc1.

Fixes: 66153532fb18 ("riscv64: dts: sophgo: add initial Milk-V Duo S board support")
Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
---
 arch/riscv/boot/dts/sophgo/sg2000-milkv-duo-s.dts | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/arch/riscv/boot/dts/sophgo/sg2000-milkv-duo-s.dts b/arch/riscv/boot/dts/sophgo/sg2000-milkv-duo-s.dts
index 78a257839f6f..99169198b859 100644
--- a/arch/riscv/boot/dts/sophgo/sg2000-milkv-duo-s.dts
+++ b/arch/riscv/boot/dts/sophgo/sg2000-milkv-duo-s.dts
@@ -40,21 +40,21 @@ emmc-rstn-pins {
 			pinmux = <PINMUX(PIN_EMMC_RSTN, 0)>;
 			bias-pull-up;
 			drive-strength-microamp = <10800>;
-			power-source = <1800>;
+			power-source = <3300>;
 		};
 
 		emmc-clk-pins {
 			pinmux = <PINMUX(PIN_EMMC_CLK, 0)>;
 			bias-pull-up;
 			drive-strength-microamp = <10800>;
-			power-source = <1800>;
+			power-source = <3300>;
 		};
 
 		emmc-cmd-pins {
 			pinmux = <PINMUX(PIN_EMMC_CMD, 0)>;
 			bias-pull-up;
 			drive-strength-microamp = <10800>;
-			power-source = <1800>;
+			power-source = <3300>;
 		};
 
 		emmc-data-pins {
@@ -64,7 +64,7 @@ emmc-data-pins {
 				 <PINMUX(PIN_EMMC_DAT3, 0)>;
 			bias-pull-up;
 			drive-strength-microamp = <10800>;
-			power-source = <1800>;
+			power-source = <3300>;
 		};
 	};
 
@@ -74,7 +74,7 @@ i2c4-pins {
 				 <PINMUX(PIN_VIVO_D0, 7)>;
 			bias-pull-up;
 			drive-strength-microamp = <4000>;
-			power-source = <1800>;
+			power-source = <3300>;
 		};
 	};
 
@@ -152,7 +152,7 @@ uart4-data-pins {
 			pinmux = <PINMUX(PIN_UART2_TX, 5)>,
 				 <PINMUX(PIN_UART2_RX, 5)>;
 			drive-strength-microamp = <10800>;
-			power-source = <3300>;
+			power-source = <1800>;
 		};
 
 		uart4-control-pins {
@@ -160,7 +160,7 @@ uart4-control-pins {
 				 <PINMUX(PIN_UART2_RTS, 5)>;
 			bias-pull-up;
 			drive-strength-microamp = <10800>;
-			power-source = <3300>;
+			power-source = <1800>;
 		};
 	};
 };

-- 
2.55.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
