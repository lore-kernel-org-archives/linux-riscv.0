Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B917606A31F
	for <linux-riscv@archiver.kernel.org>; Tue, 29 Dec 2026 14:10:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wMl+Qfpp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l7wnryA4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Subject:To:From:Message-ID:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Mx29TNtplYo1HRNjN5NyYT4dpqx4N9NQp1GXaYccjxA=; b=wMl+QfpptHzWYPnf/AGwe7AyGF
	0VVj8451I41R8JrWM3hdOqGoQG7CSn5+lcKbXM0vfHsgdNRnOhPwRZoY6LxyGyC64qXm+EGzP++uh
	v9DL+71ByQzJ0iEGxCIvUyDSAlJgk7o4A08czNBamu0auyDzA7Sw2lZ1kP0EGTaG72m1z9f7SLdbt
	alogFuDd6okRrCL7M8unevzCHerQT1s5xBsXYU8WYEUfwZNy9Yw0a7Op1Y6sM7PtH1HbWg7qSDO6G
	5UcKLqukrUi8+lRw6Ieq9/GLPysTBZLyL9w9Dvc4UP+ba+EIBLBONIN+J+p2f3CKhc8N4LtLQzhSa
	6DRItCVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiXu5-000000043Qp-2l9P;
	Tue, 29 Dec 2026 14:10:17 +0000
