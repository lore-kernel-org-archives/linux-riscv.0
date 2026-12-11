Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F315606A31D
	for <linux-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 19:20:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G/OXtudm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Fd/dyWDn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2CXMECWj48sZ9fyltLkrPN10Tg9FrRNLjU8/3F/eG7k=; b=G/OXtudmqoC02YLGpRZOW2VuTG
	/xCTa7RC+0OnubTSGLAxo7GuPlAG0DY30b+E6F8OWfNBs+wJ/7sfeZQ1U3MoGs3AVGtVFtASZtAkX
	v7zYBRupntDWYJHPq9s1sbyCUo/YgTE29ww/J0KHGu9TyOzbsDweF1I30Z/j93Mhc2/suuP6kNkRq
	Ek5BZOSZCkPkR+M/DuhqRaF6REBwE9fF3URsIbKs00bPTWiD/cB7LkKpSBVuOdUBeBxtl82kt2Wtt
	n2kvKO+HX0cVtqaBNr5udjdcgjf771y3aYP1St9zHA3+0zoEvsVklxoaCSEbarCalHJzg1mbnkDpE
	E35VJaPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc6AO-00000001mnN-3oO0;
	Fri, 11 Dec 2026 19:20:28 +0000
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc6AL-00000001mlM-3uBw
	for linux-riscv@lists.infradead.org;
	Fri, 11 Dec 2026 19:20:27 +0000
Received: by mail-pf1-x42d.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso633579b3a.1
        for <linux-riscv@lists.infradead.org>; Fri, 11 Dec 2026 11:20:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797016825; x=1797621625; darn=lists.infradead.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uKQQzqXqFSZnKCxECYzOlZecigBJ3Q20BVdk6EqGL3c=;
        b=Fd/dyWDn47umuuemo4blfZOV+NbZZyJQJTYBD03efaejgcKtpQWxo9pFPO/ce0qmpa
         Uub7S5u0toceY3wh9E0Si29unFkz1P1KvKbTkMXHTREn5BT63titTm2Yw4jGJbC5t3Kd
         dAsEzUpUyzmWDz7WBDxMjvRWv1/ELJtTQ4Z3MlWxBSy0mjDiRFYS4a6hgaSC25LQRoWE
         pPjniZLJGKX60jiBfB+n9aUiYxPBmOJ5MAhJn3WFcz3eGuBRYp0901lyURfdC390s4id
         qdVYpUrMdQ/o2gRIvPoxKtGLezxIXIRcfsRyU32SAiySSdHHVnjEtP0j01dRiG+dgfNB
         ZjlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016825; x=1797621625;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uKQQzqXqFSZnKCxECYzOlZecigBJ3Q20BVdk6EqGL3c=;
        b=djQkPCmG5Qkp1pjHe5P3bUf24NCXYz6Gn1xUaWXOzQ722wjj2DgCM5uPX7O1+bbzNU
         Ojln1Hi/bPMdJUoeE1YTwqfLQcBOFkFvhCXcc1VK4thDccvu2LcsWBajA8c9geYcVxtQ
         oaJKqVTUxFB5Kwm3vNkR2UHGxS7MfsVonUjb9IfEZY1CHGIr8DBCp2E/hVUynS30Ic4Q
         /IHjtb2kPmsycTq/pEoy54fZIgknfCYhf42p91P+M1DYYwT7V++yDLgRLGahCuXVdrBo
         6m8qkECQ3NtxUyZyM4gTuuy/PHo87/lCuZpQRD4rwp+vHs3ksvFSVUQEUP9GcGayfiRF
         jktw==
X-Forwarded-Encrypted: i=1; AL+hErG8+aJHD7shgujBYllVaIBYJ4dJ2CXw6WFiU1X+U5Cd4dLl3MBSlsHCtjibKc6NUMSzzXRWB2gWddag1g==@lists.infradead.org
X-Gm-Message-State: AB4q+uF3VGPZ50RDtg0SI3m26P6buSBbVr4vsPgMBCKpY39Xw3Mms9zd
	jEvOf5vMToUDGUKtdPdpEuk9bupbQCCNA0skp6c8pJw5CyS7b+gOgHjsfEC6jacWTq0=
