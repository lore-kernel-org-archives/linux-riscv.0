Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18A0A606A32F
	for <linux-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 09:05:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R7Kjv8UX;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z3KwHFPK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fgh0wc4GeRYLMyKLn+y3JSy6qaZmeMGEIomUSPJYHXA=; b=R7Kjv8UXg2j14BbiE1ZLEjcNmn
	ZR188U4TG73McEi6u13ryXRNmErA99U+MoHs9mnXOyR0h4xJiivTMWrs3PEqZxSSkMKavoXfgfymS
	g5j6zO9IMdznxsVENg3rAogw+m0DMM0KjlahlG7iI1LuUWTIQmo+u9SePETKZmi4nthznOE6Vzdqr
	4C5jb+6A5Jf3jOiYX1zMoBPKftautrQ14O6oHSVvtXlCCxdVtdHEpOr9udXenvBmA/HvaRJEI2nZj
	aZ9vmtQ0Su4gg0LHVmOJQvQZMVC1aJAS2fx8PBzj+K02EpH4Brkbh7w65VLSVl2kD75z/j/etvcL7
	VAzHOOtA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTtP-00000001iuk-1ZVK;
	Fri, 18 Dec 2026 09:04:47 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTtJ-00000001itG-21oZ
	for linux-riscv@lists.infradead.org;
	Fri, 18 Dec 2026 09:04:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797584679;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vZSFwL7YvkwZ3LXPWZb2v3igsOj+ZI1jVKysEWvAiwA=;
	b=Z3KwHFPKaVE6qTIntHPHJd/Dsko4OOxm2Hr5w4Winy8Dy9ptN1S1W80cYsDOVl723r8Om8
	epZ+znd+ra2f9kfVRf1gLWTMKQ7IrXNgrM1aYQ5Nx7Uynu21LtGuV4J3f7+Ma/g8+OTTZI
	f/7rD6s5rP4odmkEr9BdfVkQvLHHCHs=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-210-pgQkzwdXO7S-yD081K9HfQ-1; Fri, 18 Dec 2026 09:03:08 +0000
X-MC-Unique: pgQkzwdXO7S-yD081K9HfQ-1
X-Mimecast-MFC-AGG-ID: pgQkzwdXO7S-yD081K9HfQ_1797584587
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-49337a224a8so986781f8f.3
        for <linux-riscv@lists.infradead.org>; Fri, 18 Dec 2026 01:03:08 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584587; x=1798189387;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vZSFwL7YvkwZ3LXPWZb2v3igsOj+ZI1jVKysEWvAiwA=;
        b=PE/pJN2L/pZw28SKB2gfTPQzRGHMzh7rokPdxzr4B0ccubDTdXFrADWRKb796yTd7o
         QLq43PnqJlUfHQYt/AKmpm0g/iPtt3jb8FR4n7Uf4tnFpMTIqF1R7npGvgFECfel+NuX
         cR5RwVrknNvG58oU+qGlPePbd5ldSvkoCYccrLasN0mjg59oChvYmJKJli4RqZTA5Urr
         FjJ/uTJETCdov9E4DzdcjZt42F6a8oQGcTAip4R77JZ1EaH4eKxx7BTFIx6cWF7Fatfp
         RNP7Zc5o7OGsalk68QFpS+gkQ3vY+8Fq74ZFUoz179U7FhVTLcWtPmrNq0qak5iaUpWb
         aOiA==
X-Forwarded-Encrypted: i=1; AL+hErHjowLsPTpWkahEgK3qG/JH+qWOesTUP82yVvjCCJ1THbCmQtcDx+Wckal5SauaRfoNESGSgndBxOGH7Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uEKDD1PCULfDh9FSerEN2sVEfn1iLofglOhw3p82YyBGoTZyHWo
	6gWZyP94K0FP77/AG8CJJk7kDL5R8uUz+ETMN4zWs8uX3LC9L1Wor8Y4A5cJ5ux6wgQPO82W7ZY
	CQT+GeF0Zkr60IdOupYFSzSEUIsweHhY9lxkXd0CYpvpJudPFH8KtxUwDTsxueOV1+E4YKg==
