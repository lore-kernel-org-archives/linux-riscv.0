Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 274E6606A31D
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 09:32:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vY3af737;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tIcMoibV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=1W56ZbnOyUvvQHdvJFz8QnBRcv5d7yCgoYzLjH/kPpo=; b=vY3af737mK5Rbjci+HImtLmqqa
	mlVdrpvjqdrnk1qDJzQ6ihBB+5qAcK5PR+wn2aJGjCOBLOlotG8lFxko21JZauCpm2zdGJ4n0t1zG
	dfZrcnCsJkwOomeeI6HyNGfvZ0ntP9GeYa5hOeO9oYfBHr13s6gMbXEeb/VvlQ86P+mZZMSWC91xv
	pRTs9YC1TKtPi/kIyDya/pk5eN3/t40RW1wRbXV6xdwcYZTuWtL1fh46EYAoQIfMgkyDDMlPOxr+W
	Lg+TNLyjXSx/9EYy/0ZWkpxfOmZZMuz1xlSDQ9aRFw4y8K7iPrRf9HU1yQANd6g3EKuMmxfadXTPe
	ldMn8jtw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7qD-0000000GEmY-29bg;
	Thu, 17 Dec 2026 09:32:01 +0000
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7qA-0000000GElx-2DNa
	for linux-riscv@lists.infradead.org;
	Thu, 17 Dec 2026 09:31:59 +0000
Received: by mail-pl1-x635.google.com with SMTP id d9443c01a7336-2f49f3fe7fbso2982165ad.2
        for <linux-riscv@lists.infradead.org>; Thu, 17 Dec 2026 01:31:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797499917; x=1798104717; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ULyLu6D0FFzhJY5LFBbO+AkBW6ESmANGwz1NE8W8qXk=;
        b=tIcMoibVG6vdT2y8Q221Wu8CEU4DhecyMg3MwxixC37/GJzFW/GQ7BCoQt0gGOXcrP
         Hfb7iddu+vwUlejvlstOTT6qHsSZRTY9E/vUywPWM/4YbjPHYnqJqUXf/g40rDJ5hNmw
         Lo24mfSjOYxE+QM0BsagA5KctSmKfnHnooQm0yqwz1w140mCu/X7dIOwJPwe3Ys0Erql
         y+7IEvykUDqz+/5aG5/UMZgy9Q9gJa0Sw27r4+3BxAk61iOL6yxFao61PuOIVaBCS2SL
         tKPxhjMy501Fj2Vp1SUQioeIBNE1jy+CMr3nBB5QPDXityPetACqVSJYojiU+9ETyvPA
         UVjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499917; x=1798104717;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ULyLu6D0FFzhJY5LFBbO+AkBW6ESmANGwz1NE8W8qXk=;
        b=e6k5yNSEtxpt31OGunvyLKzle+wLcwbjJwPdw/TJ1esTfW1sIwk9fTtGBBQHhfVSpb
         iw2HntmO9yv6eXzlxr2p+3Xg5csR0iywPRjKCplRyO4nTDfoInsQe2hsN0fZpnjJDoVk
         2dErHsqdHC4xHUWO9T29Stm6/+9UypUlUmnQWDcqmcje+PdN7v0eJ+YN6H6o+XzpfFXD
         wj5Pb/t4XOV7x22Mh4ENdfuc3VnJWqw80B/kBcI+gic/4ZEaIbZmtisxY8TXXn32CsnC
         18VP3PshvDe5lTw8EG29OXG7h+piPfS8yG1/Ixa35FzTx9dk1kkO4b5WfZN+uiY1zcxW
         a80A==
X-Forwarded-Encrypted: i=1; AL+hErG6n5/JYc1jnIhz9J1puUEhTTn1J6wCwZsapGXoBk8MA0ljvZXrLGjJHU1qG1z6maVV+adC9ndrWiYofQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uFHMu4NOVFXoMsuBkXaM73ySGKLAO2LfFNVX2A63uHZqrFp3cbE
	qPiW1jekvF49s04QpjABknrQ74nibva2sbPHGA4aVlzQR1JbSLPS01St