Received: from mail-yw1-x1131.google.com ([2607:f8b0:4864:20::1131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiXu2-000000043Q0-0vLC
	for linux-riscv@lists.infradead.org;
	Tue, 29 Dec 2026 14:10:16 +0000
Received: by mail-yw1-x1131.google.com with SMTP id 00721157ae682-8b922b10020so51850357b3.1
        for <linux-riscv@lists.infradead.org>; Tue, 29 Dec 2026 06:10:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798553413; x=1799158213; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IKuV/7doWKfTENAioBxtnW7Pb2Axb7Jq1vBjzGoL1Xo=;
        b=l7wnryA4y4PsLPBfz+WBrLzTrH/rJ3qqxrgNha+BGDCsbEI2WuRdOEiRXUhXqxA7ky
         Ej6NCOrGk1KCS6EuefMfmzFnTXUd5XrmVF2BUxYBA8K4DG4IcWA+ng5IbV2PRtIpKfj3
         gfte3PkPzdcgPDugKWcHls1n99Zzt2t3z/baFmh+fGwRHWB3RWsZ0isa+C1nofVY/lUZ
         FfZdF3PuaNqO1pvtPZVPwQBEvwrleSADZLo8GQWddT9bEgCVlzBKAmVEKUNrcRuD0khf
         IrvIh+NCdWDQ5TUZXHn93TbAUtaE0OgpJK5dBwFOX7a37AHkts7Y/MxAhEs7tmjPRXY4
         NeTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798553413; x=1799158213;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IKuV/7doWKfTENAioBxtnW7Pb2Axb7Jq1vBjzGoL1Xo=;
        b=x3AdXTMI1WTWMptEFYBAsFhWocY92QOgQDjXVCMuZ2X4ZOngKvT/gMzxtAMkkVNlqi
         zPFT3LquiHjBnYD/zrj2VBDmKJ3IrttfWAb0DiMjU5RQq0YwwjHXs96w0wqghzRep45y
         CHbTEwM5kAAesk+0VcL0CxZ/H/vpflTxMCwVPjPN/6nJOnHPB8tVOcjssIyQ3f8o48fu
         Xyo1QQJwiXXCzRyHxnwS/uUBJ4Z6FCBBenQeVeCG8C6sziccn3PRwHD2/DUnpto4KISY
         2YvxnI0sAO/3y7k/xCPpC2pdPrVS9WWn//ybHI+6XaclXkHOdwGuCIdAcPOdoysapvRU
         xh6g==
X-Forwarded-Encrypted: i=1; AL+hErFVpipgwkG3sQsFJdAkq1R6s1XMdbahP+K4LcbonBtDzPmAHWKCf26WKC0xYgo8JOZBIzqIWR/vLQBizA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGMeUjfJT8JR7ffvH6FfQtVAWIcEXwBUJEFlMqVVS2IXz0dfm6I
	Xxxy1QxnLVVHVwaJ0kLxTSgS2DJP+aOGAH97SX3rVwMWxM4+XnEveboJ
X-Gm-Gg: AZFdTZcGqXq9nV020uyPUms3g+M9qUWvUNzWy4re1tKhi84NXMmOqMGliexDLNIkTIi
	jnsBGEFSxs/0Azy//RriPfA0gteN1I/UPvyBC1G3L8lbX1VDdr8E/ZgbsYJNL44tGp7UU4lIMVz
	EhrB0QrAD1DqZEe7NBsYpgnGNk+tQjAZEfmYVrpADjcwYsa5GfRD2tCvvyGGNXQzs1ihwNa2zwN
	dezmzOQueJMPxVQ7aTIUwUIDGybuy7C9WJqj0hpcg+t84t4EAqryaiLZWJ4mCV/Apxec9f3L6aq
	I+pEEZ3f6gEnSScwDiM/cn/eiVZsdjcCuDTzNA1PCP+OpRd+IBg1pJHeGw2eVQBNRykqDEfpvqS
	eQwqwvYevfvtLDuI9VCod/dRHbXsrGzvPPZ7tCBmJ5Ab4AJBqsuR/5kakuxF7PIrygWDJz5EPJi
	E9rx+EORFGdI/LvHE2Ndlgw2R/qmh8PnxXpVlxfltpUStth2XDphhuhBMPlCDbas3tqMiTCFZbo
	3SzrEawqpykXAwtEWQaBbFwbOEoxbxAly+er0utq0szJ8/99oGCwZMsaTfpFdAkbjeFOw80JNQP
	Kdh5z2Jqm9MYuUDIcqut8lrsNhK/lcTVeL6F+3yMWrZRASY=
X-Received: by 2002:a05:690c:c609:b0:8b8:e833:e7 with SMTP id 00721157ae682-8b9192c0915mr48460987b3.53.1798553412430;
        Tue, 29 Dec 2026 06:10:12 -0800 (PST)
Received: from localhost ([120.244.9.47])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2d3fd34sm132383247b3.2.2026.12.29.06.10.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:10:12 -0800 (PST)
Date: Tue, 29 Dec 2026 09:10:05 -0500
Message-ID: <c42dd16fe1474f772a31a04c5e86203d.docular.xu@gmail.com>
From: Guodong Xu <docular.xu@gmail.com>
To: Cody Kang <codykang.hk@gmail.com>
Subject: Re: [PATCH v4 12/16] MAINTAINERS: add SpacemiT K3 display driver entry
In-Reply-To: <20261129-k3-display-v4-12-ce6cf7988202@gmail.com>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-12-ce6cf7988202@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_061014_267502_0C4C27CE 
X-CRM114-Status: UNSURE (   7.17  )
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
Cc: Yao Zi <me@ziyao.cc>, Michael Turquette <mturquette@baylibre.com>, Sarah Emery <sarah.emery@canonical.com>, dri-devel@lists.freedesktop.org, Ze Huang <ze.huang@oss.qualcomm.com>, linux-phy@lists.infradead.org, linux-riscv@lists.infradead.org, David Airlie <airlied@gmail.com>, linux-clk@vger.kernel.org, Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>, Jerome Brunet <jbrunet+clk@baylibre.com>, Alexandre Ghiti <alex@ghiti.fr>, James Morris <jmorris@namei.org>, Yixun Lan <dlan@kernel.org>, devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, Albert Ou <aou@eecs.berkeley.edu>, Thomas Zimmermann <tzimmermann@suse.de>, Manivannan Sadhasivam <mani@kernel.org>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, Uwe =?utf-8?q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, Cody Kang <codykang@vsit.ai>, Brian Masney <bmasney+clk@redhat.com>, spacemit@lists.linux.dev, Paul Walmsley <pjw@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, Haylen Chu <heylenay@4d2.org>, Dmitry Baryshkov <lumag@kernel.org>, Stephen Boyd <sboyd@kernel.org>, linux-kernel@vger.kernel.org, Vinod Koul <vkoul@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Troy Mitchell <troy.mitchell@linux.spacemit.com>, Philipp Zabel <p.zabel@pengutronix.de>, Krzysztof Kozlowski <krzk+dt@kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Cody,

On Sun, 29 Nov 2026 20:32:24 +0800, Cody Kang via B4 Relay wrote:
> Cover the Saturn DPU, the Innosilicon DP/eDP controller, the DP PHY and
> their bindings.
>
> Signed-off-by: Cody Kang <codykang@vsit.ai>

Acked-by: Guodong Xu <docular.xu@gmail.com>

Guodong

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
