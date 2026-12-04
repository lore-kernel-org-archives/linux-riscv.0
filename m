Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59670606A32C
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 11:59:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rwTBQgzK;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iAFvcwlQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=X1sm6uKOqeUEA1VLsppR4TyqcSG8uAyteUMjh9w/KwQ=; b=rwTBQgzKaRSkIPl9dHS70NNe9e
	/nHBvdPUbu+C2gyw9pCTMV98oBhd6Vn13QQhuOMLU7r269S7q4JSZYRBjlg5j3s2iQIpIqe18orWs
	bfHysYgYn962sWiCXPnh3XiwYEQUy/pDX6KV4qyQzdwBYLKufkXiJxs72Llltl4s8Qjzk8KJk05Ny
	H/TCNAjny7SyI7v7uRymYjXLSn/pkEX7/IZeO21hfHU85ZtrRMnFtusA4JPStXvEjSlS0puX26FSQ
	lxCwk++xRNWWa1DgMlkxmJdh5DV0kdWAObI2RW1rKo411RWyaW8P5whBcpgsUZp0snnkBjFYLAC0x
	rsVCRxvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRwT-00000000D3P-48BW;
	Fri, 04 Dec 2026 11:59:09 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRvz-00000000Ckg-0IYo
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 11:58:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796385517;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UotlfwNXyvkiWoLmq2h9VyLz9Jp1JsH+paai3/WNlNs=;
	b=iAFvcwlQq7pbrsYeGXHqNW2+//PBQ1OG3RiS0kxJj4ZWQ9xi83FVyLzhich72q/LdmQTbX
	xRfTfeN0axQsyqAmitSrHhekzQW+Z8d9UUUMgf8GPTCPs98qL6G6Fd7v5LPY8E89V32EsN
	8mAoHRRXeiyRw+0XAN3LQ/rA2v/rTNI=
X-MC-Rep: binary re single
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-321-ZYjGS1dMMUGTxMoBGrJYCg-1; Fri, 4 Dec 2026 11:57:07 +0000
X-MC-Unique: ZYjGS1dMMUGTxMoBGrJYCg-1
X-Mimecast-MFC-AGG-ID: ZYjGS1dMMUGTxMoBGrJYCg_1796385426
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-48fcb657f32so624339f8f.2
        for <linux-riscv@lists.infradead.org>; Fri, 04 Dec 2026 03:57:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796385426; x=1796990226;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UotlfwNXyvkiWoLmq2h9VyLz9Jp1JsH+paai3/WNlNs=;
        b=MPxZGGR+StLmok9BW7o6xR/nNp/h+u3obA8ZskdgBuwO67/araA6DHir4EbF3GZKOy
         IG/JvvOOU3MxU2p+QoUatAViXXoJUQ+2ZeSuo4aDd7Wwt/xrNNqhy4EZPeRm4R00kvRR
         vB1xlpLvBgXLkE+Xr8CtZejpOMfO4juUMxB9uoiWIGXZpnGvkGvogRALf+sjhVbi36+G
         HfnQ8VkFBC7FzUI8dVr/O6RulrNggZW2e7u7xgJ2kK/K/1Y3WStXWZrbIjrBsDk/fZDg
         j5+4jCWJZZimKYjTVvXxNVHBwjJHMZHQoL9r3TStHuUVsiQUpS2rsfQKWvrJ3HpMUEpM
         FwhQ==
X-Forwarded-Encrypted: i=1; AL+hErELC5+DPsOwBRDes4DebNFyRZls9AZKxi/lgDkfK7Q+IW7Pj+rFt3RgoTSw00yKGESdQtsGShbrENhCnQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z+Qw9/pdSpghbfOJfYMOtgeg8N4/vtBDU1xiT7yOv0y4CGTPDii
	4CpY0H7mCY5c3jfnMrdKdjU8NHhjh0z2yuQVi5IDtiCgyLqnj7wQopbXgMaPy5WFBoKdKdz8L36
	YJVnKcddI/Z9Xe3ICHT+nhOT7fpsCgbcTBphqSgoyMSRCDE401fIYeoyC9erkxUKdIRLhN9EDM6
	DT3Ao6
