Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A5C3606A31D
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 16:12:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Zipq6PT0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nn1eAwY+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PFNYQuG+C95OdSoni1CjRND0CiyIiJkhXVzv2u1t4Mk=; b=Zipq6PT0x9i+xsuaornBMmN4N6
	a7VmXyKNFO/gcFQopkVDPmbYEPMW3ZZ2tgOWVyGqkH7d1cLB1qgIDGjzZcBp17GuZ4VjdhItBr1T3
	rQHuNM2do6v+CzpX3yvc6PbHcJwcyfN/lUcKIR7YSQMGZyX8niOJZUIo46Ge8RYcCaHTDkNy+KXqO
	fFmLFGkGIfkYLRAayMaft7DCGwM2cUsf9qe2z/GGdZkQTCaeFgiNz8/k0HECYyTGk2LladuwQkgEg
	uhcxiVoiuVXk3lE50eR4ZrN28KEwUgttfyfJpluSO6mFSR9ixvbCIjYchscxWh78YSQaaMLAz1BEv
	64rhQqlQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgl3-0000000FuiN-2nB1;
	Thu, 10 Dec 2026 16:12:37 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgl0-0000000Fui1-0VpD
	for linux-riscv@lists.infradead.org;
	Thu, 10 Dec 2026 16:12:35 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso560258f8f.1
        for <linux-riscv@lists.infradead.org>; Thu, 10 Dec 2026 08:12:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796919152; x=1797523952; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y2Kc/EaJHcbhXPxYMqgsytmBxy8hWoFhwwFxUu/mcOw=;
        b=Nn1eAwY+3GH1mMkSMdW1yVQCd1Ugf/Ftd+G6j+yEyKJVRv8KNtFvZzFYBaXYt4HoLo
         /kj9X11dvtk5OAiVeeC6daiq0y0ZJqUZ1kh4/QWj+xc0WWxQBEhZwJuw9K9ut3td7d2v
         Pwm1WA2ZYttn/nyhC9vlgR5GCNl6fKwnib2+r/uw65D/h0nG4UfIEmgMaMxuR7sZ+Led
         +LezkWrRQqHho6hnJckVAxdT5H4r3LBaVzu+M8JsZXUEH+svG3IBGgz472oUg+WGR9jG
         npFZ0n9uwLXda7s6Gmfs6+Bvq1PEkNW5w1o5nXFzc6l54pXOgs+jJ8gH+C7FKrjYCShu
         Q8Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919152; x=1797523952;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y2Kc/EaJHcbhXPxYMqgsytmBxy8hWoFhwwFxUu/mcOw=;
        b=jzkqzU5cqze5J5Um9ohwH+1fiA9pz/FGmvKLah3O5itw4YcL0MCVtvcIRmxUA1Kjof
         OSDQhbMt/KyoDOaW5LI8iMHS39O0GegAKDeZaCbdyCTNKNUv444rcsrsa+VJEkUq8VPf
         l6tAVvibQu8IV3bsdfzmAfgg/hatRne1ZvaOMt3VMkfYzjQF2W2qUH/no1a8Iuy4H7Un
         TEZlry6n/EGIowFOYaJ7wLrhfDkKwvEtmFgZV2yObp9HlzQhK4UHrAT6Fm2+aFcAlbNi
         5j6mVxZy/U4GvkJhqJuuwmpUWs6+HaGIkOOdh4fKFehkxjWjdpsRqPxZUcJ9JlWs0nCv
         rQoQ==
X-Forwarded-Encrypted: i=1; AL+hErFPFQgq/ju+31ByuSVXeE7qA+ugzp3bAPJ/ethRjKZsp4txbWBCy8LNH0B3/sLcMOUXCSu9Tu8csFJHmw==@lists.infradead.org
X-Gm-Message-State: AB4q+uGtURcGir5j/ggzcLUTCQNM05ubpDOdp33m3W5Q9z5OjAc4/ucg
	IZfyNFinYmQQ4+tMtsq7f94lEaqMyGitJtprfnPvM89G9m0Q/TN4/3BM
X-Gm-Gg: AZFdTZewhazJd3IhlznBN1nhvtP5XJA2p+55/FHTFckAS4RWfVnFY7WwFxqgICOnVBe
	O1tpvNuBrAh1W5AA4jD8r/HuBb9LDg5efMGFUQqPcHO9796ei78dy05nSv6CC3JeXWptdjWhiMf
	xt/FpI3gS+yMg/rVrm5tAl9gX4qZ+iwx2a/kbuXpmqZRFLK/TwNwzN+G3EEhCVyGipZk78z71s0
	u/fJa3WKpxmQeArd+pFE+JmjII5jJWNZYcXRwwUMzVTnQ7u3oKuagKTk56+lQsMW1S/pnQ5gN7U
	hN5FA+wdKECUJLzaDWVN4wTjrKV+RmQdXBL/klwB3JP5gikm3TFoBoed7TfeelW22v4U7pGvJM1
	UU/lV44LJ2Y/IrBz02g7Ep43I9u622wcUBdbT1wkeAoZ4Qad5CXXDDK8LwNFSQS1GCnrW4lvzFl
	5Zwm0AaKVYYEORAxBrfkohLpLEFKhRjZ58sZ5/MXOd7g7eltaZd790N60RAWLTgwCDYZd9O2CT4
	crFs6rayTh7DOqahwKInPaRNTf8nI5sFXPga++wyFaiTJ45/jLpur2i/09PU2iLddSO4NKLlwkK
	X60buboyRbxULE0n3txKM+K9Ro56epcqUBM=
X-Received: by 2002:a05:6000:454f:b0:4a4:6f81:ca15 with SMTP id ffacd0b85a97d-4e045b74f20mr9097973f8f.15.1796919151688;
        Thu, 10 Dec 2026 08:12:31 -0800 (PST)
Received: from hp-z640.fritz.box ([165.65.54.149])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be57c3sm13019773f8f.20.2026.12.10.08.12.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:12:31 -0800 (PST)
From: OOHehir <oo.hehir@gmail.com>
To: Hal Feng <hal.feng@starfivetech.com>
Cc: Owen O'Hehir <oo.hehir@gmail.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	linux-rtc@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Emil Renner Berthing <kernel@esmil.dk>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	Conor Dooley <conor@kernel.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	E Shattow <e@freeshell.de>
Subject: Re: [PATCH v3 3/4] MAINTAINERS: Add entry for the StarFive JH7110 RTC driver
Date: Thu, 10 Dec 2026 16:12:28 +0000
Message-ID: <20261210161228.4067042-1-oo.hehir@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <NT0PR01MB11026EF2F797389FDE68F517E6542@NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn>
References: <20261109154501.63762-1-oo.hehir@gmail.com> <20261109154501.63762-4-oo.hehir@gmail.com> <NT0PR01MB11026EF2F797389FDE68F517E6542@NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_081234_188103_6089EF38 
X-CRM114-Status: UNSURE (   7.63  )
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Owen O'Hehir <oo.hehir@gmail.com>

On Thu, Dec 10, 2026 at 10:02:10AM +0000, Hal Feng wrote:
> Thank you for upstreaming the JH7110 RTC driver.
> Could you please also add me as a maintainer? Thanks for your great work.
>
> M:	Hal Feng <hal.feng@starfivetech.com>

Thanks, Hal. I'll add you in v4, with your Reviewed-by on 1/4 and 4/4.

Owen

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
