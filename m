Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2415B606A31A
	for <linux-riscv@archiver.kernel.org>; Thu, 10 Dec 2026 13:54:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zzoib2Cb;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FV0Z+OeB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Nfnxa2GEYAOilwyHFEPRzImpePtuL5kxj6rJI7tm4NE=; b=zzoib2Cb6kvXwERtSdb9quG+17
	klR20RDQYRv3ffbiGWB3+tMX5QXONbJbBfxR8KYaTb4wDAvWz7HFrKedwvJHtWzgjznF9NwRER+nL
	M1iZfrqu+MhJcOmKHkjGpJ+/cEeD6/m2VqTgo/0ZGQkMIePcbsTIoRUZyqsHSVU8H1C+1o8r7M1dw
	ThKsCie4xCOkJ1gyjQVK0w0f+awEopCwZdoN5d5edblG06cEV0+E9fWxpdpHXAXi23sJP5kNEPzLz
	UFQIp2s1mhgX+DW9xlIQKds08kP7W3ojVp/Y1AsddN9GnFbuGrMC27IkOzlv79GV5XJMztNDMq+lu
	5BUSCf5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeb7-0000000FLKF-1Ouk;
	Thu, 10 Dec 2026 13:54:13 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeb4-0000000FLJk-3R6i
	for linux-riscv@lists.infradead.org;
	Thu, 10 Dec 2026 13:54:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796910849;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Uu2RK/XE1EcIQxtCrGAnJx5Vjx0K3/GREHFHTbNNphA=;
	b=FV0Z+OeBteREOy5kDGqeUWTAKLZCvDSXgnJMc2bB8l4wa8aPqhjBXDYlza/BbOfJSQbWr5
	RfweRQF6yPal820z+C7e2LgTvrm4h7qoFvh2C+6MEoMcsimhQNh0nGpYyPAsdUlQV7/l6v
	nnvXCtH+ySYMXD03rR4uaW0beS2w/S4=
X-MC-Rep: binary re single
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-462-9hIeOy3qOEuVCbIidBrh5w-1; Thu, 10 Dec 2026 13:54:07 +0000
X-MC-Unique: 9hIeOy3qOEuVCbIidBrh5w-1
X-Mimecast-MFC-AGG-ID: 9hIeOy3qOEuVCbIidBrh5w_1796910842
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4deca7972c7so1845173f8f.1
        for <linux-riscv@lists.infradead.org>; Thu, 10 Dec 2026 05:54:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910842; x=1797515642;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Uu2RK/XE1EcIQxtCrGAnJx5Vjx0K3/GREHFHTbNNphA=;
        b=F50FwkSZnQ7QVssfH3ZClLhN1jXpk9opEHXX6I1zeoyksTZaN7f9oyW2uNkJbKEB9L
         FsI96/te+kJw70W/Mj7Eh8PdXGjCCC0lo/86wDk3WrJSjUyrU8cT+udVLibLGg1bnx6K
         HQprHlO9C24iTgpS3iu5I7aP0r3tRms5rDhlK85uAb79UHbkP8m0qszqIL3DToK7aZ+y
         5c8iG1t0igzwUXo2dWOhY/IbLxYF9Y8N3kQ0TYoA5aV5tubt2SiyNsAz+E1Tr7nlnDnr
         Hb124ZptNnC9N/SPiBSKyiTTWloc+7kWZzpzumIOAQtYa4/NFCeDroonkGmioAozrdXv
         HZUQ==
X-Forwarded-Encrypted: i=1; AL+hErGPCW/eRYAi5EXwDLpwdMdMSievxj19zmR3DSYzl/Kkg5blnIvWuWulXI+58M4kBx4EDJwVsom8tIQx8Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uFfjuTQQ8z1pjq7j8+5tpnnrNT7dMEFTzBkk4YjptDCb/FjRxYy
	hLQX40sJhYRHpagTis8q6onFIc+hLcQud9G9QVtqHL/CuvyDpdS2Piqr0NdgE3zqEIF73GdVVv8
	8PGSoKaZCxeiIGoB4QMPEuq5KdpigRkr8ZTXMaS38+j0MdMx5G0HAPTCwWHlR5WAi2J+NJg==
