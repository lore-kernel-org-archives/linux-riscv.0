Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 922FC606A31F
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 01:13:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CwRhsut1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qktcY4dG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1GrrD5I/UANNUjOAPuA7BJPzAm4EHWCyYJmti8OquNA=; b=CwRhsut15ZBZWwpThDrhXOqQ5A
	iS/3T7HsUZ+1zfNvvQM0PzGqlvgk39yujcyfzgUneQIf6NEx1YmgUPrlCht943Pisb9b/brTWgHsv
	CjZVaS4zv+DX8Mr9EoBQUOvwBoCrwMVU4K2b4Ut7okqHqFISzJWE6fIEGE9SvEDUwnt/sm7cu5GP2
	aCod8/zVFFn4YpaVrNsHI320oYz+2pHwIOz8vkrs2CD6Qsy2JKGsf8sXJsBdHxPiszxD7wXly9pkO
	Yxst/gMF0DO+z0Ryl2SHGTtgUFo6kJw6F2oC/W25dQo1mdr38ZQImLNSN2m8bxmrSyG/w8PO8Z6zU
	WHRvXdfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNHm-00000004Ij7-23hE;
	Mon, 07 Dec 2026 01:12:58 +0000
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNHj-00000004Ii9-3Hcr
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 01:12:57 +0000
Received: by mail-pf1-x433.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso265899b3a.2
        for <linux-riscv@lists.infradead.org>; Sun, 06 Dec 2026 17:12:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796605975; x=1797210775; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UjW56/fcnYCDwG5rw6Q/rk2Jj5lblYeOx5FK9iQ6RIU=;
        b=qktcY4dGHrHzXZvfrajMjqNRrlamAoORB6ylfDyLs4Yr8i74m5I7TO+5IoZiAbPKId
         2zfV1OrLhjCusYa2DfHiYrepHHJTP3mxfLFC94Kuz3xFlYe2o77cCrFqT+s7fnWJr94Y
         E5DgS+U/8EbjJyKKBaRO46rpIvUWUqbo3XoUE97e2+yBCSUm7Ju/KBh8SEaH66CrTjDA
         NJmrxGIsuvoWQhuMxPItS9U/d6geVEA7F1Ve4KaHUMZsvJyfH7DL1uQL6u7GhEpmpxqH
         H9QBu6uLgkHsq15CNaQaPxex9MradaEf+m8MC8rfm/xFsMzyEyn0iZWmFT1uenMUYjsZ
         E6Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796605975; x=1797210775;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UjW56/fcnYCDwG5rw6Q/rk2Jj5lblYeOx5FK9iQ6RIU=;
        b=ycX246FT1IYNQ0MMT/KhQgTlhdHZ/AH9Uo16oDiVlX8Gg/QZXEHp8kNDcS6dFSOPFZ
         wZ69dpptxrbq7fzKR1Y2ow/NozTUh1vbDwsNAbJyFi2T6FDGmqpAdCOn1t4QyPkoUAzj
         ANXSWl9kvK9g24L5q1m235mTvBIM+fsfI5kP3FZzBx8ApfchBWDe/sbEwCXPRN984vgQ
         TIV8VyDoFs4b8JkB9auCP76ZowdwvJWNAUiIEc4AsD5rHBiWky2Nc3zwbxCY/HMVIT+q
         1LVPHvMnyVmzlygyuZimR0dGDUukfWBMA78fv8QiDFQbiaUzceqfXudy2QEZ8RrhYABj
         3w0A==
X-Forwarded-Encrypted: i=1; AL+hErEyLKIuH7a4TMwO2I7V8y6MGELeoIW4GIHIUNeKKKkGARTJ+lvDT6ngUhkB4VtZiqnyfl8R5DCY2/z2wA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGKKSFtyZyPKzKvdTMF8yLKaAfS0EQRHZj5ducjjzGOvgKrQBMW
	eFZRvUttpwukEUCI9TuKh4pAwRzPNcfCD4Kcj00zpPUTjs4pwJ5rDpb6