X-Gm-Gg: AZFdTZevKyuRMlyx0NYNUvAQn/TOtt9pQDtBooHPYeY23IZGU4O7hahkCyl5+B748Ta
	HtkTfbp7V/3LPBGgiqZNNVDbb41T6tGpc8S5T1uGB/1rk4o29AhPwVi3tSjuc+pRtNtxLbMZ6So
	LrVPfJzw1FsUGzqntCMFJQ0+dXoTeKdU5ZWRquvZbpDY8zbNhsYMyx/yzMJ7LHPmb/1rh2iNmv8
	Tjo5cDpfUE8N9hRUGsi8JCkAfJvnY/hbvpq4jXr0/N/uTbE6xuBQUyvljmF6f+lr6ni2SNJ/id3
	QhODWWaawJymI+jNGDYbdyT0G5NjffCZX6UjH4n/3AqkCDsmdG13NPgACDf3RYYDfzfg455gZXz
	ky+++rZ4seAWPQmCt6qIxbFxvQyxoMKIa+MgPAQY4wzcj1I+ly+3SRYSJMOismMZLNqX7QXv307
	90U/NDxQuRUI0/06KlWiC5tWbAdd8zZUq0cXCTZ7HX+6zNStl7B8x6ocmybjcekec2gXkQEodZo
	QuKfD0hZqY/raFlY1no1nXV9va45DwNeirx+Dibs6C/w9+7H1IZGZM=
X-Received: by 2002:a05:600c:4fc3:b0:4bb:52d8:73ef with SMTP id 5b1f17b1804b1-4bbeb913aadmr33515315e9.34.1796385425835;
        Fri, 04 Dec 2026 03:57:05 -0800 (PST)
X-Received: by 2002:a05:600c:4fc3:b0:4bb:52d8:73ef with SMTP id 5b1f17b1804b1-4bbeb913aadmr33514865e9.34.1796385425471;
        Fri, 04 Dec 2026 03:57:05 -0800 (PST)
Received: from [192.168.1.99] ([67.218.237.198])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe008d0c8sm161108385e9.6.2026.12.04.03.57.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:57:05 -0800 (PST)
Message-ID: <619edf4b-b708-4f11-b5e9-03668e3a0c54@redhat.com>
Date: Fri, 4 Dec 2026 12:57:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 0/3] Add read-only SpacemiT K3 eFuse support
To: Jiayu Du <duge1256@gmail.com>, srini@kernel.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 dlan@kernel.org, troy.mitchell@linux.spacemit.com, me@ziyao.cc,
 aurelien@aurel32.net, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, p.zabel@pengutronix.de,
 devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
 spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261129144250.3212056-1-duge1256@gmail.com>
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <20261129144250.3212056-1-duge1256@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: t8hRJS_9fZJbkshsCveu4VGRNam4Bktp3LGeIPA8NVc_1796385426
X-Mimecast-Originator: redhat.com
Content-Language: en-GB
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_035839_333902_8EFF0173 
X-CRM114-Status: GOOD (  10.35  )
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jiayu,

On 11/29/26 15:42, Jiayu Du wrote:
> Tested on a SpacemiT K3 COM260 Kit. Both banks returned the same data
> across repeated reads and five unbind/rebind cycles. Reads from the other
> banks returned zeros. With the separate K3 thermal series applied, all
> seven temperature channels resumed reporting after each rebind.

I'm working on SpacemiT K3 enablement on the K3 Pico-ITX and looking into
the SoC thermal sensor support. Your cover letter mentions testing
against "the separate K3 thermal series". I checked the archive, but didn't
find it, so I wanted to ask if it is going to be posted upstream soon?

If there is a public branch or an earlier posting I missed, I'd be happy
to test it on the K3 Pico-ITX alongside this series and provide a
Tested-by. Otherwise, if nobody is actively upstreaming the K3 tsensor
driver yet, I'd like to pick it up and coordinate so we don't duplicate
work.

Thanks,
Iker Pedrosa


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
