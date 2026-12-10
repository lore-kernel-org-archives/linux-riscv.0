Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F6E9606A31A
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 06:09:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AwN1r9Cc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F1xgDB5K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eu7+bbpOmjrpSP/RTlqkhsBCr5r/ZOOK5bNI24rFt90=; b=AwN1r9CcfGprYwAQDS2XcXWrqn
	USD3bhja9PQ/vCagNLogciYCC0+dCE51f+QCcDkg//UwrC1+dqb3dkEtAihyUwzB70bZiiuC6C/Xy
	Bi3TvVV7jmOuE4XKvcs2nFm7Z5f5FeQN9h0Faymq34VmJd8SGJ9GKq25E4IqwO9UxWULvH4xhyyO1
	k0OvoeOOFxhE/5nHhpkhmBcUrl7/vE5rfoFb6T7URUJkdcQhw/Xe/QoBAhX93I9s6TwX++4SLCEnr
	SySDPNjZrkwiFRzznFqwUwZizMx2RPMcsjMBDIBUdW1qKdzfQ/5aRPacYwYkcyHhNwMKoCjIh701c
	/fJCVFjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbXLK-0000000Dway-2Meh;
	Thu, 10 Dec 2026 06:09:26 +0000
Received: from mail-pf1-x431.google.com ([2607:f8b0:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbXLH-0000000DwZT-1HYN
	for linux-riscv@lists.infradead.org;
	Thu, 10 Dec 2026 06:09:24 +0000
Received: by mail-pf1-x431.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so200810b3a.0
        for <linux-riscv@lists.infradead.org>; Wed, 09 Dec 2026 22:09:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796882962; x=1797487762; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VjO4IyhSX1+afRHsHTiIkOnfUGvlg90IhBVTx6AGRVk=;
        b=F1xgDB5KHYud1bRJKGXIPJ7RFLSK5FTcR+2dC9TFrD4TWD1NjXUDTXLaQUxdD6icFw
         MDshjczhJQ8gLLBbyFuFqBnhhTxJObW5bKzTkwyiFTWla9A2cclwHVMYbDURqgatt7xK
         WMqHQMYjS/ychgQa2g/rpt9rf2aa619Whmptcsx0fmXZDnQGz3IThFjh+45KuZf3xn+y
         CLn7J4+1fOoix69uuCOy1/njxloUUfcaRE5wmbCRXQEV8hvc80kgW4vHX5cA7uoWdYnN
         cpbVMt6hGp94PpcXdljZ9EfY9ldUeYMttTR0ysI8/IwrrX5R/C9cxjQmm/c6mm9q97d1
         qV2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882962; x=1797487762;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VjO4IyhSX1+afRHsHTiIkOnfUGvlg90IhBVTx6AGRVk=;
        b=vehnH/ohYM4B/vRzm28CYD9e1uKvW0E0PCIhQQVa2wYGGhf3NSiLmsMjvUsnFyLviP
         VpSvyHLpcWI46DuK4Cjs/Q+ylRVll/UqMPs0SMIl+ySBG+CXLVdgCifLGsCTd/VfA1yM
         xrcM6PLwb+IjpWBCnCHqDHgLYdM3BlqZrqFve/4V2dtScmB5CQ4owlis8xSt0m2/W3e3
         kgH7quPgl+ojnmIiDnSOEd4Cnrlc6IX4hlXl5GaZOy53/dl6Nm85hGH+v7DntkQARKkg
         YUhnZPmyrfrzCinoK26R3SnOaT+UUron5/ewMaAE8ZvOmEOsEIfrJLVycGrS+N6ft7Ue
         i3Tw==
X-Forwarded-Encrypted: i=1; AL+hErH7y8XmzxnBKdOrueNdbOSJg+jlU0lJTVNpJW75MLku/DflMbFB7fFCYw58GAdy1PVTSownRka7t7z1ww==@lists.infradead.org
X-Gm-Message-State: AB4q+uGrQisoV3H4IC/XzZqqsZO4Ub9I3ikiJTrGfSUJFtCSgDV+LroI
	q/2lPzfe6MLKdmkqXPwvDWlWo1/aryvPzVWl1z7k2ZCkRJIb1GPI5n9Z
X-Gm-Gg: AZFdTZfE4gnrLDmajqolFNmOk5E0fofMx6XnovBZoJekLDPjD3RheYpTFcQGJ2rJvrT
	FdTDE4v8iMUM5kOVJguaKaCOwAx6BVMdU9zSHyNXH4SAox687IPR6xUj1wIUYrnMEuKi7y/iWko
	6TmgMAHDUlcwDcPnBATLFQIhwWSUQbGCiFh1TDSXnB/64z6ITxCkE+NMi6dDjDjsThYMcA+QrE4
	S3m4FCAflDdFZcJSRnVNOR25rDKEX2RYas6Ps8KogjFJouV+Cn4mqoLBeihHSPeHvDmiX/Mne6T
	9hSxu4K4GMmsARrtZeH6VunG8t1NMi43nRxPlyX2TwsrVHii4cnFOUgloMVXiOVJjqwqQscg5AF
	XfU6LBJNto3kkkq2kVNg5msG4u4LbQY7wZtNGZbmxyyuwujbsaV5wKhpVkW7eN7e878RSyfVrXQ
	Rhg+xwLyr5LGmCRQUDowLdvTqh+b6tFL28ZT94g2OiUtubkfflItfweKnWnLhIYa6U/uRX6QJwo
	ICmQIRi8iNix8wNSGgM6Q6LDBJ/KDA6NBSRuSWVxYDxRCc3/WCi+N4DQOwr07SHfrB5Eyg+dJQo
	VJy0wel5SXf4HYwGuoOg9892OkM/F6ZZXg==
X-Received: by 2002:a05:6a00:b43:b0:8b1:e8dc:c894 with SMTP id d2e1a72fcca58-8e4f718564emr5386945b3a.5.1796882962397;
        Wed, 09 Dec 2026 22:09:22 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f5ee83cbsm3035112b3a.0.2026.12.09.22.09.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:09:22 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: catalin.marinas@arm.com,
	will@kernel.org,
	palmer@dabbelt.com,
	pjw@kernel.org
Cc: Ping Li <leeonion.muyu@gmail.com>,
	cyan@meta.com,
	mark.rutland@arm.com,
	alex@ghiti.fr,
	emil.renner.berthing@canonical.com,
	masahiro@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] arm64,riscv: boot: emit standard LZ4 frame for Image.lz4
Date: Thu, 10 Dec 2026 14:09:16 +0800
Message-Id: <20261210060916.4190227-1-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261126030233.2546274-1-leeonion.muyu@gmail.com>
References: <20261126030233.2546274-1-leeonion.muyu@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_220923_348839_AF9EF3DE 
X-CRM114-Status: UNSURE (   5.57  )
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Catalin, Will, Palmer,

Gentle ping on this series. It would be good to know if there is
anything else you would like changed.

For reference, v2 carries a Reviewed-by from Yann Collet, the
author of LZ4, who verified the generated images with lz4
1.8.3, 1.9.3 and 1.11.1.

Thanks,
Ping

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
