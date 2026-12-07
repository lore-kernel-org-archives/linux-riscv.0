Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D143606A31F
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 01:13:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uLnzOGb+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WsAzNbxj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8duc/TC/do4J7v3pzRetYykU9Z+eglz2daZJMZvbROM=; b=uLnzOGb+0ZAxabRfFgTxc0dp7z
	bm7uJchAOVAd/bcmNZYenh+iq/vNfoPkBZ6BFxdKpR/kb+Q4fXKex+S6MoO7g25kMUlpKGcodayQ6
	2xccok+BrD/ZAU8QCOggT8mc4ev+ThUx0MIdXrnSwhg4EBZP2zD+1AYECoXqzNTwf0XIuPO11euRE
	qPDvS2DUoXK7UU75bAz3qlAgRdmuhzI9repPUo+YpRQHyfy5OoUpQFQPYzCZzdgRa4xAZqfyrWFTL
	GJI2/Amn95xOobmlIB72+p/WKcWVykqvVtSBFLMKN6FLkD8I3JaIIT7Ei1q3zy3SLRcumVQbcmqwj
	Vmfu0/3g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNHk-00000004IiZ-1UXm;
	Mon, 07 Dec 2026 01:12:56 +0000
Received: from mail-pg1-x52f.google.com ([2607:f8b0:4864:20::52f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNHh-00000004Ihj-1BnS
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 01:12:55 +0000
Received: by mail-pg1-x52f.google.com with SMTP id 41be03b00d2f7-cde5a7d7849so1124038a12.0
        for <linux-riscv@lists.infradead.org>; Sun, 06 Dec 2026 17:12:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796605972; x=1797210772; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PO4G7XBdYt51OtdfivbCTKCQsOgAJVGZle6IDkvCfL8=;
        b=WsAzNbxjqgYI13O2V8P8F54z/YRldXwUEj5qJNq7Oicm0OJx/A0cZZXX16yG/byIjf
         x2U8BVxCmGBHharaZVREQP1HewTHywIUUf82EzX0d0hbMYDbRWZDiNhTrS88kdFG5zLk
         zUSuOmJtM6O/KwOeMehYlBBR99WMA8pcLNkt344pr82tzpSpJOyDR9Il7+PoL5NH69Jp
         la35XYuR1ZTF+2Itxy6C4fLyeY8Oc4iydhAtUgc4fAnpMHbB2/yoOlc7TYA6LZ0fsllt
         JHDTnLqVxXw7TRSeLbzVCBXHu+QFgLMurXFuYtlWC8C+rwZlW9q7Re+0WKuKFEmNsU11
         Gtlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796605972; x=1797210772;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PO4G7XBdYt51OtdfivbCTKCQsOgAJVGZle6IDkvCfL8=;
        b=wgCUren+394KjR6VvmvmS0XAXollzMnTg/u6qoLB3DTWC8Gk/94Wav6yrKZRi+GU2L
         +ioPanIxBqdaIx8oeTzYBnm7Ra5c5En6K/5wxpX0pJ6yZfTvJU7qIOvvcfJEH6zGc8qS
         BPCadr+P9jgQPQi4+I0FPPyDUdFYpXMDS3zUBg9TYPiEnCC+ryEhxjS+cTw9xEyBspnd
         UHtnIu1xJCq1KyrRvxrCcXkXwIZp261+n/5ywEjWINc8jJWf9SitdQ0/7GG2T4XEH5y/
         D/qCD5cW/Wl5h6iAKFHVbtOhVgLHiI6OVn9HO5emg5XpnqmKQEVtVb9y8BPbTOWJId0q
         wfAg==
X-Forwarded-Encrypted: i=1; AL+hErE7b4GmdRGJDPkGSzMrQcgxZKfHJQPn4qSPjXMqFvYxk0VPPt5GAbZRh4eGh1v/jN7waJAkU5SHvsuwsQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGZb0jXySq53kP9Suc1CluO70sbyQwaXyishyjsbNaNWmmfNs7/
	3Zq1f28XJlN79GfUgKcDwBvBsR4qnPNpF6H9XkA0I7uZcWa+/+4Z5DmFDJDw+xK9
X-Gm-Gg: AZFdTZf8WXpgju8LTViKEoSNdEdRQ43EBdFVzWulw4RnvgtHPnroDIIY3vQf1PrkB9/
	e8tngSr8Sqe24xGOmdocuqqjkDcSbz6JHpzrBmeokDO05VjJXnyNPXrT2lWYPPO911hH4jiX2Ab
	iw9QA+8HJIM72MX8CoP0Vy/21MTEdPJjohJSE0Tij9YomT/H3cJ2eImorHVbhgqca5e06Al73EG
	cdJbojo2DFiHsUckqLiRiLDIdLhERwIVm6/AVPeXGBcWmLfjBpIWPhP/tFKGIfn/t117P8obN0o
	adBLIbN2vKdIDrtWapNuFTtL72rBib/OoIdOrLH49ku+hTvdvTCEUzBZMfFRoFTUcmT/AUGbpx7
	28C4NeDfFIslg0ZQMrjqj9okBe8gfWjlNYnQrGOfFWaW0qzEQBdoG1S9hhto5e5H9e1O85BiOwn
	VRlfcxlfZ6RN6FoXPKt/MPf9OLSSv0Z53TVFeORFZ+InvV7qjdQKty28cij4zISWj5dM1gTF2qs
	GMD2k5qtPaER0rG7HQWX6UnLL2WP3iwo2MUK6qZ3aIRmepboR5LrBirICdPHVAUsXmXLmGOm3ji
	sV4dNRxzrY6DaQCHjTYel2ixGidhHk0oqFSbQ1/JkBuSJx6P
X-Received: by 2002:a17:90a:d2cf:b0:3b1:2237:3c93 with SMTP id 98e67ed59e1d1-3b5e0692d36mr8318506a91.18.1796605972337;
        Sun, 06 Dec 2026 17:12:52 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d11sm19715002a91.6.2026.12.06.17.12.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:12:51 -0800 (PST)
From: Inochi Amaoto <inochiama@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Chen Wang <chen.wang@linux.dev>,
	Han Gao <gaohan@iscas.ac.cn>
Cc: Inochi Amaoto <inochiama@gmail.com>,
	Han Gao <rabenda.cn@gmail.com>,
	Chen Wang <unicorn_wang@outlook.com>,
	devicetree@vger.kernel.org,
	sophgo@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] riscv: dts: sophgo: sophgo-srd3-10: Increase PHY reset deassert delay
Date: Mon,  7 Dec 2026 09:12:38 +0800
Message-ID: <179660593394.190466.17872207779697424679.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201-srd3-10-phy-reset-v1-1-8ed7d97ee80c@iscas.ac.cn>
References: <20261201-srd3-10-phy-reset-v1-1-8ed7d97ee80c@iscas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_171253_333580_ED7C0896 
X-CRM114-Status: UNSURE (   8.77  )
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 01 Dec 2026 05:21:35 +0800, Han Gao wrote:
> The YT8531 PHY on SRD3-10 is not always ready 10 ms after its reset is
> released. When phylib configures the RGMII delays at that point, MDIO
> reads can still return 0xffff and the RX delay stays at its reset
> value. After the interface is reopened, the link comes up at 1 Gbit/s
> but received traffic is broken.
> 
> Increase reset-deassert-us to 50 ms so that the PHY is ready before its
> registers are accessed.
> 
> [...]

Applied to for-next, thanks!

[1/1] riscv: dts: sophgo: sophgo-srd3-10: Increase PHY reset deassert delay
      https://github.com/sophgo/linux/commit/3280c59d9c37d27f7fe0b327f1d54c9b932dc0c3

Thanks,
Inochi


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
