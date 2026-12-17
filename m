Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD856606A329
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 09:32:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CSA4hnNS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B83YE4bU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=INIge7nqg5adp0Q7DJNpM4ctgl7n340kL9Bxflx4WQE=; b=CSA4hnNSZzf8eAtH28je5KBCLU
	W2+EB5gIS1xVjWm8wDPRBYqhDiRO/EGM5KBfT+fvUlTEhFd3UBD3aVMQiMHiz8mWX3KsJ5iQp4fV+
	oec4Djfx1HNjUsVCQYDZZANcnxFb8xyTTUs+WBTAzhNw5PHvTA06f5YnsIbBSMeF7e5MhJbUnQF7n
	vczU9ajwqCqP692eMrPWOcIXw0lRdhkyHuuDxQ7oD52UBkgvC9Fv85ZoHrv+3gaJhRk2bLPC2Gmuj
	EiJrfJNN0Cki1JSeGvC8POoP8axjsaGuv7tryfpXnu7H71F+M5Nn2GpzdZnx4wZOlgTMJX0zHa+7Y
	y5v0tisA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7qh-0000000GEuy-1nF5;
	Thu, 17 Dec 2026 09:32:31 +0000
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7qd-0000000GEu4-33aI
	for linux-riscv@lists.infradead.org;
	Thu, 17 Dec 2026 09:32:29 +0000
Received: by mail-pl1-x62c.google.com with SMTP id d9443c01a7336-2f052ae3c86so3222275ad.1
        for <linux-riscv@lists.infradead.org>; Thu, 17 Dec 2026 01:32:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797499947; x=1798104747; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xsX8ir+H+ngd45VO+JZb5rWY4NrciaD+V6J5WWRimzo=;
        b=B83YE4bUQc+3DBGtj4x8Q/Kgbghib9uw1BZqSKei5mBYD9Z6YBN03g4dYNGYKL+0b3
         fUVlnQJ2cksfXrvzDGkDYbSxRBFPWCO/XSxOwEE5K7yggeljsTWv4MpikI0FDsuUVcII
         fVtIPh26Hs2gYjpMvQUMQbWNdwsU2Ppwb9dUdRs7nwQz3ixfkk7oBnxNjUY9G3EmAR6m
         BmcrazOOUrneBM7/4NTAn/vvqpAPZ7jY56FkwKLa31k1JyxYQ+OWifI5AER9Ve2fduAF
         HSvdYpqdOgBp+pr/wPyoTjd631SU5Wp+5WM5iP8MjuJMRrWLUeX0FEEGQK8OFThQSZKT
         rwpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499947; x=1798104747;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xsX8ir+H+ngd45VO+JZb5rWY4NrciaD+V6J5WWRimzo=;
        b=HwS3KrslL3Atgij8YzzuQvhftFeOZM0YnQNukauTzxe7RyQOwi69oEyGloo5gBZqls
         AXZ7u15mdDqrm0yBdXbxcxj1ZALMHVRtQ5Is6LXRQI5RYFvy267pp6ghHqgCOFmrfpyx
         sT8EltKmI7yXd6JMOaTmcI9lNYldD+eH2TlkTZp2nV2r8ojxeaCUPjR5HKYU7Zw+LU3E
         fJgSB/n5VfYUq3IJNu4m/LjoDpWRqV7M5uZA9gbTlY5TQhkLHGGpAJ5U/e69xRUmcsny
         8N7wi40KQWLNU1UfhqMLZyrLUOR2QPICpI09dL1bYOKLPZulntt7+A9GF1kYKDLRNqLI
         QyDg==
X-Forwarded-Encrypted: i=1; AL+hErFy6iwHZcxY2KSVcfLaNME93I9rk4kJhiIZDBWhQYnCix9pMCsQo+Wod2JRieNelgktS5t13mabf2pucw==@lists.infradead.org
X-Gm-Message-State: AB4q+uFfvZOYJcz7t/+YacbLfZhcBV59wAP5zpRRNKT5nJrg/r1Uj1w6
	XmsXqfYkU+ZT9lpy1OGD6RjgUqYbiLGgr/ByTr3xj/2idGJiMrOIti+cmwxeCYZAamOiRVb3
