Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76B87606A329
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 10:01:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T4Y8+Rja;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EQtZxWYW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ZkMoSwrBSsu0XP7qwc8Hdyw9O8oSlHfTfVJ5qVne+og=; b=T4Y8+Rjaqf7OnfEk+Am/eJnMrW
	YtXcMRkCnn6hhVf8XO9eEl4LjXzdgB/jFV5plkraEb8+HXzt9IKm3afwDleiwDJTd0HeP/3jzxPlb
	ngGeDIhROA0sEFvCNPCpBR9BC2+iQ3qBajqpsWogCIm/7LzB2BfXF+4RZKwibnWuSrAEC718WGjfE
	ho+Kd5ccXgmyLj64MWcX+95PqLFIE41wZztb5cXuf6wC/wCGfGngDNNE0NAMqmaqIt/xOcaVvlpF1
	WMJ9b1h9qe/yfe00vTCNhRNCRuYacWfW48zI2PSkTh5zuzSK1TmhNNpgTAS8l9kwreh0RuXjuQCqi
	0WpishLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8Iu-0000000GLOF-2Ytd;
	Thu, 17 Dec 2026 10:01:40 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8Ip-0000000GLMM-3F0E
	for linux-riscv@lists.infradead.org;
	Thu, 17 Dec 2026 10:01:40 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so5545205e9.3
        for <linux-riscv@lists.infradead.org>; Thu, 17 Dec 2026 02:01:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797501694; x=1798106494; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9WCfBqd0kcS3bI5Jk+ptlMdZqVs1efTS7+jG28WOTDQ=;
        b=EQtZxWYWEjyLi/KiFidU355knKOkwhhV7wFmhuu0ZY7kEaQRp0s8wOHudiAOPGk1Ei
         ZvRQdsvDOYbmr6R3pf6bzwM+kaUkHBavf3RYod8JH0X/Gd5T1ghms7+I6JaEkgPKIaMG
         iTDK2in1MhU5M066e7bmpv+clAVkcVPJn016DH++R9VvO9OF10L26sn15Iyek4eb4U0C
         OSLyfn/VtE5zz/A8lW6pyV/gAOaz8Mby8pLF3dpbd4eSXmc5KUKdvnagVkT5T7oO3p1v
         81KEnVxXg+cHN5jX63V174QydUyHzIaxQL/KwbpuDytiSWXEnYOgZFQBLBi9MojKv7Mz
         vUQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501694; x=1798106494;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9WCfBqd0kcS3bI5Jk+ptlMdZqVs1efTS7+jG28WOTDQ=;
        b=VKulroASQLjfqwR2Tw7VHX+TR5+bArKl9HXvSSELnXJot6qmwI8n236Q0LwTwGxF+e
         /dJoNY6ceCJl9D2f0iCIzXcEnoCCgCVUh9CtdYTnq01JmHC08P0VzC7HH3OM7Dh4BmDX
         8PVRipyNHtxy+urrpvNWSggdbq0DLERDJzCVKb1Y0iLedT6LHXnQol4ky/Q+T/wamGI4
         G7kzC561NS0YyD1n3bWkyyXumKQ1Ko/MKjmiJ+Bnthi17OlYPBJZ5H89RVex7PkYBm76
         x79oeXqOtQexis/PIKx9sFcvdZklGNrdLLVyNyASVWr3xc+41jVLazn5uoW/hf1uXxAC
         cwMw==
X-Forwarded-Encrypted: i=1; AL+hErFXqrq0uCnpCDyj1s/7TwEDwwlBbwH0Na6zZ+jp34lL6oOzVE3K63Q4lzwSY8Dq7b4LT5mnqoA0er+6Lg==@lists.infradead.org
X-Gm-Message-State: AB4q+uGAVfBbdGGGsUWPVc+2xUCIku9aadPxf9qt1usYK9+x+mVbNq2o
	suDCLdCuJzhF05sRCZiLIfWuEMEPscRYqdj/eoXtCu8AycxBjr7E8sY1
X-Gm-Gg: AZFdTZcK0Bk+k3TlXv9Qi8Hnb5dA9udxM9wbWALcBpjf7wY5pRkHBYZS1hb9uH5zdSQ
	c4sEPLGudUK9D/LjiM3rowxtn4OChj+4Xm7m1/Iy+Vu7hboIqIRek8NnV48YIOXzQc/wfla+Z3A
	fTe8Yq6gwOrMiTBiFUIyu5q0ZAcly11iglYVBh+xOAhr37qvOqFM3On/P8b1F3FnmFuV5Kk3Pah
	MIJQemNX0lB9vggUSbvCmEXmH6wmcgEQdjW69UIVAWaQqo20Cp+mEfqcmv5Yths9Ut7Q8v8WMml
	OMX4Ng/3lLcdBAunoSm161cfn7pTfXjbf8+t+WtnEmFAoHQYHq0l4P8jrpykz0ng5kIctcA2dgM
	P1xtv/YJglPTJ92/CuVO9EnszpodukheJp45kPrSypSftYoR7H5V/EmY6teL4goAUD7/1KSUgBM
	BuY8oOP/59W5pvNAVRzsWz4Z8GgOyx4Zavb66iJioZFHoYdSXhlvpbkTqvphzP7TA0UntKY4wjf
	o3JbH+GGynE+ERM5DGKulTSxU+9R+PFKRLkNlZaM9uNwZajX1C/cNYJfkvxMUk08/AXSqy9BaxS
	PgY/jeYk4Iqptbs3/zcaFSuIcRTa0GlOdty96cx6mpEkF1Z2V7RytIwQFDnbHVrYksB+nKSM
