Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D739A606A330
	for <linux-riscv@archiver.kernel.org>; Tue, 29 Dec 2026 09:28:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZWAeAgFt;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FPnZ/GfP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=usRFc8RuJa2824JiGP6hHEdrmByhM2UijDlVZ4EgL3Y=; b=ZWAeAgFt/Uw3+O3/65E7NRoavi
	sNTwQUkBQmMJbkOdAdi2q+zTxXAk6JdrKW7CDjnNKwXKHppAgJnI4xsz1IKGxPc9njlp7lb7AhTxL
	pVrdu0OjvIE3WEg+k+Z3pAGmTOjNzzwteEetQC0SMgbOBziduuYEwTY+4f+MrK/zAvx3Xa/VS1/N3
	gkrVvyy3e6kJh2sw0YSh4s0JXrkmbrOc8JD5E6u2CoEdImWdEhKyYRy5104uL8xHDIxfnJrUNV4jY
	FGZC8S0xSREcN/W8InmiEu1OPt3CU3zEI66dif5+cNWecfWyYjI8BbccMz/E7/jHNklAjalAc7Wd1
	KhI7ff9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiTVa-00000003inU-3AYt;
	Tue, 29 Dec 2026 09:28:42 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiTVX-00000003imQ-3uZK
	for linux-riscv@lists.infradead.org;
	Tue, 29 Dec 2026 09:28:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798536518;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=u59OIhBeDepl1gRm31j3fAB/JULXd/4hkmWFheu0yHM=;
	b=FPnZ/GfPxhBef6SxhQShGJUSqg3I0KNmjihQvh4shKosaHAJMBwL5KoSInN/pz8CPBc21b
	+3C4a52bU98zi8YHr881i9C1haP6g9uP4WBqu2TFRlvjow4J3LKqpc31bBgI4FqX2UgczW
	w5T9K4wuIPghLLAx2wPtyl6FGXm9Rq8=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-475-DddQ7cE0Pgu7LXo9uze2cA-1; Tue, 29 Dec 2026 09:28:36 +0000
X-MC-Unique: DddQ7cE0Pgu7LXo9uze2cA-1
X-Mimecast-MFC-AGG-ID: DddQ7cE0Pgu7LXo9uze2cA_1798536515
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4efb08a84ffso3792084f8f.2
        for <linux-riscv@lists.infradead.org>; Tue, 29 Dec 2026 01:28:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798536515; x=1799141315;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u59OIhBeDepl1gRm31j3fAB/JULXd/4hkmWFheu0yHM=;
        b=Zei0oMPYwmK8DTxQqGubQY7tzOeqnFI9a3BKy+IygY9n+2V74RRX1c8MFzULt0esYS
         jQEEmouhCOiu3FYfi3aaIgaE1z47wgX5Wm6bWsNPEihCwJtMls+Fc1k1BRs+aKoI8VEi
         dCLcfkLrbcXae5PzQ1ylPR7YRQEujfmlhlpQEKbWsOZNiFiipxyU8jzZiP7ZV0DBzt07
         hG4fvM4uNVuChY0hNQzmTT+jjsR7kkmfI5iRq+HKtpXQBIhsHG8YyIuTgwO8u8QbDux1
         XAmoUg6x5gOJtZCek6AoMhcGC6dOW+FYK9i5bVAiBMkkbQWbn2l9nKF44ge5o6IkGXfK
         P5Ng==
X-Forwarded-Encrypted: i=1; AL+hErFYkMP3YUXDUqxI6N4z4GMoJxQFgoFM0Gc4I3tWorxO4qYhulApki9T/5gQtEAPb4OLqqFWqEw9W4tPwg==@lists.infradead.org
X-Gm-Message-State: AB4q+uENmb+41Azptq4CJ65Plc4X8Xvn24mjzfp27CyYP6vhIBGNR14x
	UK1uHrpfmIu6g/gyH31SmiDF2AxSAGhrzwRQvkm/HXnV7pHSU7456Gs0SQi12SBsoC6gH/3p0OL
	WC+mL7aKCHlA6ooYnfFWhVihZbZwDgDmfKlr46Jb+aZBboIc6s9Kw3RSGaRnhP5/obaF17w==
