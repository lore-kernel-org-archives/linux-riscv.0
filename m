Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02365606A31A
	for <linux-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 15:08:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gVv2rOv9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dLS1nbSs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SW9j43qxQug/xPLYFUaGJdL0/hKFEUzgMHMoH54XhZY=; b=gVv2rOv9d0g3ZCzp8K9YSb0tJi
	+GENnh8bwHKtzpvikMccDb1w+qfeFA+yzqb7h28pHWsuj9ub2UuQMSmSo+tyPdN6VOUn1AMtNjGOg
	yR+I7B3A3Bae+j0lgQjjrM+Sh0ts8akZou6n4r6A4dxXO0MeqKxA3lQJUILatv/4ezilbmgG9GXW3
	lFLQbgEpxLKBmKGEt7kHNY3XuB5IrDre5C1UNYWJtWb5J5NXd+gQE8W5NP8d455vSy3dOqygq+Qzf
	WqEvIZPPiHfqbr5a1g8yIpbAks6TC19evl8sM2137yIvsnJtYzhdBjIUQ7QQXcNNsSNffPehKXFAi
	u4HJ3wCw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xff0G-00000008L68-3Sps;
	Mon, 21 Dec 2026 15:08:44 +0000
Received: from mail-pg1-x533.google.com ([2607:f8b0:4864:20::533])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xff0E-00000008L5m-295H
	for linux-riscv@lists.infradead.org;
	Mon, 21 Dec 2026 15:08:44 +0000
Received: by mail-pg1-x533.google.com with SMTP id 41be03b00d2f7-ccca948203aso1912768a12.3
        for <linux-riscv@lists.infradead.org>; Mon, 21 Dec 2026 07:08:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797865721; x=1798470521; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XKUbOE73kgkmqec93NkzlKGQ07FFkwj9HpssUDeTM9s=;
        b=dLS1nbSsEelpFuslxcDTAQa9YmcdnfcCmc+E7Eja/PVpCAWFPQikXM8hw3Rpo3zKkK
         2BhYhPDy8bdRbnf3SyNg+utyi2hetCMnrf5d0Gj3THvfa/BmZCFPGz9ChiM242Ac8t3b
         4iBX27oTqY/6p+eO3eidts7sk+qoM8ea6zKQifaNi1ueR62wFF8dtikqhtizrDlDeFDa
         2FgYaVWWBZKUEaEl4lbHNdZDNnY0lXk66rjiOOibWlaHsjgFALoEX6652ulXLkaJKi1v
         yCLBiR/Mnzz6/AaiLJp3mqo8Mq0+8IzhGrPkKFnEDVCa+VctwH/+GcixzvmtNuoRAluu
         iC6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865721; x=1798470521;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XKUbOE73kgkmqec93NkzlKGQ07FFkwj9HpssUDeTM9s=;
        b=XNX1uYN/1TqHDwGEdpXmuwooCI1ipocmTk2HqcClhme8YjW6eEnkMzaGyL0vCddcrj
         Y85p2nQlPN/pdc1je8gq5gfWRRbYpiz1Pl/nQWk6NYMAtpqokmjGSpIFn1iRB/L0cCFf
         X5OXTSJSVEDmTaT9zBmp2dz0FH+Hz/zFa//DS1nLRq7RmGJCcRYnY2XemiyMZoE/yoJD
         BcfY+XmGogu2222OoebyJ/mYjQKUvZ09dNx+nWJiJdh6JsbSzsyWiXT8iHRpTc0xX6F8
         D4DMdo4FaSYKUovGnavHS3C6wIDiwVrhvkSr6fJrVjN4gb0OMxS8bv0b36DGHbI+ZJsI
         U6mg==
X-Forwarded-Encrypted: i=1; AL+hErHtMl+zExSJfZiGtG2gMiWeg+EDuwTZVxdhXKrPnFqUN+QoTAn89UQ2AZWfiyNHweQlfhf6yM4eprXyRw==@lists.infradead.org
X-Gm-Message-State: AB4q+uE7Cbegba0dyAbJ9n9ItdYET72ajgCNmLw+ffQ67mF2MbgrqR29
	ZAnl6lCXfl9skwVWfLuJdWSsYb37E2RB+kehDQ8o4iAlDj/NdoSZ+DIu
