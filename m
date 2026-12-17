Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93815606A31D
	for <linux-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 07:40:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eQ5NDFWo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SB2tqUIR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=cStVZPqTpz8oQv6Qq/mTkN131cy8EgfJkcYg94KmPVg=; b=eQ5NDFWomN8lKkZmHOU+AJN++p
	Ttyb1fzIgoTPunK+8YbWBkU0PeyS1FXX9QbMSvxuK9HfxjqtCRohHASny3ek9Amkxmhd/2BBE4uHr
	/+OdxHgxgvfyQLmc8rDBzIrnKFnYqOqSZ6QwHIp53ZC5nkEkZrmTk/lCoRTd+6PNKMeLfXfHIQGw9
	TnQgUyj51HXYJuwi9Nn+mXVcLQWnzpb01A/CDUJMH7PDSzDKZJYWajDInjtCrH5hRWaaCUbsHANjd
	Ai/maDTdEzMd6ZVC8+2iwpUNLBQYL86OXPmzrPO2O09vz1opWX4bUYFpiNbB9XyP3ANEMpNjVnHdp
	bj4Ndc4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe65x-0000000Fz6Z-35yl;
	Thu, 17 Dec 2026 07:40:10 +0000
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe65v-0000000Fz5y-32iM
	for linux-riscv@lists.infradead.org;
	Thu, 17 Dec 2026 07:40:09 +0000
Received: by mail-pl1-x631.google.com with SMTP id d9443c01a7336-2f07a960666so4330445ad.1
        for <linux-riscv@lists.infradead.org>; Wed, 16 Dec 2026 23:40:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797493207; x=1798098007; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MGWLYikB4duWtDTVgMbchhSInEf8trXff4OVedGdZ7g=;
        b=SB2tqUIRgE1u6PRNeV6ISc54vXmLPMy9JiL/zopjGUM6ZCPcfSKJSEvW10y0dHBLtx
         lVDJoMiFTXmu2xzYWZQ9FU24VK8U7v7clfMtefZhyCyK2EYvgm7jlSz6s54OaXmlMWvx
         2/abDjg2rcdQanAmBPLS6h7VKfc4bGLonWBpZQiBj5FgGIVVAr/ZOdB2z4jRL9syo0jw
         mrKNETxRjD2dOveLXaKVzO1prCDqxNaMseQP6/AmZOM3pATXjAynvMsdYkYTNJbh+MBG
         nOW56RcHUrkJzTSwGK/gZQWmUtmy4zbZ805PNwh9ly2xGCaZrYa5V4acpIge2gvICf1Z
         uwbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493207; x=1798098007;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MGWLYikB4duWtDTVgMbchhSInEf8trXff4OVedGdZ7g=;
        b=T7PLz7KoED3LpTaTP0uTy1LdcRxPHTKuX46C69l0sHQD6a4/KrfsEv8nC0KUh82+PP
         dcIp2cHrTb6LM/6JrQQvM7iqwizZXK6vyYlyfixuuMEPKThWRWzx7wPRouaqNlPezbgE
         FAYG51lRxwdJbHXwXC4YuKx3rqwB5viVFDRb+39s4cSHRf6+nhYwO3A9EDgPpSuaa+em
         tjgiq2wwcVtBWzmFR+Sz69R8gbC7XjtiLULA3N+sM36C6U0xDQVaahdvr5Rj2JQXD0Mb
         m5mG8owybvyARNUNfi4eaWvlRtHx12FiKWSITUK8Iro10WUN+SuAhWIt4rvHY3P3XDK6
         XZRA==
X-Gm-Message-State: AB4q+uFXPy7JvWgwG4NwJ/IzWjGDdQbPikJ2ZeN/BEn6GMYY87Ube/Ea
	onBrsvotkxppt1szoV7d7sn6oi5+bdb5p0o+7IdCNeeufmz1GOcmkJ1I
X-Gm-Gg: AZFdTZeK8F89x0+ske29hCI59VjNHKDVQSt+NKDBTRtWRzbBTU3WTSf5rhvSu0mviwj
	s6UFSGVsrc8LedOUMaXCYsp/9goIwRGjsRu7xhPdaewcADAye8MZyjaRLBWG+h1L5BIAIy2NpGD
	yMrRLcEMXWBKT56NX7R5Wj4q2laSJiMp341FPedYqEPBYulX2eeJ6s5RI0MIaqDlWBOtb9sKszo
	BkEWXsalH6rBvXYHmDRYcRbYwiZOhHoZ9pT4G7wCHRhq7bdmP40/42KGaqBeDCkNcmRIVbnwb6i
	Ya9Gkmd2qPVBVIggKSjV2UJ/LhyKZpncy0+mibZeS/8W5k3HO4D+w94o/AqgoUkwFeb2UuWDbW9
	oq5AnEFuK9lwrSJDalqlXEwQomgg3oOUMN1CUUxVroiSKq/mymszxDiuNyw+aGZ+ALDMSdplcYh
	5WkztWo8LHssl0DKHIR8yCztjDY2tByoSDy+V5HCLnYVJbvF4nJ3Q6yeW8B7yL6TnePOZEonjWH
	G9FdCZua1dBtZjHFQr7gJksIRR3E11mFK2UwN+qk9q17E0cOyTAgckkMssJUyImGWLM4REsNkdf
	LspB4948o/1pTV7szr/RfYuJrFYeD0V3TVuwjfXS17qOjEr3zkP07ECK/Fox0icTmnxoI6yWRzp
	NAVmzzYc5mGzLeof2BF9AB0fbrrQEywte2+KX0jZsrMmuLL0R2uYyTzAnf3o0M0RO8SwD
X-Received: by 2002:a17:903:2b0d:b0:2ef:f656:2dc2 with SMTP id d9443c01a7336-2f548ed3c01mr12142105ad.31.1797493206442;
        Wed, 16 Dec 2026 23:40:06 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56c2fsm73163855ad.31.2026.12.16.23.39.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:40:05 -0800 (PST)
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
Subject: [PATCH 0/2] pwm: th1520: fix polarity handling and waveform rounding
Date: Thu, 17 Dec 2026 15:39:43 +0800
Message-ID: <20261217-batch4-work-v1-0-aace55174d80@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Change-ID: 20261217-batch4-work-8b0ed732ed2d
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_234007_769517_E64C83B9 
X-CRM114-Status: UNSURE (   5.49  )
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

Track channels that have started so that subsequent writes preserve
their output polarity, including when disabling them. Select polarity
from rounded cycle counts so that an inverted request cannot produce
an offset above the requested value.

The series applies to v7.4-rc5. Each intermediate commit was
build-tested on x86_64 with COMPILE_TEST, LLVM=1 and CLIPPY=1 for
rust/kernel.o and drivers/pwm/pwm_th1520.o. Source-derived host tests
passed six-channel start, disable and restart cases and 1,333,208
waveform conversion inputs. The final exported patch emails pass
git am --whitespace=error on a clean base.

---
Shengqiang Zeng (2):
      pwm: th1520: preserve polarity after a channel has started
      pwm: th1520: choose polarity from rounded cycle counts

 drivers/pwm/pwm_th1520.rs | 62 ++++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 53 insertions(+), 9 deletions(-)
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
