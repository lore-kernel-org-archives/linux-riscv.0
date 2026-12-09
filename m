Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0822606A33C
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 16:01:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i74/YXv5;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Zl1xpQCl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FMC7ZXoyOxs4t02+Yh1+UJwSOwm9/Q1kJuoQSu4e99Q=; b=i74/YXv5leIp0rjvOJRs8byS4E
	cXCUnLdzToln+vHGh9qFz/Eyb2drCW4rY9muiky+cuA7xRLgypfQ1eZxcTn8U3cncYy9gZ683wy+3
	Zf4hHnTxkKq61sUtgt7GNk7BuhrcsdWGYwWowiLmk47g1WMhr5TOejMb1Zzbe6T+MQzmD4+aV+mxq
	qItqv2wDCHJqzzY8w2T22XoNxoOzFwfm/AqtFcu8pcsHM9VBx/xWOnN00GTfyD9m6evNdcax7Ifwi
	njhrGALJo9bBOSKc3rJ5c3rpBMREcttXrCP6rWwYG9D/reKngOm+0or9K3mbF9vUu/CDR0SYpLn5x
	ZYkiLiIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbK6a-0000000CYzq-2AhR;
	Wed, 09 Dec 2026 16:01:20 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbK6W-0000000CYwV-3zeD
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 16:01:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796832073;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wQPA9lxuWplIoh8PSHDRdKuw9Jc7j1ROmRAkb0rJkpE=;
	b=Zl1xpQCl7qeoUbVrvWK8KMAYm7JOTVcVLqLX5OewnIV9j8O5FjN1uYYSPICNs010DSTR2V
	DdsgtbWwjvjSXkcFpi0nQYI7uQgNBFMeL4JbJPrJHlHrWovOqrBNFFxANNbvpl2GIAUaNr
	h4ok08LtL8banQBCpE+TKducUjOonk0=
X-MC-Rep: binary re single
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-264-_tfanrxbPByKVHuMimQ70g-1; Wed, 9 Dec 2026 16:01:11 +0000
X-MC-Unique: _tfanrxbPByKVHuMimQ70g-1
X-Mimecast-MFC-AGG-ID: _tfanrxbPByKVHuMimQ70g_1796832070
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-49953abe51fso9448405e9.1
        for <linux-riscv@lists.infradead.org>; Wed, 09 Dec 2026 08:01:10 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832070; x=1797436870;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wQPA9lxuWplIoh8PSHDRdKuw9Jc7j1ROmRAkb0rJkpE=;
        b=E+Ik6WJEFmef+4sCFXnDcQY9Kypmk0UIhPlG6o57tWqny45f43GOQGr3o72JlYgMrw
         wPwzi29lZLKPa3jMhQXWm8UPRXwKep6lytZ87hIFr+NYwGD3PDCVjmTdN8WIgPgyP2vR
         0woEGQuWbVcN2h94Iwsy7OTjT/uajzsZc6LMrTkivNY88cYbqP8e40/70+N0LQim+XVR
         60bw7VAfzSf7jpYBHoJIbMKNgNZx31B4zvSI/+CdXH0P2vGdOf+puMTMxQyzM2cAK/WR
         mVg3EH+iM9HaY1Fvee73Bf4+URh5M64uHTX32cdpYkRbr5SietCNX/HwGRi17ClcEg1r
         36xw==
X-Forwarded-Encrypted: i=1; AL+hErFNmEBNZ+aIRcjDvvfeO0HeFNnfCha4X9LFDINosjBDGG9oCsO4x6k0c6Eh8V2GBj1kHZRPBhbhf4s63g==@lists.infradead.org
X-Gm-Message-State: APuU4Z9LR+1T467kFtDPTBLz32gLDrNn9wPqcXNSJaMuOtEsYxLNWZ1H
	gFM5aoePH2Tmzzb2M8+u/XfEpWeyXUEjWEHPw8eIJBO7fa3cJhz7oPNExGxypIVCoIM36GM1OSD
	iYyNUlAJ2kz5TzBAfWeP1tixrSvqnqCP7cVgCDCE0lscigqIpAUrEnKlkQXkGL3/1G9EPkg==