X-Gm-Gg: AZFdTZcxNSOOiZ+PnkI8s2EP9pYdgvj8kj2DERq4XhyxFSpZI29hkyQWv6KDa6e+U6V
	68ByQKmyjSRPrXVEbcfzEYCK/oO0n+mZRsPdcJYUgTY9S6S0ZkedljjYApSG1PyUn6jQa5OVnBQ
	f02zxGgWG6Rqq0oQhPgKuaMrA0U6MYcJlqau9ZJRZJqMLpAN/fOOzuNJLZQAGJCZh6Nj8yTaTLY
	qGNnzttbMzZ9xNt9+BSv3d3S5HiivHRKyYnjq+rQzxmyZZZ3ceGU8kF4dUOgP0P6dIc2221PLfN
	iIL7ituqiAlU331XXBhINfH7+rm/BNN5bGm+LEIWX342TCjmH08dpZROKRa3Ceb9Iko0vvhl2cX
	ZCMo65TcahcVd7K3DpAweT9nGCgfbP+TuWpIgSs/txQwxFBFJD+/z+UlBnnuUkkAUNbxVMt7EGp
	JuaoPwcSwf3tXhErKHxF0nwTpImRQBt6DfRYehSOhczZdqhm7NGUTaIMqA+vDe4If79POMotMeN
	ElJfApFDWjCT6g0oGaBG1zeLTo860AUyBR7+UNxoE1cu5iFmExt1zdsdjhkDwf0GK3owmH0bU7O
	chLVuEkFBAFIsn90GJ5HUDHHCC/baQhtFl7k4FKTV1NyXcTTaGYm91dznv7R1Uw2zhPA7qfSp1y
	HJPY=
X-Received: by 2002:a17:90b:390b:b0:3bb:75cb:c5e7 with SMTP id 98e67ed59e1d1-3bb75cbc6aamr3102537a91.44.1797865720936;
        Mon, 21 Dec 2026 07:08:40 -0800 (PST)
Received: from localhost ([2.27.148.108])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98db32f32sm8504691a91.2.2026.12.21.07.08.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:08:40 -0800 (PST)
From: Han Gao <rabenda.cn@gmail.com>
To: Guodong Xu <guodong.xu@oss.qualcomm.com>
Cc: Han Gao <rabenda.cn@gmail.com>,
	Yixun Lan <dlan@kernel.org>,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Anup Patel <anup@brainfault.org>,
	Inochi Amaoto <inochiama@gmail.com>,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Guodong Xu <guodong.xu@linux.dev>
Subject: Re: [PATCH v2] riscv: dts: spacemit: k3: Mark the ACLINT SSWI and MSWI nodes as reserved
Date: Mon, 21 Dec 2026 23:08:33 +0800
Message-ID: <20261221150835.1678794-1-rabenda.cn@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261220-k3-dts-sswi-disable-v2-1-cbae055bbde6@oss.qualcomm.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_070842_560615_7E4FB09F 
X-CRM114-Status: GOOD (  25.21  )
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 20 Dec 2026 07:22:16 -0500 Guodong Xu <guodong.xu@oss.qualcomm.com> wrote:

> The K3 has two IPI devices in each of S-mode and M-mode: the IMSIC, and
> the ACLINT SSWI or MSWI [1].
> 
> In S-mode the kernel uses the one whose node comes first in k3.dtsi.
> Today that is the IMSIC, and with the SSWI driver built in
> (CONFIG_ACLINT_SSWI=y) the SSWI probe fails on each boot:
> 
> [    0.000000] riscv-imsic: interrupt-controller@e0400000: providing IPIs using interrupt 1
> [    0.000000] irq_aclint_sswi: unable to create muxed IPIs
> [    0.000000] OF: of_irq_init: Failed to init /soc/interrupt-controller@f181c000 ((____ptrval____)), parent (____ptrval____)
> 
> With the two nodes swapped the IMSIC fails to initialize instead, and
> the devices behind it get no interrupt.
> 
> The IMSIC is the IPI device of the ratified AIA specification; the
> ACLINT SSWI specification was never ratified [2].
> 
> In M-mode the firmware uses the IMSIC: U-Boot sets the mimsic and
> maplic nodes to "okay" for OpenSBI [3], and with both the IMSIC and the
> MSWI enabled OpenSBI reports [4]:
> 
>   Platform IPI Device         : aia-imsic
> 
> Mark the SSWI and MSWI nodes as reserved, so that the IMSIC is the IPI
> device in both modes. The MTIMER node is not changed.

