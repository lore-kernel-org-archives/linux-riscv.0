Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DBC0606A685
	for <linux-riscv@archiver.kernel.org>; Tue, 29 Dec 2026 23:36:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=URoPAFwz;
	dkim=permerror header.d=gmail.com header.i=@gmail.com header.a=rsa-sha1 header.s=20260707 header.b=yF8sV2Hn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=JMPcJWjpf5xNR8yLwyHakbubjpkdILVe8udmdVRukWY=; b=URoPAFwzDocrmsiGa4Zktrie6M
	8hgo5y0yVRySSQDVwukBKYhoWYPY3qdDzP2gIkSO7IwfHGkx1Rr7V9rq2m24ZvEXN6Ed/es1QtCsf
	sWUdi9RroznOV22qx6CLSLo2XVJEyHYmZmReUrnR1BHLU0tAlNLYCoU2uXJsgxmQvI7UNVUdvo5D+
	Av3eXlHBt9fUTfIHxDpdkfbEgZfDR32pbS5x8UJnkYnOCWaS6EzTZLz3bcAlHMN74F3OsMirRLL6z
	BmCGK8dzXnfNTs/PTa+YlCQ6iDXPSWQ95IeiieAI4JWBiz8sANqNhoynXxelfBjxDn97JyCKOb0OB
	Qkk1LEww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xigjI-00000004mM8-1zwU;
	Tue, 29 Dec 2026 23:35:44 +0000
