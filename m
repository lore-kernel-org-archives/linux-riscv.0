Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BBED606A684
	for <linux-riscv@archiver.kernel.org>; Sat, 19 Dec 2026 15:57:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AuQdYyi5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K/tJND4U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=zNk6Z2xGfQHD4SaCTeD6TKVknHzRaQHBoQr0SvX8nMs=; b=AuQdYyi5eGn3uoXEynKqc8zQw6
	SUY7K0Mow5QFC0ENgP+H4vxNgWrpwt4LZFxW7GfqsE6DnU/FZvE2h6wCWfantGSEk0U9gHtqpaTD5
	tY6xKerSMT7BqXPB5aPVf6jmaIxzsYQ4osMwlc7no7nkvV3KUPefJNVd45GFjdcfZyULwJAqgOup+
	x5yLND3j1AJ6i6nPyuTc3kqBKcCKfZtxATBZQVxm5pw5v36zEFF5hWdgMCM5x9bzjY1WFXDFTlOEe
	oZIBM6nVGccMIOqratrYIxt4WOKmNCYAh28/Qs8II+yJqLQwtYGPzi6XUI/OTLJNGah/wblXZzPxC
	/AuNq91A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xewnw-00000005552-10EZ;
	Sat, 19 Dec 2026 15:57:04 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xewnr-0000000553Y-1b1Y
	for linux-riscv@lists.infradead.org;
	Sat, 19 Dec 2026 15:57:00 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4a32576da88so1702569f8f.3
        for <linux-riscv@lists.infradead.org>; Sat, 19 Dec 2026 07:56:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695817; x=1798300617; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8UmRkZqCqX4ElQ7KpUqZUSK3kI9DOpXSiyW/K4bMUHE=;
        b=K/tJND4USm2ZiwfJ63zNZ9U3TgW6atAzqnS7TcF/uDywwOIoJcVLzJ/x3RP8mWlUTZ
         ytJJRcAc9AERYe0iDZE0ezGOaujPhGEglSTcMkQwTBnXoS6S5DK9AkEG9mNaaQNsHcGn
         n1QxgU3TPnOgCX6JdDT2j5S1Azo3B7LjawACZj8sNe7C0SWZTLG2X++mLeISRui2pCGu
         Fb9L0wP87fF0UItR/Ux9GSxcj9ue0OWVG79xc1ly6BcPNkfv1BwY3WLpVHrQtn4BAu/B
         ZQTQt3RgBrb/wS6kHe/v5b+RQ9UBMzpuafz80m02aLDIFXU/wJbWuZ/IuD3gI8xaobFJ
         tY6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695817; x=1798300617;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8UmRkZqCqX4ElQ7KpUqZUSK3kI9DOpXSiyW/K4bMUHE=;
        b=EkyNqXsyUWZds7B9lItrLc8pIFalVxRZL9wVTuT3i7ZYJ35E1aOGQvkZDZ9G6HUcUA
         oqfUEWPpfAn9wRysrhEHFe4XFt3LHvybjC3aqrsz0B3HYvT+Ey9mEVJ1Fr66TugzLk18
         oKGgbTtOjhX6+3wN4x/bD94j0rYQ3+ysW6owHT7RvOttoCGYBGThQyIM2u3C54w0jSAc
         /VP/AyT+fgUi0csDoGLhs8aZV5oViC4E2gUDGCaikDBbOXdx6X2OeedRTAZFTqGoh9Re
         8MOYcGp2Rw5Y3J2kFdlTPhvT5JOfCKoD4mzql5AZVaWdoR1B/EbJ5lK3Cy2n0R5+c02n
         1UfQ==
X-Forwarded-Encrypted: i=1; AL+hErGiP/JINvfMaNhrkfznG+tx94ZArlxdK/h1d3qHiU6PEap96hVf4cVUUfFCiulRGpHJLGUncReOLRiJjw==@lists.infradead.org
X-Gm-Message-State: AB4q+uHw+/E2r/9zowxUWIPGXCRZVGwAY0JkiRnJv3HiPMpBPewLhH1O
	d3+9eL9hteNz0O2eKEgJgn+25V1wSj1s5pejdQzAQSnu2zP1gtLi4LGC
X-Gm-Gg: AZFdTZd2aC38vk+7VdlMJEoFEOpkLUcoXLDo4uiyRukOrCOc9M33FFuNCnTNDsL47SK
	yskH4/hFo+KvNuAuMC5Ns8wLurddd1pddvzueE6WoMUp5ahLnN+98paubmHxvEXmmPQU23/Jshe
	ISdJLbJFNY8a+ynkSmI7MHPqYrqqypXCyNnqx3+Ux1c4tXENhcuCKJd00JdxGseAfJ8u4wGYo12
	0h3shCnmc8v7Usjo84cQVxrSB38na8h1MAHc21Uu+asMkc5pjQDOIDJjBUx/Efp0hMumFwfat0p
	A3QOrBPIw6WSX2fuq9qUuK9Om6MJin7ofiXkjRa3va7iu4RUlt57YgtkvioFbpTGxBKEiXC6fxh
	Ds3QM5ecoRY4jGPiCcaTsaYHZp8dgKVEYhqpdeshkwL4bD/NNgzvDUEGKc1STJVkY5HFkNS4GYH
	LSWuN744W2+NRmSdb6BUbZJWbyGMNa46VtRgrY6mE/tK+QgFPL0mRbqHZ1Vp/jUFtxS/Uq4cY7T
	vl4X2EmnD6H0H8+GDfeHCdrKz2FLVv8wuwF9F0tkf0ZTqBysmToh/4Qs1d/QQ0kAUgsdwSme/8B
	fD64sI6oHg4LvI6vj6bz080+NwxPDUm/CyNIHba/WXmx7xBUKEionLlY66bv1reLxFQ=
