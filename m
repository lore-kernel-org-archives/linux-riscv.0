Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 806F8606A320
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 17:04:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eIPeC28T;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZoqV2zOT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=67uGCRCSBCKGSOwb5fjsMy6stB/ZVOBTiLb1mk9QbUU=; b=eIPeC28TZeylzAxeMJKwppmcxo
	q61MxuhjygwqPIG8CS1lLhR1U6DPPPDjQS/85YjiGR8JabUavkvbleqSdnIWvEBrk/gwZZFe1KcR1
	Z4O9Eoswkwmhz/KEyTC2ZP98IfW7q1M21Q7NIFuqCyl54fPY3YvRmhNH9DlTQGzawWJo3cA/5YVrY
	OJ2fpt3bAUpquwkm8jRNB2WamXqyOmsi2sX+YIuyFyPVTtefSjeV7cMc1eyY6IhS3YvVxH/ScRpyU
	r7wC/L1w1sgHjuk96JIJIhF7UYdyJU64OIAXJq8OVCW4EscLUMXEEAYBYYhNfPiOf1RDA7npRp0/n
	yZpR5PIg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsQ0-0000000EYBy-1R08;
	Wed, 16 Dec 2026 17:03:56 +0000
Received: from mail-pl1-x62e.google.com ([2607:f8b0:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsPy-0000000EYBJ-2CXO
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 17:03:55 +0000
Received: by mail-pl1-x62e.google.com with SMTP id d9443c01a7336-2f49f3fe7fbso12724155ad.2
        for <linux-riscv@lists.infradead.org>; Wed, 16 Dec 2026 09:03:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797440633; x=1798045433; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F28X4V2ePvsaA5774yL8tH+TH1TaoihTCsxRh2THqCQ=;
        b=ZoqV2zOTNEdpCvR415s7SBxEniUs+X88VhuVnx5p72s0pnN0RSFKD/4fq0zqhi8AP7
         kfs/xnRvj6i0M91yqh5hkZHDPckpGapZP5lHHo3pl6pMR6ru0YXdddqefni1QXYaxVw6
         6/ysQalX2Kur7UWBU/p0xkJ8Tv9PrPcva+nPWIzERITLxAEA+Kir/DAQxPd9T/4h9NaS
         ZCxyGni8gFGQQ3ZHSgfoNIp0i3i3lSJsr44FqtBFGiK429yGIn57Vxiz7tXAcL7YMq3u
         T5/3Y3NtlpusEQvticmvSi0gLI7XnbrKg7wM3uthdUTToFvpGpZwPsyxjXchsZ4sf5Vk
         rcRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797440633; x=1798045433;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F28X4V2ePvsaA5774yL8tH+TH1TaoihTCsxRh2THqCQ=;
        b=M5zsH1m7G52g3A4UxMkqEybPhaIaS+zD0ELvGYzanc6wjp7cqr7am4HooF8QXAFR9L
         XTzuXKjo0wDH0MsQwCkIbXJuvpPKYeDyYAAqFBx3tNklSweGKtNVAZWhuX711pUeaeRu
         uMIZFVKApdW0Jv9V00u7n2hlBTvbsnlIxfxVkIZgn9O8F50UnmWkn9vUV7M6COiVda7o
         PBBoi54+FDfAuu82lo7OF2DF+uwnaSm3iXIZpFXPtVtToZQ7cNMqUOK99Tdtel4E5U6E
         yLxjnroNtuBXLIGGNVmmjidhSZe4Ct3R+4uxcaiImqz+nAFDoDOdoYp+AJvC4pjTEYQB
         mT5g==
X-Forwarded-Encrypted: i=1; AL+hErGFX1+TpQS3E7jlR+a5TMJg+J8fpF6wAOLVY1iFi3mDPDvsN8Oiteck5E6YBrGfqV5FYhLWRaPi4uoneA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHSZHerlbHhtg8idVhiN9C8P/egsaYZwwlFm6yOplR/PAcB4g7W
	2J9pgocaX7jzA+kXXRiUnaZBDUB+Xuef7tFg7cQG8H0Wd9eEqED7LSyG
X-Gm-Gg: AZFdTZcgJgd9GUkMReMqrxXos0WOiyTfehaES3RYknxynAdDxFcnB4wBPKuhAusOaoU
	s366J/dDqaszmmh4HqfpZ+1iTGi7uyYh2vTfOJ2PQn1QCEQKFYHgSqS6k4w3D5lIVluc2JGOVjb
	FHyUOoWbSc0+G/tys7HuaG9lnIwBwVDcxgbQv7ggVqHLBKIX+KMfzUWZuISGNzYTGI5zwUCtPZu
	AFxdlJRMfUPIacUvpzHbquR43FZTwNnOE5VrThQJRI6EttVJpZWVk8vv3D+RjsM8CG0OFZNDky8
	n6PcCnhmUrRfcQjyrYqKYJicokcxoOUhUDboD7cfRapT9rKUS3eJJeZfhfv9s7uDyBA0S38r/2J
	41CjNTuH4DBCpGanAM30vYteSCLZ+YPlQmjPPI/iwAQYLI571nmMbR8atGwrAqMRsh3WjkxQsLF
	CGpvydKmumeyVMKatf1hNrKoZmaCl/n22fmjq3RwBS8EYlY8h1kqxogUtLq8+aNQq/vC7jErPlC
	QrLGPD/3SxJYI3Ep+8aY7+nj4WUIXn3BJDrwVHpisROKEP7edrcr2oqM12ugKCITD0HFD6VpRxO
	CvGY9PzkKZhUoyxnykPQK8Ryix06qm70uw1skVn8APkhubc=
X-Received: by 2002:a17:903:3203:b0:2f0:2ff0:12c6 with SMTP id d9443c01a7336-2f51f635f32mr27885945ad.33.1797440633456;
        Wed, 16 Dec 2026 09:03:53 -0800 (PST)
Received: from duge-G3-3500 ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cf9fafsm51033545ad.70.2026.12.16.09.03.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:03:52 -0800 (PST)
Date: Thu, 17 Dec 2026 01:03:41 +0800
From: Jiayu Du <duge1256@gmail.com>
To: Iker Pedrosa <ipedrosa@redhat.com>
Subject: Re: [RFC PATCH 2/3] thermal/drivers/spacemit/k3: Add temperature
 sensor support
Message-ID: <efkrvkxggvernkvvmhn4ussj6iju55kgygxvnsp6ss24m77pah@4zwyxhhcsk75>
References: <20261204142313.137015-1-duge1256@gmail.com>
 <20261204142313.137015-3-duge1256@gmail.com>
 <197f7871-8021-41dd-92c2-24840455e52c@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <197f7871-8021-41dd-92c2-24840455e52c@redhat.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_090354_563811_951FC175 
X-CRM114-Status: GOOD (  13.53  )
X-Spam-Score: -1.9 (-)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Cc: rafael@kernel.org, me@ziyao.cc, linux-riscv@lists.infradead.org, robh@kernel.org, alex@ghiti.fr, dlan@kernel.org, rui.zhang@intel.com, devicetree@vger.kernel.org, conor+dt@kernel.org, aou@eecs.berkeley.edu, srini@kernel.org, linux-pm@vger.kernel.org, aurelien@aurel32.net, daniel.lezcano@kernel.org, spacemit@lists.linux.dev, krzk+dt@kernel.org, linux-kernel@vger.kernel.org, shuwei.wu@mailbox.org, palmer@dabbelt.com, troy.mitchell@linux.spacemit.com, p.zabel@pengutronix.de, pjw@kernel.org, lukasz.luba@arm.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Iker,

On Sun, Dec 13, 2026 at 06:55:45PM +0100, Iker Pedrosa wrote:
> On 4/12/26 15:23, Jiayu Du wrote:
> > +static void k3_tsensor_init(struct k3_tsensor *ts, u8 trim)
> > +{
> > +	u32 val;
> > +
> > +	writel(K3_TSENSOR_INT_MASK_ALL, ts->base + K3_TSENSOR_INT_EN_REG);
> > +	writel(K3_TSENSOR_INT_MASK_ALL, ts->base + K3_TSENSOR_INT_CLR_REG);
> 
> Writing all-ones to K3_TSENSOR_INT_EN_REG looks a bit ambiguous at first
> glance, as it reads like enabling all 32 interrupt sources rather than
> masking them.
> 
> Could you clarify the intended behaviour of this register, or perhaps
> add a brief comment explaining its polarity? If the hardware behaviour
> is not fully confirmed yet, it might also be worth checking alongside
> CFG bits 25/26 with SpacemiT.

The intent is to mask all TSEN interrupts while polling. The
downstream driver also writes 0xffffffff to INT_ENB [1].

I've asked SpacemiT about the polarity and am waiting for a reply.

Troy, could you or someone else at SpacemiT confirm on this thread
whether writing a 1 masks the corresponding interrupt?

[1] https://github.com/spacemit-com/linux-6.18/blob/7d17e358c660f1046eb1f27f26eea33955813afd/drivers/thermal/k3-thermal.c#L46-L48

Thanks,
Jiayu Du

> 
> -- 
> Best regards,
> Iker Pedrosa

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