X-Gm-Gg: AZFdTZfcDcL2tcbOsayzWE4v08otXqYRlOClqnceEDeB0uKKCcJDQDFq8oqnplm9I6P
	XIhjVRtVHNjY9LmRJmIZyxdah81UTWsawp7JayPKr6VWnxUxTJ/jtbwsxO00zFYQm88SMMRqYLS
	PrMKNVHmXtHmskYX9N1dIi2A1APVvxkaEQa5tnmPkutco++/knBBoaguLSxVq06qrUQuEfc8bEr
	f+BB4fwRb2+omRhW9vvjT04J5Jr/uw9Hd13EO6C2qdYNiBr7LAD4H9cCueZHCw6I0cHckFOyMnq
	LHdvPfKgrflCkA4hFt0faT0qkOnYkMkqrkKANFa6nJL7w0vEoMGcpaJk/nLYf2UR0zIY/S7ffpf
	FLtkvBKmkJRcEApzrp+EYRBfXbkf08ZJElNjM5oO+vvJiS68sVAY1RZ0yVkj+jd/eyXgeyjrfXU
	a68+lh+FzKrWtV7E9FkJRPsLn+oefyp3EkItCJw7t0cbQo8SnhgxJvak1LTpmmj1O0VbElx+RDk
	js+PBqmSmC/5QqBshFCSVLGIl7N7zja4+cnCOrjZCzRhP+O5gscXbhn92jD8sUvkFYRzFV4aRxb
	Z9P4WXMygL7azdtlBsrX8GtV4SAq+STJMc43nQnC2GQ0NHiUzvwDXwh4p9mjBG8Fa/169GETXWy
	SJKoIukUof8cESD9tuyj/ZVDojYWbiNgQQYcXbG/6L3tQCYY=
X-Received: by 2002:a17:903:2350:b0:2f5:3d6:8756 with SMTP id d9443c01a7336-2f548ed8e96mr13018655ad.51.1797499946676;
        Thu, 17 Dec 2026 01:32:26 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5332fc90bsm31823015ad.21.2026.12.17.01.32.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:32:26 -0800 (PST)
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
Subject: [PATCH v2 2/2] pwm: th1520: choose polarity from rounded cycle counts
Date: Thu, 17 Dec 2026 17:31:38 +0800
Message-ID: <20261217-batch4-work-v2-2-41a94471a302@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217-batch4-work-v2-0-41a94471a302@gmail.com>
References: <20261217-batch4-work-v2-0-41a94471a302@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_013227_773351_1AB0D05A 
X-CRM114-Status: UNSURE (   9.71  )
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

For a 3000 ns period, 1500 ns duty and 1500 ns offset at 1 MHz, selecting
inverted polarity from requested nanoseconds produces a 2000 ns offset
after rounding. The callback reports success even though the offset grew.

Select the initial polarity from rounded cycle counts and require the
rounded high time to be strictly below the period before selecting an
inverted nonconstant waveform. Saturated counts must not turn a full-duty
request into an inverted zero first-phase value. Already started channels
retain the polarity used by the rounding and write paths.

Fixes: e03724aac758 ("pwm: Add Rust driver for T-HEAD TH1520 SoC")
Cc: stable@vger.kernel.org
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
 drivers/pwm/pwm_th1520.rs | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/pwm/pwm_th1520.rs b/drivers/pwm/pwm_th1520.rs
index 020b4eb1a674..64af5b093bd0 100644
--- a/drivers/pwm/pwm_th1520.rs
+++ b/drivers/pwm/pwm_th1520.rs
@@ -148,6 +148,7 @@ fn round_waveform_tohw(
         }
 
         let mut duty_cycles = ns_to_cycles(wf.duty_length_ns, rate_hz).min(u64::from(u32::MAX));
+        let offset_cycles = ns_to_cycles(wf.duty_offset_ns, rate_hz).min(u64::from(u32::MAX));
 
         let mut ctrl_val = TH1520_PWM_CONTINUOUS_MODE;
 
@@ -157,9 +158,10 @@ fn round_waveform_tohw(
         let is_inversed = if channel.started {
             channel.inverted
         } else {
-            wf.duty_length_ns > 0
-                && wf.duty_offset_ns > 0
-                && wf.duty_offset_ns >= wf.period_length_ns.saturating_sub(wf.duty_length_ns)
+            duty_cycles > 0
+                && duty_cycles < period_cycles
+                && offset_cycles > 0
+                && duty_cycles + offset_cycles >= period_cycles
         };
         if is_inversed {
             duty_cycles = period_cycles - duty_cycles;

-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
