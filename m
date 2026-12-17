Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B770B606A32D
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 10:02:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zbacWx+i;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PuZLZFGm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ngg3FSLg4aa3a/wDZOvCE03EERHOlt22zOI0nPScaUY=; b=zbacWx+i5U9apZfMxaVF54KQOP
	r/w2OZcEwR3cMtbmKOdYgRWqU9JEwkhQstuFAYkwbd43P3p/77aGJzWjmFhVbDCzxseqFLy949A2a
	FUxOqC0da+05EgJvYEljApDmMmO7GIBOCOEzCDUNLmn252GUuarCm3KdwitCXFyR6zA89H4S+MzOd
	nBfeN41AFPMurLBUVw6g65vaPGqbQFpRLtNnDmF9XaOIGgLaQ4Xv5NHhqXK7GaRTlX7gL1Am44Jry
	bh9tWbr8Qmq/MEoYZ8TZnnF80NQ/1TElzAHze6Qr5FTRUfKSfwcTuAILQxnmZfx8eYbIttMOcMitR
	8N/FGpfw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8J3-0000000GLTB-39Wh;
	Thu, 17 Dec 2026 10:01:49 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8Iw-0000000GLOK-1gjz
	for linux-riscv@lists.infradead.org;
	Thu, 17 Dec 2026 10:01:43 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so618043f8f.0
        for <linux-riscv@lists.infradead.org>; Thu, 17 Dec 2026 02:01:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797501700; x=1798106500; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s0mU9s/DkC6EupFsjnXbOfVsYsEOGr8do92S9o8xWwc=;
        b=PuZLZFGmNtpJ9QnPN7PUDMC6S2AvNNdk4OQRE5ECNEtv5A2+C4ZLqd/wNBn4oZ3l50
         e8n5mifkR3upvcyTFKTgj18ZYhrGKPnbORzzDRxyXQfUPVCB1atCPNicZlkED40oRBob
         uE+nWhgoxFHiO9TzlL8ktNFKo+/TT5Lk7o8QBy90LvNoAfACYMH27HTUUUCMPvUvVH8T
         KiL/15PxHaEFya3zIVnC1A3B6/3rQm1x1TVvXPMgmnLkan2fVtZVOSetViFudxs8vPqM
         PqJo+whN+VtFL7QQClo7uVwFzSRIkdewUTR8k0ea1CTRLx+wYTkvLI0eTOwwXdDTgDf/
         84ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501700; x=1798106500;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s0mU9s/DkC6EupFsjnXbOfVsYsEOGr8do92S9o8xWwc=;
        b=BnFkuZ5Wp1RZ9IQXlGF7QPCo0+33HNUBl/pLEzSBbzRo5uEHq4DO7gtVBbimA10+Gf
         SNaD7ijUisd8nZPfaQoHGcRDvhrPE3SnkRnpjR31QYDsteguUpCn00GYWdLSwJvd5xDO
         R07hEVZQ4SLSi7/v5E620Db9B2ssOl7gJgGMzpIG6bSMgNrE+KMGSY50eCo5W4KS7JZJ
         HS2g7lOPaxCYOehBytUZ/VMZhKOgEwrYVJsxxvMMq5JfWmQmtVMGwxWoyn8CeB/JIgQ7
         DXqnEVmfeo901DyQV+p/V32Wr0phYgxGleMcHEOLaGKeX8wW7/I7qVLRcwncxwRhet/E
         RNdQ==
X-Forwarded-Encrypted: i=1; AL+hErG+Q2NNq6+9VXic+TpKj7yfaDjZPFmIyxKpMK+fcwM+I9mkiJg+HbO4XNCumUT2/IOjMoznp+DOJFqRsQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGbH8o278Qwj5hp9e7NE90RRk/W9mKDxVS7+ZHKUSMRkgtEAGBV
	UCSJQIw2jZaI5ZtZ+AwDl39dB0/OpyR/lOhuNWwdd5uVI71BYkdFxNQ8