X-Received: by 2002:a05:600c:4f45:b0:4bc:3209:9983 with SMTP id 5b1f17b1804b1-4bd9df46e2bmr23867065e9.3.1797501693673;
        Thu, 17 Dec 2026 02:01:33 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm194650395e9.0.2026.12.17.02.01.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:01:33 -0800 (PST)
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
Subject: [PATCH v2 0/3] serial: 8250_dw: add the Allwinner D1 UART
Date: Thu, 17 Dec 2026 11:01:27 +0100
Message-ID: <20261217100130.2445917-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_020136_936608_56EBABA1 
X-CRM114-Status: GOOD (  13.35  )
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

The UARTs of the Allwinner D1, D1s, T113 and R528 do not implement the
CPR register, so 8250_dw takes them for 16550A ports with a 16 byte
FIFO. Their real FIFO depth is 64 bytes on UART0 and 256 bytes on the
others.

Like on the A523, each UART reports its depth in the FIFO Clock Control
register. This series adds a D1 compatible and uses the A523 setup of
James' series [1] for it. The ports get their real FIFO depth and the
RX trigger thresholds that go with it. They stay in PIO, like on the
H616 and A523.

It applies on top of [1], which applies on tty-next with patches 1-5
of [2].

Patches 1 and 2 are for the tty tree, patch 3 for the sunxi tree.
Patch 3 needs the binding of patch 1, or dtbs_check warns.

[1] https://lore.kernel.org/r/20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com
[2] https://lore.kernel.org/r/20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com

Changes in v2:
- Read the FIFO depth from the FCC register, with the A523 setup of
  [1], instead of a fixed CPR value with a 64 byte FIFO for all UARTs
  [Chen-Yu Tsai, James Hilliard]
- Keep the ports in PIO: v1 turned on DMA, and the sun6i DMA driver
  does not report a paused RX transfer, so 8250 drops its data
  [Sashiko]

Angelo Compagnucci (3):
  dt-bindings: serial: snps-dw-apb-uart: add Allwinner D1
  serial: 8250_dw: add the Allwinner D1 UART
  riscv: dts: allwinner: d1s-t113: Add UART compatible

 .../devicetree/bindings/serial/snps-dw-apb-uart.yaml |  1 +
 arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi    | 12 ++++++------
 drivers/tty/serial/8250/8250_dw.c                    |  1 +
 3 files changed, 8 insertions(+), 6 deletions(-)


base-commit: c9d71c8cb21b7b227b736b28cb318867e0474f79
prerequisite-patch-id: c1aa5ee913301e746afecb6ff3d083cd62f67351
prerequisite-patch-id: 99401a13f5c91a3e1a785eded1488c1d07248d3b
prerequisite-patch-id: 7b9f7e053253af698ded5f5a55435353ddfcb35d
prerequisite-patch-id: 70ea245e79607da155b6b6b7a61a56c3c3fbccee
prerequisite-patch-id: 636f59cd05673dee0810da9127177307b13fd48b
prerequisite-patch-id: 49d0798ea5d414c232b5e9d7dc437861d95d33e4
prerequisite-patch-id: b045b718508b28af65a4339576477ab4e5f494e6
prerequisite-patch-id: c3b9620f2b5058b29c89046443dc98c92bc9c60d
prerequisite-patch-id: 693455c616e4cb5955cb774302abfcd7d263b613
prerequisite-patch-id: efbfd5e01f6e18f4e5e5693e6857bbd239b56d79
prerequisite-patch-id: 5145c7bf195abe42d253921ccf99a2aee4f9faf6
prerequisite-patch-id: 4ca9b93d4030f1677683b281ca4272c2a4d9b4d1
prerequisite-patch-id: 604f65ba0efee20863d84e69485cae0d2c561c8f
prerequisite-patch-id: 463b5327388bc4304fea789b6d6dd2eeab841332
prerequisite-patch-id: 4496c7c796a3e559cae2c5d31554e4dc6b6f1fcf
prerequisite-patch-id: 79aae106d8b7512438d5916ee23982fbe79f2cac
prerequisite-patch-id: 5a2646c71b1d11f22a8f7759cc43a8cb75f8367c
prerequisite-patch-id: a69c14d72ec7a71e94f23f1910bbd0fcbfd9ac4e
-- 
2.53.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
