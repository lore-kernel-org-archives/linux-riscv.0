Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C551606A33C
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 07:13:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R7drkoDS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IDoj3giH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=JyCdlwMpHGOZZ7VngkTaiSWBUyMWxgoghaDAlxgQFDQ=; b=R7drkoDSdCp0dvG21KziF/pCXU
	58ovHh6jf8DgeJeTWJdd4AFSYrVwoF9Vi9VSYKOg4UI759PnXDTrsGPZxl7alzSDp8oamZedJ5uOE
	2gzo2nEzGxbBEcOdoO1vteL2XGQn/796V3Qh5JIUhqgyrJMrVOmKaWji+Ek7QK2Bxfy52TdUmpsJO
	JRW+Yd0nvO2Wj8KzxMfYL99Jo9MwswgEe/LyDKDNY2TneufGTH4fGtOvKHzg2oLyjQNZwjvZ/TVAS
	F067j4p58NHqUWB58rvNSyx11O5deQl22hCnkGiU84ygbPTPP3BmPWDUTTWmxk/2zelUuk25Yu22B
	RQMKd/6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdjBx-0000000CnFd-0Q8s;
	Wed, 16 Dec 2026 07:12:49 +0000
Received: from mail-dl1-x122e.google.com ([2607:f8b0:4864:20::122e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdjBu-0000000CnFG-1w2H
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 07:12:47 +0000
Received: by mail-dl1-x122e.google.com with SMTP id a92af1059eb24-1b5ffcf160dso1595255c88.1
        for <linux-riscv@lists.infradead.org>; Tue, 15 Dec 2026 23:12:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797405165; x=1798009965; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZreFAEaSXgRMUtHGjvlbeCOh3GJGkgtzAEQJtT8OLZs=;
        b=IDoj3giHB5yBSZ2dpXNZPSXEdbCg1qKi2Lo567OQYyWUTzU6/wRgmyiOLGsIQPQkYp
         fjMi9mGdNZd5TZJliGd65ztGFaCUtUKLRT2n0gSpq233fpAwQ+ASyXI7/GO6VNI3OPlE
         FPhT/IJCv3W4sQfxLgrk4HH/AwFrbO7A+67wKZ2lhmzESHtxP0kcBijxpBQYTT4TIEfc
         zTx4ajrL7gylw7ZcCijhidL2cvf9tA8HarI5cxuWE7d4FIG8g8UaU0s8Ovjl0rvj78Xe
         VsFVGaY1r+D39UH2s9Ruz0pBi33nK1bp2A1yD2mMh1c7/rQcFHTNQoblG456whG/fpEE
         5V5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797405165; x=1798009965;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ZreFAEaSXgRMUtHGjvlbeCOh3GJGkgtzAEQJtT8OLZs=;
        b=LjQvHvhJ2KMVFw5LpLL0ysb9r8JDHgZW694QnKgUEAczuunB+1aM63Mhy1sqRu/QHu
         mcZT7CtwcnuvYWyOdmVpLBN3/fsYik9nlWj+fnqDX021BP39jjB+Yt1hezM9QJoUMeh7
         Nvb/C5hjE2Tubf+ZWvjnBWB0SsZOFnalDyKnF6E96+sP0tPeiNoyl7HKsAGqjRUYdhEw
         Q3kYG0PBfP4SsEMLkf10ovb2l8cRqE3rYxI3Qj7okXppFPytyo1ZFjCR/I7q+JSVG5vd
         wR/9XqNWQQWp4C5nD6vHc2/CLbJGkURL7FYqF1xjSldAPDLRxetAJCtISNvOPhdl0L8w
         fSVw==
X-Forwarded-Encrypted: i=1; AL+hErGiTzMFmdCloYV3k+mjVpdT3UumYMGRpjkjF+C9rdUgxjB1SzdsLGKbbfFGmj5q17KNbQorq/mDcefQRg==@lists.infradead.org
X-Gm-Message-State: AB4q+uEhuJOX7ccfvwsQ2lZh6VJPBdCBrVODUYWir1TPGMYb00U9p6GV
	fScgij5/qeSBLlBWY/UIqAkAKSmk8kwTHWU3ArylK8i0d32bnM4G3ZAC
X-Gm-Gg: AZFdTZe6d9QWEDH5+CAjNC+8HUSeGHFGVXTePsOgHC7Pg0p+9dsfhxiDSkXdi8TWGCE
	asLBy36ajD37wpeEQbuMGnjLSRoqUfw1BYLUmSChje26y/5ITZ6ur4NdOJHzTjlYh1ofZYrwtEM
	Hy1wrQZHu2rTz/yhB8joYknCH+HuGG/+ye+2od9gdhsHyOf19/6Rpj7uV9pq8V1Z67z19TqzrPS
	/o4fq3mheUhbW1Lrm/yMem2lfH6Bm4kGca5cyiLW9s/R5BCn6dtDBf84Y32T4NPl2+dR4GWz2Xf
	6RF/yQxJ/lKURJBNXyTHrf3i/2E5dLqV/fDg87nu69ZE7QKxCQ7hTEctfAvHLvyAYx8oaSBSlRv
	HBX1JT30fLsdfMRkuNpzkiew44QoiBoWm2CozXdDZvo68BE3oaxueO+9zgo2q0KRd1aUfobURkj
	vRz2Zi7sKnEydYjlkN/B5SSDzBaYSSqpuX5iuvtZuIrZ4Dhy6IcFSxlTZIWsKFA9BDssLMN/ftP
	oWrGOCl8Lm983ULBaZZ8lE56xY0Oyhuab+xyf3Gz798P40RQoqNEGJ383c7fXfXSBzKawVZJzre
	4W6dgN+XoSkkGAXzv4WOBLDsM9kx+/JGhLPc8+Yof8yscQjnPYlXOLit/x4jAfvMIQ==
X-Received: by 2002:a05:7023:d21c:10b0:1b7:7fa4:6976 with SMTP id a92af1059eb24-1b8e1d60a40mr1435322c88.0.1797405165187;
        Tue, 15 Dec 2026 23:12:45 -0800 (PST)
Received: from guoguo-lecoo.lan ([2a09:bac5:55f0:1d0f::2e5:65])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841c23f6sm9304470c88.11.2026.12.15.23.12.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:12:44 -0800 (PST)
From: Chuanhong Guo <gch981213@gmail.com>
Date: Wed, 16 Dec 2026 15:12:36 +0800
Subject: [PATCH] riscv: dts: sophgo: cv18xx: fix swapped core and bus
 clocks on mmc nodes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261216-sophgo-dts-cv18xx-mmc-clocks-v1-1-61a82cafb181@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MSwqEMAwA0KuErA1Mu3CcXmWYRU2jBj+VRqQg3
 l2Yd4B3oUlRMQxwYZFTTfOGAVwDyFPcRiFNGAD9y7fOu5Ys79OYKR1GfLquVlpXJl4yz0YSY+I
 0+P796bAB3IsMWv/993ffD+TZgSZuAAAA
X-Change-ID: 20261216-sophgo-dts-cv18xx-mmc-clocks-eaadcdf2b798
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>
Cc: devicetree@vger.kernel.org, sophgo@lists.linux.dev, 
 linux-riscv@lists.infradead.org, stable@vger.kernel.org, 
 Chuanhong Guo <gch981213@gmail.com>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_231246_506300_2393B0C8 
X-CRM114-Status: GOOD (  11.67  )
X-Spam-Score: -1.9 (-)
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

In drivers/mmc/host/sdhci-of-dwcmshc.c, the "core" clock is used as the
SDHCI card base clock (pltfm_host->clk) to compute clock dividers, while
the "bus" clock is the AXI/AHB bus interface clock (priv->bus_clk), as
already done in sg2042.dtsi and sg2044.dtsi.

The sdhci0, sdhci1, and emmc nodes in cv180x.dtsi and cv181x.dtsi had
their "core" and "bus" clocks swapped, passing the 300 MHz AXI4 bus
clock as "core" and the actual card clock (CLK_SD0/CLK_SD1/CLK_EMMC,
which defaults to 100 MHz) as "bus". As a result, sdhci_set_clock()
calculated dividers against 300 MHz instead of 100 MHz, causing the real
card clock to run at one third of the requested frequency (e.g. 8.33 MHz
instead of 25 MHz).

Swap the clocks on sdhci0, sdhci1, and emmc so that "core" refers to
the card clock and "bus" refers to the AXI4 bus clock.

Fixes: 886776ca23f2 ("riscv: dts: sophgo: use real clock for sdhci")
Fixes: 06133f48a871 ("riscv: dts: sophgo: Add sdio configuration for Huashan Pi")
Fixes: b5cf65cc0fd0 ("riscv: dts: sophgo: Add emmc support for Huashan Pi")
Cc: stable@vger.kernel.org
Signed-off-by: Chuanhong Guo <gch981213@gmail.com>
---
 arch/riscv/boot/dts/sophgo/cv180x.dtsi | 8 ++++----
 arch/riscv/boot/dts/sophgo/cv181x.dtsi | 4 ++--
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/riscv/boot/dts/sophgo/cv180x.dtsi b/arch/riscv/boot/dts/sophgo/cv180x.dtsi
index d2ec70fd515e..538bbacdf9a1 100644
--- a/arch/riscv/boot/dts/sophgo/cv180x.dtsi
+++ b/arch/riscv/boot/dts/sophgo/cv180x.dtsi
@@ -400,8 +400,8 @@ sdhci0: mmc@4310000 {
 			compatible = "sophgo,cv1800b-dwcmshc";
 			reg = <0x4310000 0x1000>;
 			interrupts = <SOC_PERIPHERAL_IRQ(20) IRQ_TYPE_LEVEL_HIGH>;
-			clocks = <&clk CLK_AXI4_SD0>,
-				 <&clk CLK_SD0>;
+			clocks = <&clk CLK_SD0>,
+				 <&clk CLK_AXI4_SD0>;
 			clock-names = "core", "bus";
 			status = "disabled";
 		};
@@ -410,8 +410,8 @@ sdhci1: mmc@4320000 {
 			compatible = "sophgo,cv1800b-dwcmshc";
 			reg = <0x4320000 0x1000>;
 			interrupts = <SOC_PERIPHERAL_IRQ(22) IRQ_TYPE_LEVEL_HIGH>;
-			clocks = <&clk CLK_AXI4_SD1>,
-				 <&clk CLK_SD1>;
+			clocks = <&clk CLK_SD1>,
+				 <&clk CLK_AXI4_SD1>;
 			clock-names = "core", "bus";
 			status = "disabled";
 		};
diff --git a/arch/riscv/boot/dts/sophgo/cv181x.dtsi b/arch/riscv/boot/dts/sophgo/cv181x.dtsi
index bbdb30653e9a..f19e1fd08b19 100644
--- a/arch/riscv/boot/dts/sophgo/cv181x.dtsi
+++ b/arch/riscv/boot/dts/sophgo/cv181x.dtsi
@@ -12,8 +12,8 @@ emmc: mmc@4300000 {
 			compatible = "sophgo,cv1800b-dwcmshc";
 			reg = <0x4300000 0x1000>;
 			interrupts = <SOC_PERIPHERAL_IRQ(18) IRQ_TYPE_LEVEL_HIGH>;
-			clocks = <&clk CLK_AXI4_EMMC>,
-				 <&clk CLK_EMMC>;
+			clocks = <&clk CLK_EMMC>,
+				 <&clk CLK_AXI4_EMMC>;
 			clock-names = "core", "bus";
 			status = "disabled";
 		};

---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261216-sophgo-dts-cv18xx-mmc-clocks-eaadcdf2b798

Best regards,
-- 
Chuanhong Guo <gch981213@gmail.com>


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
