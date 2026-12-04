Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 466E4606A32C
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 14:24:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=5Gc6bio9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NamzM9Q5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8HPANXY8l8FPSUqLiynNL1OrTPdQ8TptxYqxou6OMPs=; b=5Gc6bio9m+js00f3rMc/rRRe65
	Jv3IEOkjD2Iiwnn6oJD5F+I5CZNHu07TujhaXLsEeItudWFGJ93HrIgv5YUA+I+tAdBwT73bTl75Z
	gcmU82ZhUekeVEFWUhmirnUliaB4E1PYxYdMkdwB+AFC8YYEXC3pvCltoHEXUZkbfWxCTuWaZpVh1
	iM3j4y3Tvp77XeCW+uCCZ9eHu84oR37ByKtI7miQvo3e6JvsANUgck1OKnsPU4fzZ9jaTtFJc3IY+
	KPsskd3Frpr3qlHi3u5AsXix8KyEHkUWYyGffC8rs0OivXDg4xhmXnwMBYJR7ra2CQbdMqTmABbqO
	ifebt6Fg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUCk-00000000Z87-1UQO;
	Fri, 04 Dec 2026 14:24:06 +0000
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUCX-00000000Z2x-2uhg
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 14:23:56 +0000
Received: by mail-pf1-x42d.google.com with SMTP id d2e1a72fcca58-8b5e5e64494so587765b3a.1
        for <linux-riscv@lists.infradead.org>; Fri, 04 Dec 2026 06:23:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796394233; x=1796999033; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nMOJcKLUKky1KDIdYtngVidC9sndviFHJapv0VKW38I=;
        b=NamzM9Q50a88mwTltlqy1Atlcqo7J9ek+WHEig8hil2Qq4osRuVW87ZHmjCzKelswQ
         QcGZVAzW7gPaJR9Ns7qc2pkSGG0nKxAjQIc3Do36gD+9qwQGJljwgqf0F5PnuKcWNapt
         pEJdEMSKmMt3gII/vORHaKRxEiYWJ6/NuwUiW/CyhV6K3vmDcf4dgTRZ+JMHfNJJEhDp
         aidZA17/Jc6XA6jtOGentEEOlOpF9mV/YwFO0EcAggeWwwlvprLtMATK/FTOoFnUcoCi
         PCWST1HSO5UDtXei8IpVbc66HLubzSo5N29uZ+FI800Lpek4efKMuPh9n/F7UCd3/mxy
         08Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394233; x=1796999033;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nMOJcKLUKky1KDIdYtngVidC9sndviFHJapv0VKW38I=;
        b=P4qPSwCtiJcfNF7LQMmz20HypCUoevu3FMzb06AqMCPsV7CZ5ofVDHONRgaJN+FtsA
         /HXhuGwO4Sz5zqPZaeeItVhb950sPqRVe8X+oXA0Hj1M4T+Xn9JvO8gc/LhsaQpUGygG
         7hC4VjT1niPyvXelMy7UiBwHWM1r0CdJbjYCTD2cZ8a/quIOTFpbDt8uV0RA0tjhWaU/
         /MAjP1wTE1oofwepSkbhCCBpP/Vl2ziAJiDQ7FdBLHiRRRvEFkZzBjMRyfMS+pVgNxBZ
         xR9ehRbmuQL2G7y55UfhLxOF18B4aG4+yBH+BOZyWrHAz+NEYMgiH3E8j5JIzh9ae0BJ
         LZ3g==
X-Forwarded-Encrypted: i=1; AL+hErHqxRJQb/EAzsOpkIbAKM2y8fOhmRHJtB+gPqvS9TENVzXYUxXd0WRkyKAhc8mNYN06+3aPKIHcOyMw0A==@lists.infradead.org
X-Gm-Message-State: AB4q+uEp0/s3l6btPjFTcc6e3/3g0YWmz5a2uwTDE2Z84p7KGnhXBS5g
	CVGwPQirAZScEX47+FCZKqStvMcd02iQ5BZUAJd5qhatL5VY2gazvokY
X-Gm-Gg: AZFdTZeJdFninCRdWiuS/CI0sWsKnIrL4UvDoFit5n4MMGmfS/6SYJQYOo8vQqdGASB
	iJay/QZ/fYZUG2wV2EisAGduEfjnhelElO+1BvNarc4TfBNGypUyiWRRjJKsQE+LOG6I+yk/rTR
	qhRSiwmOgLala2IzDcC+kAO3eJJbjNFtqGQ8+f8DoPWGtStijPUza1xmeRqFbj59LvSxkXpSANo
	DxFjDU6CwZlVO/G1iHLOMdtzfvSBm6XDnSrqqGMdsJiQpceTUU7AlnUg4aQTWCUYPA498vPpFwS
	ouoFkCVFEUr8rJuu7Iu43B55eV5Io49QAQb1WiZWBTKzymxs7i40O2xr8VOsKYOuazMWeSPHrrj
	mvMPRMXwSM/51SKxDhCgiJLvm2FcwPmRPdfC9pECaEPRyqRlbczuYA3CJQ/OA8u/p3TR+6Y6iYx
	d++wlJqb9DQmxof6Ev3qyL6Njm5VYyk6EBf+YIjS27zMeI6sutkW89Bk9QuF/CvVR22uKY6rvcm
	gxQ6GiGUHUUPWwaEMhBeix1zKcLkB//qEjaXssQdm0t0bUipzZmFj/EbxOtistpdENVVINZ8x2h
	No0IO8IR/iqiU4QXizGhh61v44Exf4w=
