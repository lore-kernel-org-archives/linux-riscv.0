Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 864CF606A33F
	for <linux-riscv@archiver.kernel.org>; Tue, 22 Dec 2026 07:11:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rSfDLXtl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wfp4qt5r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Z2c0uPHQoBDfIgxO+2pw/545YH5AKLCNbxDLzOCsyUA=; b=rSfDLXtl3yPWL0FSDC3jWU8gRx
	DtIWxgTa3SJ3m5ewdeQDR2WALATq55LSQL9JLyXTZ3Pz7PidWTeNaJq/Iq9tKjR2WvpmxiKwPSGyI
	TP2ElyCRmeFsRUhayv5ORaIeGkFrofp863o6M72vbZc+CW+vyA3vffzOxkyhCK3SIgYS8oLSE4fvi
	KHF5KwDxn+dZhuAhT+mh/F6CkkQdz/tEpokZGNdM7KXcXoLZgDZW7sNudul13HRd8Y0Y/a2XCY5ZQ
	1cqc+6wlBf1KTYqT/QF/fSJJBrtHk3LkgQt40zQTvdO4FAYrNlhjjQPXp0H3Jp5x4mBb2/FKy1tvT
	YAumDlzA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfu1l-00000009s7B-2xes;
	Tue, 22 Dec 2026 07:11:17 +0000
