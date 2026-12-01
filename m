Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2282B606A31A
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 11:26:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fbZeFaXT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jyhHUgrt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Subject:Cc:To:From:Message-ID:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NLB59Udm3AV4mebIIOKgiJuBjR8Ar8XkmHLHJHtqJ+0=; b=fbZeFaXTBNHUWAeprDJ4wxAuKu
	3QG6HY9i6saPsTL2FlQBhRzY1oMbvO5hQdhMPgQBMse90u/B2fJznzyBq6DOWMdw8dV/IkWOMe8fz
	0il01pWyc0+MubnIrpLGymrxeYewbG42nxvpMUgWjpjokOQYExoB3LXR1TwhCt0PRErSzV6pzLN2k
	Jy5mLUv9XZZ31ppQmpe+w3ubKN56f4YFiJoK70F/lo5YPqy5sfywCz1DYo25RUl/KCdll2dX+wnP9
	Y/GrwH3M2Uap8UDdJbBzQN6KPi+2JYVyjldbWaXWclmUj+FGIN2KwMJTiP/yzN8ZcRnOsUnn9YTKP
	B/GEzFfw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYM0N-00000007ZTI-32lN;
	Tue, 01 Dec 2026 11:26:39 +0000
Received: from mail-dl2-x04.google.com ([2607:f8b0:4864:38::4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYM0F-00000007ZLv-0tkG
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 11:26:37 +0000
Received: by mail-dl2-x04.google.com with SMTP id a92af1059eb24-1b573ae2265so855140c88.1
        for <linux-riscv@lists.infradead.org>; Tue, 01 Dec 2026 03:26:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796124388; x=1796729188; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XmINFcmbWw5Ki+5zwrwXg8M7RnbNqtZiZNzO+n3Tdlg=;
        b=jyhHUgrtXHzATI4kWL/jXvudIdiPFyjgC1fdIXNGClRZCpnPEKsWbElmiSKWPOA3fL
         ZTP0bhyPM2P1cJGbiLiYohHal1CwAImWofJ0jzjXv5UkrA2OVftHrhiwACKU4JQOCQKA
         2jFZxzGRzhKpWdKxg1C1AneAmTfQoMn2cd2lY6iBlrtf0d8A+/px2BehBhG6qbQXY4xS
         m+yTmS1rJpWiHD4IYpOZL3vyCcvyhIaIZvXJEQrdLBSFWmrEKt4MYCrh41zIiy7NkScr
         smpSXjHlflD1FsTYF5myWu28rHiN0ccY+33qoECfRjARUjTfKYqJpLl28m0FgZx3uSq1
         o0LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124388; x=1796729188;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XmINFcmbWw5Ki+5zwrwXg8M7RnbNqtZiZNzO+n3Tdlg=;
        b=t4jRCqiEeM5OIms6crAg4v4SzLR29J17kGSUhCPKAQw55FwWxglQTnyodv24x72W5U
         jWOSGPM3zw26UKKfmnckd+rB8uVMJBBocoFpdBEMOHpq6z1Py2bud751Vd5xTAdL94Lk
         t51zxftrEezOwGf9ZgNl4KzDDI93nKjcZCc+m6X3yzcxSaD1TeHjc+p5NqAY2Tx9Wf6u
         5Wa7vzc0KYFFLJ+ObkXMa+3syUaF8/MO0y40udBKOjRKuNqYkAtAkJaJ5aYNbTTwT8Wz
         kmgjHhXz2gP2XlFsCa57mEYwb3aM2ickOII/KaHSfFvJ8wIBgxZQQ55RMj5na2gHzO8J
         /88g==
X-Forwarded-Encrypted: i=1; AL+hErEKx7hYev5Akdu+xflC/mOFCyby6KDzSHgguMmIXCFtySv8DDRCjoZC7kZ21QAsgzC7FM/rCUSHx+kPHQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z/w1qhBjzS8G2fQ5r3Skl6VAw1S754iSKPdi2N6lyz3lp0hawcp
	IEo7n3j+j2sbUd3PCT/yAqERW0egjsqdVqtoiQBFSKFn0liSOdrb23Dd
X-Gm-Gg: AZFdTZfjUYYINzAz4l5JesWHCs89WxP2RYWG9yoA61+0S5JYYLuIpG0f5/b/Hw1vQkl
	4iQ9cjJI7JJUSuqBlFaDwAFvzzEnN0x7r1Grel/1mPyj8+MSFVNq04JQykjMZZpJdqVn3MGaRG9
	FJ8Y59S21qVKLj8j3nnSi/9weLIBSjmZ3BAy4jmCtoyq3lclwzmibj1fcOfW5aaqu+WD/5u3yiY
	eyp0I579J2HCEAqBDQaHjjsaCpdWlN3TcG7f0sHMziD2PmIxO5TCx6NtpiYwXH0zUiYcAWv47S1
	1j9qA/920xu+VYttxx09Lv/HuMUm+7Fdb/+8oAlSG37P7TUFhbrcvdc1VhObSS+CnmSxwdJR6tK
	pJhLjg6uR4fHwWqC51JqHz41ClnUetghNV7GmM5CtvefHA7/dOH651phXF77rgXSZzfmTkBqIbB
	23ReDgMzFjsWLlwooLDwOanou1N9AyXdJBpMd/VsoA3R5r8/nGFF7h7D8W9oDIdUS1ScVwOQ1Z/
	9fa2jch+V0pVD+7DjT9QvIfaQBdvtBv21DDn2wX/yNzzwHmDDgZ9vgeCaY/rKAoqlWoTBrAbZHK
	Mw6znSBg2XV6eqt3iuCFZBeac909dsGyKfnY/HNH
X-Received: by 2002:a05:7022:7e8c:b0:14d:c53a:f6a0 with SMTP id a92af1059eb24-1b55689eb35mr37611278c88.13.1796124387462;
        Tue, 01 Dec 2026 03:26:27 -0800 (PST)
Received: from localhost ([2403:2c80:17:1e::206d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm131563263c88.14.2026.12.01.03.26.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:26:27 -0800 (PST)
Date: Tue, 01 Dec 2026 19:26:24 +0800
Message-ID: <34e2e32da21148891df762ab186d1042.codykang.hk@gmail.com>
From: Cody Kang <codykang.hk@gmail.com>
To: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>,
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Haylen Chu <heylenay@4d2.org>,
 Michael Turquette <mturquette@baylibre.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>, Philipp Zabel <p.zabel@pengutronix.de>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Yao Zi <me@ziyao.cc>,
 Uwe =?utf-8?q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 Guodong Xu <docular.xu@gmail.com>, Icenowy Zheng <uwu@icenowy.me>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Sarah Emery <sarah.emery@canonical.com>, Ze Huang <ze.huang@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Cody Kang <codykang@vsit.ai>, James Morris <jmorris@namei.org>,
 dri-devel@lists.freedesktop.org, linux-riscv@lists.infradead.org,
 devicetree@vger.kernel.org, spacemit@lists.linux.dev,
 linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org,
 linux-clk@vger.kernel.org
Subject: Re: [PATCH v4 00/16] drm/spacemit: add SpacemiT K3 display support
In-Reply-To: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_032632_072005_FF88BD6A 
X-CRM114-Status: GOOD (  11.26  )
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

On Sun, 29 Nov 2026 20:32:12 +0800, Cody Kang via B4 Relay wrote:
[...]
> Their Tested-by tags were given on v3. Because v4 changes this much, I
> have not carried them over: no patch of v4 has a Tested-by. A retest of
> v4 would be very welcome.

For those who want to test, v4 is available as a git branch:

  https://github.com/OpenHOX/linux/tree/k3-display-v4-test

The branch is drm-misc-next (5ce32a0c94a8) plus:

- the 16 patches of this series, as posted
- the clock patch that Jerome Brunet applied to clk-spacemit (patch 6
  of v3), which the display needs at run time
- three commits that enable the eDP panel of the Pico-ITX, which is
  not inclded in this series.

The test cases I run on the Pico-ITX and the CoM260-IFX, with example
commands and what to expect from each, are here:

  https://gist.github.com/codykang-dev/8289822363ed977d18aa4e7cc1e6f5c3

Cody

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
