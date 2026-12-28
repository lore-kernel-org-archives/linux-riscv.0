Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D34A606A31F
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 14:55:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OFBmIQ71;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NqzVNcze
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Svhc2AVdUS6pFZUNxPgzwVoIbTqkzvhElivvpzS0Cig=; b=OFBmIQ718tWl6D01FoJYwabo2O
	dbaC5KGaJolMTzw1whZv4Q9FS8G42nI0IzDzUVQotnQqx+yV0lp0H1/btjdyneWrjm5RoQ3fonRGK
	+tkvVCEQTOQb+I+PuC/nJXc4UaLEh9Y0i6ZdKl3ImSeyDhMITQpLeV/qeYBkspz7s9CSwVwuiUXcA
	+5YFUxJuqe2imVr1tdWVu/3pq/kKzvH/Lg7R2Nu6QEvU70jYC0ELCj7CQpJvu7qxGsg1oQ8B4Umb1
	yJEsPDwfcaCIYQ2v1qPsXeGPxkIVctKB7ptmE3UShr5NVpcuC6uM+h+icY0ADLomOfE0x/YKEg/eA
	mv0+nNYQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiC8F-00000002UCw-0OOa;
	Mon, 28 Dec 2026 14:55:27 +0000
Received: from mail-pg1-x534.google.com ([2607:f8b0:4864:20::534])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiC8C-00000002UBL-2LFO
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 14:55:25 +0000
Received: by mail-pg1-x534.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so2232793a12.2
        for <linux-riscv@lists.infradead.org>; Mon, 28 Dec 2026 06:55:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798469724; x=1799074524; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5RKsxd2Qc45eJ8jU08BFmuvdtsPyojupr4mundeCiSg=;
        b=NqzVNczeZZKdTM9DOx4Dvksb354jGMa3o/a4UsbqENaANqBHjbrFt4H1LhtY9zp71/
         KkX7shBn4a+NR3u18xx/n7KZy9Ko2kH50M1vBjNxYsN10ke/p2n73PvW9MQSanhO61aS
         zUtjoBcpGAywrHLs0can3+Vb3n8yATFoPmJbd8ktFVgGbdsnKTs0Scqf4aZXvt4uxNEy
         FReEn13RgqMwmUkMSiDy4Mnov34Ywt73Gs6YU8hRTwR3voUJXFS09gGTYBrCYH3e6gxg
         H3DXXY61UvFJtAaNaHrwWfOEzkEYtuMQ9h380GC5V3YuIjIcLrZfo2IpszXy+u3uW/J5
         poGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469724; x=1799074524;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5RKsxd2Qc45eJ8jU08BFmuvdtsPyojupr4mundeCiSg=;
        b=vGxZl6jbewF962i5sHCWrMPhxe22o5qcbTWD52fVfavoQ77XwgoSgbOqw6cDvdy5u0
         B4dmBjOShCkFZAUP+ji/BDA5+lk3stO+i6hoPVysVcSq9ZwkWVJJaJrqLm/cNz5mUPej
         f/v/CY9I9/jOtfIN2g6sODI1oq5eK0ZufH589hHIlcmFpBrutiniVObf3a1ivT+PSTi0
         WopkqU9i5gcjITzrzFtQxCK/Rn4ZxwjeeYGoJKin4LrOYm+tCK/otOoYzBlu+YUUkyFE
         phNWaAjV4nXwDKgo317PvVqM+T+NftRCM0nJmhWEk/DM851FNNfcHgJ2P9U8ShsbKtn/
         oQXA==
X-Forwarded-Encrypted: i=1; AL+hErEQb7DMMbuYvKBmn3x8knb8/zN7kOY4VE8TnneL/EdMSUS2C3Z5Lqvv4yWlS6lqLue5KWfeq7bcul28rA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGKxQDL0XcS83YUsrKvTfh9F0BL4EChKv8q7OMFqYpMtQByzDlV
	M/gZfOvKcvM2AEKXbZ7DK7pSeODkSkuz+RPNFh0NwGVIE80GdR7ojomR