Received: from mail-lf1-x12e.google.com ([2a00:1450:4864:20::12e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xebVN-00000003FbG-0ulV
	for linux-riscv@lists.infradead.org;
	Fri, 18 Dec 2026 17:12:30 +0000
Received: by mail-lf1-x12e.google.com with SMTP id 2adb3069b0e04-5c565de2a18so1392017e87.1
        for <linux-riscv@lists.infradead.org>; Fri, 18 Dec 2026 09:12:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797613945; cv=none;
        d=google.com; s=arc-20260327;
        b=CdnMLZ4hwc+9y5U6Yak1PLrqrRbmLzjuK4t9Ts4LC1stNk46hKzyo9ImhId7wexpDe
         3FBvyjn5Cu3X5KLCSGaeEJA58O4EI6OBbm82Lywgt2+cWbrZePVzYpzta9krg1EjR0CG
         tr8iAZNp7eAfRd6Zoc/wwppGtiFzlczLRYXTCY1utMesLuKW+shKFDIiAUolJf2dZSY4
         vILLRsJtur3cTJ+3V3fpjHmnF8ZoxRV/Lp2ImIXX21P6pqVlL2d53g1/d6iQCrbbr3X2
         7KLAabRSXtB8FrJ/iIuJG9CStF/QLxoXnopZlKRxST2XJ/7a5VjOa7mH7ZVhPPB85zzS
         I72g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=vMX740IWMERwmQ1prcB/0V8JdsQdAUFnPvqZu3QZ0gc=;
        fh=q5FPq8u2WryittoQFlunqQMWQ2TI/fITM5YYxEz/Yvo=;
        b=dYyPxsLwx3yWLq//yuJb+hnTdKsFBpe4qE0BbgYRjzedGFFOeEUjArIxHpV14vxspB
         UJHChVKKRjCC8GO/ZXhhQSyCOx6zHqtckUEtJakrMxn54k6QFo+VH1rtTyv+zoDKJ0Ck
         rMDPEfY+0svRh0tM71SrJ0abjInoj78VQWhZrJILcmC1/87XNENQbOXIhY3rID9vobn0
         a3DCzEbtTqmcKzhsHisq9fJB023H8GvovtbyYix1NWbsHwFpB8iZClRnskxNrztZ0hgm
         NAiKVMfAPHWBDNpNqS6LA4W6z1bOMpxDEbY+yR/bdMunjHKijKPvM7JP/cP6cB371pPt
         8LRw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797613945; x=1798218745; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vMX740IWMERwmQ1prcB/0V8JdsQdAUFnPvqZu3QZ0gc=;
        b=yF8sV2HneGBwPplzHa3i4VYhPt343FezKdhNWkkvsZDvC/0wSO3XwMuNIsSR/zxffW
         Br0CZ04FKwH7xb5NM0O8hUoT19FnOFGEJT3Y1PhT2aNWai/x9CwQf1MHn1mdNTwPnlVk
         MjesgHGDYaggva12sXqoSwwdRQ3lbzvjzj4nPUiW/wJLTgchUsOGl+RSJhi6W6bOZ7o2
         0t4TD9mZfyhAvAIjVRGsTX5Xmetb072gN8ccDZBUbV+muCEu/vIS6OfhWpNsBFUcVH9z
         CAxljjKvrvygJosuqtEr+K4+53OeFiqAHMaH8H4rUMQ1aNk0J3+F3xrfNlvJZW8lltTe
         nmaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613945; x=1798218745;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vMX740IWMERwmQ1prcB/0V8JdsQdAUFnPvqZu3QZ0gc=;
        b=rSCRgtn8C51ShOjYnEiTDGUZO6+kt3pysmJ7HAx/9ApwNLpauj3nbyA62QiXadBROk
         QkzehhANIls8lQaU/ulA5k9lRPFzNlF6Na4Ovwa4xOR8NticFYFD8Xid6ssuehWOB0HL
         T4vI8KQKz6HdBIK03KndlmOhxQBIar+Ix1/62acffhjLiUdYplNvpjaxf1axFpY7v8mE
         tLp/MYjoOB4a/wmUClBPj7TNSmef5SIWUhl43BxUKmKsY++fUSt6Cz3z5mF5fktiTArJ
         4wD1gBUNfpPir/oU5TluyGQmDh2O86ScZ/fWu7lqq0KEIroXJBzS0/WQVk0TmrQ88LmC
         sRnQ==
X-Forwarded-Encrypted: i=1; AL+hErHinMlJaLvsOTOhuRtC9Yx+ylPqXmRAHvbT8RO7zmYDxqOoPcb2wBxlvxaZy6ShYE551xwud6krVldDkg==@lists.infradead.org
X-Gm-Message-State: AB4q+uEQR05nuX/paReQuF+HVDKV1dEYx+2lESx/rjVIkGHD0uxU7td1
	2tsROL3UFJliACsw8ZXIkrqvScUZCpXCWYBGrDI+KPwUH8SYH12eRXLuQuZBl0JtTVVPJQBf69l
	ph9cJoz9rCPkIjHsPKd1TqhlhsH+Y0+8=
X-Gm-Gg: AZFdTZdUUEG/AEZbi1Tssakd//fTQp5t/+fUzomL96q8pI9ClbEs8NNuA4ZXpWGl9Ut
	qKFZ2xM/fvUOhq76BOWadANvDaNmEfKET+bMIwUSLiJja69/b4dkaCHQJwp/6pudmwBjNeoRcwK
	SI7p5hKD6r7jdKbCm/UNdhGPkXtuP7P6wCnqAOxd3gbSmKyG/Nmq/kUlbmX9/WF9ykSXCYaHCoY
	OHnWXVuGqJhJFGysyzay+JmC15hApYDik2IkZztrCW4dqP6ER43yFEgec/YQjHsgCvWok+ZQDYv
	Wt1oQnBRG8SMa2uPBqmuE/JwjJbaWsrvE2bMUaAUW4+bhgjQGcJIx9v3DsmaMhyM/ccGR+XYtmR
	r6EMY/nUiAuyX4pxoxbOa6eSLoWFzDeFfPT6ml8YHHAgIvLivdcPbic3kEgG5o6wGGbDcKYxxxd
	yA3v+vBV0o23jhuPKXWIbjjKp6Szu70fVF
X-Received: by 2002:a05:6512:ba1:b0:5c3:8fd0:4b08 with SMTP id
 2adb3069b0e04-5c55ad8cfb2mr1523714e87.53.1797613944456; Fri, 18 Dec 2026
 09:12:24 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 18 Dec 2026 09:12:23 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: pengshun2007@gmail.com
Date: Fri, 18 Dec 2026 09:12:23 -0800
X-Gm-Features: Aa3M54ryvfS2ZUvmydNns-r_6YbSAOKuxxcFAhszYWt_g1Bm1TDg6Fdq-_7nhxc
Message-ID: <CAAYdFTec8kG5MPD_MsJbkQECGLb8Pc8HqJXptNT3g1jHCMxi_g@mail.gmail.com>
Subject: Re: [PATCH can-next v2 0/4] Add support for the SpacemiT K1 CAN0 controller
To: Liu Changjie <liucj1228@outlook.com>
Cc: mkl@pengutronix.de, mailhol@kernel.org, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, linux-can@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	spacemit@lists.linux.dev, linux-riscv@lists.infradead.org, dlan@kernel.org, 
	frederic.mahe@cirad.fr
X-Bad-Reply: 'Re:' in Subject but no References or In-Reply-To headers
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_091229_274077_2678EF14 
X-CRM114-Status: UNSURE (   6.37  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
X-Mailman-Approved-At: Tue, 29 Dec 2026 15:35:42 -0800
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
X-Spam-Status: No, score=-1.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Changjie,

Thanks for the K1 series! I tried the FlexCAN driver from Marc's
flexcan-spacemit branch (3e4f6134a287) on a K3 BS01DCMA. It built
unchanged against the vendor 6.18.3 kernel. All five AP controllers
passed internal loopback tests with Classical CAN and CAN FD, with
and without BRS. I don't have access to an external bus.

I've drafted the K3 binding and DTS patches using spacemit,k1-flexcan
as a fallback. Is anyone else working on this? I'd like to send the
patches once I finish testing.

One thing I couldn't find in the K3 manual is what INT1 does. It lists
both INT0 and INT1 for each controller, but the BSP only uses INT0.
Do you know which events go to INT1, or where that's documented?

Thanks,
Peng Shun

I used Codex to help with testing and patch preparation.

K1 series:
https://lore.kernel.org/r/CH5PR19MB997156F41FAD95AC9CE2D38588AC4C2@CH5PR19MB997156.namprd19.prod.outlook.com

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