X-Gm-Gg: AZFdTZct/GskCFVJ5wZ2TQKspnAQ62eDRb4HpgeEjdaOo4iRZQukhqkGLUTdScsbl+I
	TzmWkA2IQJo907s0CvlET8LctdCueRY/hoP1M+VYSTLbwE1Y2pkYo75DLmJmVyMSlZejZlo2xEv
	amw6lSd8Q2aYU8xpAbLzRRHAyr0ML5zifivA1Fo4un01sylyCmlIAYWxDZrGZyR3OwGnvKJSDnR
	RGhd58+u2GDXKNYsA5DCf1lT5NHHd29JPQkSzXNd5lvs5TzWBvcX3VYEi3S2x0q5wifoV/qdE1t
	1rct4Uv80dKNmn8YxXbPEhQWggM+U7uJcHsxe/2nhDxR/OX96AT6NdE+PO6jFrg123yADw4gr7y
	vL7nxviEnRHNxjO7QvXap4lDIZ44KrAQ8lwgggwYY2BcPUyvM8UmYAI5cTNPRgGmOYws++fo0Df
	1336R1dh5JU5xi1UIDmeB9uHM0lTxVPe4bB0/6U3C3F3cNOiYlM4jNhmBb+/gcmCeU+m02woHtN
	dfKaW8KvMYiKAMp3A2zbbFn4TUiLZf9WFUXZR3iQaIAAkkT2SyH2fWPJPbksDhq/Q==
X-Received: by 2002:a05:6000:2508:b0:4b3:e605:15d6 with SMTP id ffacd0b85a97d-4ed7201c65fmr2016802f8f.55.1797584587039;
        Fri, 18 Dec 2026 01:03:07 -0800 (PST)
X-Received: by 2002:a05:6000:2508:b0:4b3:e605:15d6 with SMTP id ffacd0b85a97d-4ed7201c65fmr2016735f8f.55.1797584586570;
        Fri, 18 Dec 2026 01:03:06 -0800 (PST)
Received: from [192.168.1.99] ([67.218.232.10])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89f134sm19571686f8f.19.2026.12.18.01.03.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:03:06 -0800 (PST)
Message-ID: <54541b31-6364-4b6c-9489-3f191196e1b6@redhat.com>
Date: Fri, 18 Dec 2026 10:03:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 0/3] Add polling temperature monitoring for SpacemiT
 K3
To: Jiayu Du <duge1256@gmail.com>
References: <20261204142313.137015-1-duge1256@gmail.com>
 <b34e7630-412b-4242-8f85-ca32b3074157@redhat.com>
 <bsbtm5afdsu7wkt2dfdqk5fzpftxb5e4wqiuy5q7k734vxrp24@dyqjwlpwjur3>
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <bsbtm5afdsu7wkt2dfdqk5fzpftxb5e4wqiuy5q7k734vxrp24@dyqjwlpwjur3>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Cm8owWnEyvWR3Nqsf29JUrsF3BMThu-Oo0Sq4OwghFc_1797584587
X-Mimecast-Originator: redhat.com
Content-Language: en-GB
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_010441_617982_3E3651F7 
X-CRM114-Status: UNSURE (   9.21  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Cc: rafael@kernel.org, me@ziyao.cc, linux-riscv@lists.infradead.org, robh@kernel.org, alex@ghiti.fr, dlan@kernel.org, rui.zhang@intel.com, devicetree@vger.kernel.org, conor+dt@kernel.org, aou@eecs.berkeley.edu, srini@kernel.org, linux-pm@vger.kernel.org, aurelien@aurel32.net, daniel.lezcano@kernel.org, spacemit@lists.linux.dev, krzk+dt@kernel.org, linux-kernel@vger.kernel.org, shuwei.wu@mailbox.org, palmer@dabbelt.com, troy.mitchell@linux.spacemit.com, p.zabel@pengutronix.de, pjw@kernel.org, lukasz.luba@arm.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-6.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jiayu,

On 16/12/26 17:59, Jiayu Du wrote:
> SpacemiT confirmed that setting CFG bit 25 enables auto-zero
> calibration. With bit 26 clear, TSEN reports temperature. Setting
> bit 26 selects an internal voltage for debugging.
> 
> On my COM260, bit 25 was already set and bit 26 was clear at probe.
> For v1, I've set bit 25 and cleared bit 26 explicitly before enabling
> TSEN. There's no need to toggle them afterwards.
> 
> Would you mind repeating the load test when I post v1?

Happy to repeat the load test on the Pico-ITX once v1 is posted.

One question for v1 or for the SpacemiT thread: does auto-zero need a
settling time after being enabled before the first DATA read is valid?
Is the 1-2 ms channel-settle window enough to cover a full
calibration cycle?

-- 
Best regards,
Iker Pedrosa


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
