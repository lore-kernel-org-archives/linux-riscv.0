Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D295606A337
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 16:06:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J1iTrJyZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lON1zPz1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=58P7946/BKCvkWhMB1NhJpaMJwRZMuxxqJgH7AF2c78=; b=J1iTrJyZxWBXvvqEv+17or2/0O
	8eG9B3UGUoS94cds3hy46Fufc1DiNDcAO++qUg+zBO4VB8t/tbEDxZMh0RdrmDHMyWnKOOxYrXkyU
	55c5QVzzDaXyapi1jlXJ/ndFRQfvw7cTIBaRqyWZglwNR0vp7RJ08AG8iikgNvCWqiBj/gnetPYH3
	0H1/ykFGItZ9d1xRj6obr0uVLbXvjoKWkNkIw8QTTRd9OyrABebEOGvn82PHAh1LujlBcsuZHpcEt
	SBztWoLwdFr8g6iPxVOnnjXHhHa5idJ460nweUG7b/tlJHFOAtZO5dyYlLTm7BHJXIr3PccWQ7XJz
	LTq+N5FA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrVl-0000000EIoB-3nMZ;
	Wed, 16 Dec 2026 16:05:49 +0000
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrVi-0000000EImI-34tn
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 16:05:48 +0000
Received: by mail-pf1-x42c.google.com with SMTP id d2e1a72fcca58-8f0c6476ba5so580184b3a.2
        for <linux-riscv@lists.infradead.org>; Wed, 16 Dec 2026 08:05:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437144; x=1798041944; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=l56tmyaP3SEmj+jKaut1LLu51pJntkLMGu9i3/cTLUw=;
        b=lON1zPz1lmB7OctU78N4l90lfRasBWzDuhGa0uVaNOKRmacnHFLJDlW724/S0B2Hmw
         hawMXc/joBa6OvNMcthHaQC+Jf2tKlj/Dd5ztSmMrJ1gR67TAhTv3hTSGYXLH6Cay9uf
         5v2WpiivgJjB2lTYfw0SkNhGiV4qrb/3HN0SNMnKSpjJlrYLoFi3hqEws6zEhccNp9jq
         V//zOz8jrNxnkxoWEJvNoUJ+hqpu8oNAyd1wl0fxeZY/NbYp++Go6/A6v8wSFyZYMHBI
         oWA4uDm9akLX58lz3Y/SzRL13JK+sCCjiDeM5GLOEHwwzhwn5vYYHL0gB/AEA/3YLUmQ
         FD0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437144; x=1798041944;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l56tmyaP3SEmj+jKaut1LLu51pJntkLMGu9i3/cTLUw=;
        b=sCrzQTPfMtZFgtH7ALY5yisPgoK+3/GxwoeIwa/DFEHSge4uF43fhx56W5G8Byw16j
         BrFNWa9zxw+/UtWhZxc93tz7KxVH4LiZEyOLApMWifCNs6aDiyac6BJ4lsDfgMgeM54a
         tB203NUTK/lX49Eb2mTbdFAAIw2C/p/+JNrVEOt5/oFbFPO6izLT0++4Q02zdUOuA6hQ
         nyWROr+pZcNsGthOV+E8GfWgseA+FtGgArw8eJdVLfdadZCiE+MT/axlbnTZccMD/O7B
         fShWDqAC5sj+WdwzU3sfWKQNXH5yqKQNHJn/kljgMm2ek3PZ6W+ueogHEv5VCtBuB9WF
         ONYw==
X-Forwarded-Encrypted: i=1; AL+hErEihGeVmbC2IUID9g6DLPyo3A3yrCfMfMGhtDpdiz5RgWGJ5ADuFCKtSP2vZNAe/PJBl1ARLMKFiS1Q2g==@lists.infradead.org
X-Gm-Message-State: AB4q+uH6MHbmxoSp9r0VB7iHBFhnZ1l55xUhfb0t7C1xkvDa+cvpXBVf
	zV5Ct/4grDW/+oUssPnT+BR1WunBVsaxjHqEIjCJfGpmltBiWPUR+Ssh