Out of curiosity, why can't OpenSBI handle this dynamically via FDT fixup by
marking it as reserved?

> 
> Suggested-by: Yixun Lan <dlan@kernel.org>
> Link: https://lore.kernel.org/r/20260918-k3-aclint-v3-6-cf4fd4050e14@pigmoral.tech [1]
> Link: https://lore.kernel.org/r/CAAhSdy3Rmhhv5uzOzCT_B3EzQiXgV1FejZQbc5sLpwwFOXd5cg@mail.gmail.com [2]
> Link: https://patch.msgid.link/20261116102653.36927-2-e@freeshell.de [3]
> Link: https://lore.kernel.org/r/DNIWWR161JUA.3ERM361S3S0A8@pigmoral.tech [4]
> Signed-off-by: Guodong Xu <guodong.xu@oss.qualcomm.com>
> ---
> Anup gave the same advice on Inochi's RFC for a priority among the IPI
> devices [5]: for IMSIC based IPIs, disable the ACLINT SSWI node.
> 
> The MSWI part is not tested on my boards: they run the vendor firmware,
> which has its own device tree. It relies on Junhui's test [4].
> 
> [5] https://lore.kernel.org/r/CAAhSdy3LxD2-yuvRfbuRxyZdYLQe74PjDi5yDqLpLMdFFq2-KA@mail.gmail.com
> ---
> Changes in v2:
> - Drop the RFC tag.
> - Use status = "reserved" and add a comment (Yixun).
> - Mark aclint_mswi as reserved too (Yixun, Junhui).
> - Commit message: updated to state that the node order decides which
>   device provides the IPIs. In v1 I mentioned an access fault with
>   irqchip.riscv_imsic_noipi, but it came from the vendor firmware and
>   is gone since v4.0.7 (Junhui).
> - Link to v1: https://patch.msgid.link/20261204-k3-dts-sswi-disable-v1-1-a852d915128f@oss.qualcomm.com
> ---
>  arch/riscv/boot/dts/spacemit/k3.dtsi | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/spacemit/k3.dtsi
> index e89d2cc5ca8cc..93e10c15a6cba 100644
> --- a/arch/riscv/boot/dts/spacemit/k3.dtsi
> +++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
> @@ -1474,6 +1474,8 @@ aclint_mswi: interrupt-controller@f1810000 {
>  					      <&cpu2_intc 3>, <&cpu3_intc 3>,
>  					      <&cpu4_intc 3>, <&cpu5_intc 3>,
>  					      <&cpu6_intc 3>, <&cpu7_intc 3>;
> +			/* Not used: the M-mode IMSIC provides the IPIs */
> +			status = "reserved";
>  		};
>  
>  		aclint_mtimer: timer@f1814000 {
> @@ -1495,6 +1497,8 @@ aclint_sswi: interrupt-controller@f181c000 {
>  					      <&cpu2_intc 1>, <&cpu3_intc 1>,
>  					      <&cpu4_intc 1>, <&cpu5_intc 1>,
>  					      <&cpu6_intc 1>, <&cpu7_intc 1>;
> +			/* Not used: the IMSIC provides the IPIs */
> +			status = "reserved";
>  		};
>  	};
>  };
> 
> ---
> base-commit: 9606889b9da76bfb92eb711088e0b26902b72bdf
> change-id: 20261204-k3-dts-sswi-disable-ee9df877e306
> 
> Best regards,
> --  
> Guodong Xu <guodong.xu@oss.qualcomm.com>
> 
> 
> _______________________________________________
> linux-riscv mailing list
> linux-riscv@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-riscv
> 

Sent using hkml (https://github.com/sjp38/hackermail)

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
