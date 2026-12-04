Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ACD7606A322
	for <linux-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 16:53:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jCxPhJIe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OB18Nm/x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Cc:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=1CCgiBjGk36SyGhJIzMQu/IkU99pVC11lrRBEwbV2TQ=; b=jCxPhJIetQ/zGBOYGKFwQ0Ewis
	vzTj5pnIKgARUqQXpx7WOJ3EKM05xcP1CX96RPubqV8YOm7kYI6D/r9ZMugV8Ri9Z+z+vpHPHuGWL
	Lv4y7kKCj89++dFJzSVIG82l4ele8SAJ1k+TEUXnAAVp9TvHMzGB4Dws7B2mZ+KIQFWwiy8UyA0fv
	NZeibd1xGoIsrGp9GTgiYM53ftR7B+gpRajIzrMiAS17sOVnLeH1NK208mte4VeH1LNoiT0q7+zrp
	OPUWhqX365VjJ6a6Yn9cEA+LUp78Pmi8He3OhuIFEqcQ1gQTFhZ04vrRF6uGXr26xvsLtrA+Ybb8h
	rTy1+X7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWX7-00000000z1Q-1fKi;
	Fri, 04 Dec 2026 16:53:18 +0000
Received: from mail-ed1-f44.google.com ([209.85.208.44])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWVZ-00000000yx3-1u11
	for linux-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 16:52:35 +0000
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso1278361a12.2
        for <linux-riscv@lists.infradead.org>; Fri, 04 Dec 2026 08:51:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796403096; cv=none;
        d=google.com; s=arc-20260327;
        b=LsEftozqGGniFahd0a59w8oXyFXYhxDmOHGd87cwBvNb9dHqTKtSAcACbM1NSLXfS1
         VbaloomBwjafmiZHFuIW32jIrD1XqcUOA+4lSh1kn1CF6z/W1pp38+9bOboWWw5dzCYx
         ns/a2Uvcni6Hg6b7i/Z775XH+Qkzr2N1WZLKvj6lAWAU1KhYrNY4NSlVt4jyyncwGVIU
         YRA0xC4MmhxeBZE6HYVOifCVJqQgplXjscj7wH7yjenmED9B2XAY3wguyxAlIkT5qZNJ
         UH9ngQHus2Szg8A4aI7ModRS/oUDu8TyA3APQIU/OKvp+yLlJmvuiQeCWBIHOtw7Njqt
         qxtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:in-reply-to:references:mime-version
         :dkim-signature;
        bh=OrcddwQWiXLOJVssfDe/f0TQZAtYRHpVQsg2Hz+ds74=;
        fh=rzLPx0ygiOuCzLgamfukv1urybyb5lXMcmSRTRGpPWU=;
        b=TwcDxa4iDJJ96bVczEohE5pKP24ktH3kAXlF7SB9DuCihmTJGQtOZbFfEVwI09wJ8t
         L7HZlcCt3uWoKMC6tD9rzKogAvyeZHXYTKFkMErKdjdq91FdLzjEJ0YqxE20ZzEydxMX
         3DPVzaY3F2sEL6CphDJeHSu2JHd4qlZIx7hF8oIAaJrKfMlt0DiLxKf02DIXLQWR1pk0
         nHDSCWnCFTc/GlV+hDICvAxgzELBlclLK9eQLBHUrjNWqzG+BZRwN0bYLfTMG7IuHEzd
         1g9P3nbM62Zp0mi6Et4g25M85p8C2hhARo9Iv6kt0pQ0ebVzE93mvQHC2qGZUg8zVKG8
         8eOQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796403096; x=1797007896; darn=lists.infradead.org;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OrcddwQWiXLOJVssfDe/f0TQZAtYRHpVQsg2Hz+ds74=;
        b=OB18Nm/xfDDZuXd+LVc6Eu18aUH+6B9BRaiuUnP+CU1NJkbR+3xo8NUG03vV4GusQE
         S6xJ5wTNO9QqdLxNYkpxiQdRFoChyKECOf8pTzUfXl14h9mt6TvqGQKX/tdpqP5zy9bx
         u+V67iAUQRRcXzu8YeNkqtiP4C8qctPv9Zr+NVRMEwST7umwS3Mevu+K8ARaqgiSe9Xn
         aOTTRJN0QB5WuWHEUvEWIDpOYjoFhYBL45x7798PwycawUkB8ItBppF2qbJuuSUxaWTK
         RGKkHtyah7scVeIMvA0Z7ilePV4rHE2D2nN60IZAMFGbuXFuYI3vmvlV2tTNbrC+15e5
         LckQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796403096; x=1797007896;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OrcddwQWiXLOJVssfDe/f0TQZAtYRHpVQsg2Hz+ds74=;
        b=RQLeAUjuvwHCevvZIbubqrjHaizthjFhMN0fQF6lmxEpyd8y6kPiJe0Q5xVde9Ghhd
         7yYvpk0Kbkcc4edZ+pdon71eQzUS3/RCSt2YXYQ+ybBysM5ucECn9K5k1HDBWmCm+PDH
         noi2U0p8EFb3+dQvpSCii2Q+U5adJrgCaTPl1Ci84h5vA7g2ui3UzZHXY6y/YmOw19H6
         bJOLBLRyQUSR0KT2wLsziMJvOGHmUU9kD/TghD6/PZAcqA8ZcS6B5YZa4DZvhfKQ3CEt
         QQqv5qkIR3AlRRHCBxZoIusMxNbIYOso4fE6HNROR0mygL421bfQy8od+l/lu4wwUYLx
         A9mw==
