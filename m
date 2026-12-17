Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFD28606A699
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 08:40:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z8yulWuq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vrcbnrF6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AfW9AeLni7t1kmZvd+NpiMCrHgkFS2tHZ4i6r1AOdkE=; b=z8yulWuqjMHami7ruyjqcVaqip
	oClr97gqCg5rR+dEpCve+nd4Sr8U33ZFLshMDf4mSMFPXspGQC5zIGQ6DSgN4gq+4NRj9tNBE5ufR
	Wt50re65VAaJgHfWdoqpxAeYeXpO+ZR9DbmYHRY1VWRKDVkxChiaa34luhixOrh2uOBGYdIl5pZzg
	w+sz+T2v+WklU87FfHBETygZCftQiEUTiGl0jfDO3Yx8FQnaox0uOwcqImp9Z5Hh16+R93qQGtaM4
	ML4wl32XjP1nKk6URgScaS3K1jPVBm2tO/ALH7q02qixj0NYxgRN3SylQgzLGmzCEfV+Brw+kTsCV
	DI03q8aA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe72R-0000000G5zw-0hSI;
	Thu, 17 Dec 2026 08:40:35 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe72M-0000000G5wj-1gOF
	for linux-riscv@lists.infradead.org;
	Thu, 17 Dec 2026 08:40:33 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so5137395e9.1
        for <linux-riscv@lists.infradead.org>; Thu, 17 Dec 2026 00:40:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797496828; x=1798101628; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uZLB88nlSmAuK9n4lAP2c+CPWQhHnh4A1ql/w0yJIO0=;
        b=vrcbnrF6bE3rpFkK9DsoYVgxHpg/F/hV9Hq5Bqq0udnCN/PpCWi5459DOvLUTxRUhd
         UxnHriom+/r156SKIf/RwQ7GbVt6C8yKOnftt17aYYNy75CHcmCKeM1+hZOzZquZ4/6H
         nmTTqTXxcoju/hj/TzQf7RlPf650TtbBGUSL2rcCRmr12pTblZqokvDAK6jPUJgNYaQr
         fVJ1C5vi8ro2OWmeUW2IYKAE0Uj+hyhAmL8bdsSIkzqhuJ6yeZYHZGqskbZLGBgdwYyg
         WUwTc1/0Pt3AMgtUEY/BvoA5NwRPvxCYPTNH/okF4bXnYEXqh09UIX2mSRaeBIu56kdf
         FwDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496828; x=1798101628;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uZLB88nlSmAuK9n4lAP2c+CPWQhHnh4A1ql/w0yJIO0=;
        b=M/OeGyp5Rm+8umx7H5lD6SylCwY8XJByiV31VF7K6TWJ3v+sv8Qr/sN4taplE9hDk6
         CrORQ4KhQg4yOZmrxVKc3JlLwm57nMrN5Jyuk33mo9zJD1fBPO1Z365STiRxksZZqaXu
         86L212kerSD2bSpjR14KhUG1eLkMq1G7Lih5uab0IV1dMeimonuQRh/J5TnzbOyVV+WE
         7WMRR4HOOaMs6x1anf7ZZ7MDJn7eiXqTw6e+CpePQAy5+74hQRimii10+Evqna0Ot+h+
         izmjPMEOVoJ/jzr6LepxKpBoqzAzxUeGX8artsEVD9sNWHFtRwxc/joKeT+f1E2LjdJS
         xduw==
X-Forwarded-Encrypted: i=1; AL+hErHmeRA2ZKDAIhPj3wk8zE7X6BUVwfQTBqUTt7zuApC8yF18rO0sgmbRWocI04QhX++e84ur6sAnlxfNfg==@lists.infradead.org
X-Gm-Message-State: AB4q+uEDa/TU2hhM110ORJedH9CvIDGhJY5ptr2uaDCnNLXjAvw/bGsE
	rLFidqARI7LvWTiO8jHMBxpvq2W5aNbTV/rZmBs6WE7O/DBJ+vCvp4Hi
X-Gm-Gg: AZFdTZeH2okuvZ1R6qyyxkrvUDMySondRyEmMvHR+NiGPQ4eoCbGKeJZ7XPq3+cTlcB
	7vmN2v1Jc9vZd350mZKc+D+pfDQZ8uaKOMW01Sr4YmbyRrdHANe/mDMkbBF4grONLckcBHK6I4J
	kuxvbHtOsdTzAJSBGbnQEkIUC57rz1QFyyjv+uNP1ijAftFZMlvfvm6u6Kb5TCbqZTAwEbwiFdG
	uuRoReHXffS2sKGcf5Gs9WdMHc6oy8hXoFwpZQX4hZunHc0y1GVkgWuFOFWNu/KK0iell2wi7el
	+wa4WziulGK/ttCC45/aRqxeL6uG+6PnPYc9I+2QRCsE36eepkF8eH0xuLo0GVNuKQD0bT8rhZk
	dEwiFzAwqEwnPWN7d4UKoHVFLnM49L4LC6iwIRJHt6PgPJneiFViZD2xfo0EhgtFff2mr8hWb+b
	e4M7/tPzkggGB7DwVvBOGsHaFivkZXRZYhEYCs4YU8SWXIaoJMPkSqnNUZabmCFnSFgI9yrIDad
	TNuWBcFe93PgB2FdCkWDKZNSlPBFDXOazobHBD6T9D9gz6BdpXtOdkTIXb63vN1xlP6jhOOSzfu
	bfMV56OXAWhuVKsEJSuoiMVCu5+IhGOHsMDhp2YlaWid84zM97xD4G/B3pWYnYUfYwGBNI2scw=
	=
X-Received: by 2002:a05:600c:628c:b0:4bd:88e5:58aa with SMTP id 5b1f17b1804b1-4bd9e0badd5mr20249415e9.15.1797496828245;
        Thu, 17 Dec 2026 00:40:28 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm189737125e9.0.2026.12.17.00.40.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:40:27 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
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
Subject: [PATCH 1/3] dt-bindings: serial: snps-dw-apb-uart: add Allwinner D1
Date: Thu, 17 Dec 2026 09:40:21 +0100
Message-ID: <20261217084023.1714215-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_004030_670006_B6AA865F 
X-CRM114-Status: UNSURE (   9.52  )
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

The UARTs of the Allwinner D1, D1s, T113 and R528 are DesignWare APB
UARTs that do not implement the CPR register: it reads 0. The driver
can't find the FIFO size and the features of these UARTs.

Add a compatible for them, so the driver can use fixed values. Keep
"snps,dw-apb-uart" as the fallback.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index f380cb0237a96..417f55bc0ecab 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -59,6 +59,7 @@ properties:
           - const: renesas,rzn1-uart
       - items:
           - enum:
+              - allwinner,sun20i-d1-uart
               - ambarella,cv75-uart
               - anlogic,dr1v90-uart
               - brcm,bcm11351-dw-apb-uart
-- 
2.53.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