X-Received: by 2002:a05:600c:8b31:b0:4bc:c059:a342 with SMTP id 5b1f17b1804b1-4bdb2890e96mr36663225e9.9.1797695816632;
        Sat, 19 Dec 2026 07:56:56 -0800 (PST)
Received: from hp-z640.tail1303c4.ts.net ([109.77.137.170])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056841sm51763755e9.13.2026.12.19.07.56.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:56:55 -0800 (PST)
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
Subject: [PATCH v4 0/4] rtc: Add StarFive JH7110 RTC support
Date: Sat, 19 Dec 2026 15:56:50 +0000
Message-ID: <20261219155654.97927-1-oo.hehir@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_075659_447477_0A5F3798 
X-CRM114-Status: GOOD (  20.19  )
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

The JH7110 has an RTC in its always-on domain that mainline does not
support. This series adds a binding, a driver, a MAINTAINERS entry and
the SoC DT node.

The driver is based on the StarFive vendor driver (rtc-starfive.c,
commit ebac2b5 in the StarFive 6.12 tree), reworked for mainline:
- hardware calibration and the default time set in probe are dropped
- wakeup uses the generic wake IRQ helpers instead of the irq_desc hack
- set_time waits for the counter to load the new time
- read_time re-reads if the time rolls over between TIME and DATE
- the offset rounds to the nearest step and follows the sysfs sign
  convention (positive = slower)
- the 32.768 kHz counter clock is described in the binding and enabled
- a stopped counter is left stopped and its time reported as invalid

Thanks to ziv.xu, Samin Guo and Hal Feng at StarFive for the original
driver.

After any reset, warm or cold, the counter is found stopped (the CFG
enable bit is clear). After a warm reset TIME and DATE still hold the
value the counter had when it stopped. v3 restarted the counter from
there, which is why it lost about the length of a reboot. v4 reports
the time as invalid until it is set. The invalid time Kevin saw after a
cold power-on is expected, as the VisionFive 2 has no RTC battery. I do
not know whether the reset or the boot firmware clears the enable bit.

Tested on a VisionFive 2 v1.3B with next-20261218: the time read as
invalid after warm reboots and a cold power-on, setting and reading the
time, the rate over 10 s, the alarm interrupt, the offset, and the
register state at probe. The 2000-2099 range, leap day and century
rollover were tested on v3 and not repeated. Not tested: alarm pending
reported as set, the set_time timeout path, suspend wakeup and drift
over hours.

Changes in v4:
- rebase on next-20261218
- dt-bindings: add Hal as maintainer (as requested by Hal); add Hal's
  Reviewed-by
- driver: make myself the author and credit StarFive in the commit
  message; drop the invalid address from Samin Guo's MODULE_AUTHOR;
  report a pending alarm (all as suggested by Hal)
- driver: leave a stopped counter stopped and return -EINVAL from
  read_time until set_time starts it; replace hardware calibration left
  on by an earlier kernel with software calibration at the same value;
  disable and clear interrupts left by an earlier kernel before
  requesting the IRQ
- driver: Hal's Reviewed-by and Kevin's Tested-by not carried, as the
  driver changed
- MAINTAINERS: add Hal as maintainer (as requested by Hal)
- dts: add Hal's Reviewed-by and Kevin's Tested-by

Changes in v3:
- dt-bindings: add Conor's Acked-by
- driver: add my copyright line; drop the extra space before the
  register bit field defines (as requested by E Shattow)
- dts: rename the node label from rtc to soc_rtc, leaving rtc free for
  a carrier board's RTC (as requested by E Shattow)

Changes in v2:
- dt-bindings: list myself as maintainer instead of the RTC subsystem
  maintainer (as requested by Conor)
- MAINTAINERS: new patch adding an entry for the driver & binding
- driver: drop the <linux/mod_devicetable.h> include (as requested by Uwe)

v1: https://lore.kernel.org/r/20261106175600.3877614-0-oo.hehir@gmail.com
v2: https://lore.kernel.org/r/20261108212826.15890-1-oo.hehir@gmail.com
v3: https://lore.kernel.org/r/20261109154501.63762-1-oo.hehir@gmail.com

Owen O'Hehir (4):
  dt-bindings: rtc: Add StarFive JH7110 RTC
  rtc: Add StarFive JH7110 RTC driver
  MAINTAINERS: Add entry for the StarFive JH7110 RTC driver
  riscv: dts: starfive: jh7110: Add the RTC node

 .../bindings/rtc/starfive,jh7110-rtc.yaml     |  86 +++++
 MAINTAINERS                                   |   8 +
 arch/riscv/boot/dts/starfive/jh7110.dtsi      |  14 +
 drivers/rtc/Kconfig                           |  11 +
 drivers/rtc/Makefile                          |   1 +
 drivers/rtc/rtc-jh7110.c                      | 362 ++++++++++++++++++
 6 files changed, 482 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/rtc/starfive,jh7110-rtc.yaml
 create mode 100644 drivers/rtc/rtc-jh7110.c


base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
