Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2006C606A31F
	for <linux-riscv@archiver.kernel.org>; Tue, 29 Dec 2026 04:04:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aQKx4TYf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tFt31CnA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NqumBoa8UD+IGdWmQ6pJZAoB8Ue6oE+JCPTlHf3SeCY=; b=aQKx4TYfWtWZ3YVtj7U/3mzfbI
	7T16IirU4ESvJnRr3KhMKktahMvTkvBziZEGCEhWO90AidSWYOe8+CrAACx3rHpWA5jzrA/JAAk2s
	ZWwvK7Kh/OwRNhgQ1RepSEXV88goMdLy0Rfzcuh+o7GYZiXaknnAXDFOdrLYb6oHom18vK5GODjg4
	LD1JYn0v6tVioU6KgUO6pIpj05RyKElS4jjeL/60NdBxP+BjVTQ094AKbhVT/xTOr1KWtkCFtGSjX
	RGU52WRPLeI5SXXrrmzwMDwjuWoGHDa/6JBi1BmkFaNzQDPbWdHYiwhPM4Xdo4jTYo1EC7xIfLMxQ
	G0pXNMNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiORc-00000003NYV-2U6J;
	Tue, 29 Dec 2026 04:04:16 +0000
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiORZ-00000003NYB-0dZO
	for linux-riscv@lists.infradead.org;
	Tue, 29 Dec 2026 04:04:14 +0000
Received: by mail-ej1-x632.google.com with SMTP id a640c23a62f3a-c59b602888cso973171266b.2
        for <linux-riscv@lists.infradead.org>; Mon, 28 Dec 2026 20:04:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798517051; x=1799121851; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Sh1+inNCUMfyH3WQWYrPymimyvzTk3/kdlCNRF4ke1A=;
        b=tFt31CnArenWWTpK5CNz/eSlB/rStYmYJaPQwIUsmHzBddthqFdf8ii85FXE/LgcuK
         n8R5LUyUKOsC+ZAIkzwGSpJrsHlZAvxFi3oRyevnqx/vBRoDbocSPGFRJV8g502eX/IW
         rFZ7I6UD+B/PTz5j/MpQPDUrMBvKZGY4By4faRp5jtFy5uaA+8n13/aZ5BgBAui39JkK
         QivBusQM0Hqm46oIKr15AfxVl+Hf5R94AyS78v9MTPFdErxSGqwk9mISeReOGC2yest7
         IOfsDYTO9Yv2Xiaymd9g7HTvzAf3kEQLAmy1uOSVI/Ca5GsO4KZSL93SyL/Q+R82ZxIF
         i+qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798517051; x=1799121851;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sh1+inNCUMfyH3WQWYrPymimyvzTk3/kdlCNRF4ke1A=;
        b=qw6N7YBK8R7FXuDhX3Y4KMGsfxXBswDzNwyfkjJjDFjq5QZyhzXxSjAc/CBTgXGf6Z
         hjZ6XtqB2L4tUfehGa7mUDkg061C4bfcmPcw3iLp/gib6fhtWqU4jN2qin7yiZdySGU5
         QazTAbp39o/aUCaE+Yw9ZHz1HpY1A1xQ8+XhHEBLwAyFBB5ErQq8PzJZLYMKpr1U48zq
         OwVCgsfk3ew4+J9ZekyKIzshTyWlVQHKLQ4hqRy52/x/UW+xTq2kuVwoeSAMdogrZZ1w
         IdisVFltW9MzFSE2r3SAjnsJTT7W57iANEMDO9zaaXARVHPsxsojUiCiwSR+GtEFRAm8
         kA1Q==
X-Forwarded-Encrypted: i=1; AL+hErGRo9QM+JQiF5E89Z50Tn3IfK1MteQg5OFFLNROxerVeR5Z0qw1Fn2VNoToapMS4ZNzzHf79VNxjJQddA==@lists.infradead.org
X-Gm-Message-State: AB4q+uFozck+i4iISjKGJGPPi3srS/k9WinucBn4rGQ69PaW9Wql9q3S
	RhT/lQQsiugyBZFBAz1bxzwYmmBbIwLJ8UOqZ+X81EINSsumjhT6gN8b
