Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F026B606A33B
	for <linux-riscv@archiver.kernel.org>; Mon, 14 Dec 2026 02:10:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a277re+K;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zd5uNbkF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=J6uTzaKL7OGz3oRIWz22jhMwIJNpIIe8tHYDvyfKT0c=; b=a277re+KHYtnKAcicHuvxXkRHv
	EUcLHZE2JgRmMumnmvxOfDuwUFOe+tUtS5ZUtU6YX9SaVZWO2yx8aYUPxcCGgD5vaZm9kf00d8TK3
	OhlDTX9gRcjmy+7KjoEslRSOqtkH05AKb0+lAKXWJmw4Ig4d8F8Y5AqgIofS9g9L2faGzaOQJzOi7
	QiSFhJ6BMHNJm6m7JkrzueNMfb9ZwrwVnP1OgGwyJ224mbzVW1YolVxgLky/8tTgbtR/TzgQBSA7l
	2Oh2n1kfL5NygIt5Ih1wNmD5qKDtWKHY8RVcclfHPA0obLdyaH/L3hwc7w2ghJ3hatzrytSM9QtgT
	4+7be0TQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvVz-00000005z9M-0ifD;
	Mon, 14 Dec 2026 02:10:11 +0000
Received: from mail-oi1-x230.google.com ([2607:f8b0:4864:20::230])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvVv-00000005z71-3n5y
	for linux-riscv@lists.infradead.org;
	Mon, 14 Dec 2026 02:10:09 +0000
Received: by mail-oi1-x230.google.com with SMTP id 5614622812f47-57728d87699so1015476b6e.2
        for <linux-riscv@lists.infradead.org>; Sun, 13 Dec 2026 18:10:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214206; x=1797819006; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=30GGpVv8VO1vCEaHghu1H7tLa4Dp/UyHA0qLJNwEE/U=;
        b=Zd5uNbkF+20625IKZJgBx1GrALxviiWL0qstA6zOYXgjYqjPPGv0j2prVOzYfiUIch
         nFjiKdV67O6pifkotX75SyhGSb0Sm5NN3QWjupXRxxgz87sXlCs/Wk0rAi9ynMAc69+G
         g6EW/Ko7Y5/u0lNYaastDsx2s5LdeYo3T1+LR+MLf/qsVPat+ykzLJlQz8uvPEr5PWLK
         jhYceUYnMYpg0ViT5c04NbHRjxsENFA6U4lAalY8WZteI8GH0mOfTHn4HDnJX9P6DOw7
         Jd3Q59p1MeyiE80Qp9a4fq4E6Ocb1Jochpmtm5qcriD5F/ye5VBEJohgrDRtOWbOGnqO
         CC0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214206; x=1797819006;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=30GGpVv8VO1vCEaHghu1H7tLa4Dp/UyHA0qLJNwEE/U=;
        b=15aDw9Sfmea5VwMkxvyt9OiglqFoV0PC62AGPmXBPzTqQSLwyz0eSKFgbLwjyBXoVu
         gSXWj2G4zdJpUajIKS9BiUpYjmjWiKWlwE+n4qaQgSaRTlxjdsVAnhp5kSs02LsAtQeZ
         YOSsUwjORFaxaZRUOwmXqCcRpKTjCWTzLNxD9ozoK5cnTarN4yc9DKFiU5n/BAHUHMkU
         CFIYM4EEpHqPs/2POKJXc8aJfxtiK0CQhUMAMFMWLJ1n2pLGzc/71P3Fjon3tsIMWRup
         WTSMofFPVv4rm6IuryRtlQVMppKPxSckIooHzl01zdi7ZP/9XVeEmkhBiPHFcytQOobS
         AgaA==
X-Forwarded-Encrypted: i=1; AL+hErFlhwK7gmJVsPucT3li0PThKJRG8WiWVxexbRlHEKvnuF+ByXEbeZNPcwqgeoN1WZaH/D7iMvGee/ut/Q==@lists.infradead.org
X-Gm-Message-State: APuU4Z8bMw1KYjY71z6b5+B0/gx+XN4JeXDycEz59ZLhB4wP/o+6LznP
	XV6xhbM6r+v0PLAAM1zyY9PkIF0yLs06lQXrDo97U8sfaBydWiWtOoyq
