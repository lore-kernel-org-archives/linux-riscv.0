Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26663606A321
	for <linux-riscv@archiver.kernel.org>; Thu, 24 Dec 2026 13:04:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pEMgtfZ4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=SHGQduU/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=kunx/8f+NQ3AvHqHZS66/UWVrZGp4p6+td+D9Bv/EXU=; b=pEMgtfZ45dWHCtMdpTddnIgj6k
	5Map9W26OCyqPMUUxuwsUmr4Gg5cwC3n8JEugvydQURHEih9cZnCm82tuyxwttnKsNguxOohjf02H
	fw/WiyLBs7Yk6n96PLfeZcj11PQKlCCSBEkrVbW0+ftUpFr6abtFVIulImKWSOZWwbtprFCIOeCJZ
	GbLYVn7TYb9O1m/lEezTcyvJaIVTmUWJX4ahcjW/Zr3HAhEi9mNKcMgw5o4brOtIZxLG2xnPuB+Bz
	Fp0QP7OFqbh2L+uOAQ5i7fynwW83CJ2LmRV1auTQ46r+UcViSa2q3QRxSrKtKhaW/ee9Et1SMCGTI
	l2xy3Dgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiUo-0000000F9H7-3kqB;
	Thu, 24 Dec 2026 13:04:38 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiUm-0000000F9GD-2R78
	for linux-riscv@lists.infradead.org;
	Thu, 24 Dec 2026 13:04:38 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so26157845e9.1
        for <linux-riscv@lists.infradead.org>; Thu, 24 Dec 2026 05:04:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798117474; x=1798722274; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=D2i19unzjjXjfwT2PbZd+aoVM1xJS8ju5SGIviti/38=;
        b=SHGQduU/aqlOTXtJR3/wSiWoB/YUQQTAMZi559Hc4RjXaZs0eRoTxire1Mb6l/BEF7
         oslLoXJwgLV6yK/4SsWWXeGibB4iV/k1ziV8eG/JwxgadCR/mQXjHgeMxwByPWhzDdRj
         B2KW4EIE89AZwB1dZk+BmfmqHRmCcwcBdimvUFyr3SIY+VkO6GDSQRFFINxyYoVQLsBK
         fD/30oS3rI1AYk4n/XkAHQsZNsDy4xrZ2zuBNWu9bMPux4bhpDHXFPmrtgSGOPDMxMpk
         7KJSp4gn8GUrwya3c9XYIU59WikYIRJv3jeSrG5KNY+3J0XRFqpoz2HLcAmSnRK2Izvl
         dKZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117474; x=1798722274;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D2i19unzjjXjfwT2PbZd+aoVM1xJS8ju5SGIviti/38=;
        b=mkgfqHspMZtrEPEZeow5lNwWT9o25mrgDtlXAqYKSfU34lZReyNBq5PYNjY6pPx6Iw
         YD9ZYeN5NNbcQgC/pFLQrnlYZY5EFMtXittIQIBfMK/qevi11UbYUi7zgz57JC/Pg7UY
         7oi3pJZamS0RW/WbE45F5tjZ7vinA2MmW1Uv3ZpbMWV4zptXQ1wA/myJgF4E1ajjzybu
         9zubyiI2n3g+GdplMl/ru7T1H/58Fwq3TMXP2PBQwejc1uYyRWIHa6Zi708hQUfP6OMN
         FNyDB/NYxn8ur3qZ8NLt8hyC+PhN4/A2irytWiGcALr8f6l0amuIsjkF74pFX/kRur6i
         99Og==
X-Forwarded-Encrypted: i=1; AL+hErF+sbY22/HRIMh7JPNnWpG5i+fJDc2tIKE63q6DFaxH+1kEpAthBbEplpF27YLKMy0U/Cc31aSbH4NZkA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHlrYTCQwbsQP37PG5itbNiGKxd7uDVyU2fNKYNpn+9kAUiibq7
	QwDpTMS5IHbYvd+8j1HawRAOIYHp/UXPcllIwyt1r9nM9ZLPBycYC+QmJwC/kTHPCsg=
