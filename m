Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F39FB606A31A
	for <linux-riscv@archiver.kernel.org>; Fri, 25 Dec 2026 05:04:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Delo7m4p;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qNRvFWyp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+nLk5CJ66inUNfhBm22UwT5pMCj+HNWNhJy3N102DDI=; b=Delo7m4pUOgp7NdnGlPnGkvz96
	+MsKBliHXpfjOMpnPLHKU3wiG5KLyvQa+j4q5HVf1+c7V0yR61c+GsFo3Kee53HqRvoF4WG2YkHsp
	IvTBS9Er7NmUacP4zYKep7Mq67uyCbDFpuE9moZq0TKmasR+Eu/wCC+PX9UTPFbPY6v0Qi0hFEKez
	KzpYsNTaeKL9XS84EZ3hDCJnLt8OlJ6zewmpEguK4lYqFgHZ6QMSl4FsLwpn7Ctf88jnqasJIJqGm
	pCdHRUB3w6n1/gsrSxX9KgZWFEtdz0l7rfdYPoQu4vqqc1sZam1ijRlGMFgJ1XEO56Al6DZmTucAz
	8Ghul/tQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgxTC-0000000G2AJ-2fdB;
	Fri, 25 Dec 2026 05:03:58 +0000
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgxTA-0000000G29y-159H
	for linux-riscv@lists.infradead.org;
	Fri, 25 Dec 2026 05:03:57 +0000
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-386bd881d39so4116326eec.1
        for <linux-riscv@lists.infradead.org>; Thu, 24 Dec 2026 21:03:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798175035; x=1798779835; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=doLula33ZWqM4fWQRabtCTUxx6BqOuHL5Wcj2fNQSF8=;
        b=qNRvFWyp8ZJH7F9StY8/tVOuAkKjrHy/lI3ScRidlomcxfR9CCNy5GYzvBfDNTplXX
         CBYo8t1oufO5MdynqGTX4vM1Yx+dwge23E1rWcTLte63eeNCPX3gWwfpsIDzSFYdGYkC
         TPbT/CJPOX1vAXShh2H5flE6y+V2Hm2uBgCNN9VSdkosKOwxsHYDJE2UHkOLeaX/mkGN
         nZ3lKJfIg4x8ojLde//H70I4/UsCHRD/yl+K2fM3LkPI1Mdhw4aA+rgJGeWdndHx5gdr
         mBE9CjcaiMdwUzP7iJT5lXblDghrm9oqMdnnMt7Zl7G5T/rj1YTjsVcxF9oIN+J52fHq
         Fh6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798175035; x=1798779835;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=doLula33ZWqM4fWQRabtCTUxx6BqOuHL5Wcj2fNQSF8=;
        b=n8vwz/KNndnQ4IRKvP+kUuFnU+yTBL26/onpJYNJCtNRTksUKDvFc6GVByDr6L+ZxK
         StEATDLnbwP37U7Uvq5sXXUAK70o3J6wrZ4pP2GJCak0C8sPlpG+NNzFr4A/fSivmYCo
         fAqihwHa3/NsjK9/CK9HAf5ZcKKpdu/TEMlaBlKR+RQ/a6px9lMGLVNXuzeKfEjcicS6
         FleZYPLg+xQk2Otd7lVGXrvu8wlHRnwdHykvsQv8knWG4P7lPooANnMVF/ICfgjTc1fv
         bayPdCp0jaqUEypgqiTK5m0a/NiQ314gfvvgy33M5TEqYUuDTOX8CjFqBy1nV/akV8Yj
         uWsg==
X-Forwarded-Encrypted: i=1; AL+hErH6V5j01ufWAZuuMsNbauLR67XzOrfQJJRGrZ7ziVDnpJxzOCMuDkqkZnBGOjzIYycPVmThaRHrq6Fl1w==@lists.infradead.org
X-Gm-Message-State: AB4q+uHvfVh5IWc/8q1DQN96ebQJO6ZHTyCHkGA+z4MlR8PBAUf8XNiG
	qUScQwKs4GvgUQgiMUi2/Wr9IoJ9SK1JBWapPiytBacHAyZ72vRIDGmw
