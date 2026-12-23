Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4529606A31A
	for <linux-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 15:36:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tiDqOLA4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tmbsE2dl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MBP90cjnLkIXXsaaML9SJ1ieSuO68fAcGSh4Pf+xKvc=; b=tiDqOLA4n810vJju8vA499vJ1V
	HZk95Z7UWVDeFsDDP+IYoTYWsnjP6e1/UVV0/lDUMwTTk3/de3DNYTHaq9zJ1JZE4xoAwE43z4n6c
	Eh9RHRYH8lPNeYLodThnQ3095Xm9CLEPOvigk2bNBDOeniD7svshYrL4qAaYzO1E+quotPSdsuiTl
	1WQgo69lIpej7sdvy2ShhzDh8tl2y1xa77j94mLXThnzynquEdfrhNrJcuHwh6sgHSacPK6Neone+
	Ry/Ze9/5ZHe2H9eZpaDzHeEygCXVc1zi53449aBxnb2ntfAh+sty5E6iEnAIbHBWOF6sQobcwIabt
	9Umq3xhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgOO0-0000000DjGN-1L9J;
	Wed, 23 Dec 2026 15:36:16 +0000
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgONx-0000000DjG2-1kBG
	for linux-riscv@lists.infradead.org;
	Wed, 23 Dec 2026 15:36:14 +0000
Received: by mail-pj1-x1036.google.com with SMTP id 98e67ed59e1d1-3bb88bc379dso877525a91.3
        for <linux-riscv@lists.infradead.org>; Wed, 23 Dec 2026 07:36:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798040172; x=1798644972; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sWZLwv004FF5lOm+uwxeFqYGOsjCAzhFTKRLddbC9MA=;
        b=tmbsE2dlpQlRRig6JttSNjbOZgANkjDo7Uj3T+KPAXaq3FQz3e5zJ581FNzlO8uhGv
         q1LMyjpWJQrfal1MZMY2OCGKNjfKLmPxoer63AsUo7qhC5IvBH3x7ZrJ4Lw9j7h8zLdN
         1rNV1SZ6Xu/9CyEL1E32SBkPkaSvflWuspSOkgt/G1EAoY8/7S8vIHC+o2a4u8XeWdup
         wf7/Ee1FV8ZcqZGwOR9/POfp2JXGV5PHR3UfaTo38QbpRfeeCNIRwvWp6+CCMlFYwOfB
         vEG+bwzHD+mKMLB7qR3ueg9eZzTQSvDTNYGrtqmh7EJiZPIJ10OdHvG14DEQLkSIYqi3
         WMtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798040172; x=1798644972;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sWZLwv004FF5lOm+uwxeFqYGOsjCAzhFTKRLddbC9MA=;
        b=TwJzM2SDNb3ppF7lCdLAfWqL/9siVM5sHiAYSHJYHrbGoQNtX8ONwBikzdxshA9eOP
         qpEM/x4tsyJ+jeVr9MdEnu41g3BHDHqzjPXkCLazQNNM2By2TZmjcKyKD11JtphsgpfP
         21fLyA9TcbxzBt4MZ7gibeNKIAQGl8SVOLIKwGteAgqaekQ9iGVufAK+xFVz79GE9K6i
         Cx2eeRGqP+/9Fj8TetwcqKnvWEszEN3Vc108+Cpy2dkuxcD35QB2Dg3Z5Ui5cKPSnGXc
         z6PoMnwHHsggytgQI7a4uouNB2aCEhgiqMO4zTucRJkF1NYeG8udnnIhFtwVLMhfbj5+
         1tyg==
X-Forwarded-Encrypted: i=1; AL+hErGWoJWAWC7NOOzRFEYlLYATD5G26U4uAOgaX3I4p4iRZEUAfW4ff9E5O8RSc3KxQgqRabxnIK8ka1xEYA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGAezaOop5SdieTgQ/MwEZpNSfjN3BtNA86hber2o5gyv19IOxv
	5QImw+tSLFb6yNMezpjx70PSUo1j+HWtJGq1OT4oAX5HAhgkaTSbmJQ9
