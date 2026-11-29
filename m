Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19B5B606A323
	for <linux-riscv@archiver.kernel.org>; Sun, 29 Nov 2026 14:43:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d/sKPi55;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fwwtRfwX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=49Fok6vAn4VWHpC3WNo/wEIgyxdM1W/9+Snw1V7EUJE=; b=d/sKPi55EwApfJqDNA7G903Qh6
	PuxNMaO5FQYP2rnyZiNvBuBW4oXZGJT9AvaqIQ5v4coLGa77z/H5EHIO+rpckRV4RGI2gqQY3HfkO
	fQNe48dgYylG8JVqPwkjnwvOktjUgWudLU+eXnM8FR4z4xP3tot3UfYBr2P1zpsLE9gQ95SCfCrDT
	0tuOZmf3UbQ6FxV46CQsXTJHE2ugGWoYjzpCu6Ci2iSU5XJRjMPp9CzdYtTUAjZPT9WVVvbANGWeA
	jgaCNgeHI1VB/NUsJfeO8q9k38mYpbR9kuvca2oh8tQNPPQcR+fgx/zqrrEf4hkNNrxkCO5I9k4rj
	ldsc5qfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXg8A-000000029YM-253B;
	Sun, 29 Nov 2026 14:43:54 +0000
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXg87-000000029Wt-1nW6
	for linux-riscv@lists.infradead.org;
	Sun, 29 Nov 2026 14:43:52 +0000
Received: by mail-dy1-x1330.google.com with SMTP id 5a478bee46e88-386ab9ab619so14048901eec.1
        for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 06:43:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795963431; x=1796568231; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DKNZ4FA9n71vxl5dAyKGKEPfS7UIBORd5VhRkz+ic4o=;
        b=fwwtRfwX1XGx3HXtu1+uxq6LQaBPtWG6aqBAPqNv69g+aLOmxoK4+l79Jn0dOkJ0ES
         /oE/DeC7p6zQBbSuCHhUQzg50axaoouhIb+hbea2skSB0y0O1y0v7jowW+MeIWDAWjtE
         bSxZsZEzapY9mtje5yl+fX9+x4E8hjTC7wWRqhVX8QMmfDRW63DVORUZu0R4z7lWRwuw
         QO4QAoYneAHy02yV6QBYN2dU7wtQUPiTujZOLH2N+5x9+BUcLWsy5vphRFvUOmLeU7qc
         kT01xaqZ5Xjz9+ioPt24oORF0MZJd4+hAhLOBMYQ28Vf0Am8a1bdwfZ/btTMfdwd5t0h
         BmpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795963431; x=1796568231;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DKNZ4FA9n71vxl5dAyKGKEPfS7UIBORd5VhRkz+ic4o=;
        b=vWqvQpxV/csIAWxxImBjSNykKEhSu2Uyf1hV1XRlSCrPQKEfS7Rdx/7ggIpxjwumOf
         TFB76kItO77J1uWEgAFeFlDhyZqKjHMsNZXqmunHQ1A4QpAOgXb0vkG781tSaaRdGn/c
         K/qTpTZPz+iszPDtVttZriNBxztOSYfyaBnS+Ze3eYMyuMQC0XTum2N/6tSM5ViZJEQm
         nNAktsKVOUx5PpAu8PngCEty0oHtNMXg2iHFSkWhf8xdcf29fSWwP3T/0fmXhrIkEstq
         ccfx1JtTEVIZ1f04/fXzLJtbXfJWLB56tJnJzqedd6PBSZe1DdfUibXiRNyO5ddFmHq4
         OZvQ==
X-Forwarded-Encrypted: i=1; AL+hErF13ooxs1pTu4hpk8YrIem/QzHYkvH9kjGr+DnZyV6uFWfPe5tNxA2NPgKmiv7VNBLsiy6yyAaSPD1aHQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z/4yITm34QPZbnJFwXWNPoWnOx+yWfps7bXqLVNYFiZoJopa1MD
	cxlYDaiF3vE+v5YzJdIGkDW0BGMuwnvOH9uTnoAUcz6ZMKc5qtf6qytP