X-Gm-Gg: AZFdTZdGaca0Io/EClp7Sc1OKbT6hQ1+N6Zu+eryrpRZ5Y2D6G2iQgpXQC1HkNq/fzP
	HlZ9gV17ewMLaE/YkL+UsIQyGkVJZSk2CEId5/swdhWgrYeHCRtmmsSXVM0eUhZ70/mhOBapMGX
	CFSKt6woVRjStnCI0Wn+6GWZ9k+27Knx36JUuyh1//EZemXwDETjhwUoj7T3UOehtyDshRpHt+G
	wucbEZS2KWkY6F8+BcENi3rdV1wWcsTkrAtCj6Y4z0rHmJS7RhKPaEvbSDAsqRcASd6NqOX5zpa
	BsewTYUM6anDyktosVuJf8A+1yf6iUir6mVXAoitiY/fVJHDNLhXu4wKZsvgCw8M4VEgH93ivEs
	o7/w43uMCu1AkaKHs41W9e5tWwuBaa53Ctu/MVUKIgLgz7TkEsIF67Gi2NNfhAxA4avI88ZjKxu
	gG/po/RoQOs2kXVG9mel2Eca15xNIYb9jkFGqRhXZzDwcmclSHvTI6GM6mpE8AHeehEqeqv9o32
	syq//21CHdrENWTKl486r2ffxu4USVAPnedWlKejtJvrMtv3vwi4VeJVA6h7lSLWzGFaAgU/ygO
	npI8H0n/IGYiLTszVEAlPRAA+4fRm9kP+FrC5KMqzvLewRk=
X-Received: by 2002:a05:6a00:17a7:b0:8e0:bf84:7187 with SMTP id d2e1a72fcca58-8e93ccaea07mr203397b3a.9.1797016825044;
        Fri, 11 Dec 2026 11:20:25 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d2e1a72fcca58-8e7f1f781bbsm2432774b3a.29.2026.12.11.11.20.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:20:24 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Owen O'Hehir <oo.hehir@gmail.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	linux-rtc@vger.kernel.org
Cc: Rob Herring <robh@kernel.org>,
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
	Hal Feng <hal.feng@starfivetech.com>,
	"ziv.xu" <ziv.xu@starfivetech.com>,
	Conor Dooley <conor@kernel.org>,
	Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	E Shattow <e@freeshell.de>
Subject: Re: [PATCH v3 0/4] rtc: Add StarFive JH7110 RTC support
In-Reply-To: <20261109154501.63762-1-oo.hehir@gmail.com>
References: <20261109154501.63762-1-oo.hehir@gmail.com>
X-Rvlab-Draft: True
Date: Fri, 11 Dec 2026 11:20:24 -0800
Message-ID: <7h4icjmxon.fsf@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_112025_973327_877E0E4A 
X-CRM114-Status: GOOD (  10.20  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 09 Nov 2026, Owen O'Hehir <oo.hehir@gmail.com> wrote:
> The JH7110 has an RTC in its always-on domain that mainline does not
> support. This series adds a binding, a driver, a MAINTAINERS entry and
> the SoC DT node.

[...]

> Known behaviour: the RTC loses about the length of a reboot across a
> warm reboot; the counter appears to stop during reset. After the
> StarFive vendor kernel the first boot found an invalid time.

FWIW, I see the invalid time too on a VisionFive 2 v1.2A after a cold
power-on (hwclock: RTC_RD_TIME: Invalid argument), so it doesn't seem
specific to the vendor kernel having run before.

Otherwise, on top of riscv for-next (v7.4-rc4-26) the RTC probes,
setting it from the system time reads back the same, it advances at
the expected rate over a few seconds, and a wakealarm can be set and
cleared.

Tested-by: Kevin Hilman <khilman@baylibre.com> # VisionFive 2 v1.2A

Kevin

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