X-Gm-Gg: AZFdTZfToZN6lx9izL0WebQ06qgtN7IIyysvLk5ucJwlXLH/DccotrimoZ3kW2BshP3
	iFdd+UJkxViwRBzzAf7r+Upd60eMHjDn7caNLnLZpWiXgR/m2UIhJQVr5Fgd+SmyF8YdAv4W6sj
	7FiEIm9JZ2UrC2Jzi8Mkr4GpTdnfNDrljn7R+pknQqcgleerGleWyc2SiqNZOkWIz6Toz3yTU9a
	3zUd0w2/QLXC5SFwCw3lgRlSwpanZ5umapLDEfvPGDMLwEMiL/Z3mOnl+EoLAM6jnfZ2ZBDQU1z
	8WYmV3JydA3IYtfZGNI3yqIOsInKZ6AXniaPpAS1+I0voJhjYdgRSrd15fvyVii7JNrDYmjNwQw
	VNaOAy4u0uzgK08s6bNTo1HK5jyiYhc2KUv0nyoGBKpX/bSW23hLjpSFj+5oRPASX+wdWS+zyLq
	rSyzevQnCGoBR6qukQIjN7TdC8dcXSpmafgNupQ1hLLcn/btlYi2UrMXym2YSI7NhBTp1eGypWA
	akQlNuknETbW3K4bNgQQcxRGjCjcHNVMtSCqSlIX2eL9QJrmi1qU+M=
X-Received: by 2002:a05:6000:2798:b0:4ab:97ca:c110 with SMTP id ffacd0b85a97d-4e04b7820a1mr7638218f8f.27.1796910841786;
        Thu, 10 Dec 2026 05:54:01 -0800 (PST)
X-Received: by 2002:a05:6000:2798:b0:4ab:97ca:c110 with SMTP id ffacd0b85a97d-4e04b7820a1mr7638166f8f.27.1796910841308;
        Thu, 10 Dec 2026 05:54:01 -0800 (PST)
Received: from [192.168.1.10] ([67.218.232.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e167dce64dsm8121938f8f.15.2026.12.10.05.54.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 05:54:00 -0800 (PST)
Message-ID: <c4c8e7bc-e682-409d-a041-f2a491feb340@redhat.com>
Date: Thu, 10 Dec 2026 14:53:59 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/3] nvmem: Add read-only SpacemiT K3 eFuse support
To: Jiayu Du <duge1256@gmail.com>, srini@kernel.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 dlan@kernel.org, troy.mitchell@linux.spacemit.com, me@ziyao.cc,
 aurelien@aurel32.net, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, p.zabel@pengutronix.de,
 devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
 spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261129144250.3212056-1-duge1256@gmail.com>
 <20261129144250.3212056-3-duge1256@gmail.com>
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <20261129144250.3212056-3-duge1256@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Bolxmq4EvMht4lb-cIMXhFYpoD4zqgyKe8L7ABa_emk_1796910842
X-Mimecast-Originator: redhat.com
Content-Language: en-GB
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_055411_234557_87FB986E 
X-CRM114-Status: UNSURE (   6.05  )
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

On 29/11/26 15:42, Jiayu Du wrote:
> Add read-only NVMEM access to bank 0 and bank 7 of the SpacemiT K3 eFuse
> controller. These banks contain temperature calibration parameters and
> other configuration data.
> 
> Banks 1 and 2 contain the root key and SSK. Keep them outside the
> readable NVMEM ranges.

Tested on a SpacemiT K3 Pico-ITX.

The board is an early (likely preproduction) unit and both exposed banks
read back as all zeroes, including the temperature trim cells, consistent
with the uncalibrated early-silicon reports. The readout is identical after
an unbind/rebind cycle.

Tested-by: Iker Pedrosa <ipedrosa@redhat.com> # SpacemiT K3 Pico-ITX
Reviewed-by: Iker Pedrosa <ipedrosa@redhat.com>

-- 
Best regards,
Iker Pedrosa

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