X-Gm-Gg: AZFdTZcmRG5GzBVSfSvG74RBTvp0wuibrCQxAJfVTDdUPAArHwJv62qDVlHgj1yEUAK
	SJlbzVUxI077a3UnoNmMzGZOUt//w36LTm+ckuDchvTaWLYpGdqunEvaAaNidQDyxyRczTrKQvX
	mGxNwkulrVTsJQsaZEHKwlTybYXuuiKphPyIeyvgo+MZnPFp02nnTVOHhkqEwkFqWnppaLIOrPS
	pAf9ruBXbWOcumDZ3nkJKwA3BZcbhrBf6WilJn42OUqVX5qNCuFStL7nQ3QCdimb/w6GRLs2y5v
	tBiOOdjWkJSHNUJfi9q0ZKTHvWVNv6myRyqadWZ1tRNAFBHO1G60hjGHS7IlwAk3pC60cFurZjY
	KjPmMKC7Y9+Igal8LY0a8zXJIysI0IsHgN8OUVyU/T9omFk/GvZtuhcd4y2HMvRwF/u7le+p9tA
	jkrQCCjslAaahj+3v4RRf1z5Lscw0heEdF4MrO/MdgIb/FtAV7K3uXzWcpxvRc8VzYhnpMpCV1Z
	NawDnaRogjxgRd+2XBhnfgvZbfwBHMiDgHxuFNxWMzu25ciDTj1rj5yYB+kegzZr8z7CD1ozC8U
	evXFm1fmdhlizt3zYWOTd9poF0vbnLWzFwPvkI6clBO5DgJIC+UbGM7uMxqV1/WhhgpfnmHA
X-Received: by 2002:a05:600c:4708:b0:4bd:9148:8525 with SMTP id 5b1f17b1804b1-4bd9e0f3413mr23181715e9.6.1797501700418;
        Thu, 17 Dec 2026 02:01:40 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm194650395e9.0.2026.12.17.02.01.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:01:40 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: James Hilliard <james.hilliard1@gmail.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v2 3/3] riscv: dts: allwinner: d1s-t113: Add UART compatible
Date: Thu, 17 Dec 2026 11:01:30 +0100
Message-ID: <20261217100130.2445917-4-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217100130.2445917-1-angelo.compagnucci@gmail.com>
References: <20261217100130.2445917-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_020142_464850_2F5AADE5 
X-CRM114-Status: GOOD (  10.41  )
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

Add the "allwinner,sun20i-d1-uart" compatible to the six UARTs, with
"snps,dw-apb-uart" as the fallback. 8250_dw then reads the FIFO depth
of each UART from its FIFO Clock Control register: 64 bytes on UART0,
256 bytes on the others.

The ARM T113 boards use this dtsi too, through sun8i-t113s.dtsi.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi b/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi
index 13b1e57166040..ab023fd1b26f8 100644
--- a/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi
+++ b/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi
@@ -321,7 +321,7 @@ wdt: watchdog@20500a0 {
 		};
 
 		uart0: serial@2500000 {
-			compatible = "snps,dw-apb-uart";
+			compatible = "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
 			reg = <0x2500000 0x400>;
 			reg-io-width = <4>;
 			reg-shift = <2>;
@@ -334,7 +334,7 @@ uart0: serial@2500000 {
 		};
 
 		uart1: serial@2500400 {
-			compatible = "snps,dw-apb-uart";
+			compatible = "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
 			reg = <0x2500400 0x400>;
 			reg-io-width = <4>;
 			reg-shift = <2>;
@@ -347,7 +347,7 @@ uart1: serial@2500400 {
 		};
 
 		uart2: serial@2500800 {
-			compatible = "snps,dw-apb-uart";
+			compatible = "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
 			reg = <0x2500800 0x400>;
 			reg-io-width = <4>;
 			reg-shift = <2>;
@@ -360,7 +360,7 @@ uart2: serial@2500800 {
 		};
 
 		uart3: serial@2500c00 {
-			compatible = "snps,dw-apb-uart";
+			compatible = "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
 			reg = <0x2500c00 0x400>;
 			reg-io-width = <4>;
 			reg-shift = <2>;
@@ -373,7 +373,7 @@ uart3: serial@2500c00 {
 		};
 
 		uart4: serial@2501000 {
-			compatible = "snps,dw-apb-uart";
+			compatible = "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
 			reg = <0x2501000 0x400>;
 			reg-io-width = <4>;
 			reg-shift = <2>;
@@ -386,7 +386,7 @@ uart4: serial@2501000 {
 		};
 
 		uart5: serial@2501400 {
-			compatible = "snps,dw-apb-uart";
+			compatible = "allwinner,sun20i-d1-uart", "snps,dw-apb-uart";
 			reg = <0x2501400 0x400>;
 			reg-io-width = <4>;
 			reg-shift = <2>;
-- 
2.53.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