X-Gm-Gg: AZFdTZflDl9O4nmRdE6DqvsCIZ6JnBtuqXlPMBrUtiQTqxodSQg2MOyXxXGJXnsXZjt
	MjipsbGp4STZJngn5nGaXEvRCV2Snt/GAEnxWz7KoTv07Rxy7b6YClSE0n4U4OKjWOs++2+v5yV
	ChrWoYhN8UDd4H1VVgV1UkWMV1rO1dTXSWiOKmXt51L6hnkArDFz0fRn0jdCXmTUn/b3rdvd5c5
	di/HFVpHmr3YXvj56k4fFACS3NPjQG+kavg+Lcehbspbjbx4M/5ClS4jfh9Y19OanYVJh5DgHnG
	L07EIFpKoXxYNv7PGMiKc6aoZq0wpfqhf6I7wu/hkkLPtsfOGLmrGb+KMll74eLpNEA7yHasyMw
	KYq6SZC/ecUDsiJk/NdGg20VET1cUE33RAJaeoyuq1E2eP1mZbP1G2FBK2JAj0U7wxhmGnZROoH
	iznvoc0pa9eKF2hYjO50ciuCrN89iXC9n2F1+KLCb36Yp0FA7cmGQSKEVYlKqUHLb0zMuBfKH/a
	XJ3NMZ1QoVgJrArr8TyVDEZxH3kwPfJePX6CuMLbcxW123SKmd3gb4WuhDyAjew4AwfcSQQLj9M
	MWy/x0AyysahQyD7qPFdlkrDSpLHm21ZOk4Du2c3Qa7T2P9/xpRQYridO5WhMk5NuaiB0S0D
X-Received: by 2002:a17:90b:4d0d:b0:3ac:9e76:aa97 with SMTP id 98e67ed59e1d1-3b94c773098mr2431581a91.6.1797437144134;
        Wed, 16 Dec 2026 08:05:44 -0800 (PST)
Received: from aayush-windows.localdomain ([182.77.78.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbba1asm11167074a91.15.2026.12.16.08.05.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:05:43 -0800 (PST)
From: Aayush Khanna <ayush25khanna@gmail.com>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
	linux-pwm@vger.kernel.org
Cc: Aayush Khanna <ayush25khanna@gmail.com>,
	Michal Wilczynski <m.wilczynski@samsung.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	Drew Fustini <fustini@kernel.org>,
	Guo Ren <guoren@kernel.org>,
	Fu Wei <wefu@redhat.com>,
	linux-riscv@lists.infradead.org,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] pwm: th1520: Add missing newlines to waveform debug messages
Date: Wed, 16 Dec 2026 16:05:37 +0000
Message-ID: <20261216160537.12916-1-ayush25khanna@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_080547_262140_BF009F4C 
X-CRM114-Status: GOOD (  10.11  )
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

End the read_waveform() and write_waveform() debug messages with a
newline, as the driver already does for its channel-disable message.
Each call logs a complete message on its own.

Fixes: e03724aac758 ("pwm: Add Rust driver for T-HEAD TH1520 SoC")
Suggested-by: Miguel Ojeda <ojeda@kernel.org>
Link: https://github.com/Rust-for-Linux/linux/issues/1139
Signed-off-by: Aayush Khanna <ayush25khanna@gmail.com>
---
Hi, this is my first kernel patch. I'd appreciate any feedback.

Checks: checkpatch.pl and rustfmt passed. A standalone Rust check
confirmed that the two format strings add exactly one trailing newline
without changing the rest of the message. No kernel build or hardware
run.

 drivers/pwm/pwm_th1520.rs | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pwm/pwm_th1520.rs b/drivers/pwm/pwm_th1520.rs
index bd05fe4..cc5d4d7 100644
--- a/drivers/pwm/pwm_th1520.rs
+++ b/drivers/pwm/pwm_th1520.rs
@@ -236,7 +236,7 @@ fn read_waveform(
 
         dev_dbg!(
             chip.device(),
-            "PWM-{}: read_waveform: Read hw state - period: {}, duty: {}, ctrl: 0x{:x}, enabled: {}",
+            "PWM-{}: read_waveform: Read hw state - period: {}, duty: {}, ctrl: 0x{:x}, enabled: {}\n",
             hwpwm,
             wfhw.period_cycles,
             wfhw.duty_cycles,
@@ -288,7 +288,7 @@ fn write_waveform(
 
         dev_dbg!(
             chip.device(),
-            "PWM-{}: Wrote {}/{} cycles",
+            "PWM-{}: Wrote {}/{} cycles\n",
             hwpwm,
             wfhw.duty_cycles,
             wfhw.period_cycles,

base-commit: 2938a4ce7d8908f00be484056e9783614de26fc1
-- 
2.53.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
