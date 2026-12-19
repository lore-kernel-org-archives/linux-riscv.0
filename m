Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFF7E606A32F
	for <linux-riscv@archiver.kernel.org>; Sat, 19 Dec 2026 11:16:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qGdC7quo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=upnwZ83l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gtq+IHuzlNI8qB7Ygiulr0BWHFo7EEnaB323YnlbQ00=; b=qGdC7quoowSV44y7zadpqtAEmI
	bS1EaSB465WyiUjvWUOaStaxoGgPN0wOL/w3kfTVpSJXBuul6nJOHLtVm2kUi7sC+VglC8jlSEDjj
	xQuJ1qhY5WXdEdBaSRwzIWHOoFSTzyExByWNe7y/DndU0wJ8G9X3lZZGm6l0KE/r2epD0f+/3gay6
	q/OkvSYCzz97CTlBITpY6lcNRDTTAVFcHBQxJdS3S9mJMA+JLUDQ+JGXkCcgoTQbaoe772sWT6p0I
	UcP5m8IU1YvMQGEZZJAd7LXMb4syx5hXR5PBkT6rtYRurce7me5scA28oR/76nFnGJiI81o+YHRpM
	XKUDovmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesQO-00000004eqT-0qaY;
	Sat, 19 Dec 2026 11:16:29 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesQL-00000004epq-0dPe
	for linux-riscv@lists.infradead.org;
	Sat, 19 Dec 2026 11:16:27 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4ee2f54783bso727385f8f.3
        for <linux-riscv@lists.infradead.org>; Sat, 19 Dec 2026 03:16:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797678983; x=1798283783; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kkAdnyr1CogkDrPR2+gK+3r/bw4qB0sOXOGihC1fG+o=;
        b=upnwZ83l+EZwrVzQRUua4zVVYRmBSpDay8OY1v4fJqyZMrwG6b+IBmDpN/BYiUv2Wr
         4WFOE+26u9jHgXGUWI2vLcLW2o1E/2dUs5BsYlr+S5N9scG/XaRV37XddGTfBe2VGzfh
         DZRkwBDpdj+HwDJiYDZ0q8T5A3jk+HzQx8dc3BwZCjJW4lbWM/elPd9FWUvLXbNiHBUA
         OyClBXYGk6gpE7fJPOEpr42TCGYoxAhLUym7DYf+pn4+gJXCdfq+rKmv2E3QIfs0Ny0P
         ouycZcBc71LlCl2II5xmYMRdUsDDMRvzq7MqLGwJnMssF581gaJzYZDo4tkVZy8G35Kf
         4ufQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678983; x=1798283783;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kkAdnyr1CogkDrPR2+gK+3r/bw4qB0sOXOGihC1fG+o=;
        b=kI+Kl2LAaqfxwIsQSLMb59Eu7Xonkeu7+rkFaGdnj58iOcg314agNf/VO+WNxXLGMk
         Tb/xpQZSnuYzhZP0QWLyZiszJb076hSX1dp20L7we1lZFxdoA1UyPmq5Kqy847+/b9fs
         K8Vk3Cx891ewEMwmqjKosWiBCsBts3TG1MimbBSTl+7pejkxK6t4fd65DewghTcOL8gn
         P2Wt/MSR9ohrsI1AXmmsdxojRl25rDuj1DWTmvvQvReM7M08arvNyREdQIFe7mItHONy
         UrHVdtC7h3DtQL9eYW95fuvU5Gr5FKQJKkxl4JZ//oqxJWo5jsoRZnuDFv7sq97ug/XP
         boyg==
X-Forwarded-Encrypted: i=1; AL+hErGQES9hLdLNMyyIbfMn038F7SovYTjPR3EnSRHIiHtNztHdEoDoQrUbCLFA1wedTAeRsl+C2pCVsdbGDg==@lists.infradead.org
X-Gm-Message-State: AB4q+uGjdQ2yvEZaCAE3lqUmdz+aZ3e8sKa5i9cD2YJnKQLTYINPqXQu
	f1H2YO6loB8BSEYNaJQfES+poctDHPcVDKCdLfgiThjFRMynnQnYEngkolbZ1w==
