Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CE21606A31D
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 09:32:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g7ynMOT2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vuycqz1d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=I22J5x3pSHVTMiHU1PhyUpAg+8JGsnif4TBKQJlOmWE=; b=g7ynMOT2GkIRPr0y6hQoTXDwF6
	+yXXbYEh5Lmv9gUy+GdYqJtiXPDbkN1ckrtVcUphZjDYQaGtW+frP1XxcAFHHrOXVVOC7gZ4q68QS
	PyUiqTeQY36NV998FnfwgYet7uEOKWDQzCJsLjWXABeWiTQnLXsUBMiPdj1WrF+axq0+ozS5nIdgY
	yad2k2vI4sZ4Opma1oD9cWm1wgyVFv52cqMwqxULY3KCgCIH1vU7pB64wh3BbjNRkeEbYF1BTZPGH
	nApdse8aWC8fDMuY6gMAeYuADGXDvcigOyLSFa7pxWjOaT6G3f1zRobpSxrzqsVEI9ytG373uC7z2
	mjugSPZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7qL-0000000GEow-2mBc;
	Thu, 17 Dec 2026 09:32:11 +0000
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7qI-0000000GEnl-1mjd
	for linux-riscv@lists.infradead.org;
	Thu, 17 Dec 2026 09:32:07 +0000
Received: by mail-pl1-x62f.google.com with SMTP id d9443c01a7336-2f052ae3c86so3220655ad.1
        for <linux-riscv@lists.infradead.org>; Thu, 17 Dec 2026 01:32:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797499925; x=1798104725; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ubQiQzhoz/a/axIBJ24L5hLt2fWdjpD7677h/PAct8Q=;
        b=vuycqz1d3lLFXcQrDau9oxa58mq8+OMbNPXuI9HHsaTx29RLiQfE70vDwnvq4ie7KD
         JunTU9mmdOI61KrKPdQ1HjQngmAx6PzS3hFA5y2BkgCMOnuENoLdYJsKYGFsLVzNdpBw
         /9ZxWJTDEsfDfZDEhH5U2bjHZl7qI8/lj4yf6EEThlUp/SNdcf2XlpAvN/SN+bYkpQhd
         jABSVdvqHRctN3mkBjqHkLHJ/c1cxps8uoPSHN6CYYYfP+Rv6WgH71voJr+ArYLmrLLg
         4jog5gth+7oy7fjFYx5fyjUssujevGWUHtOyRoJoeKg20UMPp7TuaPNb2xsvcAw15od1
         2iZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499925; x=1798104725;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ubQiQzhoz/a/axIBJ24L5hLt2fWdjpD7677h/PAct8Q=;
        b=teGR1RrnTGC45c4C61NQNRR5eRqOQLw04LwsuVwH6nPZOA5eGcE9LsX3rneTXfO4Xf
         irU5Zi7EtVXRB5ibI9pG1G0uX3pESTiYmO9mptDNevhSh0nH+fLECe7EmZI1sz5CtFCq
         oWwUkByd0yYE91gUovVm1gQHD+xXXdDrNw1DtjQefQSE4nPPr0+Y1UacyS5yTOCScyWw
         gjh4qH3e3z3WLp5A5ET1/sG2/sw5QQDk2sIxpyHiggFuk3sT2a1gU55Bqu4KC0VKNlne
         ap+VFuKDxcP1sKHb3IerUNLl7rNwSU6aFQMt6gF8jDcpqqRPt7uKTYS5kvp95+OsbBQi
         vAwQ==
X-Forwarded-Encrypted: i=1; AL+hErFrKBOzRPJ/tAitQALALVBk4ZpRsC8bV5V1FP53+oTSH+yBVTgsvUEN0gY2QdnHqsYX+huiK+jol7xC7Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uGj4HCAy8rJ4JAOOtFs21FFwV9Q2SUe1qNoAe7Al6IWvROLNyIT
	Y0aHKNLWxzr/+tjQu4ILsc7oW4MzN7RipBrt6cMloIN1BFsT45o/sRfU