Received: from mail-dl1-x122d.google.com ([2607:f8b0:4864:20::122d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfu1i-00000009s6X-1Cw1
	for linux-riscv@lists.infradead.org;
	Tue, 22 Dec 2026 07:11:15 +0000
Received: by mail-dl1-x122d.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so703367c88.1
        for <linux-riscv@lists.infradead.org>; Mon, 21 Dec 2026 23:11:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797923473; x=1798528273; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R/Qf6mL8vxZ9oN1hZtaJf28flPschXQxvK4pylfgVcw=;
        b=Wfp4qt5rxa7Lwt7mvIlw/kJlXITmF9aObB2x2O/Yf635zW2DRBsEvo4BWxfl+4+SB2
         3ltaqAxB7sh/eiEIvOHy2Aukug67WM5Bc14xjZPbVoMjm713ocJqkUSiObvNfYGUtCfW
         +Btu8D2Ms9zL+1R64ol37fbAsIUJ6I/ErOmbVYBU3M0ScBZLU4bw8IaPNMrCkHiDtIm0
         y4uaVSxa7VrgeYhH5D2hRnaGXNqL9Bx+7Mh7I4p0Nb4imeEmwhEEhZDla/3HP8tJQtMa
         zeQHA6B3aSB4lK2dbA4EOsamrLf33I6esKAcJsLv3hUJ+2EDl7B8BJoi5rWaAyd8xdEQ
         UD3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797923473; x=1798528273;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R/Qf6mL8vxZ9oN1hZtaJf28flPschXQxvK4pylfgVcw=;
        b=AC5HBhhu7mcDLQEQrej3bWhRto6b3JNwxWlQvzTSbKSrosjJqbNox+VONLmrQp65A4
         pknzH9L5YGfCC1QoOVgoJLnj14v0CVi0ULvjNpU8R0VMIUMhwMZQotNzQA5efwyyI11C
         O/Isz4u4Sld2+XKkq5Gsq/UvsbErP0DBeSdURF/y0CGi7tVMCGqIErfmFeO/LBARgFy1
         2vmZojc9/Z02MWpYnp4HM4U1UCQ4zBbfh9oex/CR7StLkeHMZQkZIJBxf01Yy6JEzuDx
         ERyUQZulgJQ+1suhLZ0XScfnpQSQVmuEm84X5AoPdeevO4v46dva/sB//0PFEi80UdkZ
         9HbQ==
X-Forwarded-Encrypted: i=1; AL+hErEkIxYW0Mi93TiGCX3mCWN1P4BXOKlnX6b0VKJav1xgk9fxm66zi61tf6Ea+5NTeGO6tghFc3pziYn9lg==@lists.infradead.org
X-Gm-Message-State: AB4q+uGKtM29Y1nD6fDb6L7dSsJSJhA/42T6Ev2vJ2Nz8k1/4Q5Pb4v0
	vf24bGukUGCkKiJ13LobxlPrRzd4Z3Bgs4ciNFYjb4b9+FwkhAoQQmpQ
X-Gm-Gg: AZFdTZddyCptTSg93hcPfTlRz4Wg2HOvuAW7MmWt1BSOXIFaWhNQloHQUjlhuydr2j+
	IOo3fRI736up1YHPbeca1YUg6RsuajnOST4RDC033ge2G3bhuFK25xLn+0Saw26hiNULAk8Q+ZB
	vymNRG6fLEjCLBL9pVoNsE2q5KHAiDvxwMQRfi9beGuRpc3biDDQq0RIb2RS4drkTPSC4y0r8GM
	/7QpMv503I/A9oEaBoRcoCxuyrwj/XUx5hZW/V3cE3bZpUK2AHPQANKCdkM+eSo4reWBgLhq/Yx
	v9dINGtYNvWoJVEIJwqKCEixdbnNf+MbpZZyogcilsE0nF4SNlRERjVfTHqPbbzneF1FUDmUVeB
	Gj6aEU3CVLqhjQiDeZ3kQV8jcijcCGaX5cHiZAGpsro7chzx70nVPVicUQCTf9RwgbEu1k9OuSc
	QVOvZR4sfuU9I523HswX0OZ8CjEfleuJT0Tne9laYmrf+OpwPDMfZDtgjoFa+SkSjvQ7XSDZ+jR
	e8giXqi7d8lzj0eHxonASEDH8lG4TdtNsaiwNCRNEqfwZMc/xhNxXMS46jMxHOwYWJxmh/sVQ/8
	UTJZ4dAJ5rdTCAPZWEQVS0+UJt/7kLhsSsx9PLqPMb1iJa58uLycxHTvyHSbgnqeeCrpJhTYFQW
	lzTakxRmUEiuTxYh0tnptxaohqh44/Tbc0cXR/sGBcgztSfADzRsp9X3Q46tCKg/YWX3+7fg7
X-Received: by 2002:a05:7300:504:b0:379:f7aa:1013 with SMTP id 5a478bee46e88-38b182a901cmr1628175eec.15.1797923472985;
        Mon, 21 Dec 2026 23:11:12 -0800 (PST)
Received: from Developer ([102.70.111.57])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm36000863c88.11.2026.12.21.23.11.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 23:11:12 -0800 (PST)
From: Seke Kazuru <kazuruuni@gmail.com>
To: Mike Rapoport <rppt@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Alexander Graf <graf@amazon.com>,
	Chen Pei <cp0613@linux.alibaba.com>,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] kho: restore the linux,kho-scratch device tree property name
Date: Tue, 22 Dec 2026 09:10:54 +0200
Message-ID: <20261222071055.597-1-kazuruuni@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
In-Reply-To: <ayesLWYsZz_OB3H1@kernel.org>
References: <20261216102159.1434-1-kazuruuni@gmail.com> <CAL_Jsq+3MBrU14r+Zr1XvvqHc_0nSR-+sAPWCQ0q-7xree9L2w@mail.gmail.com> <CAJATrkyeXgE3Ghqv381xzv-Sj846pB9eet=b7YF_m0eyB0Pf9A@mail.gmail.com> <ayesLWYsZz_OB3H1@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_231114_353218_5F3E793A 
X-CRM114-Status: UNSURE (   9.27  )
X-CRM114-Notice: Please train this message.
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

Hi Mike,

On Sun, Dec 20, 2026 at 12:21:33PM +0200, Mike Rapoport wrote:
> Please don't top-post on the Linux kernel mailing lists.

Sorry about that.

> https://lore.kernel.org/kexec/20260811162642.3504565-1-pratyush@kernel.org/

Thanks.

> The renaming series should have bumped compatibility string, that's the
> only fix required.

Agreed that the string should change. One thing on arm64: the
compatible check is in kho_populate(), and early_init_dt_check_kho()
returns before calling it when linux,kho-bootmem is missing. So with
"kho-v5", an update from v7.3 on arm64 would still drop the handover
with no message. On x86 the receiver would print "incompatible with
'kho-v5'".

Would a two-patch v2 be acceptable: bump KHO_FDT_COMPATIBLE to "kho-v5",
and add a pr_warn() in early_init_dt_check_kho() when linux,kho-fdt is
present without linux,kho-bootmem?

Thanks,
Seke

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