X-Gm-Gg: AZFdTZc6Khlu8iqutRtb8nMZeTsmDFKJa29w7D/lV8UiDgNsviQ7cq4YjtLJPt+06fr
	I2058+L6fnqxRb3VtsJGKukAzQlne1g6+zV/KAaIRr1VhUoAmF8X3KXeEeW7Tyi67rRRKMJ81+d
	59jCD0Tuh5kug42G0RpJcf9p0cnC1nFOjM2BsW00evXYRkmZKZQYC+GxQT1scIw5CIjl3C1hrTu
	0o90xNyzg8A++OXNnkAZiDqL3jNrAo3pwZ/QdQi8EONdbW37d8DIvBU6spE9Yf5xMybbXh/9pLq
	4NRoG/v9AxJFhAm/1WDBfYXGrygFySrB6IwTlOI/EkouGFy/60UfEbTh3oFfPMxjz61C7jyhsh0
	dUbmrRDzmRMEgK8tgQxNwoWfX81NLOHhgUwxrL4uE7B+oxB7Z7gzNxo17S8pXQlrR9460sUO4N2
	bKlWKYKaKgMKiT1Ps+YHtHrtWMobQRskCzbtmDTtKWDEUKxJUEFV74iUNzBQWIfVJhidqNKlth7
	jAFoLct9ooeLbQBcpdXDYTNQJjzGdCE0kl/BzVJMwHzt/lv86lv5sQ5zHMFsOrPnOo+KRY0UNoZ
	WP+D2VZhsySEgMG5hr+2P8P45k4q5Kkix7PE6QOJ022wqRAOdGYmoy/L877lg5vo6xLmkWA=
X-Received: by 2002:a17:90b:4a8e:b0:3bc:2c13:6574 with SMTP id 98e67ed59e1d1-3bc2c136dc7mr8150656a91.48.1798469723521;
        Mon, 28 Dec 2026 06:55:23 -0800 (PST)
Received: from duge-G3-3500.taila331c7.ts.net ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcad1da1bfsm259912a91.3.2026.12.28.06.55.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:55:23 -0800 (PST)
From: Jiayu Du <duge1256@gmail.com>
To: daniel.lezcano@kernel.org,
	rafael@kernel.org
Subject: [PATCH 3/3] riscv: dts: spacemit: Describe K3 temperature monitoring
Date: Mon, 28 Dec 2026 22:54:34 +0800
Message-ID: <20261228145434.47765-4-duge1256@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228145434.47765-1-duge1256@gmail.com>
References: <20261228145434.47765-1-duge1256@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_065524_604704_E1D49C66 
X-CRM114-Status: UNSURE (   7.21  )
X-CRM114-Notice: Please train this message.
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
Cc: ipedrosa@redhat.com, me@ziyao.cc, linux-riscv@lists.infradead.org, robh@kernel.org, Jiayu Du <duge1256@gmail.com>, alex@ghiti.fr, dlan@kernel.org, rui.zhang@intel.com, devicetree@vger.kernel.org, conor+dt@kernel.org, aou@eecs.berkeley.edu, linux-pm@vger.kernel.org, spacemit@lists.linux.dev, krzk+dt@kernel.org, linux-kernel@vger.kernel.org, shuwei.wu@mailbox.org, palmer@dabbelt.com, troy.mitchell@linux.spacemit.com, p.zabel@pengutronix.de, pjw@kernel.org, lukasz.luba@arm.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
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
Tested-by: Shuwei Wu <shuwei.wu@mailbox.org>
Tested-by: Iker Pedrosa <ipedrosa@redhat.com>
---
 arch/riscv/boot/dts/spacemit/k3.dtsi | 50 ++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/spacemit/k3.dtsi
index af1a758788ff..630f92e95adc 100644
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
@@ -894,6 +931,19 @@ uart9: serial@d4017800 {
 			status = "disabled";
 		};
 
+		thermal: thermal@d4018000 {
+			compatible = "spacemit,k3-tsensor";
+			reg = <0x0 0xd4018000 0x0 0x100>;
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
