Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65996606A686
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 08:40:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YnX7kpWK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w/CNmCUF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=UjheaXopo4NiuD+HSnfqKz3L0gbiVx4bMI9od6oGaoo=; b=YnX7kpWKNnmKckatJEr0w5jl5l
	he8DlOMO/s171qMN+8NE3k3AKsP57sSTeZpBo11R9EfBn90oIYHOoJJBfJ5mV9KNNjDCLfkfFVFFu
	AfBque/Lq4imS3oMlYURvkiYHISe407pCXZKbQTq2syj80RJDjuVLpdzI/9zxNRATtC2wpf8s4F+X
	hsbS4DWueT+lFRiJ9ko12uOTbgOen2tWTbEqUX6CdTSWCmm/omAInpNUMm11kiP9jhaLwvRNPdSLL
	a6aY02zmUnBrOHyEArbGDxxlwLvu7uokHPpuNxxf7YdUjw7wZlTkIi1z2zo+M/SjL3r+YKtQINtjL
	Na6/w5LQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe72R-0000000G5zs-0C3t;
	Thu, 17 Dec 2026 08:40:35 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe72K-0000000G5vq-0KTa
	for linux-riscv@lists.infradead.org;
	Thu, 17 Dec 2026 08:40:30 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-48e47347279so310341f8f.1
        for <linux-riscv@lists.infradead.org>; Thu, 17 Dec 2026 00:40:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797496826; x=1798101626; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=B56tibveVC6phLoI38koAYtZUCeDVAvsuZB9kVE3T0M=;
        b=w/CNmCUFlP49LMu8goeEDrEnTdvJe1ogv6jChDTEEmNnkbuBpKWnIOlzBJRWMk/nrw
         bG9CuYlwFX9EPFDHMhhdDHTWUa9qgfUGDkITOjDeDuWaDE4FTsBSX04S2Yld1RMtOezr
         pB7hGicx/GpdD9jlqJqrf/SM5I1wqysCBPL97rMwt49deACS6GI34foHBw7gQ/QWtULN
         jXDr4/CxsN1AZVJe5UfRGayWSfsaE1G2Xb2UgBbvJqftoxvVGe80x9jy0wtKoxNjgkQn
         IdkThLTzsSfZCXcvdqlyij6d1w6Xew3I+ATu3WDP+LXGsOXJIOb1scJSPk5ZPXZG4KIm
         6A1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496826; x=1798101626;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B56tibveVC6phLoI38koAYtZUCeDVAvsuZB9kVE3T0M=;
        b=vLYfDyOndp94W1C/+9m5kFIrF/rDD4LbizoyibTstbWAHr/9mruSnP/zAFxEYoUFJj
         077zvwHKixokbCczikW9zIQiCcc2RNvNsfB0bFI6db2aenUDCyvCEMH5a1yiZFpZC8Zl
         R4h27jiOFcb17xdUTD449+h3YaB87+0amRjBN5oXxqpPo/5l/yxVJDWaa1cQS2JXDTr7
         myYT3O/vgYB/skQmPCgu94VeasSHQJkI/zFfza6JwAtOkU0CacQMRG3E9cFUbPin21Ht
         GRTAubnNQKJ250Lvw8bY9SabTjCO+d1qaDrOkMGwM6Nj5N/ESNMCLXyipIcKJUjn3mOE
         yPtw==
X-Forwarded-Encrypted: i=1; AL+hErHR4DlCt9hdSjFpTd3gg4meXVtYUaEsw1+wuOR8bBt4ls2EtyLIcJeUPbCvZ85PGkdvd0NUg/q9Ehbl9w==@lists.infradead.org
X-Gm-Message-State: AB4q+uHBVP9OYkvKXDJul9nnLh8T98Iw7IY+W42VRBTFGvJaLKHzqf1k
	AHFGQ234YCAYAwLlApZ77oCsRvOUUve1HMwj3KhjOlf90Xs2yPdMVOQK