X-Gm-Gg: AZFdTZcZhZFhX3JBll6NC/o72MwKlUNgHk2z+79ZfOZBa2oduU3ihywJ1f5YU8KCaXU
	bVOdOx8f+IrAFIGseLlOBTHh4S4Z/gewOpcAv5HIbhRjPKZRH+TV4u47MNs2I6L4yhhtOoTWGiR
	3QPhWl/HIscVzCeEGycqSDJfrs8fpzc9xNP3sj7poZeboCZo5AVefGaOSbQDry7VCu0j5UkMsS+
	vRldqfY3PusJu8hBv2WiioACZQOJx+Te2J0OnG3j0iV6KVyucWoqm60Oj0Y685CKNXpHOci0O/2
	Vz1V8TDqezQdaKK+kyZ2yFWUKl4jP0iJVMDyFZVU41KFwkrOY9nunLJvLEHwZS06sPR+dZK2H8A
	sTUAqkdaR9OGgzSB5VJ/eTxAlC/HzhCa8ktgICqK12QldDC8xDyHy5tnWbAEuEluCTjT/4AcKMm
	/lhbtrBDnhjDtk7lUWr15E1VCcSUjV2LZP0VyjDqEOvmlu5DlzL+4DsE+JkEDill5JWhE/r+cP5
	41Sf7ik3bO3Irh1n6lcXxwkkDw5Tu7dre43bq5rGN7QX9N6vrYG0JFSOhP6KlkQO/HakxIEVNEe
	QV7ZSE4zpDg7z6JPkXUYqIzVtY8=
X-Received: by 2002:a17:90b:5845:b0:3ac:7556:8ee0 with SMTP id 98e67ed59e1d1-3b5e06492a8mr8515373a91.19.1796605974816;
        Sun, 06 Dec 2026 17:12:54 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d7a6b5sm19095264a91.14.2026.12.06.17.12.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:12:54 -0800 (PST)
From: Inochi Amaoto <inochiama@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen Wang <chen.wang@linux.dev>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Hiago De Franco <hfranco@baylibre.com>
Cc: Inochi Amaoto <inochiama@gmail.com>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Chen-Yu Yeh <chenyou910331@gmail.com>,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	sophgo@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] riscv: dts: sophgo: add cv1800b ethernet support overlay
Date: Mon,  7 Dec 2026 09:12:39 +0800
Message-ID: <179660593391.190466.10874045366777541106.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261104-milkv-duo-eth-overlay-v2-0-e3d2d39cf229@baylibre.com>
References: <20261104-milkv-duo-eth-overlay-v2-0-e3d2d39cf229@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_171256_173002_E35035E9 
X-CRM114-Status: UNSURE (   9.94  )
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

On Wed, 04 Nov 2026 11:52:32 -0300, Hiago De Franco wrote:
> The first version of this patch added a board specific ethernet overlay
> for the Milk-V Duo. During the review it was pointed out that the Milk-V
> Duo 256M already has an identical overlay, because both boards just need
> gmac0 and the mdio multiplexer from cv180x.dtsi to be enabled. Instead of
> adding one overlay per board, this series makes that overlay shared.
> 
> 1/2 renames sg2002-milkv-duo256m-eth.dtso to cv18xx-eth.dtso. Only the
> file name and its comment change, and the composed DTB for the Milk-V Duo
> 256M keeps the sg2002-milkv-duo256m-eth.dtb name.
> 
> [...]

Applied to for-next, thanks!

[1/2] riscv: dts: sophgo: make sg2002-milkv-duo256m-eth overlay generic
      https://github.com/sophgo/linux/commit/fd3586faa44badd7feb50e52d9dcff06cd8ce2d6
[2/2] riscv: dts: sophgo: add Milk-V Duo ethernet DTB
      https://github.com/sophgo/linux/commit/a7bae38bd696f084365425ae57cd120355fb5ec0

Thanks,
Inochi


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