X-Gm-Gg: AZFdTZdqDtyBpXXUbzYQnqRbrCaKTrMphu6pfAwUis2VfWHdZo+PwUioTeLDDunEjy3
	L8G0HqC9+EU19sSnqEHTcz6ESt8YDibhpVPtApedl5DxTiRuYElERYROnv+Fcn+KB92+yYeVLUJ
	QqqPnc/xLZTojDzmuwd64lQxOMxrsFePis3q+0kha3Q/bt3Xj0Cp+gQNsBg+FMeY+rg3F3zZFEW
	YRY8ts+UBCP8UAW7FK7n2fZCshTkQa1+A0NYLRMSG5a7THpxuGpuCGT7rTklWy8jq/kTJP99TlB
	otVEWGCIuXaBczpiN3v4Lpb+9leHUZcJHk08sdpU/PjgiB6V9e5sboSU/RIqK+QYJGgmUXe7290
	yTphTTiZlPdLX7ZRANKFwifx3wCD6sECrqGSpnwhEJ/2Ln0ZTMfLwH/ypw6uWi5rETXYQy1RlF0
	VHeHWEXJUPUdJlNar9bslVCyVzz4lkOTnfsE5ZAEbvhXF0cwm8Pf8qjrTQX+6IYRy1J+nfFSytd
	pbkB+T+ykY0og2it6pQb+HASThPE5icj+cFC4fpN3Qv8EC/6i7DTeS3vWCgTnsJ8SWNNIn0Wfhq
	ZQ/bITg4Q+YYJ64y+TArjuwEo9dPtqeYfPDDKb1r6VbRhpf8G1HrF7YZCE5N8OMU3bTX7FCdkS7
	TLeuD8RWSN+2EWSFSz4UySIM4m7ZlOpYMKfnKH97YwLCxYJI=
X-Received: by 2002:a17:902:e889:b0:2f0:a8b5:431d with SMTP id d9443c01a7336-2f548a007d0mr13883035ad.21.1797499916843;
        Thu, 17 Dec 2026 01:31:56 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5332fc90bsm31823015ad.21.2026.12.17.01.31.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:31:55 -0800 (PST)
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
Subject: [PATCH v2 0/2] pwm: th1520: fix polarity handling and waveform rounding
Date: Thu, 17 Dec 2026 17:31:36 +0800
Message-ID: <20261217-batch4-work-v2-0-41a94471a302@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Change-ID: 20261217-batch4-work-8b0ed732ed2d
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_013158_631117_50377FB5 
X-CRM114-Status: UNSURE (   6.37  )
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Keep each started channel's latched polarity consistent between waveform
rounding and register writes. Handle constant levels and disable without
changing that polarity, and recognize retained configuration at probe.
Choose a new channel's initial polarity from the rounded cycle counts.

The series applies to v7.4-rc5. Each intermediate commit was build-tested
on x86_64 with COMPILE_TEST, LLVM=1 and CLIPPY=1 for rust/kernel.o and
drivers/pwm/pwm_th1520.o. Source-derived host tests cover six-channel
constant levels, disable and restart, nonaligned inverse waveforms,
rebind state and 1,098,240 rounding inputs. Three negative controls detect
regressions in polarity selection, disable writes and constant levels.
The exported patch emails pass git am --whitespace=error on a clean base.

Changes in v2:
- Honor the latched polarity during waveform rounding, including constant
  levels, and report unavoidable offset rounding up.
- Track logical enable state independently of the first-phase register.
- Keep START out of disable updates and seed rebind state from retained
  channel configuration.
- Exclude full-duty and saturated counts from initial inverted selection.

v1: https://lore.kernel.org/all/20261217-batch4-work-v1-0-aace55174d80@gmail.com/

---
Shengqiang Zeng (2):
      pwm: th1520: preserve latched polarity when rounding waveforms
      pwm: th1520: choose polarity from rounded cycle counts

 drivers/pwm/pwm_th1520.rs | 114 +++++++++++++++++++++++++++++++++++++---------
 1 file changed, 92 insertions(+), 22 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261217-batch4-work-8b0ed732ed2d

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