X-Forwarded-Encrypted: i=1; AL+hErERioI5u1mxyQ8hEKU0fPQx0M38xaF4I9vWaJUg8MLA0evsTkWk/hPNCUrIfggkvjVNWolT5ESyXL58Qg==@lists.infradead.org
X-Gm-Message-State: APuU4Z//W1WqF69ezBtrQeRXMmsyA5Y1uJpIwEhdw/nERs5f5DQ7tOZz
	p75/gw7Z9KMPA7/IOMLy0Jvgzaavaaz3guMgpe12xDdmA0YfMWewCkTLdltZ8xh1yh1vESXNUJ7
	dGDSyRhCyEEtntPJnSEasCj1VmORsm3TuLx0+
X-Gm-Gg: AZFdTZcpz4f0eCBS2AD+tdLMWXpHr0sdfGAK5nBFvf1RCExhTdahxyepJKAEjZo1UKd
	3yEy0EcqNOoqSC42cXI8pyvu61oDD4Uv14RRCFiQX/SCEUwgnjGeF6f4zwHY9ZZvbf2xvrjsjNI
	MabLzNiUfo8Y6Y9wBUB1bJ4l7aH5UN70sRERFI9ni7Vvb1+uXMe8dT+CyWudXEVO4DJ9iWzk1Bo
	TTEyZiYOSvGdVfX4XkMouHZ0Xf2hZf4MIqTIL1fw62AMJylbfB7Jyu7NYV93ioylmhbK0cK2f1U
	iXKFeFSEI+X829t1GTDPoMrhNrpAbwt5AIOQFQeWogxcq3fjI0KeRMUrPp9UflDXq2TDdgkOMhs
	M7atJl+VcGYIhoBQIt0dL2QMwrxODtpjXlZI=
X-Received: by 2002:a05:6402:4445:b0:6ba:85f6:9b4b with SMTP id
 4fb4d7f45d1cf-6bcc125d15fmr1850886a12.41.1796403095743; Fri, 04 Dec 2026
 08:51:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261118104935.1716-1-linux.amoon@gmail.com> <20261118104935.1716-2-linux.amoon@gmail.com>
 <awS8c3RFkv1D07dc@aurel32.net>
In-Reply-To: <awS8c3RFkv1D07dc@aurel32.net>
From: Anand Moon <linux.amoon@gmail.com>
Date: Fri, 4 Dec 2026 22:21:19 +0530
X-Gm-Features: Aa3M54q8QL3GEx5LtmV91E_Y2ckxKIY5BCaYULjfx5j4VnsA84tG-f-ny5C8eKQ
Message-ID: <CANAwSgSbA4h72k33EsHk22eVez8=UG3RBEaP1KmQJvJoAPLTQQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] riscv: sbi: Register SRST handlers with firmware priority
To: Anand Moon <linux.amoon@gmail.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
	Andi Shyti <andi.shyti@kernel.org>, Sebastian Reichel <sre@kernel.org>, Yixun Lan <dlan@kernel.org>, 
	=?UTF-8?B?UmFkaW0gS3LEjW3DocWZ?= <rkrcmar@ventanamicro.com>, 
	"open list:RISC-V ARCHITECTURE" <linux-riscv@lists.infradead.org>, open list <linux-kernel@vger.kernel.org>, 
	"open list:I2C SUBSYSTEM HOST DRIVERS" <linux-i2c@vger.kernel.org>, 
	"open list:SYSTEM RESET/SHUTDOWN DRIVERS" <linux-pm@vger.kernel.org>, 
	"open list:RISC-V SPACEMIT SoC Support" <spacemit@lists.linux.dev>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_085157_448994_71C9B7F6 