X-Gm-Gg: AZFdTZd2lUiqB6xOhnGfHKJjS3NodiWtAcokgBNBNjO5A59ihs3dObmmLOuSLJ2Hyvf
	3MkBiBhIpwilPBNA9zMycMcZX8i2PReVIZZ+ZpBO3VltWyv42z86SyL+yTG+yi05fPTKOTrxGp5
	ub2Yd7+j5Gnh5QJD5SbpmdXA8dKZ1iRJ6D83ABxiYSdrTzDVe8En1osf5OBdEgRrl+ZBYsDJyuM
	HNZvg28Zs3iWzimjtLbCSwuQqdSUv/wlLR88rqboH4uSdDlPOoH1Cww0Ex1fvFlCGldNdfirW0G
	1rSE79yaHa0ctg1cl2u60cxQMNmxq9EGFtN8jo4DeInN3uXunTSRhl2d3ctzfJYwu19plEIBKbC
	w7klBn575cAmsVYdoXKQXF88PxoPnwYccrQAbeS66P6kXOTl/faKLjujt8AiohktqB9uVC+N3Uw
	g6ntLFEEzq3RMtBYH8oAWwSK99/7CuYnNsZoenEkBAekCySXRPruhC1QX2eQnrDxdGNUmDbcYEn
	NkG7IN2sfWO864sjd31Ydoz6us6AVTwxePkjRRmYtZvbref8HhqXomP2+tXte53z6c=
X-Received: by 2002:a05:6000:2409:b0:4f1:5f15:6fe5 with SMTP id ffacd0b85a97d-4f15f157272mr15690646f8f.54.1798536515373;
        Tue, 29 Dec 2026 01:28:35 -0800 (PST)
X-Received: by 2002:a05:6000:2409:b0:4f1:5f15:6fe5 with SMTP id ffacd0b85a97d-4f15f157272mr15690606f8f.54.1798536514997;
        Tue, 29 Dec 2026 01:28:34 -0800 (PST)
Received: from [192.168.1.99] ([67.218.234.114])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm47907612f8f.48.2026.12.29.01.28.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 01:28:34 -0800 (PST)
Message-ID: <410ba1c1-221b-4cf7-a6bf-b4878dc6b05e@redhat.com>
Date: Tue, 29 Dec 2026 10:28:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] Add polling temperature monitoring for SpacemiT K3
To: Jiayu Du <duge1256@gmail.com>, daniel.lezcano@kernel.org,
 rafael@kernel.org
References: <20261228145434.47765-1-duge1256@gmail.com>
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <20261228145434.47765-1-duge1256@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 3uH2zoGfc_BBppSTh6ZBKfwal89I01mzb5hGrxO5nDM_1798536515
X-Mimecast-Originator: redhat.com
Content-Language: en-GB
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_012840_053565_0656FD90 
X-CRM114-Status: GOOD (  11.71  )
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
Cc: robh@kernel.org, conor+dt@kernel.org, aou@eecs.berkeley.edu, alex@ghiti.fr, linux-pm@vger.kernel.org, me@ziyao.cc, pjw@kernel.org, shuwei.wu@mailbox.org, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, palmer@dabbelt.com, troy.mitchell@linux.spacemit.com, p.zabel@pengutronix.de, dlan@kernel.org, rui.zhang@intel.com, spacemit@lists.linux.dev, krzk+dt@kernel.org, lukasz.luba@arm.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jiayu,

On 28/12/26 15:54, Jiayu Du wrote:
> This series adds polling temperature monitoring for the SpacemiT K3 SoC.
> The thermal and hwmon interfaces report temperatures for the SoC, VPU,
> GPU and four CPU clusters.
> 
> The series depends on the K3 eFuse v4 series [1] for the primary and
> backup voltage reference calibration cells.
> 
> I tested this series on a K3 COM260 Kit with the SoC information
> patches applied. Both trim cells read as zero, so the driver used the
> default calibration. All seven channels reported temperatures through
> thermal and hwmon. Temperatures rose under CPU load and fell after
> the load stopped.


Re-ran the load test on the Pico-ITX with this version. All seven zones
work through thermal and hwmon, the first reads after boot are stable
(so 1 ms settle is enough), all zones climb steadily under 8-CPU stress
and decay afterwards, and no tsen interrupts appear in /proc/interrupts.
The unfused unit still falls back to the default calibration.

No new issues found. Feel free to add both tags to the whole series:

Reviewed-by: Iker Pedrosa <ipedrosa@redhat.com>
Tested-by: Iker Pedrosa <ipedrosa@redhat.com>

-- 
Best regards,
Iker Pedrosa

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
