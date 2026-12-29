Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEBA5606A31F
	for <linux-riscv@archiver.kernel.org>; Tue, 29 Dec 2026 05:53:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mxfTP01C;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y7pYuzgg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mDoaJmiYwZhCcFHLHmpi0xr89o7NXz4NfZaz3ZD1RIw=; b=mxfTP01C3iBjEa+C8SIqWfpq8D
	G45o8iNyesPcSEs2V2aOrcDl7bfuBZwmBf6btV/MZElKy//W3o57O+LaqKTn1q9Z0pXJWbfR2hNe2
	Mkn6BfCQUdWN5X8nbzCq36+NFP3i8Ww2BTH2vrmD+H5fcz5HzP+bG3B9pD1RXnfp8siXacUx9/PGM
	kxdcvnRQXEm4F22z8JwtjFAwohNxOfqknOgsSLvltYa4b85Tp/jpm9Gi93qgoQxN8HdglJIsOJuFc
	hD0i1gKfYG0FQm7DhWRreMBneI3gxuei4JIhWVC6g0BqeeFKb+HhDsVCKDjNl7ChbBrnx4qQGzNG4
	DBf/LuiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiQ9U-00000003Rnm-2Gp4;
	Tue, 29 Dec 2026 05:53:40 +0000
Received: from mail-ed1-x52c.google.com ([2a00:1450:4864:20::52c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiQ9S-00000003RnR-0Ug7
	for linux-riscv@lists.infradead.org;
	Tue, 29 Dec 2026 05:53:39 +0000
Received: by mail-ed1-x52c.google.com with SMTP id 4fb4d7f45d1cf-6d6133ee1c4so4703848a12.3
        for <linux-riscv@lists.infradead.org>; Mon, 28 Dec 2026 21:53:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798523616; x=1799128416; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QD7FRYVE/sruf7OKFrMRbJpI9ssskBpNvr25Fmv7AWI=;
        b=y7pYuzggCoxYxMtmoki66E0D1zsYz5iQA4vDmvDcvWhlUu2Ndnggjt4WS9ieKK7I8M
         5uaKQXrQH2YO+gILbgGsENG5G1jgJLcrWfVEmaylc5fO8MRbtajnyzE5ZE0GYPazdcKf
         Kp+toVdw3uSH246FsLnhC0lmKAf0MAg4vO67G6HuRfIzePvDd8p94RIRCCRfoXYbz4ZV
         EN1VYxIVS5/yiIDVMokwsgGI2RtkK1r5BYX41yFxsBA/hU6qYiYKwnNYk+NpF9rEflfG
         LRQlusARZOBUqBqMHnkZui4EMlbjhQrA34EOwMQvML2vJBtq2zCHFIinF2BXzbnmE+N1
         g26Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798523616; x=1799128416;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QD7FRYVE/sruf7OKFrMRbJpI9ssskBpNvr25Fmv7AWI=;
        b=rCW8QDmMBQwrNwsIMAo8LdWyL5CzaTlUpC5hyrBT2aBB39uSXmLGOu1c5A/zLBE2OW
         4hg1WDONFJvot/WZdHolNRxODzaY5xZILv6HqpQse0zWTMRXdIrHTgvSCQ1iU26zXmfB
         ArF7B0wX8qrdpz9mSLkaw+eitHF0eYt39Qq1QyydpvipmeyqMZXisjOH5npPXlQl8zG2
         17jPClm/wKcs02J9VCsXN7o9XLtVykh6mbe8EbndNJyfP3EHPr4Ko3AJf+1ZDhFVTo3t
         ZUibHO29IGVlMmLufRwLb1UvvvC9d3MxmM2le5X9M4CSDakmF6qk0EHnlwFq7sz9TvRU
         vgJA==
X-Forwarded-Encrypted: i=1; AL+hErHZ9wOiVQr+5dEz7pIHdUixdvunKr8jGTKtHLaKPx6E2xTArojmlk7Yq93bPtHiV2ehbq2C4wvsDUn8uA==@lists.infradead.org
X-Gm-Message-State: AB4q+uF8nXW7Lq7lv9PUVXyiH+qpq8yyE8DJUYKow4FBF8JW9LKH3oJT
	wQd9/Col/hHvjoqEVDgneWh1MNS9JXtRmOhFBlSDMxcTYP6qSB3ru7Jt
X-Gm-Gg: AZFdTZdou6yLCM6Edvq06ErscsPijYvVQJNjZ+fE24rS2Y7yMPg6k+H+jU9b3DZ1g1h
	TbZMQTcpsGmkKjLEVvUdZMFPlFZtCOEh/sQsJtifJoRNWjz3hZ8Df9P51VquQoZiBHnvfh7HPjw
	neMsqjwi//hKrYQfBKSWHfAJ/bPVUjaRmVqZSLMr6ncdylGKPr9EmgMCZ3cNqluaiu14YQJ7xVu
	iLwmmttDVYkCzN6SJ+7CcDbNeJDiV+xPVNQs+SNoRPwwpdATX1GpU7+LOsxSCzX7G2ELHnu9ZXX
	X5V51/sIsXOJjbVdp0/HBKUnk8CGbg/0nMcEgQ7aL2ks5WIVdoNR8LACwddOOyzYdqiIqtvI6XD
	oHEYYzFgzIiGVbip4szumtnm4y/8Hn8m61YZj74/zrQhg7s57kyOIpCpsDoOc8G3NNqgpOuS+tj
	PZgt8IcQSr3VH8c8/raI5qyC9trBW7MyUYwtJiagfEWdZP8Raj7zTE2uWF+d4uj/Ibij5DEOjDX
	Vi2DJltxOBy4A+Lu3h2XqJY0OCMnSOnJjB39ghh9vjVfxz05sgNeSsu6VgUzy2CqiVBGKBvBXdU
	QLBaz90TgOoN5BnJkjSYUbaACczRPnyKpJmQqJJ3WzEuAkMdhxWM4O+UTsSgOUUv4JHYkts8Xuk
	OVOQ=
X-Received: by 2002:a05:6402:1ecc:b0:6d0:340d:3087 with SMTP id 4fb4d7f45d1cf-6d2ff9c7792mr11379681a12.28.1798523615828;
        Mon, 28 Dec 2026 21:53:35 -0800 (PST)
Received: from debian13.wyjok.lan ([185.12.23.156])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cef93c5de6sm8187282a12.29.2026.12.28.21.53.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 21:53:35 -0800 (PST)
From: =?UTF-8?q?Mateusz=20Trzesi=C5=84ski?= <matjss3346@gmail.com>
To: qingfang.deng@linux.dev
Cc: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	conor@kernel.org,
	rabenda.cn@gmail.com,
	alex@ghiti.fr,
	guoren@kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] riscv: errata: use the T-Head cache operations on the SF21H8898
Date: Tue, 29 Dec 2026 06:53:31 +0100
Message-ID: <20261229055331.381073-1-matjss3346@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <136c91dd-87eb-4041-b58a-91f5586be5f0@linux.dev>
References: <20261229035237.69657-1-matjss3346@gmail.com> <136c91dd-87eb-4041-b58a-91f5586be5f0@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_215338_187909_A18EE770 
X-CRM114-Status: UNSURE (   8.74  )
X-CRM114-Notice: Please train this message.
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Qingfang,

On Tue, Dec 29, 2026 at 01:35:57PM +0800, Qingfang Deng wrote:
> C908 does not have the H extension required by KVM, so is this necessary?

You are right, KVM does not matter on the C908, I should not have
mentioned it. Hiding Zicbom is still needed for user space: the kernel
sets CBCFE and hwprobe reports Zicbom, and cbo.clean from user space
has the same problem. If there is a v5, I will drop KVM from the commit
message.

Thanks,
Mateusz

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
