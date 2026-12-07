Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89C84606A321
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 06:33:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PBbGVjmE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vorjNaWh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=X6lyFVcjZfsB+fhbuvkeUpuVVR0KKJkgU2uDPYSqwwk=; b=PBbGVjmERCjsEvGwLbag4dTrTs
	ui5sQyy7K5IALTbZWkLov+JCDJmJO3YhT6GlYEL+VyYr1EOPN/xANyg9Rqpy/W6qMiAfdREDuay3O
	jr4p85bTOR8UI6Nm1dAfQmcz1JwdxFRbnRqRF2ToejrF6c4OBJ9DaRUvI4fbT+PE0GX9EjJponBlU
	Uq3zXs5Tnmm4rVUdYxbD3jzrJQ2xJyMvvFcoFCbdNtYHPZEBn4qfzlHVUQJWEaQkq2AiiK64rAvkq
	eC3wOVq21rjC8IPZM1E1SKXt0WbigyEXfXthTIgOjSb8FAIGlEdAxynqkgwoVb2wujB+UhneOJkyQ
	wDpo5HoQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaSHU-00000004iLm-2OZd;
	Mon, 07 Dec 2026 06:33:00 +0000
Received: from mail-dy2-x09.google.com ([2607:f8b0:4864:36::9])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaSHR-00000004iKt-1eEi
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 06:32:59 +0000
Received: by mail-dy2-x09.google.com with SMTP id 5a478bee46e88-38741546de9so1297659eec.0
        for <linux-riscv@lists.infradead.org>; Sun, 06 Dec 2026 22:32:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796625177; x=1797229977; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JPGEdE81ZCBDL0zL3+IIo/7LniyxjL57oEZMoKUNtAw=;
        b=vorjNaWhTYCDyGi8QXRsTzE+p9/Lofo5L/87bcpc+al/fOU/ZUoSd8lASjpTBVOKvM
         pj/6pXm2fo+hoYmnBXpVBmfKHTbb1H67g3hSAfKKwW9149CWph5Cg9C4vWYJNfjzJRRB
         R9BnWpIT2YPDl+dUNk7ZpHjWcejuOAgRTAfT0nOlChe4t/JyWWI8rh3D9v06lhH0SYZk
         dFQ9ABvy9JJvP6x5awWbT1fqsQ/r0Q5uriKssTCqCmi7NJ/Ys3Jw8S5peRQBEDQwUIXk
         VTmNWXO45Oq98+iV7oALIetlpwk1HxJWbEMp/OgaihfpyKVGOXjONfUg81fZU6PIaJ1U
         I6dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796625177; x=1797229977;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JPGEdE81ZCBDL0zL3+IIo/7LniyxjL57oEZMoKUNtAw=;
        b=V8MCtY+bCHgQIRrWfkrRpwYzq+IuHWgNbIcL6PB9BL8ccE++saevW34kRiEKmxL+bB
         5tzptJqYs7RG4eP//apgTThvF4WCjKdd4mrUj8shfR+ckZnt4bXuu5xe/6cKyhiA/oyK
         2h5fwWUou/Wvq+/+60ViIM8bXtBIsfvHQPLLYl9G9rWdcd1/RNz6JeKqt30qWPDYg7oB
         yGkE08uRUkePTlEnSiTObwPWWxSVNgw4BYalR3P3XF1Cx03xSJKfwHT4pM/gDI+9SqpI
         teff6VdI3Wkvy2LRuCLWqdY9y/oRP64DRqicjApl1Kxj+3Zcx0cnczqFOgHIKn4YAYx8
         0RqA==
X-Forwarded-Encrypted: i=1; AL+hErEGFCmLOpAbuIvfxlVq1QGrZhAsXY42WODLhNVnBMJMWcPyXWG6ekyAAaclKYiqRfzT9wz+VjFwgBFMEw==@lists.infradead.org
X-Gm-Message-State: AB4q+uFQdG1dNXt6Y/bmGfLoR//eUJCwOB38stUolL8mfjDTVBdCiXH/
	LbUDqp3ZXRsbz6CAzH8/I3btfIGPeeWKFEx+iKsRAbuMBmetvlfVPx62l9/H4+BWncElUQ==
X-Gm-Gg: AZFdTZerERl1g9R0I0eSO0iZy6XHOSI4U76djTj2U/aDB3i2jtv7pYNmRbbqmW2LDja
	YOhVYDv+lKMgIbxah+q5Rwk1fs9iFoE9g4UE/6m16d6z5ur3/cSoBSmB4PItfIawft7XjHoeXZC
	9HHgpGXvBx2uqDTuSDQRRnGBZyDqpAn62fgqI2itzyeBu6BxQXrpmb5VcfFB8RVWActOjsUMMGW
	hqrPcy2R4ITNIbPDzwqMSaRtQM3MjfX+O/D6z9xcfriGL6Glk1q4MpA5AFQmj6sbehg48SA1ca2
	yyDjx0F4sFvtuRoNjl1IBRzfYKVxQWxkKF0UhbOatn8ThMG/gMP7eYuBpIBAwHyW9PSC+/aiyyl
	5/+HQEPdcCXsH4cK8bhzar01JTVX6TkYoUW7lvonbhLABrE3D6A7vwYKQMgQBXyXAUhcx2++W63
	Fwnw5VKju0RFvw8Tu/Zwp3dhDuCrKgXvqJQnUmxYP3k+bfV2twuUzqUzJX/QCJq+kKOLCq/A8ua
	nrRVhlcJSw/q6FsupGg/suaEbPm+iKKBKM+zOXJcftsZeibblmApQ88BSAro9zu1zrD2+roVAaT
	5ca4bNf7SQeNw7R4ozBjIfFong5ergPqDhGc80+/5PQmQmUsNKpLT39QGYhtsefI9sbRxy4xkUt
	MTZkc+aU=
X-Received: by 2002:a05:693c:20c9:10b0:386:b26b:d67a with SMTP id 5a478bee46e88-38756aa4c35mr7803622eec.12.1796625176557;
        Sun, 06 Dec 2026 22:32:56 -0800 (PST)
Received: from zihui.lxd ([137.132.218.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm44114411eec.0.2026.12.06.22.32.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 22:32:56 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Anup Patel <anup@brainfault.org>
Cc: Atish Patra <atish.patra@linux.dev>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Andrew Jones <andrew.jones@linux.dev>,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-riscv@lists.infradead.org
Subject: Re: [PATCH] RISC-V: KVM: Do not emulate CSR accesses from VU-mode as VS-mode
Date: Mon,  7 Dec 2026 06:32:51 +0000
Message-ID: <20261207063252.3600695-1-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201035408.3734383-1-youzih27@gmail.com>
References: <20261201035408.3734383-1-youzih27@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_223257_454221_64F2D16E 
X-CRM114-Status: UNSURE (   5.24  )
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

One correction to the changelog. KVM emulates these accesses on the
software IMSIC file, so the effect described in the first bullet
depends on how the guest's IMSIC is backed. It should read:

 - sireg and stopei. sireg reads or writes whichever register the guest
   kernel last selected in siselect: an iprio register in every
   configuration, an IMSIC register when the guest's IMSIC is emulated
   in software. In the latter case, "csrrw x0, stopei, x0" in guest user
   mode also claims and drops the top pending guest external interrupt.

The code change stays the same. I can send a v2 with this wording if
that is easier for you.

Thanks,
Zihui

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
