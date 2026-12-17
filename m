Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48C5D606A31D
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 07:40:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cL2eYOEB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q6ktxEG9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dilZs2qgjmf6Br/uiBfiQod/vlh0Sack1jG/0qs1dRU=; b=cL2eYOEBqiq9QgA4OyeaxDPSWy
	f7/QQFpF7J+UyIIHXkQex4sHa77mLNvPlOKukUgOUIs1jy0jjwq3BA9U/euT8Jf6/srZtEnDpxE++
	AegDIxDvp1NAc/6833bc7xrs/V6Y0qk4VYqM8VMSf868F9H6QkHDlI34z2FMEFV8ncYd7Q8ZcwSdI
	vaEME0+q1OxuJyTwOrWF/j0E9w8tv0VBwBeQkxD1YYoRBvmJBoqkraW9g66LxxtrqhXxdC5paXA+r
	mZs8aJndfoj2ffUcChz5g0/noSHE1UjIZZf5XgwkfX/9a9p4t0yxJuxrwLtDlBECJLpFWG9PdhXlL
	Je69CDpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe66G-0000000FzDs-2Itg;
	Thu, 17 Dec 2026 07:40:28 +0000
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe66D-0000000FzCF-07Di
	for linux-riscv@lists.infradead.org;
	Thu, 17 Dec 2026 07:40:26 +0000
Received: by mail-pl1-x62a.google.com with SMTP id d9443c01a7336-2f04e3bf46dso3289095ad.2
        for <linux-riscv@lists.infradead.org>; Wed, 16 Dec 2026 23:40:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797493224; x=1798098024; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bBec9mQJoTaVX0LpAg9ki9ztXYk+aPhJkvMnLcinZ+U=;
        b=q6ktxEG9DLGt+AKdeZospxlO/J4CnbPwfkaD3vZmNWgAMgOUl7aFhZAWWapDpnsDkd
         MVMjQHxzIbebW/jY419CeamVJPVcDXjs6P50QTCLGhRls1WjPpKgkdo1DCX3J+bQCqX0
         ajzfbqSXMVs3ah1oJkHUkhOrMrMyBIYnW349PxkaIgXomH79dQzAeehYLg+NZADdtxV8
         GiwktyULC79uZmAaKufvA1tfUDYjQJy4N/ODZ8r3kgMPqVRVIkAlSV64FIH52K8lcmOX
         vMGeog8Z8iaPJ/qPacDHzaUZy6rCOIETXJsf8vFE/OP6aYRAWUwoez+JMkaSmUOqriNt
         z6Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493224; x=1798098024;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bBec9mQJoTaVX0LpAg9ki9ztXYk+aPhJkvMnLcinZ+U=;
        b=eNtd/y8vFaA1n693xlnXq/EZu+E82gkX14S8+7iIX/I9m3siUsq4CCDUUabEqcPf4R
         4v/SmXaDPdykSvtJ85EnsvUfRVKOeMrfmdKao6mFqdo/+vorEwVUrFdFCyed/+q7eGTm
         ZYHCZFxlVxKen56DQVvq+V1LttWhzTCbxbjuWBPNofpxnaeK3vSN7ohgElFQuq7N5J75
         PSUJLtDVYX2qLzyKZ/zfopFIT98ZCIverIDfogjM/EjPtfJZxb3Yb/hPdS6ciXi3zH9a
         uDNrcOwJ5RX32x7Ek03KfwEdYvGCwSF2QwA0/19kb1gXKgGbphhs7rG5U7IvI9r1oxvc
         wdPQ==
X-Gm-Message-State: AB4q+uHnboQ5yxeJFs44vxl9btrmhHcCHYd149oMrTY7VJyZKWjTdu3H
	BmcHFt0qehRB/qqYLtCxr3iAyQSSXCQW+vmB5wr6LOvyAMsEZuoedPWY