X-Gm-Gg: AZFdTZcuHfhg1ZpyGKnjT7TmDJkycKwP7Gt24kPRTpinZNtr4yjrxN6nN0dRqYhuleM
	Qd8ETOEp2BBldr466SPbKPxf/qpeYDtHx7JNNnNjvAYAHQMFVamNDmQPr16Ju3lQZXEylOf2siW
	jRFINtV4OUm5vUtfM7ukr7/71/QKyUelljXdlrtojFoJZUQt5NlAPsIYBInYSsb4f+yB5rMCxFm
	2SvZo+KomPRnjCxhY0OP3U4eI8eIWwrDqJ8inhwVT6KoMINMSRYBXlT8IbwOkmglXcvob1WTjeW
	14s1c9XO1ZcHq8MMHMz/mSCSzoVue+cXyr/i6VgM5snXD6f+UQBsnMLLgCofIP60PN6sqvNVNMQ
	2Vgxx3KzJigMcLuQPIrlTfTJJJ+JuBC72MlStHlc41wML1s8f4glCAYsgkYMDsYuukT4X4rDPj2
	TCfgw9lF9ffcVyXFHkyldjczOo1TeHxyUMiQHxKSdV+RGaRR7Arfx0SKnEU6UCTOqISitqp84ai
	lUKykQtjGiNd9g0H3QuYMz0BwtHUW7QOeut+q/IIw5o8j4o+OIi/hb3RcUzACDTkbg39gt4YJ4T
	zgsRAtYzUCvOE7KEJySfi+DXnBW7WtzeQjNh8HuiypRdmv8VSvQhBTKB5v0iWkw+3OEOfdJmRpL
	836onNvo6lhMkMvdiFSkB+LAcfaxauyggGf10L7t1P4YHsQafC0CYZ5wdjzrBYq2xFBLrEucRDH
	pvYoS0emTqG17qiGsIGhw=
X-Received: by 2002:a05:6000:184b:b0:490:88e5:92d6 with SMTP id ffacd0b85a97d-4eee4b00a69mr2232247f8f.49.1797678983031;
        Sat, 19 Dec 2026 03:16:23 -0800 (PST)
Received: from localhost ([2a0d:6fc2:4f8b:e900:ad2e:69e7:ce:7738])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4ef405b942dsm1486064f8f.20.2026.12.19.03.16.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 03:16:21 -0800 (PST)
From: Rani Hod <rani.hod@gmail.com>
To: Charlie Jenkins <thecharlesjenkins@gmail.com>
Cc: Rani Hod <rani.hod@gmail.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Conor Dooley <conor@kernel.org>,
	Eric Biggers <ebiggers@kernel.org>,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC 00/10] riscv: Add support for rva23
Date: Sat, 19 Dec 2026 13:14:08 +0200
Message-ID: <20261219111556.1126554-1-rani.hod@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <9325a1ab-62e7-e61f-ab55-cc06b582a23a@kernel.org>
References: <20251210-profiles-v1-0-315a6ff2ca5a@gmail.com>
 <9325a1ab-62e7-e61f-ab55-cc06b582a23a@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_031626_085861_39F2AA71 
X-CRM114-Status: GOOD (  12.20  )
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 14 Jan 2026, Paul Walmsley wrote:
> - Continuing that line of thinking, I think we'd want to see some
>   performance measurements after these patches are applied, on
>   hardware, for both RVA23-specific kernels and non-RVA23-specific
>   kernels, and the latter on both non-RVA23 hardware and RVA23 hardware.

Some measurements for the part of this that is about letting the
compiler emit extensions, from a non-RVA23 core: a Siflower SF21H8898
(XuanTie C908 cores), where we build the kernel with Zba, Zbb and Zbs
added to -march.

Kernel 6.18, GCC 15, software crypto in tcrypt at 1 KiB, speed against
the same kernel with the stock -march:

                   +Zba/Zbb/Zbs   +Zba/Zbb/Zbs and -mtune=thead-c906
  SHA-224/256          1.41x          1.48x
  SHA-384/512          1.26x          1.33x
  MD5                  1.18x          1.45x
  SHA-1                1.12x          1.17x
  AES                  1.01x          1.16x to 1.20x

The stock kernel already uses Zbb through alternatives in a few
hand-written routines, so the gain above is from the compiler's own code
generation. AES gains nothing from the extensions; its gain comes from
the tuning alone.

This only covers one of the cases you asked for: a kernel built for the
hardware it runs on, against a generic kernel on the same hardware. The
extension kernel does not boot on cores without these extensions, so
that case does not apply, and I have no RVA23 hardware.

Charlie, the OpenWrt port for this SoC carries a local option for this
for now (a free-form string appended to -march, under NONPORTABLE); I
would rather replace it with your framework once it lands, and can test
a resend on the SF21.

Thanks,
R.

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
