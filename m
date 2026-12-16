Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DA94606A324
	for <linux-riscv@archiver.kernel.org>; Wed, 16 Dec 2026 18:52:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F04EZS0S;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eiwshMJR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=U5wD2+E7JxtRkooO2Mc1EHyNMmxmmycVOXLa/TBZ7GI=; b=F04EZS0SZTGClxEYYx44E01ybk
	wZ4BKdsHPa78V8ydnus0CcDpFI9GaZJC9jCIlPP4DYMRBw2yqjGRUGlzxRyRCS9rzR/D+AY5g3cMS
	+f81upuOyyV4yNKSWyloaZ8VIORPRae3Fgkg6SZVk6QvDpW2S7nuIOWUpVyHM/R8LpHWOEUD5yrtO
	x32wOfSXR/xNIpuiMKeB3KkYAIaElHiAxterhtc9vYB0607YyULyIFn3qMFiD6kIUfra5BnDiW05V
	RUBbjQh0QpkqVx6BNk5G6UZhuKL5Jdg30FTdo/7/atClK8KtifG3yzLTyj/f9jkZsCSqJPAMAFJBo
	qANlIDkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdu6i-0000000EoK4-3BRk;
	Wed, 16 Dec 2026 18:52:08 +0000
Received: from mail-pj1-x102c.google.com ([2607:f8b0:4864:20::102c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdu6f-0000000EoJG-1m18
	for linux-riscv@lists.infradead.org;
	Wed, 16 Dec 2026 18:52:07 +0000
Received: by mail-pj1-x102c.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso1364669a91.3
        for <linux-riscv@lists.infradead.org>; Wed, 16 Dec 2026 10:52:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797447124; x=1798051924; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KF3SoPpYyruRXLGYF81rYIu3PS+buKJfULVroo12+iE=;
        b=eiwshMJR/Wvu5FobyBz6eQgV1Cxx4TKO3BwJVRAhLi8gxKEQPTNoTWhxvyfjn74zQj
         8DLEDYLmr5L0RzsN1fZlVS4WGOmCbpQBSMi1hpbaBneta41KdCzHD3AVFQkhFtQ1E7Qx
         h7/es8l3jX6reG2UtVnJhVKTFBE/rJuK2AJeKdDnttZmh6nhF6M2TaHoJH5iVoCoWN7+
         wEr8y7xCKl0leHKyZ0oK8uxYlcEYmGYbP4g2+bHlth33lq2qD5IErT7ISKBa4ZHZ3EE/
         wibOmgOELUtNxQvQ/XtyY3T77AHDBv0AYyVDt9LW/hIU9g+pX9GP/QxNEgcGrtqPDi6e
         SmwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447124; x=1798051924;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KF3SoPpYyruRXLGYF81rYIu3PS+buKJfULVroo12+iE=;
        b=rneU+X7hC917k0jfTGzvar5lHgTcXhmyhPjuNCNxuF2/mxTK8SBv4KwjB/kYKdQ0qa
         V0e82dZlcz3X/NsLFyR+vW33ln4i/1x/krdrOm5PyzQO6Ecz2rxzZ9BpeumUEQBOqbDM
         Sj/G46I3aKPur26CrOy4dY9kOhX2PmFQtVu5oF9UZ9bRCYUD3AZs1uFQDaou+ujngIPg
         ALdnZXG66nDT36AfQtp19QvtCknbL/z8HTmgrV3DEWgwa/jtGEFb2AWdya1voozTrs78
         4nHL0aAZFgm9UmGuU9CQSdBaICdHDQ+YpZczwdxA7LN9ulw8VQprOdVpsRc8yVVzFHGx
         vobQ==
X-Forwarded-Encrypted: i=1; AL+hErF+wuxg9F/FWbmV7azyY0NKNpnn1W6rCHczWKvuGwwOVk9c2NLEizVrDcSg87jpQm9MeOMjT/loq818og==@lists.infradead.org
X-Gm-Message-State: AB4q+uFf3JqA6ZdmiXQK2XPg280whbheMSAgEiITh00cwqWwyb0snvgl
	cZn35emEahIEbe5yPQbc5zBeMWuNqeTj7DIoExPpK4zgXVxtT2JKDYe1
X-Gm-Gg: AZFdTZd8kd4FPcIKSKmxp+tWaOUyO7aTmlBx2k7jTGHuyF1SAQdUH5ZbA9UVYK8yfQD
	REhOwlyytDSb98R3D62jAwQTqcpHmYavTFHcA4gdVtaA1iQ7MVJGSJ8NAgwnTMUOA/d3MPfa5Lg
	DUoO168ch67FVoQ2Ssq+O8+bMHbU/j1ra+mF9Uv1MSkOT/ZdNkquGiSEVO6Sglw8bgy90v6baui
	p3lA6KgXRXP3FgxFEcU/QEsRQ8hV/93777l/jg+IBKYIt24pGNUQGkIg1wnxt5MmtqLIi1QLVgK
	Ek76WPICS6w7dMblSOm/OSJsGwxHezPBZlWhSakM//a+k8O7PZYGmt9CHK5huoUtAg199ENqmu0
	M7H8j3VCTyiT+mUF5eWXNDTsU6/88oXE/RGqAhtpdMFEuWWiPT0qClNE2R4nmvAHNb2eVZaPFFB
	bzNbDyZuiTgRhB3pmRH/gS/0OUtyb38w0tz0k7VVayeIAYc8Gh+0CJIvte2pIKFnkzxeLHFonGn
	cit7zfUePFimwGLB0vkavB9YqCL7+Yw9z6G+m/nM6EXbkbG+tqlO+LE8Sm7NEkbxAvFZpxrRM43
	rH45aiBMchP5q1Tg7znuFzP3qgCAyVMK3mj0H7wycZKi+ESvE0stmfqr0tZKtipHrw/VGwnEofT
	FGchslTxEooT5LkHMOxcPip1j
X-Received: by 2002:a17:90b:4c43:b0:3b9:3017:2b59 with SMTP id 98e67ed59e1d1-3b94c9e5f54mr2935592a91.59.1797447123677;
        Wed, 16 Dec 2026 10:52:03 -0800 (PST)
Received: from localhost ([2.27.148.107])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8b2f9sm3651637a12.23.2026.12.16.10.52.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:52:03 -0800 (PST)
From: Han Gao <rabenda.cn@gmail.com>
To: Conor Dooley <conor@kernel.org>
Cc: Han Gao <rabenda.cn@gmail.com>,
	gaohan@iscas.ac.cn,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	netdev@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-clk@vger.kernel.org,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Chen Wang <unicorn_wang@outlook.com>,
	Yao Zi <me@ziyao.cc>,
	Thomas Gleixner <tglx@kernel.org>,
	devicetree@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Richard Cochran <richardcochran@gmail.com>,
	sophgo@lists.linux.dev,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Brian Masney <bmasney+clk@redhat.com>,
	Paul Walmsley <pjw@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Inochi Amaoto <inochiama@gmail.com>,
	Chao Wei <chao.wei@sophgo.com>,
	linux-kernel@vger.kernel.org,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Chen Wang <chen.wang@linux.dev>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH 01/12] dt-bindings: soc: sophgo: Add the dual-socket SG2042 and the Pisces board
Date: Thu, 17 Dec 2026 02:51:55 +0800
Message-ID: <20261216185157.339088-1-rabenda.cn@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216-skimmer-blanching-56ef0d77319d@spud>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_105205_461517_620D046E 
X-CRM114-Status: GOOD (  15.03  )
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026 18:16:55 +0000 Conor Dooley <conor@kernel.org> wrote:

> On Wed, Dec 16, 2026 at 08:45:34PM +0800, Han Gao via B4 Relay wrote:
> > From: Han Gao <gaohan@iscas.ac.cn>
> > 
> > Add sophgo,sg2042-dual for systems with two SG2042 sockets. Pisces is
> > a dual-socket SG2042 board from Sophgo.
> > 
> > Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
> > ---
> >  Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml | 6 ++++++
> >  1 file changed, 6 insertions(+)
> > 
> > diff --git a/Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml b/Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml
> > index 99194d8721efd9753506137812eb51f2aaffc3dd..9c6bc4b1d2f366222fedeeec4fcc367fa1e017d8 100644
> > --- a/Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml
> > +++ b/Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml
> > @@ -50,6 +50,12 @@ properties:
> >                - sophgo,sg2042-evb-v1
> >                - sophgo,sg2042-evb-v2
> >            - const: sophgo,sg2042
> > +      - description: Boards with two SG2042 sockets
> > +        items:
> > +          - enum:
> > +              - sophgo,sg2042-pisces
> 
> > +          - const: sophgo,sg2042-dual
> 
> Does this actually serve a purpose? What will ever consume it?

opensbi needs to consume this node.
In dual sockets, the time is not synchronized, so opensbi must handle mtime.

> 
> > +          - const: sophgo,sg2042
> >        - items:
> >            - enum:
> >                - sophgo,srd3-10
> > 
> > -- 
> > 2.47.3
> > 
> > 
> 

Sent using hkml (https://github.com/sjp38/hackermail)

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