X-Gm-Gg: AZFdTZcvHQaOfbXe+gbUEp8k2+muc4ANG2qydt4jiKzbyaggI/3exCX09Eee8hA5Ed8
	v2w14wkyoCWD6FTlRIxldHdrv574cpzCoybrSAi/C4+K/JVAW6mycHlXNAIOCCPstoo3ieHwdS2
	3oP9I9vV3RgM58w7EcPiEdV+I20gu6F+cJr6ah2QGekjNE968HBCs111bBEWlNUB+Os7iVMwIDL
	97oC44cAAh9KbxBe7nK4WsPgCqM7bSb/k/Fl98P59HFmiPysOChOm5C7C/Cx+suBTTROJam32oY
	NaiI4MyioTFE/fDwllOvUzZQ4OhcBLzGcQuQ1a1AVi9qpaeUP1i+DtjWUrrRj1jzTqu7TnPz2Q1
	f7kh4IjM4OVEyazvVHQ8rOQ00iwgo3RCtDTzJrCkWmWSRtGVpPnuL+qMFbqkVwVrl+WlWsbrb+0
	2qa18sqntVGZ6tWUhJEdfuLaGTAKF7oQnHq4Jtyo3miYx9F6WePHDB3wh3jRp+h7mvQijIkHFoL
	gbD4WzRCofZpquzRHzAhsT3GJptASRIOjDPseyBh3fV80dMjPVWl0i+iZFm57N5Nv9HNcT5E09u
	0wrabKkW5WY7+RtSQeQXIrSuef1nBlpxyF8OEoDuoGJFVYNwCCvV9u9Nq43ffafdCkHAi5Cq1hE
	kBMBxJg/OT96+UPT90rAZBezSwobmpt5q2OsEgaku4YLJsRc6
X-Received: by 2002:a17:903:2301:b0:2f0:2250:7abd with SMTP id d9443c01a7336-2f548b6c038mr14504785ad.10.1797499924473;
        Thu, 17 Dec 2026 01:32:04 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5332fc90bsm31823015ad.21.2026.12.17.01.31.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:32:03 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Michal Wilczynski <m.wilczynski@samsung.com>,
	=?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>,
	Guo Ren <guoren@kernel.org>,
	Fu Wei <wefu@redhat.com>,
	Benno Lossin <lossin@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	Elle Rhumsaa <elle@weathered-steel.dev>,
	linux-riscv@lists.infradead.org,
	linux-pwm@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] pwm: th1520: preserve latched polarity when rounding waveforms
Date: Thu, 17 Dec 2026 17:31:37 +0800
Message-ID: <20261217-batch4-work-v2-1-41a94471a302@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217-batch4-work-v2-0-41a94471a302@gmail.com>
References: <20261217-batch4-work-v2-0-41a94471a302@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_013206_480901_227F7450 
X-CRM114-Status: GOOD (  19.46  )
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

The TH1520 latches output polarity when a channel first starts. Checking
for polarity changes only in write_waveform() allows the rounding
callback to advertise configurations that cannot be applied. Constant
levels on a previously inverted channel are also rejected, and a zero
first-phase register is mistaken for a disabled channel.

Remember the selected polarity and logical enable state per channel.
Apply the polarity constraint during rounding, represent constant levels
with that polarity, and report any unavoidable offset rounding up.
Disabling produces static low for either polarity and clears START from
configuration-update writes. Track enable state independently of the
first-phase count, which can be zero for constant high.

Seed the polarity state conservatively from retained control, period and
first-phase registers. Live updates can clear START and zero-duty output
can clear the first-phase count, so those two registers alone do not
identify all configured channels after rebind.

Fixes: e03724aac758 ("pwm: Add Rust driver for T-HEAD TH1520 SoC")
Cc: stable@vger.kernel.org
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
 drivers/pwm/pwm_th1520.rs | 112 +++++++++++++++++++++++++++++++++++++---------
 1 file changed, 90 insertions(+), 22 deletions(-)

diff --git a/drivers/pwm/pwm_th1520.rs b/drivers/pwm/pwm_th1520.rs
index 728993998446..020b4eb1a674 100644
--- a/drivers/pwm/pwm_th1520.rs
+++ b/drivers/pwm/pwm_th1520.rs
@@ -14,8 +14,10 @@
 //!   latched and take effect at the start of the next period.
 //! - Polarity is handled via a simple hardware inversion bit; arbitrary
 //!   duty cycle offsets are not supported.
-//! - Disabling a channel is achieved by configuring its duty cycle to zero to
-//!   produce a static low output. Clearing the `start` does not reliably
+//! - Polarity can only be changed before a channel has been started for the first time.
+//!   Configured channels are conservatively treated as having started on probe.
+//! - Disabling a channel is achieved by configuring a static low output
+//!   according to its latched polarity. Clearing the `start` does not reliably
 //!   force the static inactive level defined by the `INACTOUT` bit. Hence
 //!   this method is not used in this driver.
 //!