X-Gm-Gg: AZFdTZfC0ONUTPJFIlLgOP1aUwdjneq1vDlPvgVpo0u2kG/E1eoD/sXnoH260BAhv5i
	gzk4UcfgDpYSunj8qRc1br391nmddKMJYUYJgsU0M/QsXe4L8ddlkSB7EnOSeXW71BgZ1J+/udD
	Tf6o9zvx1UIzO8KwrSpcloX80RbJDH1aGAF1yGGzHk1nvnjN0UgJ1Y7hh5OtRea7paREz/VJD4w
	BH3KmcW5UJ8pPMysVKniD701JqqICiGVhLRe0ZIiqlt2iSsTuqXfcrZMLQMaA95m4UQjEVsfaEK
	7pBop+al5wvHaUAwFq491U6WzAmB8bvuZFuObysQTnsAqDjpX6cwJF7ncLY+DvoMZ/UBcn/9gtA
	y19kBuJNbQHdHXbzKLFf5AfJjKmREA9ukyNOuZE4bVCCYpLzS0U0aiiLz1WQDLvEFdWmMgYtcWi
	Q2nKFVoCAsorQllw6wWZlnZZWtViCUR1LfIhq+Do2BdEfWJW3KmP67vqM/mQqcVPZ17eVNhtcCb
	m04QaApbji7ksTzT2KP8Js9r+LcrTKCZ8VEl7h2Aog75anrVN1qmbs2ezr/bvcbdYP/92UmiBFC
	N3qrokhVyWE+FNesDCT+U9rvaBsQL1o=
X-Received: by 2002:a05:7301:6e9a:b0:37b:e01b:9f15 with SMTP id 5a478bee46e88-3857025f802mr31099912eec.24.1795963430559;
        Sun, 29 Nov 2026 06:43:50 -0800 (PST)
Received: from duge-G3-3500.lan ([138.199.21.246])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f6651e2asm17465018eec.27.2026.11.29.06.43.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 06:43:50 -0800 (PST)
From: Jiayu Du <duge1256@gmail.com>
To: srini@kernel.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	dlan@kernel.org,
	troy.mitchell@linux.spacemit.com,
	me@ziyao.cc,
	aurelien@aurel32.net,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	p.zabel@pengutronix.de,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Jiayu Du <duge1256@gmail.com>
Subject: [PATCH v4 3/3] riscv: dts: spacemit: Add K3 eFuse and temperature trim cells
Date: Sun, 29 Nov 2026 22:42:50 +0800
Message-ID: <20261129144250.3212056-4-duge1256@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129144250.3212056-1-duge1256@gmail.com>
References: <20261129144250.3212056-1-duge1256@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_064351_642547_E6CAACD9 
X-CRM114-Status: UNSURE (   8.14  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the K3 eFuse controller and NVMEM cells for the temperature
calibration data in bank 0 and bank 7.

Signed-off-by: Jiayu Du <duge1256@gmail.com>
Reviewed-by: Aurelien Jarno <aurelien@aurel32.net>
Tested-by: Aurelien Jarno <aurelien@aurel32.net>
---
 arch/riscv/boot/dts/spacemit/k3.dtsi | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/spacemit/k3.dtsi
index e89d2cc5ca8c..af1a758788ff 100644
--- a/arch/riscv/boot/dts/spacemit/k3.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
@@ -1439,6 +1439,29 @@ saplic: interrupt-controller@e0804000 {
 
 		/* sec_i2c3: 0xf0614000, not available from Linux */
 
+		efuse: efuse@f0702800 {
+			compatible = "spacemit,k3-efuse";
+			reg = <0x0 0xf0702800 0x0 0x400>;
+			clocks = <&syscon_apmu CLK_APMU_AES_WTM>;
+			resets = <&syscon_apmu RESET_APMU_AES_WTM>;
+
+			nvmem-layout {
+				compatible = "fixed-layout";
+				#address-cells = <1>;
+				#size-cells = <1>;
+
+				soc_rtemp_trim1: temperature-trim@1c {
+					reg = <0x1c 0x1>;
+					bits = <0 8>;
+				};
+
+				soc_rtemp_trim: temperature-trim@ea {
+					reg = <0xea 0x2>;
+					bits = <4 8>;
+				};
+			};
+		};
+
 		mimsic: interrupt-controller@f1000000 {
 			compatible = "spacemit,k3-imsics", "riscv,imsics";
 			reg = <0x0 0xf1000000 0x0 0x10000>;
-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