X-Gm-Gg: AZFdTZcCd7tbGbMVPlCXD7RkachxhsjI6/HOwxu9Tsdix+Ys7YdUyJYJgGlLOTg6dbh
	NOo+2nCgJh+USMveCt7uXDqUveH+jc0lhEj3eeKAmfd9FsCnbdg/BRy4kxMai+a5XAOf337zh8a
	hzGn59bRaiD3xvv9OLSQxI2Sh/vPzCT743HV3sueKTpszqtFF/0Z6NlUkHcOLBkyz2WcZrZY4JY
	rT7KqBxtKwsrlMmZsePTXPLluHlS/o6H7xDtxac+qUuMjvU9MoiAeWH9BMFHKDDPsigeWJMuS2y
	9maxZzTxw3JWyDLg3fWpaqy2Wzkvgrfl2gxunDfa+vWUDAqxnn0Qlmu8Ae7bnbec1i0nxQ5VAI2
	2lMydAFEeMbl6aUWuPgUst7gqAzjnPVRIKyA2PUgq57zY7S2iv1TfrrBnwh1Jm/WtzVPEvnTXph
	WoxyRX8ceQr9J4m4igEFI9gZm0R2zdJUa1+jMn8hrPuECCMeJU8qo8m2fnQJgNeLY8R+SIaVeZz
	5r+4BKGjS2dju38j5GTXlD+ppUvIUxn5aKDWT8m30ugMnbHBiGmMQP+dv21Nj00e+3vuPkIkX9B
	AYEPAIqYkpDRbINU6IPNOZUukiIQMY33zS/Yfv+ST6YpUPWs27lYBRj2/X2In2JG70wkHkWCw4v
	tCP6k3zlH4TnybJb/t4YuuCeUPmLlrRzPL/ENyym+kqaPzH8=
X-Received: by 2002:a17:903:3248:b0:2f5:1b84:b241 with SMTP id d9443c01a7336-2f548ff24a2mr10167485ad.56.1797493223961;
        Wed, 16 Dec 2026 23:40:23 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56c2fsm73163855ad.31.2026.12.16.23.40.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:40:23 -0800 (PST)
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
Subject: [PATCH 2/2] pwm: th1520: choose polarity from rounded cycle counts
Date: Thu, 17 Dec 2026 15:39:45 +0800
Message-ID: <20261217-batch4-work-v1-2-aace55174d80@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217-batch4-work-v1-0-aace55174d80@gmail.com>
References: <20261217-batch4-work-v1-0-aace55174d80@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_234025_071189_7AC7FBD4 
X-CRM114-Status: GOOD (  11.51  )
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
inverted polarity from the requested nanoseconds produces a 2000 ns
offset after rounding. The callback returns status zero even though the
offset grew. A duty shorter than one clock cycle can also produce an
offset equal to the period, which is an invalid waveform.

Select inverted polarity only when the rounded duty and offset cycles
reach the rounded period. Otherwise use an offset of zero so that the
reported offset remains within the requested value.

Fixes: e03724aac758 ("pwm: Add Rust driver for T-HEAD TH1520 SoC")
Cc: stable@vger.kernel.org
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
 drivers/pwm/pwm_th1520.rs | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/pwm/pwm_th1520.rs b/drivers/pwm/pwm_th1520.rs
index 1c05df338e43..3ea0c2e6e578 100644
--- a/drivers/pwm/pwm_th1520.rs
+++ b/drivers/pwm/pwm_th1520.rs
@@ -139,12 +139,18 @@ fn round_waveform_tohw(
         }
 
         let mut duty_cycles = ns_to_cycles(wf.duty_length_ns, rate_hz).min(u64::from(u32::MAX));
+        let offset_cycles = ns_to_cycles(wf.duty_offset_ns, rate_hz).min(u64::from(u32::MAX));
 
         let mut ctrl_val = TH1520_PWM_CONTINUOUS_MODE;
 
-        let is_inversed = wf.duty_length_ns > 0
-            && wf.duty_offset_ns > 0
-            && wf.duty_offset_ns >= wf.period_length_ns.saturating_sub(wf.duty_length_ns);
+        // Select the hardware polarity from the rounded cycle counts, not from
+        // the requested nanoseconds: truncation during the conversion can make
+        // `duty_cycles + offset_cycles < period_cycles` even when
+        // `duty_length_ns + duty_offset_ns >= period_length_ns`. Choosing
+        // inverted polarity in that case would round the reported offset up
+        // above the requested value, violating the PWM rounding contract.
+        let is_inversed =
+            duty_cycles > 0 && offset_cycles > 0 && duty_cycles + offset_cycles >= period_cycles;
         if is_inversed {
             duty_cycles = period_cycles - duty_cycles;
         } else {

-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
