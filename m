Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4516E606A31D
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 07:40:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3FhI8rd+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W++DtG9b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lJudwwWwgp7Jv+1SWvwQexOfjNg2jU6cvIWnlqh3wtY=; b=3FhI8rd+TEK8np+CbOxvBmi7xx
	SIms+zUi2hQiEF4seGQBYmaU54iq4FDfFPunLxaR07CGZUg5tv1H7DtDr+T9G7CevfpMXkH1Cmox/
	XNGpcxijHv4ICxGecPA8kRDWlHpeH9lpcf5exYeZHCdS+GoxrzEsbeKJpd5zIX5e1Vdm5NuagsLaZ
	lwnsfYOYvIGwfwgGZ2LcCuh2cmnhyK/eS7h7kWXblqqJBKNsHopmeknzEYMoZuEqeaQCX1K0OEx/9
	/8Ol0imaAaIv6eygV96enkV/0OGhaRcnTIzRu0zTbTQUcoXeEHKuxGrgcvyRGAVpAo+yqAniJCy5e
	p5jRYxAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe665-0000000Fz8y-1Udu;
	Thu, 17 Dec 2026 07:40:17 +0000
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe662-0000000Fz82-2JCD
	for linux-riscv@lists.infradead.org;
	Thu, 17 Dec 2026 07:40:15 +0000
Received: by mail-pl1-x62d.google.com with SMTP id d9443c01a7336-2f53bb01f69so2978905ad.0
        for <linux-riscv@lists.infradead.org>; Wed, 16 Dec 2026 23:40:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797493214; x=1798098014; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hF0AdGochiX0fuAkr/3SYfF8GOL6BHupCu7qrrNlA88=;
        b=W++DtG9bvp9jgbuN1h3uaw4woZ7aK/uR3B0fUK/vDjT0ZwT5BKIgWsc5f3w0jzolZL
         52upOUJpBHyakCERKwF/gbEArIAQu2dUR96QVqgbpWB1GFWfHATQeveTws2X4Uf2VTiv
         vsN65KKfOkgIuZ89NE/OQIWs81sT2kWnFEBpMgrqUeIa2SuK5SGfl+5065rOHrcpdOhI
         yks882oK+84c7JWpD98pixfPSVurV47vxt///rVG0d2gpkW/OBT86b18MYNuQtfpbwjk
         zIVSGQis8vxqmUehokQ9De0lvcmYa+LdraXBMGS9rr0c4S/sP0WcU/CAeNqtyPUydzJy
         tSFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493214; x=1798098014;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hF0AdGochiX0fuAkr/3SYfF8GOL6BHupCu7qrrNlA88=;
        b=G3klA5IfzuoJoFk2wmGDB5rZIOFCDsrqgSQXaI8aDWDYU7JVNwSxjCdQQiAC8kNwkY
         k6Hfnv+Q4bhvOhAmG/JaBCACIjX7MHh6/neWHPqhnmEYuFlF0FFic4/Kkp6uUXsqMIZB
         xAH82YK3cv0faXYgmPKa8/dRGVIl2MK7xKeMAm+SezYHSiCTw545NdegBa9vsB6T3pP6
         qVlYMvxUmYPp0Gs9Iilkx68FIuQxqSYBysjbQNnUAHOoYdCEO8tkvvmBwVx4jTch9QaZ
         4DmgQ6rUgVKy3xW7ByEL6fWyUMOiLE6OHwHOZDkGnlYb0x4JedQvbx7gBcu82fQSvdF8
         k4fg==
X-Gm-Message-State: AB4q+uGI2CfjlGI6y1ZTCSmsSatTKhWV3dJ5tXd9NBR0C8G1kQHZ1VHd
	XGQM6N5FDaXOh0xrLaeJCRZG9daGUCCB98BI7UiVueaKnTd8sJL5mDW1mEYvEUACFWH0TN6a