X-Gm-Gg: AZFdTZevSsi8k85uMBwyAgBxIxx2yt//xfHlowD8iSA4MP4se5tLw2ILPwGFRigzi9Q
	d8urJQgXNatdov6fP451PXhZ/EFRPSpoa9W2BH92ZTRZGbmZNdgCJM247S8TRD0BM2Bz7TTmlDt
	TxQJUQklchgB7t3BTeFeo2brQrzQlmYtiDKtP88swYJbPJEFWRuKcvotJm0ydwPnfznzHsDqj6p
	hy9+1dUI9piLWLIdJP+1bQQBT6rI7jd7ornLF7o0bjZwY4+0jdtuhTvt5gAO+SD/8qbffjm5oOQ
	pAzg/LwuNno9ihlxH/nqXDqevuA5g7eBy2EZPExd/GL1WEL+Jn6J+tTtgdam3tQ83dWUaiECkJu
	t7MLn49gMny/01nb34aSiFhJEMdvAH+pmZ8pJGREyStJBt5xDh8dNtPcveRV9TF9dwgSkwFwPiG
	Tj9F3Nq9mKBgLhB7K4oHim/ImJzqWXOarN3iX6CwHJFgQNxoUlnMzmXnKeqFcrwNJtDqMt4xj3e
	WzX06xild1TdEFJTXvQzut+gafjBaJ+vj2ojXi49xFbTQJhVf2V6doMBeG1d/8Qw5DwGRda2Sk9
	orSesXBhwMA5eAJkmhxgTprpVNxFGuLF1Km0E2o/CdYqDOu6Icbbizyw/l6HSEoGmvQHN7Od/RP
	QuWaMQDDJ3wiD8C015dObEZrVWI+XOvRjBZSkJm3QjXXG3/sODg==
X-Received: by 2002:a05:600c:6387:b0:4bd:ca55:718c with SMTP id 5b1f17b1804b1-4bdcf8b637bmr141410715e9.25.1798117474129;
        Thu, 24 Dec 2026 05:04:34 -0800 (PST)
Received: from claudiu-TUXEDO-InfinityBook-Pro-AMD-Gen9.. ([2a02:2f04:6106:d400:dc87:53ff:bc66:8841])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm39817442f8f.53.2026.12.24.05.04.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:04:33 -0800 (PST)
From: Claudiu Beznea <claudiu.beznea@tuxon.dev>
X-Google-Original-From: Claudiu Beznea <claudiu.beznea@kernel.org>
To: geert+renesas@glider.be,
	magnus.damm@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr
Cc: claudiu.beznea@tuxon.dev,
	linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
Subject: [PATCH 0/6] arm64: dts: renesas: rz-smarc: Add CAN transceiver node
Date: Thu, 24 Dec 2026 15:04:16 +0200
Message-ID: <20261224130422.481754-1-claudiu.beznea@kernel.org>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_050436_685298_5383B0F1 
X-CRM114-Status: UNSURE (   7.65  )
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
X-Spam-Status: No, score=-13.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

Hi,

The Renesas RZ SMARC carrier board has a TCAN1046V-Q1 dual CAN
transceiver. The standby state of its two CAN channels can be
controlled through the STB1 and STB2 pins, which are connected to SoC
GPIOs.

This series adds a device tree node for the CAN transceiver and links
it to the CAN channels, so that the transceiver is put into standby
mode when the CAN interfaces are down.

Thank you,
Claudiu

Claudiu Beznea (6):
  arm64: dts: renesas: rz-smarc: Add CAN transceiver node
  arm64: dts: renesas: r9a07g043u11-smarc: Document CAN transceiver
    standby control
  arm64: dts: renesas: r9a07g044c2-smarc: Document CAN transceiver
    standby control
  arm64: dts: renesas: r9a07g044l2-smarc: Document CAN transceiver
    standby control
  arm64: dts: renesas: r9a07g054l2-smarc: Document CAN transceiver
    standby control
  riscv: dts: renesas: r9a07g043f01-smarc: Document CAN transceiver
    standby control

 .../boot/dts/renesas/r9a07g043u11-smarc.dts   | 14 ++++++++++++++
 .../boot/dts/renesas/r9a07g044c2-smarc.dts    |  7 +++++++
 .../boot/dts/renesas/r9a07g044l2-smarc.dts    | 14 ++++++++++++++
 .../boot/dts/renesas/r9a07g054l2-smarc.dts    | 14 ++++++++++++++
 .../boot/dts/renesas/rz-smarc-common.dtsi     | 19 +++++++++++++++++++
 .../dts/renesas/rzg2l-smarc-pinfunction.dtsi  | 16 ----------------
 .../dts/renesas/rzg2lc-smarc-pinfunction.dtsi |  9 ---------
 arch/arm64/boot/dts/renesas/rzg2lc-smarc.dtsi | 13 +++++++++++++
 .../dts/renesas/rzg2ul-smarc-pinfunction.dtsi | 18 ------------------
 arch/arm64/boot/dts/renesas/rzg2ul-smarc.dtsi | 18 ++++++++++++++++++
 .../boot/dts/renesas/r9a07g043f01-smarc.dts   | 14 ++++++++++++++
 11 files changed, 113 insertions(+), 43 deletions(-)

-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
