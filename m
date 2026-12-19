Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4E6D606A684
	for <linux-riscv@archiver.kernel.org>; Sat, 19 Dec 2026 15:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YI2UMhFc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CP2MfjIl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=baFM2xBsTF3/BFgbETYu6vMnvNRuqnDrAJgTxdns+Mo=; b=YI2UMhFcOR0pmf6BcyOLDGzfcg
	ecK6+sdvrMo3JJU7LqccyuCtto0oLp4Gn3gFgXcsMc5t++T5C01Xmbuu71BXHnDUK58KNO065IWlB
	NKEUiFUh402wB37Rv64qO4+BS5NqunLwQbTGwXebHWjXgfOmwHmJJWFUOxNVpNAGZVtR01AMBTRAK
	g2msPtuXCp0RmKkpAO1m8KH0muD/vLQoDwHxg05TT6Is1Ig6WPgtejP08/xAfsvXouTMYoGduuUsb
	IHkswCEv7lvEzabv84+UhIL0ZAChDHDHc7UC2LSHoeLUqqgFTcEs1c8EzqUAMCfeH3QMjn4IJcAD9
	saRPDuYQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xewnz-00000005578-3TIV;
	Sat, 19 Dec 2026 15:57:07 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xewnw-0000000554l-39lS
	for linux-riscv@lists.infradead.org;
	Sat, 19 Dec 2026 15:57:06 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so25346085e9.2
        for <linux-riscv@lists.infradead.org>; Sat, 19 Dec 2026 07:57:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695823; x=1798300623; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KBmumbOwTcMQ2R+JssvlCHA9cLWxzOW/lOvMXlpN0tk=;
        b=CP2MfjIl1yyajOCkVr/WS2naR4fVH1o+vAZcYssDV93BhyK9m2ActigW7GPdqdtyjR
         C9PL8o6s7DHIoSPDPjQjnEUZFRsNbG/FwRCGyYIzuVPaaCrhaVxbVR/wpju6CBvh582w
         vufjyrJ3VswImN7lehM9HlSF8iWVm9ZLJB3+LPafI/HdKsHf2mmJBRXgxOpYpi7sQLfk
         AH0jDb33ai1PyaJGMVHWHRewS6Z5pGKQQ2kPu+8tYBi4RXb6cTI+2BE7WqRtf38djP9n
         1Om9R8DHTLPj6PYjDF7GBzBJI8pCqetaxWkc4I28UJfg0sBSXaUG3ZGWsnYgad+bGfXw
         id9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695823; x=1798300623;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KBmumbOwTcMQ2R+JssvlCHA9cLWxzOW/lOvMXlpN0tk=;
        b=wAjXT+CWsBKyBhuzlSWFjHEE5CczH8yMy0nmrl4e78QHPAH/0MxsVhPB7b1Vif7Ia1
         FrkwNP4z7baE8kzK/Tr63YOsJc1s5N8RQGKfSp39mc7TqKpA8xKSUAMyuIV2wD0jSNsv
         lHvC6AFxfOVZ2L9pfCyD+BnNBcvr0tGeqigIJYS2czoNupK7qrE+YbuGMm5hQlyNYh0I
         FVToZu9a7jmzymtKRxR9faxppcmORaBMoeoUeGKkrwA6X1hXhuYBrleoZ1fuIW6eJWQv
         QQMM63D6MwXz0RsdIOUF7t2y6oSy2VRVu7H/KEjO5NLVXEkOXK57gsRklZk61/LeZQL/
         GjgA==
X-Forwarded-Encrypted: i=1; AL+hErGx50C8vWfo7vZlVgz+V4NOctuquXN9y9g7lO5i08cP3VkGTSuUBJymU6uXczLjdeCm9xTlbwctdl35OA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGbbfrsOOMF6VLJ4gxlzRDnFz1un7xSkSquo5n57Y7hZXspTRp0
	sTTKdBHCkacRQUQIpqf8y3+XZWnJm1dsoO5Z6q1fBcWcd5r8xvHCyn81