X-Gm-Gg: AZFdTZcDSId5359WdA2usb3FEh0yugtwiVvrOuygiAK3kb9f+t68ddQCoDYG+X1SJgC
	im4xVj+OC7Qy0NRlGVUwdSRD9zevIqlVG0Kj2YB9Mn0+GorXifWQkZVJYgMWRseFswCqUrN6be3
	Kcs56ztVq46cWnniwvwbLQjRriu6+Q/Q5irRu5l0oiUi3lINWEUZ80HZuv3h1K7OAyp1p97Cqq6
	+xMOJUyFX69VtyHns/0N5rArmgX8APUhI6EzvuDkKWYnBqj+Bto1cVjFZpIFCotVbVslQzwAtJN
	x868vpbCLVm1abs7xKG236Kz1M7bDxD7w0Llj6XhUr/cqlmVqsiZjbVe1kjCQHgdpPONcTz+XW2
	jT0R2SGtTeYvmXQgsxKlb1X8WlONvrVKkb3QMfQYHPJ3Ha6K95PPPCmHYJzCO1M3nedfdCyhkWN
	7Er/DgeT1C6v/4bGvw8c5z2x/nKbGpYGZI/0HKppLkySWBqGYuKFXRHk27i+vnzGQ3gKvWA9nxv
	cEI++889nO3gtP4l843YmDlac7113sDLvqb5i1cXsFA4m47lxbhQ6pzuPa/R/OFbijq1j0cVbJA
	YyKQmWzytx562iJr3sxldxvUakI4EYFUPIFaIZTQ7not4XvnSQSORBRHEpQL4IFQEhTpAZmmqt4
	7FyOF6DOaW4/QOXiwhPGS8yKRz0WlZA==
X-Received: by 2002:a05:6808:1b2b:b0:4d6:90f3:74ad with SMTP id 5614622812f47-57fedc7c8c7mr6556218b6e.45.1797214206649;
        Sun, 13 Dec 2026 18:10:06 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe71b0e78sm4541245b6e.11.2026.12.13.18.10.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:10:06 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: gaohan@iscas.ac.cn
Subject: Re: [PATCH v4 00/13] riscv: add initial Zhihe A210 support using SCMI clocks and resets
Date: Sun, 13 Dec 2026 21:10:02 -0500
Message-ID: <20261214021002.2367357-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261121-a210-scmi-v4-0-4a795a0a9fc9@iscas.ac.cn>
References: <20261121-a210-scmi-v4-0-4a795a0a9fc9@iscas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_181007_951514_3341B5EC 
X-CRM114-Status: UNSURE (   5.10  )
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
Cc: Drew Fustini <fustini@kernel.org>, Yao Zi <me@ziyao.cc>, Paul Walmsley <paul.walmsley@sifive.com>, Jiaxun Yang <jiaxun.yang@flygoat.com>, Conor Dooley <conor.dooley@microchip.com>, linux-riscv@lists.infradead.org, Jiri Slaby <jirislaby@kernel.org>, Inochi Amaoto <inochiama@gmail.com>, Rob Herring <robh@kernel.org>, Alexandre Ghiti <alex@ghiti.fr>, Anup Patel <anup@brainfault.org>, Radu Rendec <radu@rendec.net>, Zhiguo Zhu <zhiguo.zhu@linux.alibaba.com>, linux-serial@vger.kernel.org, devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, Albert Ou <aou@eecs.berkeley.edu>, Han Gao <rabenda.cn@gmail.com>, Daniel Lezcano <daniel.lezcano@kernel.org>, Michal Simek <michal.simek@amd.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-kernel@vger.kernel.org, Samuel Holland <samuel.holland@sifive.com>, Palmer Dabbelt <palmer@dabbelt.com>, Thomas Gleixner <tglx@kernel.org>, Vivian Wang <wangruikang@iscas.ac.cn>, Paul Walmsley <pjw@kernel.org>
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

Applied to for-next branch, thanks.

[02/13] dt-bindings: mailbox: add Zhihe A210 AP to E902 mailbox
      commit: 093fbea62bbc
[03/13] mailbox: add Zhihe A210 AP to E902 mailbox driver
      commit: b4cfbb827ad9

Best regards,
Jassi

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
