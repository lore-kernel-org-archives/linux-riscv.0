Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39CC5606A31D
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 13:19:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VZiup/kZ;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=WoHxDpM1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qA3Mf+kb0RI7yU/p8GHFMjyXarrELxjXHrKrCnnIlRM=; b=VZiup/kZkHQx+M6CBeg3qTTmt+
	RgvRSj0gNYB/CZBWA1xFKgM5IpIhuoo4W2UWe0sHXpkZZSFgLK11PPtyIXuIUg065f4TK7oOLf13S
	f+RS30G1pBV71jl+g/qG/hJOfOKFqtcUQJ726g3LxQHA12fRspoHIdQRbekpPqVk3tiIP2CjwYqcT
	NrtTNXkt/QXWwu+zhtOig13sNlMhiMLyp5Q1fvZF8wBKiu+hf2KepfUBUeZUQRQoYzy3tNNrATvCt
	PWAI4cLmqaW24jh9WNByKNqqZQEQxDPjIaKBxYYx1oeUwAuQgZgZXZ9pUlKJcjNjNl/NjQS7TMMwO
	hFvXsV9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdouM-0000000Dq0c-3Kh9;
	Wed, 16 Dec 2026 13:19:02 +0000
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdouK-0000000Dq0I-0Ve5
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 13:19:01 +0000
Received: by mail-dy1-x1331.google.com with SMTP id 5a478bee46e88-33fb4680717so4828952eec.1
        for <linux-riscv@lists.infradead.org>; Wed, 16 Dec 2026 05:18:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797427139; x=1798031939; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lPQ9u1uQlTgRs7RVINg0IsVRPNCFNZ+syPNRBb7pfiQ=;
        b=WoHxDpM1XPAup8fC1imevDjkrA09rDtq/ylAU+MIB3QJqUttyCp9OhUSjxYwFi0t2N
         sUsbq7xG2mUcnWxV4D5/Jcrn5iC4LDtWLIYX681e6NyZBjK0a6dktgmEhTBpzigsa2kj
         6eOlgMFeJpwMlmBo4Didt4nxHHbhFH3t8tbA6+XPpnn9Kz4NbsyGxHt3YGkGP6eIgF3O
         XmYLzXFYZg/eVlTOfb1BW8T4yQ9ZKa7vjYQR+/FkeVIzBPpu1IYeFmpwzQOUnY1XoYiG
         +E2hdNDE435fCCHorIMNEfc8JKtpOCloaRYOfgkkpFfAkHKXWalkN+nB4olfW0q1/c9V
         xZQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797427139; x=1798031939;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lPQ9u1uQlTgRs7RVINg0IsVRPNCFNZ+syPNRBb7pfiQ=;
        b=1SL4LB+35emvhacSj13BNbm6bDrBbdqGBydd9mg9wYtITgIij0Mcju+DIap8Eda620
         wqsaISYuKJYmGfxvfA5yU4ab1407GbEZyO8IJkKYTQ8OqKPBVgep0B945SpphTm/d9+4
         pCWScGPSPplEFdQdOhXsSMbgDGRx2ZLqOJ1FIHRgISPsm+L2ZyCzlFW6VhcR1ojmOL54
         E3dqeXkMXKHrquxAoPIYHH6s+qF/gkLoku3teyLotT+DQtwTbVFBhWnlTtIXKnu+z0gf
         yvNvLJHOGa9qOM722TPzQY0iIkMRHMbr/9EhbPuNvMas+KXeVIBa/5UPDqXOStJT97Y9
         oRAA==
X-Forwarded-Encrypted: i=1; AL+hErHxadNGqDlsqA7wqIGX6QtQ8OWyNt0/jHqKz/lHkoQG8r031bJdG5Afoulg5gAbm0GAoALXu85X9oZCIw==@lists.infradead.org
X-Gm-Message-State: AB4q+uEfpFSWOEjgQE9Nl44cz/GnF2ZaN/ddKKnpw2tP0jiPbsqbMEuf
	GM69ob9iv7NeqEjB6MNVdE+JF/h5td22VztWqQYQSOsavCqjx1RkmcnWbKtaNRJRLs0=
X-Gm-Gg: AZFdTZfvmT4/OAiYebicMV9A5Z0xkgAMgGiW43CJKb9xec77vDtsxGknabjXwuPGj/7
	ti6lowHrccmM87s6k/R8pQPDIcDZOm3a+Dh1ZsjKiSPbSaX5d0MulCBDR9CCpPBnYJdH1gLxl3+
	7Ouu9PmQFN4iF7yfUUOLrjk6Xo7Z9YpL78Efh1qbSGYWNpKysuFXLlVC5OyOEpA3flE3F4rSbog
	6Zrw/LsKOEycZHIJIJc6cAR2dO3YIVqW/9iS3mUBMRCdf39wUycUMiUvwE//ab+PC8N2HF+eGz+
	9P3rbavyr9CtmvfQo2RXmvok9gm1Oc2RxcjaVuqEB/qG3p8g2DtOc+dIMRjSV7vooFLaDEAGZVm
	orapvdus0vZ6FmAFx8eYmTpFv2IMq1q/1KE2lAgnMefjQL41n0DxTtOEtGe+CGmgIKpZJCUZ4er
	tRCPErbgJS82SER6RKQy5BoiFPWEygVGFkkzyXr5D2pEbCrpvhu/19JupKmtNdoy3rUrQ+jv1Sh
	s/+2payKUWF7R20Pc2kKBtBjbVkzerCDToZpUJB3eSWhmWHB31c2BOk58MwahTLQ+z16uIx1u2W
	IgfNuX3O/99o/wB0qzTy+zYptcJM8+bd7tUZD6eorMoQdxeimqc45Hgt9sRiRRneK6MQ4PLXA5X
	/tRjpNFmFgQEyejy/6inUSsh7IvXKrN+YT8w=
X-Received: by 2002:a05:7301:4b15:b0:389:acac:40f1 with SMTP id 5a478bee46e88-38a5780097cmr3149981eec.29.1797427139081;
        Wed, 16 Dec 2026 05:18:59 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.225])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a5e9da03bsm2625425eec.3.2026.12.16.05.18.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 05:18:58 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: qirui.001@bytedance.com
Cc: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	tchiu@tenstorrent.com,
	linux-riscv@lists.infradead.org
Subject: Re: [PATCH] riscv: uaccess: Align the clear_user word loop to 32 bytes
Date: Wed, 16 Dec 2026 21:17:47 +0800
Message-Id: <20261216131747.3463-1-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <4a09ff6d-718d-40cc-b8c7-079e37069c30@bytedance.com>
References: <4a09ff6d-718d-40cc-b8c7-079e37069c30@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_051900_185470_E60AFBEC 
X-CRM114-Status: UNSURE (   3.82  )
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
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Rui,

Could you also check whether the copy_to_user()/copy_from_user() loops
have similar fetch-boundary sensitivity?

Could you explain the choice of 32-byte alignment over 16 bytes?
arm64 uses 16 bytes for clear_user and cache-line alignment for the
large-copy entry in its shared template.

Thanks,
Yunhui

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