X-Gm-Gg: AZFdTZf4sJ5utXDIWexHEXkJTgfc4Gk4/Kk+oJjf1kDF32Z+aVn1rs84bTNGeo7u+SR
	Mwzsxfc0R0YBmE80lDUga/ZUIJ3xP0ASOVwxE/oxS//qHuz/ouh0sJhyO5fQ+SmQ0ZeJx6wdjjO
	Do9JmngcaO6iTFcnWxmz4qL4RQtZowLyfWoRY5UkqNckV/Fdhh+GzjhBeNWgpCF5+o4kSMMjKOR
	uY86oiqHXckI+gxXIiHdRcA7mEYxBvTNhU/Wh7OQy0fhVZ2BwM0BkAup7fqQEazM8jx8KF1Tcey
	HD/SgAm4+bzMerOiVSYdQ9djDWvWw+4fXEiqcokGbfwZXOuEMANafjfoM1Hup/TZAtF77yOhIFa
	GPHJ3sPFGLhj3HTRwX437HkXolJTJx8MfbIaN4u3voRkqC2LVowZGd87Cg4P/+SLCv0I3m5wfa0
	Fh17S4wVBDPohK4D//3Bkkgr8yhyafG/NLSctJTXzc66/6HWrZobBQD+81Z+qHxvujfyErM6JjD
	gZcLu3lAc8WMv6klJEMAWSigkEzhUfn7LZRFwTRBXdiffctgXfwT3A=
X-Received: by 2002:a05:600c:5246:b0:4bb:ea05:6f19 with SMTP id 5b1f17b1804b1-4bc0ed1248fmr59256685e9.10.1796832069734;
        Wed, 09 Dec 2026 08:01:09 -0800 (PST)
X-Received: by 2002:a05:600c:5246:b0:4bb:ea05:6f19 with SMTP id 5b1f17b1804b1-4bc0ed1248fmr59256145e9.10.1796832069194;
        Wed, 09 Dec 2026 08:01:09 -0800 (PST)
Received: from [192.168.1.10] ([67.218.232.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0f187870sm52004375e9.4.2026.12.09.08.01.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:01:08 -0800 (PST)
Message-ID: <2eba6cf9-7f5d-4ca7-9ce6-f00fff9477b7@redhat.com>
Date: Wed, 9 Dec 2026 17:01:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND v2 0/8] mmc: spacemit: Improve clock and tuning
 logic
To: Yixun Lan <dlan@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>,
 Ulf Hansson <ulfh@kernel.org>
Cc: Trevor Gamblin <tgamblin@baylibre.com>,
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, linux-mmc@vger.kernel.org,
 linux-kernel@vger.kernel.org, Vincent Legoll <legoll@online.fr>,
 Long Wan <long.wan@linux.spacemit.com>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>,
 linux-riscv@lists.infradead.org, spacemit@lists.linux.dev,
 Iker Pedrosa <ikerpedrosam@gmail.com>
References: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: efOQiQQ-910DdNUusYgdQFcuqaQx7tm-rsyfmYdQFKU_1796832070
X-Mimecast-Originator: redhat.com
Content-Language: en-GB
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_080117_095878_DFA36B63 
X-CRM114-Status: UNSURE (   6.12  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 11:54, Yixun Lan wrote:
> This series includes some bug fixes and improvement to
> SpacemiT SDHCI driver, which relate to pinctrl, PHY,
> clock, tuning logic. Most of them are quite independent,
> but put them together here for people to easy review.

Reviewed-by: Iker Pedrosa <ipedrosa@redhat.com>

-- 
Best regards,
Iker Pedrosa

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