X-Gm-Gg: AZFdTZe3G7rQxuGen2Eu51ZeUirVxCQoXeWWrxRW2ej0H1q4xKqSDh1WuO6zN18A1Wc
	wVNv8eOhFUcPfajSdBQlIR8//owbLAI+nJ6sC/KXNgE4OhB9Xkibg8PogmSaImgRc9hfuqxYbyI
	niafBwoTg2jVnuVc/bD755lv09hpck+DeqQdTUgMeCImW0COJ/zodlu5yvfN0/YpOGQehfh05tf
	maU5Mq5qiBDa9tRBrt74DuiV3SPfivhfX4BSy3OeFz32cJ+Sf3EfVEQ6uFoz27f3MSOrBfJJ0UB
	Y7MRlf9twSyhyYAAfJcMoiGEeuylCmTxS44fOdZxGz23qv8DtWbCgJY8EF5qx8MYm7KKTuKRfB/
	RIosMNC6FXomzyO9JgQup407JWwP1dgGGT9UvWZRxlv3ff1XCejjtJFMEhHZUATZ1IIp571df/a
	u2E30bLuS9kRjdCyiPKV0Y1nk24wJeznYeVQYa41xNa4ZOlEgAfunQLf8TURMvY8Wu5QSkm8xZ1
	xDRLcofVhFxEGRD4LInIzLLVj9rRK+OJH4d9bZzJZhWdjlNy40m0TWTZRBSd8Gs85tiEy8SRpEv
	g3giXDDcG5qSfAKwqjtmsH1dfYfndLelPsQkr5o9opqgBqdmsUKY+c/CoJL5/Yc8WFPu5hS4
X-Received: by 2002:a05:600c:3f16:b0:4bc:c059:a34b with SMTP id 5b1f17b1804b1-4bd9e0b4054mr17848495e9.7.1797496826057;
        Thu, 17 Dec 2026 00:40:26 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm189737125e9.0.2026.12.17.00.40.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:40:25 -0800 (PST)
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
Subject: [PATCH 0/3] serial: 8250_dw: add the Allwinner D1 CPR value
Date: Thu, 17 Dec 2026 09:40:20 +0100
Message-ID: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_004028_159112_56FC0111 
X-CRM114-Status: GOOD (  10.91  )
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The UARTs of the Allwinner D1, D1s, T113 and R528 are DesignWare APB
UARTs that do not implement the CPR register. 8250_dw then can't fix
the port type, so autoconfig() runs and finds a 16550A with a 16 byte
FIFO.

This series adds a compatible for these UARTs and a fixed CPR value in
8250_dw. On the T113-S3, UART0 has a 64 byte FIFO and UART1 to UART5
have 256 bytes: the manual says so, and TFL agrees. The value uses 64,
which fits all of them.

With a fixed type, autoconfig() no longer runs at boot, so these ports
also keep UART_CAP_NOTEMT. This fixes RS485 with a GPIO DE line on
these SoCs. The generic fix is in:
https://lore.kernel.org/r/20261216200927.3603489-1-angelo.compagnucci@gmail.com

With the FIFO size known at probe, 8250_dw also sets up DMA for these
UARTs, as their nodes have the dmas property.

Measured and tested on a T113-S3 board only.

Patches 1 and 2 are for the tty tree, patch 3 for the sunxi tree.
Patch 3 needs the binding of patch 1, or dtbs_check warns.

Angelo Compagnucci (3):
  dt-bindings: serial: snps-dw-apb-uart: add Allwinner D1
  serial: 8250_dw: add Allwinner D1 CPR value
  riscv: dts: allwinner: d1s-t113: Add UART compatible

 .../bindings/serial/snps-dw-apb-uart.yaml       |  1 +
 .../boot/dts/allwinner/sunxi-d1s-t113.dtsi      | 12 ++++++------
 drivers/tty/serial/8250/8250_dw.c               | 17 +++++++++++++++++
 3 files changed, 24 insertions(+), 6 deletions(-)


base-commit: c9d71c8cb21b7b227b736b28cb318867e0474f79
-- 
2.53.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