X-Gm-Gg: AZFdTZdT+AxPEvbZA0Xp2iqW+RtZcojgQaI0xoWHqpAdxQ/oyu22vEWYc0AvAqDGVQl
	GyqGa1M050DUeQx85OoSPiLWxMkWOgI+Oe+UnG97jFcjCvuppA7WeyifYLvFeudnHirKEh98nor
	ygS8oN+uXQ2TL/Gn/P4aftEtKP24Mr2tBEfFAa1DKfPic4RZKHapQFnyLYiox/imgynL50sgye3
	mr4InYzuEsbknbqAtPRGvYnKvChgr4eOEirMgJyAeaEEU+3UssFIFlJspjKr8rYxvmP/1WW2vzy
	fYx1jqcpjZLvXmv0HUWdlc0hTytxMnQN3OfYGl31ur9dZA+Ri4FIqnP8TaVUuUIk4HMZqi/mmjF
	HMoqsiD+uG9GIOcuphTz9NcOGa5OSARCarsBhzLZHkWJczndtS0S8IUVdA0bQUbim2pO9o9XINv
	uiYT1TygODKpdSNE6OiOD7ieFI1Ku82xGlBT+XRVllBjuuYBEVmW8Ph8I6PLbIcTTJld0LrYBgl
	t0D7smIoorO1E2vdvjbrB0XwFnMDfcswQA3TKIYKKyBC9r9Jns3Hy55GCYrJntHgrpbU6J4nhyH
	Rm65QJUjXmApGXp4nBdFdBvlpep3WM5dbSvDdZ0Xg+EqBzFV3OP4yYSBuQ==
X-Received: by 2002:a17:907:86a1:b0:c55:44b5:8cac with SMTP id a640c23a62f3a-c59ea7f87a7mr1419100866b.15.1798517050819;
        Mon, 28 Dec 2026 20:04:10 -0800 (PST)
Received: from debian13.wyjok.lan ([185.12.23.156])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cbe8asm827817966b.13.2026.12.28.20.04.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:04:10 -0800 (PST)
From: =?UTF-8?q?Mateusz=20Trzesi=C5=84ski?= <matjss3346@gmail.com>
To: conor@kernel.org
Cc: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	guoren@kernel.org,
	qingfang.deng@linux.dev,
	rabenda.cn@gmail.com,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] riscv: errata: use the T-Head cache operations on the C908
Date: Tue, 29 Dec 2026 05:04:07 +0100
Message-ID: <20261229040407.70357-1-matjss3346@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221-imprint-pasty-8ac577d2c6a0@spud>
References: <20261221121140.36526-1-matjss3346@gmail.com> <20261221-imprint-pasty-8ac577d2c6a0@spud>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_200413_262688_59F150B8 
X-CRM114-Status: UNSURE (   9.18  )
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
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Conor,

On Mon, Dec 21, 2026 at 11:00:01PM +0000, Conor Dooley wrote:
> No adverts in commit messages.

Sorry about that. In v4 that note is below the "---" line:
https://lore.kernel.org/linux-riscv/20261229035237.69657-1-matjss3346@gmail.com/

> If Zicbom isn't usable here, do we need to force disable it so that
> checks for it return false?

Inside the kernel the T-Head operations are already used everywhere:
dma-noncoherent.c and pmem.c call the registered cache ops before they
get to ALT_CMO_OP(). But user space still gets CBCFE and sees Zicbom in
hwprobe, and KVM offers it to guests, and they would use cbo.clean
without th.sync.s. So yes, I think it should be hidden.

v4 does that: the T-Head CMO erratum marks Zicbom as unusable in the
early boot stage, and riscv_fill_hwcap() then clears it from riscv_isa
and hart_isa (so ERRATA_THEAD_CMO now selects RISCV_ALTERNATIVE_EARLY).
On the board, /proc/cpuinfo and hwprobe no longer show Zicbom, cbo.clean
from user space now gets SIGILL, and the test with four sending cores
still shows no bad packet (0 of 27 million).

Thanks,
Mateusz

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