X-Gm-Gg: AZFdTZf3DCB3VepQ6FE+5FnXkOhOhljdv4aJ0hGXkIu9+AjvIhlE2spkQc9RwpoAkGv
	eJzufZjunLXdfSOppJE6xRgwVJJtcyJspUiw23iFbN7+bUp3ia13XAUcHVRDKnNgUZV03KEjLru
	ZT0S61kmRHWt6gqLuD/Zk8sNhjmBt9ajFzrrbFBDgi3stdme6SqMABG/pNUK7Y+32YdRFFe4ESa
	2p3K3Re4M14RgPRDDPtCNpT6z3yhrcXdNFYWitSaf5w1NYjurGtwxV2O6QUgkB0Pzd3KglnXR2M
	TrjtVbByddQ/m7sLqjdW7d/0aRZIT2521Vitvm/pUvDKYXSCma498i/QLa/fFecrn3U8uLZqsc3
	J0yUzWeqb3lUpcGelmQhpWiEaDuRcaLMR1D4UyDDEjmSFeW8NBRKqsRH9WezBTVnrf4cb1Fu9EG
	N8PHiV5KpKnw0/oTdnDtnkJCmCzp75y537wTW9XH82KbEXIQ/WfHNO81KqVX4OSm+Z87JUTWkQr
	9r6Yy5BVAeG8tHb2uv4Ykd+L9ZifaN6dqdE9Hz5u4IyW6IZYkMSKyYAOIA3w59alW0B9ITKGwhM
	yJC+7eO4hCenYpFlFrW0LM6QARIXePFfpvvvXUuo7lgYzwIB6SkjfG49rE6kfD5K2KWO
X-Received: by 2002:a05:7300:2d07:b0:38d:1765:c190 with SMTP id 5a478bee46e88-38d1765c3c2mr7559432eec.28.1798175035123;
        Thu, 24 Dec 2026 21:03:55 -0800 (PST)
Received: from duge-G3-3500 ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm53721991eec.4.2026.12.24.21.03.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 21:03:54 -0800 (PST)
Date: Fri, 25 Dec 2026 13:03:29 +0800
From: Jiayu Du <duge1256@gmail.com>
To: Iker Pedrosa <ipedrosa@redhat.com>
Subject: Re: [RFC PATCH 2/3] thermal/drivers/spacemit/k3: Add temperature
 sensor support
Message-ID: <pfpe3625k2auikn6yvm2cyvtisslmo4d6urx64hxktdtivh3ub@w5btukyo4yay>
References: <20261204142313.137015-1-duge1256@gmail.com>
 <20261204142313.137015-3-duge1256@gmail.com>
 <197f7871-8021-41dd-92c2-24840455e52c@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <197f7871-8021-41dd-92c2-24840455e52c@redhat.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_210356_322673_28C379C1 
X-CRM114-Status: GOOD (  11.18  )
X-Spam-Score: -0.5 (/)
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Cc: rafael@kernel.org, me@ziyao.cc, linux-riscv@lists.infradead.org, robh@kernel.org, alex@ghiti.fr, dlan@kernel.org, rui.zhang@intel.com, devicetree@vger.kernel.org, conor+dt@kernel.org, aou@eecs.berkeley.edu, srini@kernel.org, linux-pm@vger.kernel.org, aurelien@aurel32.net, daniel.lezcano@kernel.org, spacemit@lists.linux.dev, krzk+dt@kernel.org, linux-kernel@vger.kernel.org, shuwei.wu@mailbox.org, palmer@dabbelt.com, troy.mitchell@linux.spacemit.com, p.zabel@pengutronix.de, pjw@kernel.org, lukasz.luba@arm.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Iker,

On Sun, Dec 13, 2026 at 06:55:45PM +0100, Iker Pedrosa wrote:
> On 4/12/26 15:23, Jiayu Du wrote:
> > +static void k3_tsensor_init(struct k3_tsensor *ts, u8 trim)
> > +{
> > +	u32 val;
> > +
> > +	writel(K3_TSENSOR_INT_MASK_ALL, ts->base + K3_TSENSOR_INT_EN_REG);
> > +	writel(K3_TSENSOR_INT_MASK_ALL, ts->base + K3_TSENSOR_INT_CLR_REG);
> 
> Writing all-ones to K3_TSENSOR_INT_EN_REG looks a bit ambiguous at first
> glance, as it reads like enabling all 32 interrupt sources rather than
> masking them.
> 
> Could you clarify the intended behaviour of this register, or perhaps
> add a brief comment explaining its polarity? If the hardware behaviour
> is not fully confirmed yet, it might also be worth checking alongside
> CFG bits 25/26 with SpacemiT.

SpacemiT confirmed that writing 1 to an INT_ENB bit masks the
corresponding interrupt. There is no separate global interrupt
enable bit.

INT_CLR is write-one-to-clear.

I'll add comments explaining the semantics of both registers in v1.

Best regards,
Jiayu Du


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
