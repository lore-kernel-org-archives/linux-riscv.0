Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90EC1606A31A
	for <linux-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 16:06:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tuU6eRaH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=nXSHtWhh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oBwIm+8mp/VASDbjqZXJiZmyLKV1T4n8hwk7D6xh8XY=; b=tuU6eRaHJI+VPbTG5UEgobNeJG
	XlwII2qDxhW+td2ZnmL7lQag28aK2QMPkAnJSwXQyhP2ZGaAUiatCnuVFaBURI7HQsPwR6a8bgkqc
	GIfGz/rM/OEvvUnNe1xk0c6zMJ7Wb/2AP7suKHXAMwpxrp2V9LL1pkBKVA0LlCuaKVtMvik1qfImd
	6ko+j8G8U9bPu+u9KW2496AdZpGaEhQfmo47UL2ho19OFR/rDeDkJYTaA+kHgH/bj+2C/q5MeLneu
	h+hVXylTLMCmBj3PUUDG7/1GtJwWf6VvYtWhi191PpWaIS8v8l6PgTfqIJvJNP4WaHD8ZOp4u7zBu
	ez6wYLqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2NL-0000000Azv5-3nSs;
	Tue, 22 Dec 2026 16:06:07 +0000
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2NI-0000000Azuf-3wl2
	for linux-riscv@lists.infradead.org;
	Tue, 22 Dec 2026 16:06:06 +0000
Received: by mail-dy1-x1330.google.com with SMTP id 5a478bee46e88-38ab58f2d41so2184076eec.0
        for <linux-riscv@lists.infradead.org>; Tue, 22 Dec 2026 08:06:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797955563; x=1798560363; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yUrrEOFEmXIWA2+psy1LkkDikYo08Yt+kT5C0uh2tMk=;
        b=nXSHtWhh7QydRa0QWJN6+jFtXvVhbnky5KEF9ZgGG2BcOd59Oq1NoFztM/mH6iErFe
         F7kclkLlzlwd4Y/tTceikLszSEaDWObNzU2bQuSWxPsPO4FrBRzfoP9piWi4fW+wAk5n
         moFgJag7SSNXn9k36L2p3KT92/m6AlqeTjK157UebNd9IBtiKBfy22PIV+iCqtqPdiwZ
         qio9G6msfTy8YLYvKxiGIxHnxiHp71gfjOaDqU7wmIGvzDYosstvKy+ABbL3+a25o8EH
         98x7ZPk+D32nMvW1tIDUl5QiGv5GUIrxNmocwFWyJrqTl9bLErCFDjdcQfqFUZCbhcWR
         dBNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955563; x=1798560363;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yUrrEOFEmXIWA2+psy1LkkDikYo08Yt+kT5C0uh2tMk=;
        b=Mu5gh8Tf1gleT/q2VT/lySYdgF5EV9qZxlH85PhBcIwUU4r3M/PYITsyqWj337FzQ2
         QqZhcYR/ZjoKaVcbCaiW8xipghwxC7BE8vL0QQ0UHQjvtN0blWIevQeV8kyJQ0eO3E6d
         qK8MeNkuX1jbhkWuvNe5YgDITIlW16V3ZXbCkRn/y2+jLvibhK/PDISoyC8x858MSHze
         SMx69x7XzMmMbhopWPR4cDS+uM93//tH7w2aFNHIlAuaIHMGvYYmOwDSw2ZHNqFCs3/3
         VbwAPAzAPSf+O1zW0sCrAahzyi5dB/7UM78gNV26tTe3pEcUloTKfnoLdpqnRu+zSryx
         j9Iw==
X-Forwarded-Encrypted: i=1; AL+hErHRxdNLyuVZtmXW7saO4jvDPq8o+kPevCjgOke48lG45IgCu0HAUojsQT1/Z5pbB7l5dUYtCLyme/ammQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uFvuqdFsMdP3Q1pnR0twyRmUnl+DGp7Kql/2eg/p1yhTgeRjx2H
	qGYJkvrbepK6sdJPSF1ab1PMtrmKaifpRaTK0KUhlShPsrl+0dULztek8rRWRJQ8NgI=
X-Gm-Gg: AZFdTZdaX56D6kfI5PSYklWELzxZnMUXqfPC9DgU3WUIRjvu9UWwbv6CN6dyV2teSxT
	wkLpAcHGwwG4+63eT5kkEYYRno8qeREN499zK+UmLrasIveOYNqoChOVLWM9Jqce8IsPG+Az8+L
	4+aEXRjXfRArniCd4JBtl/xPbfcE3Jl+xqz6RdDb4V6SwGBTwj9YyfCmORWh3v1sgjr16Sja4sc
	DRRv92kcInxvwDScQNmkR6Z9MjzrhP2UlNOppAwmJLRtIoICXDu4YQMDIhXEM3YoJ+oWG2Fc4xC
	5SKkfKGefFHDyfuNEn+vUbMcTVpb6KnZwRwmi9CHAjrI5MoC2llUK1CcGW4/Zd81PmJh82PzdXa
	h7TTZf2esBUMsmtjOJoBblyIFnFkoPMfQ4UihEk4c8zIQEL0sNvOkBXiB9PxFk502ucsvTrL37Z
	etyBaejgTz0CSlpxKuvBtoXhRSL6ekNbdh1jEPeWrpUrPY9e1i3Z5RwO08e82DBTiQnoty7FVcL
	hgkJo2ObHl1KH82N4LpSeSXgWyk/Z38U5eDxWJFc6oNh1t6FbciQZYiw4cP/y+K8whVu39lvrif
	pC2L4xTedAVqsaLcoUbCRrzpzR3IrI2m1btpYLJpoQLmySMMhU5gpcFB5+IRiMGCUvwD0o9k4+4
	LKi0PKmA0AZo=
X-Received: by 2002:a05:7300:546:b0:369:d8e1:7bb6 with SMTP id 5a478bee46e88-38b2795e9admr2922054eec.25.1797955563494;
        Tue, 22 Dec 2026 08:06:03 -0800 (PST)
Received: from sw08.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36374fsm34189744eec.16.2026.12.22.08.06.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:06:03 -0800 (PST)
From: Leo Yu-Chi Liang <leo.liang@sifive.com>
To: Mayuresh Chitale <mayuresh.chitale@oss.qualcomm.com>,
	linux-riscv@lists.infradead.org
Cc: devicetree@vger.kernel.org,
	Anup Patel <anup.patel@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH v7 01/14] dt-bindings: Add RISC-V trace component bindings
Date: Tue, 22 Dec 2026 08:05:27 -0800
Message-ID: <20261222160532.2412435-1-leo.liang@sifive.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <5454076167a828931e198bd167dea1e2a64cdd0b.1795512532.git.mayuresh.chitale@oss.qualcomm.com>
References: <cover.1795512532.git.mayuresh.chitale@oss.qualcomm.com> <5454076167a828931e198bd167dea1e2a64cdd0b.1795512532.git.mayuresh.chitale@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_080604_993024_C488C579 
X-CRM114-Status: UNSURE (   6.31  )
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mayuresh,

>   cpus:
>     maxItems: 1
>     description:
>       phandle to the cpu to which the RISC-V trace component is bound.

Since this property is limited to a single CPU phandle (`maxItems: 1`),
does it make sense to just use `cpu` instead of `cpus`?
The CoreSight ETM binding uses `cpu` for the same association.

Best regards,
Leo

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