X-Received: by 2002:a17:90b:1d0d:b0:3ae:9944:3bf0 with SMTP id 98e67ed59e1d1-3b5e06075cbmr1830116a91.34.1796394232589;
        Fri, 04 Dec 2026 06:23:52 -0800 (PST)
Received: from duge-G3-3500.lan ([138.199.21.246])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5dfeb6e33sm1698969a91.3.2026.12.04.06.23.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:23:52 -0800 (PST)
From: Jiayu Du <duge1256@gmail.com>
To: daniel.lezcano@kernel.org,
	rafael@kernel.org
Subject: [RFC PATCH 3/3] riscv: dts: spacemit: Describe K3 temperature monitoring
Date: Fri,  4 Dec 2026 22:23:12 +0800
Message-ID: <20261204142313.137015-4-duge1256@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204142313.137015-1-duge1256@gmail.com>
References: <20261204142313.137015-1-duge1256@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_062355_467021_94E525D9 
X-CRM114-Status: UNSURE (   8.10  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 2.8 (++)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Cc: ipedrosa@redhat.com, me@ziyao.cc, linux-riscv@lists.infradead.org, robh@kernel.org, Jiayu Du <duge1256@gmail.com>, alex@ghiti.fr, lukasz.luba@arm.com, dlan@kernel.org, rui.zhang@intel.com, devicetree@vger.kernel.org, conor+dt@kernel.org, aou@eecs.berkeley.edu, srini@kernel.org, linux-pm@vger.kernel.org, spacemit@lists.linux.dev, krzk+dt@kernel.org, linux-kernel@vger.kernel.org, shuwei.wu@mailbox.org, palmer@dabbelt.com, troy.mitchell@linux.spacemit.com, p.zabel@pengutronix.de, pjw@kernel.org, aurelien@aurel32.net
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

Enable the K3 temperature sensor controller and add seven polling thermal
zones for the SoC, VPU, GPU and four CPU clusters. Connect the sensor to
the primary and backup calibration cells in eFuse.

Signed-off-by: Jiayu Du <duge1256@gmail.com>
---
 arch/riscv/boot/dts/spacemit/k3.dtsi | 51 ++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)

diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/spacemit/k3.dtsi
index af1a758788ff..a40a278acc09 100644
--- a/arch/riscv/boot/dts/spacemit/k3.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
@@ -433,6 +433,43 @@ osc_32k: clock-32k {
 		};
 	};
 
+	thermal_zones: thermal-zones {
+		soc-thermal {
+			polling-delay = <1000>;
+			thermal-sensors = <&thermal 0>;
+		};
+
+		vpu-thermal {
+			polling-delay = <1000>;
+			thermal-sensors = <&thermal 2>;
+		};
+
+		gpu-thermal {
+			polling-delay = <1000>;
+			thermal-sensors = <&thermal 3>;
+		};
+
+		cluster0-thermal {
+			polling-delay = <1000>;
+			thermal-sensors = <&thermal 4>;
+		};
+
+		cluster1-thermal {
+			polling-delay = <1000>;
+			thermal-sensors = <&thermal 5>;
+		};
+
+		cluster2-thermal {
+			polling-delay = <1000>;
+			thermal-sensors = <&thermal 6>;
+		};
+
+		cluster3-thermal {
+			polling-delay = <1000>;
+			thermal-sensors = <&thermal 7>;
+		};
+	};
+
 	soc: soc {
 		compatible = "simple-bus";
 		interrupt-parent = <&saplic>;
@@ -894,6 +931,20 @@ uart9: serial@d4017800 {
 			status = "disabled";
 		};
 
+		thermal: thermal@d4018000 {
+			compatible = "spacemit,k3-tsensor";
+			reg = <0x0 0xd4018000 0x0 0x100>;
+			interrupt-parent = <&saplic>;
+			interrupts = <61 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&syscon_apbc CLK_APBC_TSEN>,
+				 <&syscon_apbc CLK_APBC_TSEN_BUS>;
+			clock-names = "core", "bus";
+			resets = <&syscon_apbc RESET_APBC_TSEN>;
+			nvmem-cells = <&soc_rtemp_trim>, <&soc_rtemp_trim1>;
+			nvmem-cell-names = "soc_rtemp_trim", "soc_rtemp_trim1";
+			#thermal-sensor-cells = <1>;
+		};
+
 		i2c6: i2c@d4018800 {
 			compatible = "spacemit,k3-i2c", "spacemit,k1-i2c";
 			reg = <0x0 0xd4018800 0x0 0x38>;
-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