X-Gm-Gg: AZFdTZf4oCPVfaAb/0wQZlVuMgRA3XKtfHnHLPWvoHshNcC/q8lzavHEVLV8wfiyOdO
	HyBa0OFMxQpaowkm1tlBHB+5GZcKJ7P036OTjSRw9clzgB7WXEP6lbd/i5o/eqA/rsY+piUJCwF
	G+YXtDXORb+w3Sksyn4x5bYnNsBoq9FjwOd9ExXzh8Y0tiK2rndzJX7Fn1EZMobGpyan0sCH3v9
	raxGlVoqTyw5m/mS+RpgdQYfb6zYiOnTUfE3pHznuvzIPaYstP0boVOdNyKcjcTFxmEjA/fjF9k
	tUxdg1hWLjKKCUdeJDBDwHcmokoAjlgg9l3yxv/6bC0eLUgVDMnP/j966lSQy4xzLIzxzbxYy4M
	9gvOc3B6GjYoB5ZGSf1/NRyQcRn2VJtBWgyYaISXGighfA7OKN23tQIbb+mg4XYkMjkDvWWPnb1
	bLQVu0ggng8guKTvhq+ppzfv50nPMlbzjh9E/6Q/qzQpSTu07+qYB/RVuzIhV+CsK5MiwIAJF6N
	mkDP5rQVV5o4aHzxG/a8LU8uKU/yywBRJCEdhI7lM8FN+Q17o7GB/bB25ZXrBR51O1u4wijDOky
	zOzd1Njcz6kQy57MPli4aCKhyqrtpcom5emPdgaWPMjUO+h5+8kiuYC0lim5rwZ5l8I=
X-Received: by 2002:a05:600c:46ce:b0:4bd:b317:22e4 with SMTP id 5b1f17b1804b1-4bdb31724e0mr32321875e9.4.1797695822746;
        Sat, 19 Dec 2026 07:57:02 -0800 (PST)
Received: from hp-z640.tail1303c4.ts.net ([109.77.137.170])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056841sm51763755e9.13.2026.12.19.07.57.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:57:02 -0800 (PST)
From: Owen O'Hehir <oo.hehir@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	linux-rtc@vger.kernel.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Emil Renner Berthing <kernel@esmil.dk>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	Hal Feng <hal.feng@starfivetech.com>,
	"ziv.xu" <ziv.xu@starfivetech.com>,
	Conor Dooley <conor@kernel.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	E Shattow <e@freeshell.de>,
	Kevin Hilman <khilman@baylibre.com>
Subject: [PATCH v4 4/4] riscv: dts: starfive: jh7110: Add the RTC node
Date: Sat, 19 Dec 2026 15:56:54 +0000
Message-ID: <20261219155654.97927-5-oo.hehir@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219155654.97927-1-oo.hehir@gmail.com>
References: <20261219155654.97927-1-oo.hehir@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_075705_015806_F788B070 
X-CRM114-Status: UNSURE (   7.42  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tested on a VisionFive 2 v1.3B.

Signed-off-by: Owen O'Hehir <oo.hehir@gmail.com>
Reviewed-by: Hal Feng <hal.feng@starfivetech.com>
Tested-by: Kevin Hilman <khilman@baylibre.com> # VisionFive 2 v1.2A
---
 arch/riscv/boot/dts/starfive/jh7110.dtsi | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/riscv/boot/dts/starfive/jh7110.dtsi b/arch/riscv/boot/dts/starfive/jh7110.dtsi
index 82ea63f715..817898eabf 100644
--- a/arch/riscv/boot/dts/starfive/jh7110.dtsi
+++ b/arch/riscv/boot/dts/starfive/jh7110.dtsi
@@ -1206,6 +1206,20 @@ pwrc: power-controller@17030000 {
 			#power-domain-cells = <1>;
 		};
 
+		soc_rtc: rtc@17040000 {
+			compatible = "starfive,jh7110-rtc";
+			reg = <0x0 0x17040000 0x0 0x10000>;
+			interrupts = <10>, <11>, <12>;
+			interrupt-names = "ms-pulse", "sec-pulse", "rtc";
+			clocks = <&aoncrg JH7110_AONCLK_RTC_APB>,
+				 <&aoncrg JH7110_AONCLK_RTC_CAL>,
+				 <&aoncrg JH7110_AONCLK_RTC_32K>;
+			clock-names = "apb", "cal", "32k";
+			resets = <&aoncrg JH7110_AONRST_RTC_32K>,
+				 <&aoncrg JH7110_AONRST_RTC_APB>,
+				 <&aoncrg JH7110_AONRST_RTC_CAL>;
+		};
+
 		csi2rx: csi@19800000 {
 			compatible = "starfive,jh7110-csi2rx", "cdns,csi2rx";
 			reg = <0x0 0x19800000 0x0 0x10000>;
-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