@@ -31,10 +33,12 @@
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
 
@@ -86,12 +90,22 @@ struct Th1520WfHw {
     enabled: bool,
 }
 
+/// Polarity and requested output state for one channel.
+#[derive(Copy, Clone, Default)]
+struct ChannelState {
+    started: bool,
+    inverted: bool,
+    enabled: bool,
+}
+
 /// The driver's private data struct. It holds all necessary devres managed resources.
 #[pin_data(PinnedDrop)]
 struct Th1520PwmDriverData {
     #[pin]
     iomem: DevresIoMem<TH1520_PWM_REG_SIZE>,
     clk: Clk,
+    #[pin]
+    channels: Mutex<[ChannelState; TH1520_MAX_PWM_NUM as usize]>,
 }
 
 impl pwm::PwmOps for Th1520PwmDriverData {
@@ -99,7 +113,7 @@ impl pwm::PwmOps for Th1520PwmDriverData {
 
     fn round_waveform_tohw(
         chip: &pwm::Chip<Self>,
-        _pwm: &pwm::Device,
+        pwm: &pwm::Device,
         wf: &pwm::Waveform,
     ) -> Result<pwm::RoundedWaveform<Self::WfHw>> {
         let data = chip.drvdata();
@@ -137,11 +151,26 @@ fn round_waveform_tohw(
 
         let mut ctrl_val = TH1520_PWM_CONTINUOUS_MODE;
 
-        let is_inversed = wf.duty_length_ns > 0
-            && wf.duty_offset_ns > 0
-            && wf.duty_offset_ns >= wf.period_length_ns.saturating_sub(wf.duty_length_ns);
+        // A channel's polarity is latched by its first start. Apply the constraint here
+        // so that the rounding and write callbacks describe the same configurations.
+        let channel = data.channels.lock()[pwm.hwpwm() as usize];
+        let is_inversed = if channel.started {
+            channel.inverted
+        } else {
+            wf.duty_length_ns > 0
+                && wf.duty_offset_ns > 0
+                && wf.duty_offset_ns >= wf.period_length_ns.saturating_sub(wf.duty_length_ns)
+        };
         if is_inversed {
             duty_cycles = period_cycles - duty_cycles;
+            // The offset is unique once the period, high time and polarity are fixed.
+            // Constant levels have no edge and use the canonical zero offset.
+            if duty_cycles > 0
+                && duty_cycles < period_cycles
+                && cycles_to_ns(duty_cycles as u32, rate_hz) > wf.duty_offset_ns
+            {
+                status = 1;
+            }
         } else {
             ctrl_val |= TH1520_PWM_FPOUT;
         }
@@ -181,7 +210,7 @@ fn round_waveform_fromhw(
         let data = chip.drvdata();
         let rate_hz = data.clk.rate().as_hz() as u64;
 
-        if wfhw.period_cycles == 0 {
+        if !wfhw.enabled || wfhw.period_cycles == 0 {
             dev_dbg!(
                 chip.device(),
                 "HW state has zero period, reporting as disabled.\n"
@@ -204,7 +233,11 @@ fn round_waveform_fromhw(
             // For an inverted signal, `duty_length_ns` is the high time (period - low_time).
             wf.duty_length_ns = cycles_to_ns(original_duty_cycles, rate_hz);
             // The offset is the initial low time, which is what the hardware register provides.
-            wf.duty_offset_ns = cycles_to_ns(duty_cycles, rate_hz);
+            wf.duty_offset_ns = if original_duty_cycles == 0 || duty_cycles == 0 {
+                0
+            } else {
+                cycles_to_ns(duty_cycles, rate_hz)
+            };
         }
 
         Ok(())
@@ -227,7 +260,7 @@ fn read_waveform(
             period_cycles,
             duty_cycles,
             ctrl_val: ctrl,
-            enabled: duty_cycles != 0,
+            enabled: data.channels.lock()[hwpwm as usize].enabled,
         };
 
         dev_dbg!(
@@ -252,22 +285,31 @@ fn write_waveform(
         let data = chip.drvdata();
         let hwpwm = pwm.hwpwm();
         let iomap = data.iomem.access(parent_dev)?;
-        let duty_cycles = iomap.try_read32(th1520_pwm_fp(hwpwm))?;
-        let was_enabled = duty_cycles != 0;
+        let ctrl = iomap.try_read32(th1520_pwm_ctrl(hwpwm))?;
+        let mut channels = data.channels.lock();
+        let channel = &mut channels[hwpwm as usize];
+        let was_started = channel.started;
+        let was_enabled = channel.enabled;
 
         if !wfhw.enabled {
-            dev_dbg!(chip.device(), "PWM-{}: Disabling channel.\n", hwpwm);
-            if was_enabled {
-                iomap.try_write32(wfhw.ctrl_val, th1520_pwm_ctrl(hwpwm))?;
-                iomap.try_write32(0, th1520_pwm_fp(hwpwm))?;
-                iomap.try_write32(
-                    wfhw.ctrl_val | TH1520_PWM_CFG_UPDATE,
-                    th1520_pwm_ctrl(hwpwm),
-                )?;
+            if was_started {
+                // Keep the latched polarity and never issue START together with CFG_UPDATE.
+                let ctrl = ctrl & !(TH1520_PWM_START | TH1520_PWM_CFG_UPDATE);
+                let period = iomap.try_read32(th1520_pwm_per(hwpwm))?;
+                let low_cycles = if channel.inverted { period } else { 0 };
+                iomap.try_write32(ctrl, th1520_pwm_ctrl(hwpwm))?;
+                iomap.try_write32(low_cycles, th1520_pwm_fp(hwpwm))?;
+                iomap.try_write32(ctrl | TH1520_PWM_CFG_UPDATE, th1520_pwm_ctrl(hwpwm))?;
             }
+            channel.enabled = false;
             return Ok(());
         }
 
+        let inverted = wfhw.ctrl_val & TH1520_PWM_FPOUT == 0;
+        if was_started && channel.inverted != inverted {
+            return Err(EINVAL);
+        }
+
         iomap.try_write32(wfhw.ctrl_val, th1520_pwm_ctrl(hwpwm))?;
         iomap.try_write32(wfhw.period_cycles, th1520_pwm_per(hwpwm))?;
         iomap.try_write32(wfhw.duty_cycles, th1520_pwm_fp(hwpwm))?;
@@ -276,12 +318,15 @@ fn write_waveform(
             th1520_pwm_ctrl(hwpwm),
         )?;
 
-        // The `TH1520_PWM_START` bit must be written in a separate, final transaction, and
-        // only when enabling the channel from a disabled state.
+        // Issue START separately when enabling. FP == 0 can also mean constant high.
         if !was_enabled {
             iomap.try_write32(wfhw.ctrl_val | TH1520_PWM_START, th1520_pwm_ctrl(hwpwm))?;
         }
 
+        channel.started = true;
+        channel.inverted = inverted;
+        channel.enabled = true;
+
         dev_dbg!(
             chip.device(),
             "PWM-{}: Wrote {}/{} cycles",
@@ -343,12 +388,35 @@ fn probe<'bound>(
             return Err(EINVAL);
         }
 
+        let iomap = request.iomap_sized::<TH1520_PWM_REG_SIZE>()?;
+
+        // START is not a persistent history bit. Live updates can clear it and a
+        // zero-duty output can clear FP, so also recognize retained configuration.
+        // Treating configured channels as started avoids changing a latched polarity
+        // after unbind/rebind. A completely reset register bank starts afresh.
+        let mut channels = [ChannelState::default(); TH1520_MAX_PWM_NUM as usize];
+        for channel in 0..TH1520_MAX_PWM_NUM {
+            let ctrl = iomap.try_read32(th1520_pwm_ctrl(channel))?;
+            let period = iomap.try_read32(th1520_pwm_per(channel))?;
+            let duty = iomap.try_read32(th1520_pwm_fp(channel))?;
+            channels[channel as usize] = ChannelState {
+                started: ctrl
+                    & (TH1520_PWM_START | TH1520_PWM_CFG_UPDATE | TH1520_PWM_CONTINUOUS_MODE)
+                    != 0
+                    || period != 0
+                    || duty != 0,
+                inverted: ctrl & TH1520_PWM_FPOUT == 0,
+                enabled: period != 0,
+            };
+        }
+
         let chip = pwm::Chip::new(
             dev,
             TH1520_MAX_PWM_NUM,
             try_pin_init!(Th1520PwmDriverData {
-                iomem <- request.iomap_sized::<TH1520_PWM_REG_SIZE>()?.into_devres(),
+                iomem <- iomap.into_devres(),
                 clk <- clk,
+                channels <- new_mutex!(channels),
             }),
         )?;
 

-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
