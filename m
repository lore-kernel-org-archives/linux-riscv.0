Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 904EF606A31A
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 23:33:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x4fcegI/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Nlz5jLmI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=N7mhWBUfRoRo6s3qlVg01blkiIZ9UWKOtX49TB7phK0=; b=x4fcegI/jkJMPfk8/LEgj1ERkP
	hfmVwb3hDW+sMKYKN04laSWlxk4RioqgZONDJprJVapDBsCLyLwCsLXYkxX31iw5ewH9P6QhirFjt
	JMfIrxAmH3tL0xGWgfMdU36aa8LvCH+I+KO4dRhF472gG3E+D6RBdynv9vjXlRPqLZn5o8pFaYcW3
	4gGax3eO6iswkcUosS5ZXxMbJNzrqlVNP73ji4lEF2f0vUAknLEaM4DJs7bWg28+Iad6UujZWeXl/
	nGhlm4l5Y+LEnqT80jbum+1Opfkhl1lTuov0pw2QBzCzT2V+TW3bwJKHTu5qRXTY3nFY9Sg8H0/tW
	A8BUGpiA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbndU-0000000Gqry-3Aea;
	Thu, 10 Dec 2026 23:33:16 +0000
Received: from mail-pl1-x62b.google.com ([2607:f8b0:4864:20::62b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbndQ-0000000Gqrc-2flI
	for linux-riscv@lists.infradead.org;
	Thu, 10 Dec 2026 23:33:14 +0000
Received: by mail-pl1-x62b.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso395075ad.0
        for <linux-riscv@lists.infradead.org>; Thu, 10 Dec 2026 15:33:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796945592; x=1797550392; darn=lists.infradead.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TK6FJNaKnDMNq+kHUuJ5XH1e+Y5U2O4Oho45x7m8Qv4=;
        b=Nlz5jLmIs2NDCFM7xLhtMmKGpCcGRAQAjJAm4kZp6fIG7mrP3rhKoSm2vbwJ6fhNU1
         hOHM7pgmlcB74UU/7e+AeHmRHNkGFt4wkK0Sfm7XZr4+9OJm8zzW8JdY8rFPdEBEVVjz
         UUgmVsyuedKzQjDMQcGSe1t2xmxEOwam+6stjZzzfq+s2K1KYWtvtYWbCh9vys4zFvhX
         6e2NoA5ZeF4ziT4UYGVMQGewwBt4P7lF2PXocO6fxUFMpN7RuAG4de/Zx+efSve6fRiU
         aNoT3/9l7/R7U3G+f8d4o3qEurbZ6vLah7U1BuHk7HBu4PNHdhOmYm4xVjNrP4C2zF7e
         Ogzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796945592; x=1797550392;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TK6FJNaKnDMNq+kHUuJ5XH1e+Y5U2O4Oho45x7m8Qv4=;
        b=nC8h/VqGCKXiXFzvOYENsp8YefETuTfFAlftT5847ZmYpR3fdldDSrspmQlf5RPSK4
         5Yz4xZQHsgV+dcGUGmahmpoSGpe5zMikEm6JU14xAIg/75Ore2U+nxeQBm5fIC+UeYJY
         C6XNI2WQoN+Z2F3Q4/gqnRlFw19PImXBpDQMhqsK2FN0JRUbowZEsM8aMzkxzY+LPk02
         skIukG6fJX6P5xPCHGvlaPgaBYGUGLljxntAj9PteKBWoBuSMWJRa3n39lQwL06z6FEN
         mUTo9enLKlnZZWL21+R34efdUbKqf6qjCUiopG+8aA65heLtspADX0dFKCHBrVvVVi0G
         Oa9A==
X-Forwarded-Encrypted: i=1; AL+hErGez3vswVrVGqFAYwzZr0JmTxZm7zeqYfpJz+CWvlq9mirLoFzMWT1ETHXGmQUVxPlhaiiNNXuMQgcWZQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uF1JBUsw2jq9kEGIfi2vcpU2Z82u6pb8bxNxfwXyM3N5kKIe3+T
	bNLYH2yqeXrXBCLS+bj1XRSDB537NwzZJniEVQ6mPGAPvEycU9P0L0f2VSCCKsBw3CE=
X-Gm-Gg: AZFdTZe0ddErIuDoMrIiz2SBldTQJviJu9cVWKzz86T8Y/AJn8wCr/fMpqorU2RsevW
	kCn8c1PZ0odDa//yrudLyrigXGg6O3QxZavw8imZRNVoz7UG+lhiFQTjDPhE75kOVM7umcCal9P
	8EgANiYTlr8xpp/P1lacO1Cw9HnFk3U264fZyMHAoVD8OdMaoJivPG4Rx94mjsvwAGZNeidp1V+
	AQNFLC4l1MiwAGMGoEKYVNGtCmbK3ywSJws/fI0E/9+mJarh4MI+cAu8uTkbdcPm9+/ET5fHFDQ
	8JQAb3zExnz/kNoOI22ZoQthjzk0KSb+Y2LRURsW6Qr8o1nw//DITjuKO8tAxFJHbLKyX8JjuM6
	jOOLtfbSRglgyL33ZV/UXWXf39GjybJa9anyU3UQa0LQZFiH2hcLhCz6fsOa16GyidKhJuPNPGY
	6DqzMrstKs8E5WEYjzoZukkEnxnVr1ACLg4G056yrHNopeKnMLQ/4qU9hLC7dwgbyeCivbOt0sh
	L00inJm6D4MDn7qgA4eTwZJDjEmpEhqgteCuJFHLj4PSQeBhJ5iUagVhvJslbfrmKnWqokxDrL5
	a2a0tI2nD5J69YBIQvRl9rL7sw==
X-Received: by 2002:a17:903:3504:b0:2e9:95b9:4bcb with SMTP id d9443c01a7336-2f47d36a88dmr4079415ad.14.1796945591773;
        Thu, 10 Dec 2026 15:33:11 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f47d9b8413sm2766425ad.75.2026.12.10.15.33.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:33:10 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Yixun Lan <dlan@kernel.org>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Avri Altman <avri.altman@sandisk.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Bean Huo <beanhuo@micron.com>,
	Stanley Jhu <stanleyjhu@google.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>
Cc: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
	Aurelien Jarno <aurelien@aurel32.net>,
	Jennifer Berringer <jberring@redhat.com>,
	Trevor Gamblin <tgamblin@baylibre.com>,
	linux-scsi@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yixun Lan <dlan@kernel.org>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v11 0/2] Add UFS Host driver support for SpacemiT K3 SoC
In-Reply-To: <20261210-08-k3-ufs-support-v11-0-de2596340591@kernel.org>
References: <20261210-08-k3-ufs-support-v11-0-de2596340591@kernel.org>
X-Rvlab-Draft: True
Date: Thu, 10 Dec 2026 15:33:10 -0800
Message-ID: <7hecbon22x.fsf@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_153312_676879_A23D18C8 
X-CRM114-Status: UNSURE (   6.28  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Yixun Lan <dlan@kernel.org> writes:

[...]

> The DTS patch has been set in this series [2], Please grab and apply
> if want to test.

[...]

> Link: https://patch.msgid.link/20261203-08-k3-ufs-add-dts-v6-1-8e0fe7290c6c@kernel.org [2]

Tested this series with the v6 DTS patch [2] on a K3 Pico-ITX: the
controller probes, the link comes up at HS-Gear 3 x2, and reads work
fine (~550 MiB/s).

Tested-by: Kevin Hilman <khilman@baylibre.com>

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