X-Gm-Gg: AZFdTZchgks4/rjfK4cpHBwr645zectPXxyQGlfaRnj3ZdHLknA9Li0JEsFzLDXWK4C
	NDU8HuZ9okP79WzdneWv/mpgVZNlj66/lHJtMY9Enn5X+kbFSyXu5VghGTkxoda4mjYUFTEkYFW
	Hm9ne0doiZ4Og3NJadi3GxoLaKJaxjEymNNksDMmCKy+SFuqDWb/2tPrO5EcprB/tBC9CBgqDDR
	62gw25RCMQoA3x9Uyf+R/p7qkwHJIgyC/h7X+88H5ndwvdfCMB+07xMcsXAlBcquB/Wnt79OrYP
	ZF3cVK2J9CjQ3qBqU3TlD00o4vvJ7yJ3MZqoAyH7RGIrp6toFbJmVWjqKawSXC8Q4yjFRO4eTJR
	t4ozwK8e2XcDwLw1Tax5scQR1Sk/t9yXNObpRm+0uNnuTSERw28AqEpmrRS7NU7W4hBKsZypFOb
	f8Ykr798naTeQWHFJTL6QF339GTmwXvt3++y6N2uYJ06x3ItNhwIn6TyYYy3pDPg98mwlJB2qvx
	ZL0SJ6UK1dILB1Xl/OntqU+Q3DeF1cYkM/s4wwd5fYSdolf0+z1/0wK6DlbH67dgv58WgDsLtr+
	mQQ0AmKCcidXgIje5myZ8kZ5DfZKPybBfW1xENP4ZlPIJOiKj9mAFI07tZnCQrI/3MW556+V6zs
	LM+7oTuaojdByxVxV/7dWXWbA1AaSOHH9HnBHt3IbcdywFss/Q95P8sxRHwL5uUAfp9x7
X-Received: by 2002:a17:902:d984:b0:2e8:1929:c8e4 with SMTP id d9443c01a7336-2f548cb8890mr9605735ad.60.1797493213465;
        Wed, 16 Dec 2026 23:40:13 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56c2fsm73163855ad.31.2026.12.16.23.40.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:40:11 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Drew Fustini <fustini@kernel.org>,
	Guo Ren <guoren@kernel.org>,
	Fu Wei <wefu@redhat.com>,
	Michal Wilczynski <m.wilczynski@samsung.com>,
	=?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
	Benno Lossin <lossin@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	Elle Rhumsaa <elle@weathered-steel.dev>
Cc: linux-riscv@lists.infradead.org,
	linux-pwm@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] pwm: th1520: preserve polarity after a channel has started
Date: Thu, 17 Dec 2026 15:39:44 +0800
Message-ID: <20261217-batch4-work-v1-1-aace55174d80@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217-batch4-work-v1-0-aace55174d80@gmail.com>
References: <20261217-batch4-work-v1-0-aace55174d80@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_234014_617000_B4088407 
X-CRM114-Status: GOOD (  16.30  )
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

The TH1520 only allows selecting output polarity before a channel is
started for the first time. write_waveform() currently rewrites FPOUT on
every update, and disabling writes a zero control value, which can also
change the selected polarity.

Track channels that have started and reject later polarity changes with
EINVAL. Keep the existing control bits when disabling through a zero duty
cycle. Seed the mask from the start and duty registers so a bootloader's
running channel, including one with zero duty, retains its polarity.

The existing PWM core serialization covers register access. The mutex
provides interior mutability for the per-channel mask.

Fixes: e03724aac758 ("pwm: Add Rust driver for T-HEAD TH1520 SoC")
Cc: stable@vger.kernel.org
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
 drivers/pwm/pwm_th1520.rs | 50 +++++++++++++++++++++++++++++++++++++++++------
 1 file changed, 44 insertions(+), 6 deletions(-)

diff --git a/drivers/pwm/pwm_th1520.rs b/drivers/pwm/pwm_th1520.rs
index 728993998446..1c05df338e43 100644
--- a/drivers/pwm/pwm_th1520.rs
+++ b/drivers/pwm/pwm_th1520.rs
@@ -14,6 +14,7 @@
 //!   latched and take effect at the start of the next period.
 //! - Polarity is handled via a simple hardware inversion bit; arbitrary
 //!   duty cycle offsets are not supported.
+//! - Polarity can only be changed before a channel has been started for the first time.
 //! - Disabling a channel is achieved by configuring its duty cycle to zero to
 //!   produce a static low output. Clearing the `start` does not reliably
 //!   force the static inactive level defined by the `INACTOUT` bit. Hence