X-Gm-Gg: AZFdTZcfGp/LSD774RglWDHawnkf5uJvfIrgBBpk8lNTCQWiUcu8sFCMkuFKoRku6BW
	U8A5f/Bp0eg5/sJHQMtb4qQG2W21oFmCaDCZpfullyqZwRicWpnMJWGfFh8opEHK0cH8xNdYgg3
	u5gOSakB3gNbpAk1yq8SLZxCq+mSkGdgBYTIpPqrIqyMh1vqmn9nwWPgukY1zBltWwKTaHg8Ozv
	JHb91Q8QltsdoU5CyYVzO9zS/EbQy2nKqfTAxvorRPGRLNihLoYMd2ATHfUov8UPUEBHo1NjiQW
	3MEsjVDQ8I1Idw+8rSmj0FQKxUNQ2vtALjtDR7tno58tmBuMWITiUVtRZvTh6kEcg3TcWs7tDbx
	dNNKMo+VplEhCew3roljR+d6fO4j2X6d6MCUYLdIbasB1U1c6Gets8q9doZgOOjBaBCZni/PJ1f
	hIp3+PSGxcDp5KJ3om7ebpdwY9K+Fs+mCP2HIr1fqxv9UqaNFFre3LmUR/WAogJYbhJF0sSp0gA
	/ik9OG6Q0cloEGZHl4WKlObuwGN90o8DAV/A/UyEx7oo3RNonwcKNdyrHPX4EWjB/4xcqb+5VTW
	OFCEA9skenkn4nAaA1d2TXsgVWT3JXKNX0vjXSPHWjgrN1PeKflbJ25k
X-Received: by 2002:a17:90b:562b:b0:3ba:58f3:531d with SMTP id 98e67ed59e1d1-3bbbb4ab315mr4388062a91.43.1798040171652;
        Wed, 23 Dec 2026 07:36:11 -0800 (PST)
Received: from thinkbook14g7-arch.lan ([2408:823c:2e13:bc80::333])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7a433861sm18131618a91.17.2026.12.23.07.35.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 07:36:11 -0800 (PST)
From: Liu Changjie <liuchangjie1228@gmail.com>
To: hal.feng@starfivetech.com
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	mkl@pengutronix.de,
	mailhol.vincent@wanadoo.fr,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	p.zabel@pengutronix.de,
	palmer@dabbelt.com,
	paul.walmsley@sifive.com,
	aou@eecs.berkeley.edu,
	emil.renner.berthing@canonical.com,
	william.qiu@starfivetech.com,
	devicetree@vger.kernel.org,
	linux-can@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/4] CAST Controller Area Network driver support
Date: Wed, 23 Dec 2026 23:35:50 +0800
Message-ID: <20261223153550.192528-1-liuchangjie1228@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20240922145151.130999-1-hal.feng@starfivetech.com>
References: <20240922145151.130999-1-hal.feng@starfivetech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_073613_506556_C566AA1E 
X-CRM114-Status: GOOD (  10.95  )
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Hal,

On Sun, 22 Sep 2024 at 22:51:46 +0800, Hal Feng wrote:
> Note that the CAN FD license for JH7110 has expired, so JH7110 only
> supports CAN CC now.

Which license expired, and when? Does that affect the use of CAN FD on
JH7110 chips already shipped? Can we enable CAN FD for the JH7110 in the
upstream driver?

The JH7110 datasheet revision history [1] mentions partial CAN FD
support. Are there any hardware limitations or errata affecting CAN FD
or bit rate switching (BRS)?

I tested a modified version of the v2 driver on a VisionFive 2 using a
test DTB with 100 MHz CAN clocks. I connected CAN0 and CAN1 to separate
channels of a ZLG USBCANFD-200U.

Both controllers sent and received CAN FD frames at a nominal bit rate
of 500 kbit/s and data bit rates of 1, 2 and 4 Mbit/s. When I alternated
BRS on and off, the receiver reported the correct flag in both
directions. I didn't measure bit widths on the wire.

All 200,000 frames matched across five concurrent tests, including one
with both data bit rates set to 4 Mbit/s.

Separately, CAN1 stalled when sending back-to-back Classical CAN frames.
Writing TSNEXT and TSONE separately fixed the stall in my driver.

Are you or William working on v3? If so, I can test it. If not, may I
pick up the series, address the review comments and post v3 to
linux-can? I'd retain William's authorship and limit JH7110 support to
Classical CAN until these questions are resolved.

[1] https://doc-en.rvspace.org/JH7110/PDF/JH7110_DS.pdf#page=3

Best regards,
Liu Changjie

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
