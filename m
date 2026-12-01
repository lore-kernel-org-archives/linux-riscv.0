Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6265A606A329
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 11:33:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JTaQticJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sjt8MSSV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Subject:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qmHbLuJyudt4VK3w+qmvAVNp/b9Xmt7I27JqZ//UciA=; b=JTaQticJdqI96AL0neqzYmhYkz
	FCAxftL7ekVKSHpVnmjZQBPlqltywwxDAofg2ZShQfuCSBJO7u6XpQAyQPS3kpHH+5xZeS89zn8Kt
	YF+ImK3sI4R5oGCZ9I8MP45B+kAIYJltzmqo77dP+aeYQWNMn8TddlFHD7Iw5hLVGr2qkOjt4WnLK
	y0m7zN4Y4OhQKZCTEgnfewNTVAhdUFEU2d8bLAoW0PXrvuYK8MGlIaiHrxQWI6Q/VADeVKQnJy/8/
	gZ/m7jlX1GxaW8RW1MPSRiMjqEaDjuEf7MuNKdl/pR7/c6d8j/sz0WprRhnEA9qTXjRPNk2acEpVh
	Z16G0J2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYM77-00000007bz1-2Cmb;
	Tue, 01 Dec 2026 11:33:37 +0000
Received: from mail-dy2-x0a.google.com ([2607:f8b0:4864:36::a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYM75-00000007byM-1gg0
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 11:33:36 +0000
Received: by mail-dy2-x0a.google.com with SMTP id 5a478bee46e88-36a6ce64b95so4089058eec.1
        for <linux-riscv@lists.infradead.org>; Tue, 01 Dec 2026 03:33:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796124815; x=1796729615; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jytn4W90LunRWkTs+ZQKiyeji8FfBIPTq5Owo+1ZZds=;
        b=Sjt8MSSVHSd2mM/FX6dE3f6ifpTsV+7rMWZ+X+5CrojgDPP6VH9KYq150CQjD4XJ6o
         gkXpeOU0/NYeZXkjJHtH+6y7IhxZGAVxbzGl7W4krutcaxnpZnTDsiYBmsE7XFFdSs/o
         OumiisfGFsoHUHrCCfhxostbSy+xhYXwzSdbGhN/QtiT4/GuqQdTy6GrAkSxibPwaXQm
         /XDzYrzPuuhacQ429/cvwAWmoy1Xa3vAk5QwAen/dxKMx1nmYY9fPnhDseJe1IjXscgy
         gZCGRsNTHoPmS3vCXvsGgQVz2NZ3vcupo4uyJpwl46dCVl1Bid8gD6td1wi+5imlcjNA
         vyTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124815; x=1796729615;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jytn4W90LunRWkTs+ZQKiyeji8FfBIPTq5Owo+1ZZds=;
        b=Gqle/6a/WAB4K4UOyxEq4yXHwqrXn3OR7YMHsOFUKTKZFBau5ISFRAkPzwOkicm9wv
         A3gRAvmR69e1ysXIYcgmrX3lofR6QZWdxYeGuw2o01Ny8kjuy9/5VoEPni9Z3oKS6+1H
         6ZcwznArn5gnYcikt6wHjSt2mO7gQfCYr3k47bsc/CgeUjNWlD2V5IImr8BHDzeDXCyl
         PM8EFZiivDtMezG5TQ9ZdA7sG6R0Gmgtre+8nYL4dfgSp8nZxcO9PHFOXk5iS5TjeUwz
         W+T7pee6EIx1ghHCErYejpXE40T0EsLktjcH4QUKWthGdGazRCvAPxv1blELApnJUMDx
         fp+A==
X-Forwarded-Encrypted: i=1; AL+hErFIbbKXUrG51zioNd+Xh3lt2VoKugXbf1+KXekJzrARzlpIWqZgsOqt8QVLgFatMOkAMT6lqDeFg6UgvA==@lists.infradead.org
X-Gm-Message-State: APuU4Z9o+u1mQ6MMeOh2nhupiTd6ZRM6WoA9dCnR3LcmUE+iNym9vckq
	R4hYxUvlpWfVxH9zHqs5NDj4wvDk8U6SHoGQGl3URJc+jUp901ze5xql
X-Gm-Gg: AZFdTZcdEr/hz5MT6waTmPcmV6EUZR/hMb0QKokQKYBvkGkMCglJ5lSqtniRuQm4ahp
	lQQjGjOCBaw16wI2dRUS4VtVUm+DadWlOA3iLX1FgbQHOy24U5r9TzjUTQyBQHc0WsKpvQd7fOE
	qnmIvf5TAef/qXOrVt6uzDGHbYQHmH5t0+3OALVFyCMW/tOEyW3xCPHIGM2+d9XWr/B5sAE3UUY
	m0HB3fA623pHriJ0iQW9sKXPA+zxiAuujvBj03yRpkL1yRnbljom8ZlzVXbWacxvH8pAfrm+Xge
	eFDm1VmgJRDjWysbuAXSq6pbTAj/BQxWpMDh/fpj1t8GKRJAll0toAJq1JRs0272nm2sKx5knNR
	kwR6WfrHtbYKzo3kmKjLFqig/eBFz7/scSa7OvL64KaQRiD1whFmfSH4cE8hlTKwWgQ19UoVESo
	im2g2jAfmW2WpVfFKDk/D4BxjoAxKx0ncu71VSf+nzT0nPrBTXtI2sW+hiV3OJDdQxsrNKK9FxT
	QsshGtwW22mdEmc3stSn9smJoMqfjXHUwJPKkNc7Djo8WEYVBqnN/2ucyTLvWLac9G8TbELt1MD
	tqIVNINKTFyppZpDVkUJeRZkUwkWHxBHkm0ALhQW
X-Received: by 2002:a05:701b:204f:10b0:1b3:a05f:892d with SMTP id a92af1059eb24-1b556903388mr35176350c88.40.1796124814599;
        Tue, 01 Dec 2026 03:33:34 -0800 (PST)
Received: from localhost ([2403:2c80:17:1e::206d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556847fdasm94590564c88.13.2026.12.01.03.33.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:33:34 -0800 (PST)
Date: Tue, 01 Dec 2026 19:33:30 +0800
From: Cody Kang <codykang.hk@gmail.com>
To: Encrow Thorne <encrow.thorne@linux.spacemit.com>
Subject: Re: [PATCH v4 00/16] drm/spacemit: add SpacemiT K3 display support
Message-ID: <9931b8ab-7960-472a-a966-3599e3dce32e@gmail.com>
In-Reply-To: <DN90EP3HICAS.2V5E55RXWCDYV@linux.spacemit.com>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <DN90EP3HICAS.2V5E55RXWCDYV@linux.spacemit.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_033335_441535_1FA711A9 
X-CRM114-Status: GOOD (  12.66  )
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
Cc: Guodong Xu <docular.xu@gmail.com>, Yao Zi <me@ziyao.cc>, Michael Turquette <mturquette@baylibre.com>, Sarah Emery <sarah.emery@canonical.com>, dri-devel@lists.freedesktop.org, Ze Huang <ze.huang@oss.qualcomm.com>, linux-phy@lists.infradead.org, linux-riscv@lists.infradead.org, David Airlie <airlied@gmail.com>, linux-clk@vger.kernel.org, Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>, Jerome Brunet <jbrunet+clk@baylibre.com>, Alexandre Ghiti <alex@ghiti.fr>, James Morris <jmorris@namei.org>, Yixun Lan <dlan@kernel.org>, devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, Albert Ou <aou@eecs.berkeley.edu>, Thomas Zimmermann <tzimmermann@suse.de>, Manivannan Sadhasivam <mani@kernel.org>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, Uwe =?utf-8?q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, Brian Masney <bmasney+clk@redhat.com>, spacemit@lists.linux.dev, Paul Walmsley <pjw@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, Haylen Chu <heylenay@4d2.org>, Dmitry Baryshkov <lumag@kernel.org>, Stephen Boyd <sboyd@kernel.org>, linux-kernel@vger.kernel.org, Vinod Koul <vkoul@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Troy Mitchell <troy.mitchell@linux.spacemit.com>, Philipp Zabel <p.zabel@pengutronix.de>, Krzysztof Kozlowski <krzk+dt@kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-0.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Encrow,

On Tue, 01 Dec 2026 09:36:25 +0800, Encrow Thorne wrote:
[...]
> Thanks for v4. I tested the series based on v7.4-rc1 on a K3 CoM260 IFX
> with external DisplayPort monitors.
>
> Normal modesetting and page flipping with modetest work at both
> 1920x1080@60Hz and 3840x2160@60Hz.

Thanks for testing v4. v7.4-rc1 works as a base, although the series
is made on drm-misc-next and applies there directly.

> However, I found a recovery issue with the ViewSonic VX2762-4K-MHDU.
> After disabling the output and allowing the monitor to enter standby,
> the first modetest invocation fails to restore the picture. Terminating
> it and running the same command again succeeds.
[...]
> Could you take a look at handling this transient HPD loss in the
> standby recovery path?

I tried your reproducer on the two monitors I have and cannot
reproduce it. I would be happy to talk with you off the list, to get
your logs and to send you a fix to test.

Cody

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
