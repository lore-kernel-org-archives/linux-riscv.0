Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E1F4606A31A
	for <linux-riscv@archiver.kernel.org>; Sat, 12 Dec 2026 00:06:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gc2yKFhT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hl6IqErJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=2AiUO4q5uF4R3WIrKhkDVt1VYOWlwZebic9DrVT/Q5s=; b=gc2yKFhTduP7o+EHmLNKMs3uDS
	kuAr4auwqMtIqBSEWRpXuFQ2zdp6iOc+/g7sIfzAfnYHIYIZvTXX2QH3CxDBp7Ufd/eGAvQKSJUdP
	KsXAEmhL/Vri4YOEpGBL3oM10/8nZ80p6v7/LHGoBr2nO8sNGBOZA2plTZdztiTj2YG5hpf35uyp1
	6q9/0VUsnDid7duDTRv3Mf9H5vtbqaKLMafyU0fevP0gvqjQs2q91040lHfwLIPaU7eJvI6NzarTB
	9lcWzqPov8FrLBaNRu5NCdwZQIlBGuValaqg370qC6VAkym2Pu8vdleLpIctTMczPmPsluTJW/veO
	Ssv+QDiw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcAcq-00000002E93-3blv;
	Sat, 12 Dec 2026 00:06:08 +0000
Received: from mail-pf1-x448.google.com ([2607:f8b0:4864:20::448])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcAco-00000002E8D-28R1
	for linux-riscv@lists.infradead.org;
	Sat, 12 Dec 2026 00:06:08 +0000
Received: by mail-pf1-x448.google.com with SMTP id d2e1a72fcca58-8e1b177df04so924365b3a.0
        for <linux-riscv@lists.infradead.org>; Fri, 11 Dec 2026 16:06:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797033965; x=1797638765; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cdCRumTW5akqkV6bxCkQwa5z6BAACEIC6KOtePXIPOk=;
        b=hl6IqErJTAHttYXs3uL0f5qJhW97f/YUHEHiA8aaBcNrlehwLxQan26xfzQc8hC+4R
         aEx7tCr4ZjxVCm3IdOmbIG3dOsN+7GXHF8G39bAI5ZBwM1OA5TKFCCg91o1QeV9J8Tud
         UjR04kQTjd2oLQRWL1vsa+xYoPYAyiE7iFghM4Vc51IBiizVm47o3xacZZvIXhCLd80G
         EB7DutjRxvX4TxTBLFCU61KlnSg2CTn6HpZHH9XIvJ/KRzjn4npeKSqzTEyceGbh0F2c
         Ht7Edy0ACixcw/6OdR91hBilO/fLxmBnx4xenpyEo2EXntJ1i5pf1bS0uUnkPnyDUETa
         kNKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797033965; x=1797638765;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cdCRumTW5akqkV6bxCkQwa5z6BAACEIC6KOtePXIPOk=;
        b=F9PsktJaiFgoJghsIZzq/zc8GjmvwBdojwGTpp3Abmj22LCt5denbInYTrFgBizHXg
         ycnxTZAkG6Zo5kytFutfDTEFVECu8mLiwGyWs2vaBlWnls3JL9rMG83XrowGwNgwBt+w
         WAuRy17tfcCgeFMMjPx0CebwMPj05MjSQPGYK7WMhwO0f9V1MXZrl6jGXF83kLS1ioMJ
         PM6Pk4xXAh6qgd9up62/4RqQ4DkXIUXtEzVO4+mpC01aWwhDScD/ULeGUO7znOkRphYc
         8dN/fDuLFCinzIIopy89HdoM2TZGbYM8fHZ2mFki3dz6oxAnq0nQdIrIkEPqi6xCr04b
         0FjQ==
X-Forwarded-Encrypted: i=1; AL+hErGszs3maJ78vyZK24Ekr38oFJi142qp4q5AyR25ZgWBI00IDJzZBmQhnsgQ0EZ9+qfMl9+YzBrP4W0aQg==@lists.infradead.org
X-Gm-Message-State: AB4q+uHiXfA2OElNcJdKfDA6oV742QIOa3r+66wXGplXz/JaD/rxuNJY
	YxKp/nggtl9cFbBXtpO7fgutxfSQpxzBNbEUFoVsqf0DwESHovPH5ttlihrwZ9n4ZGArOpEUa8Q
	PmZNDPUXh4Wx0PTktv3iNqBeKXTMwXutq+g==
X-Received: from pfbhw21.prod.google.com ([2002:a05:6a00:8915:b0:8e0:5884:671d])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:1ad1:b0:8e1:bab1:bc2 with SMTP id d2e1a72fcca58-8e985b7507emr209902b3a.47.1797033964734;
 Fri, 11 Dec 2026 16:06:04 -0800 (PST)
Date: Sat, 12 Dec 2026 00:06:04 +0000
In-Reply-To: <20261022115218.1937861-1-qirui.001@bytedance.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261022115218.1937861-1-qirui.001@bytedance.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261212000604.1124127-1-rathodpriyank@google.com>
Subject: Re: [PATCH] ACPI: APEI: GHES: Cache EFI memory attributes
From: Priyank Rathod <rathodpriyank@google.com>
To: Rui Qi <qirui.001@bytedance.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H . Peter Anvin" <hpa@zytor.com>, Tony Luck <tony.luck@intel.com>, Hanjun Guo <guohanjun@huawei.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Shuai Xue <xueshuai@linux.alibaba.com>, 
	Len Brown <lenb@kernel.org>, Chengwen Feng <fengchengwen@huawei.com>, 
	Jonathan Cameron <jic23@kernel.org>, Punit Agrawal <punit.agrawal@oss.qualcomm.com>, 
	Osama Abdelkader <osama.abdelkader@gmail.com>, mrigendrachaubey <mrigendra.chaubey@gmail.com>, 
	Peixin Xie <peixin.xie@linux.spacemit.com>, Vivian Wang <wangruikang@iscas.ac.cn>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Ricardo Neri <ricardo.neri-calderon@linux.intel.com>, Dexuan Cui <dexuan@kernel.org>, 
	Dave Jiang <dave.jiang@intel.com>, 
	"Fabio M . De Francesco" <fabio.m.de.francesco@linux.intel.com>, Breno Leitao <leitao@debian.org>, 
	Terry Bowman <terry.bowman@amd.com>, Dan Williams <djbw@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-riscv@lists.infradead.org, linux-acpi@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_160606_552212_B647B1C7 
X-CRM114-Status: UNSURE (   6.71  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hey Rui,

On Thu, 22 Oct 2026 19:52:06 +0800, Rui Qi wrote:
> Return the end of the matching EFI descriptor through the APEI memory
> attribute hook and let GHES reuse the computed page protection while

Nice optimization for fragmented EFI maps on arm64 during error storms.
Heads-up that the `arch/riscv/include/asm/acpi.h` hunk doesn't apply on
mainline yet since `arch_apei_get_mem_attribute()` isn't upstream there,
so it'll need a rebase if you're aiming to land it standalone (and
initializing `*end = 0` on lookup failure would keep the helper contract
clean for callers).

Thanks,
Priyank

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