X-CRM114-Status: GOOD (  24.61  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi All,

Gentle ping. Any more review comments on this patch?

On Tue, 24 Nov 2026 at 03:51, Aurelien Jarno <aurelien@aurel32.net> wrote:
>
> On 2026-11-18 16:19, Anand Moon wrote:
> > The SBI System Reset (SRST) extension currently registers its poweroff
> > handler using register_platform_power_off(), which assigns it a lower
> > priority than the default PMIC poweroff handlers.
> >
> > On platforms where OpenSBI handles system poweroff, a PMIC handler may
> > run first and perform I2C-backed regmap operations in atomic context,
> > triggering invalid wait context and scheduling-while-atomic warnings.
> >
> > Register both SBI SRST restart and poweroff handlers using
> > register_sys_off_handler() with SYS_OFF_PRIO_FIRMWARE. This gives firmware
> > handlers precedence over default-priority PMIC handlers and avoids
> > board-specific workarounds in individual PMIC drivers.
> >
> > Defer handler registration to a device initcall because sbi_init() runs
> > during early architecture initialization, before dynamic memory
> > allocation required by register_sys_off_handler() is available.
> >
> > Preserve warm and cold reboot selection, retain the existing legacy
> > poweroff fallback, and report handler registration failures.
> >
> > Cc: Troy Mitchell <troy.mitchell@linux.spacemit.com>
> > Cc: Aurelien Jarno <aurelien@aurel32.net>
> > Suggested-by: Aurelien Jarno <aurelien@aurel32.net>
> > Signed-off-by: Anand Moon <linux.amoon@gmail.com>
> > ---
> > New patch:
> >    Link: https://lore.kernel.org/all/20261110061429.2036-2-linux.amoon@gmail.com/
> > ---
> >  arch/riscv/kernel/sbi.c | 43 +++++++++++++++++++++++++++++++----------
> >  1 file changed, 33 insertions(+), 10 deletions(-)
> >
> > diff --git a/arch/riscv/kernel/sbi.c b/arch/riscv/kernel/sbi.c
> > index af1ccea222f1..ab6e5bf25411 100644
> > --- a/arch/riscv/kernel/sbi.c
> > +++ b/arch/riscv/kernel/sbi.c
> > @@ -512,23 +512,50 @@ static void sbi_srst_reset(unsigned long type, unsigned long reason)
> >               __func__, type, reason);
> >  }
> >
> > -static int sbi_srst_reboot(struct notifier_block *this,
> > -                        unsigned long mode, void *cmd)
> > +static int sbi_srst_reboot(struct sys_off_data *data)
> >  {
> > -     sbi_srst_reset((mode == REBOOT_WARM || mode == REBOOT_SOFT) ?
> > +     sbi_srst_reset((reboot_mode == REBOOT_WARM ||
> > +                     reboot_mode == REBOOT_SOFT) ?
> >                      SBI_SRST_RESET_TYPE_WARM_REBOOT :
> >                      SBI_SRST_RESET_TYPE_COLD_REBOOT,
> >                      SBI_SRST_RESET_REASON_NONE);
> > +
> >       return NOTIFY_DONE;
> >  }
> >
> > -static struct notifier_block sbi_srst_reboot_nb;
> > -
> > -static void sbi_srst_power_off(void)
> > +static int sbi_srst_power_off(struct sys_off_data *data)
> >  {
> >       sbi_srst_reset(SBI_SRST_RESET_TYPE_SHUTDOWN,
> >                      SBI_SRST_RESET_REASON_NONE);
> > +
> > +     return NOTIFY_DONE;
> > +}
> > +
> > +static int __init sbi_srst_sys_off_init(void)
> > +{
> > +     struct sys_off_handler *handler;
> > +
> > +     if (sbi_spec_version < sbi_mk_version(0, 3) ||
> > +         !sbi_probe_extension(SBI_EXT_SRST))
> > +             return 0;
> > +
> > +     handler = register_sys_off_handler(SYS_OFF_MODE_RESTART,
> > +                                        SYS_OFF_PRIO_FIRMWARE,
> > +                                        sbi_srst_reboot, NULL);
> > +     if (IS_ERR(handler))
> > +             pr_warn("Failed to register SBI SRST restart handler: %ld\n",
> > +                     PTR_ERR(handler));
> > +
> > +     handler = register_sys_off_handler(SYS_OFF_MODE_POWER_OFF,
> > +                                        SYS_OFF_PRIO_FIRMWARE,
> > +                                        sbi_srst_power_off, NULL);
> > +     if (IS_ERR(handler))
> > +             pr_warn("Failed to register SBI SRST poweroff handler: %ld\n",
> > +                     PTR_ERR(handler));
> > +
> > +     return 0;
> >  }
> > +device_initcall(sbi_srst_sys_off_init);
> >
> >  /**
> >   * sbi_probe_extension() - Check if an SBI extension ID is supported or not.
> > @@ -677,11 +704,7 @@ void __init sbi_init(void)
> >               if (sbi_spec_version >= sbi_mk_version(0, 3) &&
> >                   sbi_probe_extension(SBI_EXT_SRST)) {
> >                       pr_info("SBI SRST extension detected\n");
> > -                     register_platform_power_off(sbi_srst_power_off);
> >                       srst_power_off = true;
> > -                     sbi_srst_reboot_nb.notifier_call = sbi_srst_reboot;
> > -                     sbi_srst_reboot_nb.priority = 192;
> > -                     register_restart_handler(&sbi_srst_reboot_nb);
> >               }
> >               if (sbi_spec_version >= sbi_mk_version(2, 0) &&
> >                   sbi_probe_extension(SBI_EXT_DBCN) > 0) {
>
> Reviewed-by: Aurelien Jarno <aurelien@aurel32.net>
> Tested-by: Aurelien Jarno <aurelien@aurel32.net>
Thanks for your testing.
>
> --
> Aurelien Jarno                          GPG: 4096R/1DDD8C9B
> aurelien@aurel32.net                     http://aurel32.net
Thanks
-Anand

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