@@ -31,10 +32,12 @@
         mem::DevresIoMem,
         Io, //
     },
+    new_mutex,
     of,
     platform,
     prelude::*,
     pwm,
+    sync::Mutex,
     time, //
 };
 
@@ -92,6 +95,8 @@ struct Th1520PwmDriverData {
     #[pin]
     iomem: DevresIoMem<TH1520_PWM_REG_SIZE>,
     clk: Clk,
+    #[pin]
+    ever_started: Mutex<u8>,
 }
 
 impl pwm::PwmOps for Th1520PwmDriverData {
@@ -252,18 +257,36 @@ fn write_waveform(
         let data = chip.drvdata();
         let hwpwm = pwm.hwpwm();
         let iomap = data.iomem.access(parent_dev)?;
+        let ctrl = iomap.try_read32(th1520_pwm_ctrl(hwpwm))?;
         let duty_cycles = iomap.try_read32(th1520_pwm_fp(hwpwm))?;
         let was_enabled = duty_cycles != 0;
 
+        let mut ever_started = data.ever_started.lock();
+
+        // The hardware only allows changing the output polarity before the channel is started
+        // for the first time.
+        if wfhw.enabled {
+            let was_inverted = (ctrl & TH1520_PWM_FPOUT) == 0;
+            let is_inverted = (wfhw.ctrl_val & TH1520_PWM_FPOUT) == 0;
+
+            if (*ever_started & (1 << hwpwm)) != 0 && was_inverted != is_inverted {
+                dev_dbg!(
+                    chip.device(),
+                    "PWM-{}: Cannot change polarity after start\n",
+                    hwpwm
+                );
+                return Err(EINVAL);
+            }
+        }
+
         if !wfhw.enabled {
             dev_dbg!(chip.device(), "PWM-{}: Disabling channel.\n", hwpwm);
             if was_enabled {
-                iomap.try_write32(wfhw.ctrl_val, th1520_pwm_ctrl(hwpwm))?;
+                // Preserve the control bits (including polarity) used by the running channel.
+                let ctrl = ctrl & !TH1520_PWM_CFG_UPDATE;
+                iomap.try_write32(ctrl, th1520_pwm_ctrl(hwpwm))?;
                 iomap.try_write32(0, th1520_pwm_fp(hwpwm))?;
-                iomap.try_write32(
-                    wfhw.ctrl_val | TH1520_PWM_CFG_UPDATE,
-                    th1520_pwm_ctrl(hwpwm),
-                )?;
+                iomap.try_write32(ctrl | TH1520_PWM_CFG_UPDATE, th1520_pwm_ctrl(hwpwm))?;
             }
             return Ok(());
         }
@@ -282,6 +305,8 @@ fn write_waveform(
             iomap.try_write32(wfhw.ctrl_val | TH1520_PWM_START, th1520_pwm_ctrl(hwpwm))?;
         }
 
+        *ever_started |= 1 << hwpwm;
+
         dev_dbg!(
             chip.device(),
             "PWM-{}: Wrote {}/{} cycles",
@@ -343,12 +368,25 @@ fn probe<'bound>(
             return Err(EINVAL);
         }
 
+        let iomap = request.iomap_sized::<TH1520_PWM_REG_SIZE>()?;
+
+        // Account for channels left running by the bootloader, including those
+        // producing a constant level with a zero duty register.
+        let mut ever_started = 0;
+        for channel in 0..TH1520_MAX_PWM_NUM {
+            let ctrl = iomap.try_read32(th1520_pwm_ctrl(channel))?;
+            if ctrl & TH1520_PWM_START != 0 || iomap.try_read32(th1520_pwm_fp(channel))? != 0 {
+                ever_started |= 1u8 << channel;
+            }
+        }
+
         let chip = pwm::Chip::new(
             dev,
             TH1520_MAX_PWM_NUM,
             try_pin_init!(Th1520PwmDriverData {
-                iomem <- request.iomap_sized::<TH1520_PWM_REG_SIZE>()?.into_devres(),
+                iomem <- iomap.into_devres(),
                 clk <- clk,
+                ever_started <- new_mutex!(ever_started),
             }),
         )?;
 

-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
