Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0B33606A322
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 11:41:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TiEpVqEk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YxKc/KVr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Subject:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gYfr82nQcb2DytjzojSSn5BRgOuQU3aSSZAnRWgfgao=; b=TiEpVqEkVdNIXalHO8KXSlDVp9
	/YUsPNqZl9sA+KzgR8/EBn9KtsQyn8f3QjtdhoILW2lxizeUZCmTZ9k3pFW67v2Uzwzr3I/02un39
	CMKXy2XLAy3H4HVdompz6YAenunNuSAgDI2Jk5ATdf0Xyt16CMDLXJYDt//Z2S3y5EjXhYMa9ww0G
	vM+RgU6rwZW8TEsY2Y4XaswJlMjGV3VNxFN89aeJqB4uf7oVVtSJpIefE1OSESLYVr7UrZLCvX40X
	/kUJAbAw4FGkNtdsBc7tQQpEPI1Qi6T8XC+Jh5e/mlDbbuNxhwKdsF49kfiH2okNalwIhcjb2eK0W
	YG87k0ug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiic-0000000BLUg-3HAB;
	Wed, 02 Dec 2026 11:41:50 +0000
Received: from mail-pj2-x0b.google.com ([2607:f8b0:4864:39::b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiiZ-0000000BLTM-3cf1
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 11:41:49 +0000
Received: by mail-pj2-x0b.google.com with SMTP id 98e67ed59e1d1-3b094d5f1b4so2320594a91.0
        for <linux-riscv@lists.infradead.org>; Wed, 02 Dec 2026 03:41:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796211706; x=1796816506; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X56bzjTqyGmZuluCEVMYXskdJ0C3OmvHEUgFFRTsorQ=;
        b=YxKc/KVrfKXKHgDhuBEy8K6XxuVwZZlqcVPLeJ6nm1kZCxjiGvjfvESOrBZkuNmZ60
         vWkkIM8DI6Cju35x6dJ2/bfzRZmCLoB5Y9g2NLAsJkT1CUsoii9wkXNpD08cfLh85+p1
         W/59vvkFdFLf5aecKDSKll7B0i5u97ikZxygDzMvF4o3b4he/n8shRxWraveFsBC0hLx
         GWjJuB610CNvsAAxDqi/4IsQ1AQ+3jGpyBmfepYDTboaK63bLXS9iGqQqn/kmZiPRhN1
         EFWD9c0oqTw66XyXr5Oz45ie0E927kyvX+5us+T+5gTXDuA4KyVbyVnf9ob22tInrhMn
         gJtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796211706; x=1796816506;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X56bzjTqyGmZuluCEVMYXskdJ0C3OmvHEUgFFRTsorQ=;
        b=BujZlubA6q4Htvr1ft4vAv2x9891UPI/0DbXHW3qaEUzrexL8DDa3T90iU/Z8dLN3P
         3DqgAYZzzzSQGDOyCvsXDZhY3cVTF249NKInVrFoIsZKSuUsQLO1lzzSIa37N23FQGmJ
         lIOu3L99Bu3lkjrzEcANcqS1W6DUpM9XtjbsMJhVLHHMZgM9rB8kUtACzYVy0fUusben
         7y5iQm54cz215ibTawQGxcj77+QwXoJ3JklOoJlO4LxVc0QPEJSmT1xk0vL+Ehny/CxK
         +rY8zRQ8aCQ82dPTZr1LT7kf95r1Q3jEh6uhEKLJ5AbKvmOxKhfL8/RxF8X+BQvCczzJ
         gNcA==
X-Forwarded-Encrypted: i=1; AL+hErFy5ZtoVHV1hKmL4nmIoDIXfpR8YGcGAfQz8y/zHF3E1H7smb1BSzMI3TSgaNX6o+bSYw0kWi++3fF5Fg==@lists.infradead.org
X-Gm-Message-State: APuU4Z/cdtzBOKyKVQOwNrHE5UjSjHfx1lb8rtecCIfBZBqAP6StFAtL
	PxNzEoDOUq4+NUJkn1MPBmD7lCOBpid5x2hGGNoowh9DM9EOb1QnL3JU
X-Gm-Gg: AZFdTZfFPxFwgB7E+9mLecha8vX3BmicNyN/NHSgyyBrh8046P1YDF84nxDmKgWejTO
	Q6hthO6ko5tDLRFxemYY6Z/DhAyVaWyplpM/00pzsg0PGL0GfrgkMZRyM0EQMrICJbkBhgJzBaB
	NQbjsKTpw0XAQ1fLmku61pdXgjyGVWhT+dThpJXKXh92NlIguehMiOY2ZU7mpiwMvBA+Xb1Z+LD
	wyqA7DELtNcSd44aznYrdKBVf2TgF4wOhWa21tUZ/B2rL933OWisCvh8cvx6RxbDnvTzva50cz4
	WzrlZWAtnNtbicrlhpy5+ZmLbgUCzssixpBTub3o2CqANenvWKtDpibZAq1ssPAdGFM4M6Lch5E
	jF+NJeuK4+RNCfQ+rSjWmkMrpNIS6uNgRSzhcPrup911JrIliVU7M/+nRKfP+V8rPJJ/N+bKfV8
	8z8smjK4IKxoAiY+KkP54s5BoG0g0Hc2W2zzHk9Lydsb4FXlV4FO3r94qGf18tIyCKUfWiuw69t
	pkTj8lNLFu1D4o2Mu4I2XjTeHt/66ZDr4OjajVcdcvPjGZgjoqTOTmrr4PsLOeJlS9cWfCOG0li
	tjGTqJ8lc6VGe8r8KA1Nu4Yw/MYmstqgrH6R9lPggXT2qGVLvryxGrcD4/xRHw==
X-Received: by 2002:a17:90b:4d11:b0:3b4:d00b:d0b3 with SMTP id 98e67ed59e1d1-3b4d00bd2cemr30988086a91.51.1796211706077;
        Wed, 02 Dec 2026 03:41:46 -0800 (PST)
Received: from localhost ([2403:2c80:17:1e::2032])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b8c2fcesm23931138a91.4.2026.12.02.03.41.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 03:41:45 -0800 (PST)
Date: Wed, 02 Dec 2026 19:41:37 +0800
From: Cody Kang <codykang.hk@gmail.com>
To: Encrow Thorne <encrow.thorne@linux.spacemit.com>
Subject: Re: [PATCH v4 00/16] drm/spacemit: add SpacemiT K3 display support
Message-ID: <98410ce2-7a6f-4645-9081-6dbf41da0164@gmail.com>
In-Reply-To: <9931b8ab-7960-472a-a966-3599e3dce32e@gmail.com>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <DN90EP3HICAS.2V5E55RXWCDYV@linux.spacemit.com>
 <9931b8ab-7960-472a-a966-3599e3dce32e@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_034147_914731_8BBD29D3 
X-CRM114-Status: GOOD (  11.46  )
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

Hi Encrow and all,

On Tue, 01 Dec 2026 19:33:30 +0800, Cody Kang wrote:
> I tried your reproducer on the two monitors I have and cannot
> reproduce it. I would be happy to talk with you off the list, to get
> your logs and to send you a fix to test.

A follow-up for the list. With logs Encrow sent me today, I think the root
cause is clear: when the ViewSonic VX2762-4K-MHDU wakes from standby it
drops HPD for about 1.4 s right after link training starts. The driver
does not start AUX transfers while HPD is low, so the training fails.

I proposed a solution of waiting for HPD 2 seconds (maximum) and train
again in this case. Encrow tested the change on his four monitors, result
pass, no regression, including that ViewSonic one.

Here is a chart of what is observed on ViewSonic with this proposed fix
(not to scale). The first two rows are a monitor without the issue
(majority), to compare:

ms          0       28  30                       1438       1647  1653
            |       |   |                        |          |     |

HPD         ____________________________________________________________
(majority)                      high all the time

driver      enable  trains  video on (about 50 ms)
(with fix)

HPD         ____________                          ______________________
(ViewSonic)             |________________________|
                              low for 1.4 s

driver      enable  trains, fails  waits for HPD   trains again   video on
(with fix)

For a monitor that keeps HPD high the fix adds no time: the wait returns
at once and the enable takes about 50 ms, as the second row shows.

Thanks Encrow for the report and the testing.

Cody

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
