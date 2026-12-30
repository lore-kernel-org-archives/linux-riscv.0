Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 136D4606A684
	for <linux-riscv@archiver.kernel.org>; Wed, 30 Dec 2026 13:05:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xWZ4snay;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V/CZDTDs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XiVTVxunWEGVnl+NBSPMO7zebh13J81UP88WoO6/9Nc=; b=xWZ4snayNxoAQEcNGDKB9k5MtA
	rTo9MpojpP/llwe3EQtKnBXnTMYv4HW2ZgUZw8Vi+D8K52qlPHir360V0erSCjuEhb5eI8QjrrSlJ
	4x0OOX8xGMZRvU7o8r54JKnAmweW9aXDMwM50Kc9ITSfqJ64S2JvDKIeHXiI4ukZ7sHWIm5kFk6Yz
	/KsOZ4PK8dgqxEfgkj+Ckos+wi3wt26evYg5DShg6zyuL6j4/DiEZpQkUCnP0lZH8QEcoVhjNPDvP
	PtWIYmyMC5Vze66VWutFvRQA0n2hSLxzkRSSXZ1/kIHPLvZW3N72EebWaHgsPeCA6mmOfUn9Na5z6
	lTx6UjSg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xitMm-00000005fhB-2wcd;
	Wed, 30 Dec 2026 13:05:20 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xitMl-00000005fgv-17w5
	for linux-riscv@lists.infradead.org;
	Wed, 30 Dec 2026 13:05:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C91C34465C
	for <linux-riscv@lists.infradead.org>; Wed, 30 Dec 2026 13:05:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA9C71F000E8
	for <linux-riscv@lists.infradead.org>; Wed, 30 Dec 2026 13:05:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798635918;
	bh=b2vnewmVA8z8RcscoLj2lXI9pdv+d0rz4YTFVm1/DB8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=V/CZDTDsHKM5GkzLI965ILX+BLsWRPAbyFpeqYw77RC3KNbu7JUjK6y3EeIrQTCrn
	 yLmZN+yCip8UlVmiDXkVt6V6mZ9KLjMb8csS0iPszzoBJUEvFXehKKLWfKpWciKjmo
	 MNZc5dP1TDTrFe/hSglMjdeUilpUwemQA6TpDqsWFdsz8C9vkJ30l9n9CYCVM5lmMB
	 n+yHM2W9gIgmlmBE3jV7a17wzFSXxXPweRZUKps2xnAjHpfwuPiAl8miNny+1TmXNM
	 wTQfvdfh4xCpTKva39vvKHDxcIYwjMlUraKGVl3WKTDv+rom3bEghSclb6V8bxJScT
	 SGGsAsRlPxufQ==
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bf4602d727so2465725e9.0
        for <linux-riscv@lists.infradead.org>; Wed, 30 Dec 2026 05:05:18 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEpLRsCbTINdoVmuSjfRbnCGS8ussQwdmGI+cyxMU2Xu3aRbB97aEKgPaXggoUorrOU5j0Fi+VoeKh6ig==@lists.infradead.org
X-Gm-Message-State: AB4q+uHztfgO7Vs45IZbv5euLDAbH/ba6C5n/lkn1p31ToXb3N5+Zea1
	oBwGevx/Ayeo1JelK4Xe0wtYzR3kv6YrWuFkcWGQP9yrTdmb7bCJr0f4SdCaLBvj2XlITpAVXaQ
	Ad0BLqAQYVUwIKp/XMTB9UYhtm4r7KSM=
X-Received: by 2002:a05:600c:3b99:b0:4bc:2433:520c with SMTP id
 5b1f17b1804b1-4bdcf8dc7f9mr357236585e9.25.1798635917293; Wed, 30 Dec 2026
 05:05:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261224-aia_imsic_put_fixup-v1-1-c0c816310025@kernel.org>
In-Reply-To: <20261224-aia_imsic_put_fixup-v1-1-c0c816310025@kernel.org>
From: Guo Ren <guoren@kernel.org>
Date: Wed, 30 Dec 2026 21:05:05 +0800
X-Gmail-Original-Message-ID: <CAJF2gTQ89KSJHeFCBLnXOWok6=4X_TnEeANVrBbK+GT6-ExPzw@mail.gmail.com>
X-Gm-Features: Aa3M54o5ryLjvC0Sz5D0SfkIp0mIqoE1FESm_C9_NikwywhErX3UW7ugVJEGDpU
Message-ID: <CAJF2gTQ89KSJHeFCBLnXOWok6=4X_TnEeANVrBbK+GT6-ExPzw@mail.gmail.com>
Subject: Re: [PATCH] RISC-V: KVM: Fixup kvm_riscv_vcpu_aia_imsic_put set local
 IMSIC VS-file
To: Anup Patel <anup@brainfault.org>, Atish Patra <atish.patra@linux.dev>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Nutty Liu <liujingqi@lanxincomputing.com>, 
	Samuel Holland <samuel.holland@sifive.com>, Andrew Jones <andrew.jones@linux.dev>, 
	Fangyu Yu <fangyu.yu@linux.alibaba.com>
Cc: Anup Patel <apatel@ventanamicro.com>, kvm@vger.kernel.org, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org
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
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

While revisiting the HGEIE fix, I found that commit 873f10cf8e4d
("RISC-V: KVM: Read HGEIP CSR on the correct cpu") missed another case
in the directed yield path. In kvm_vcpu_on_spin(), a vCPU can check
the pending interrupt state of another vCPU. The target's vcpu->cpu
may match its vsfile_cpu even though the caller is running on a
different hart. As a result, KVM can read the wrong hart's HGEIP CSR.

V2 addresses both issues by using smp_processor_id() to check VS-file
locality before accessing HGEIE and HGEIP, leaving kvm_arch_vcpu_put()
unchanged.

Please disregard v1 and review v2 instead:
https://lore.kernel.org/linux-riscv/20261230-aia_imsic_put_fixup-v2-1-f3ce03d0cb90@kernel.org/

-- 
Best Regards
 GUO Ren

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
