Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06A24606A867
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 19:28:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YUqLi/tB;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RsY4KzLE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=9UiAyuMZzHX0xIfmgEFg5SRStj6hHVOcpTds0z2OPZM=; b=YUqLi/tBhWBGCF1qbw8kJziJQD
	EDH9wp3D0zyWnQl6gaKFaYVGDelvwlcsqxrmW6tSmGX9lLtR2PVLVjLR+fLon9hn7y70hDEik+0L9
	RLF1pNYJnzniBsU7cz28Y0IezNfIyuhu57Wiymcdha8wtyoEkX/t16Xg1bKGMmyXxesLE2LdSudbk
	p2CYVJkDX3bPkitSYSd6UIknpivFRQKqF4yjuac0NF7eiB5fFhXVUh124HwFJ4crKytdFy9P3GRsh
	NENKgzNjWL5n5QIkqrE/a7i2jrc5OGw95u4AdkmxvnhStdJlC0G9DbQmUb3Q0bqM0s2ydlFz4qkld
	pOKuqCQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNKW-0000000D7yD-2Syh;
	Wed, 09 Dec 2026 19:27:56 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNK2-0000000D7JY-0D7p
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 19:27:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796844446;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=x69H5q5hgtc6fe9LcYcn+dz6wasJswE5rQwNRQy+E+E=;
	b=RsY4KzLEFVdhIpaP7Xhb8DgUkSQrqjJv2JJ63Xn03vgdyn8+l3HyJbcj+4ZBtasHTFu4bj
	L1/Rgu+XatmXY/GCbc3Fx2JYndlgVZQo26PK7PP9xCL2ahAEumAfi0WoZysELMVvCAQbIE
	yTuh+4eVrX48P9a2lDx6WYOJCn5ofy8=
X-MC-Rep: binary re single
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-557-HCOKaVGuMzSht2AskBROoQ-1; Wed, 9 Dec 2026 19:25:59 +0000
X-MC-Unique: HCOKaVGuMzSht2AskBROoQ-1
X-Mimecast-MFC-AGG-ID: HCOKaVGuMzSht2AskBROoQ_1796844359
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-947a607ec40so149920785a.3
        for <linux-riscv@lists.infradead.org>; Wed, 09 Dec 2026 11:25:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844359; x=1797449159;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x69H5q5hgtc6fe9LcYcn+dz6wasJswE5rQwNRQy+E+E=;
        b=s1+c+wFgSGNG1haR0U1qqm+xn79i3ybzr1k4psxkaoSsFJ026OPTHypus9FdH92dYT
         UatjCvWBt07mpGmvscTKPx0KmrFS6Q3cXcpbOD70rx7NqAJU0UXwSJMHJMdNT/HaB8s5
         mXSHA6uz80j9nnWnryfNyihvw6tvj+ckULwFHAqJ51+TC3lSAIbBDRo0DNMieZbjnmbr
         oBHtdmStN6Y2/n3l9KuTVHk1kkWpeIWfBoIn7yO+/rF+2hKZgIAJl400NcSMfkq9i8Ib
         dS/ZZOZyK5i/faUFWGOx3q8uHq+tt+QA0XIm5sLkJVRliaDw4o+Ee1jsCKlhJ+f3tj0R
         Ag4A==
X-Forwarded-Encrypted: i=1; AL+hErHZyvhQ5HTaOW23DJganjDLrB8pAFwWhaRPWyXkytczdhhEzk2XCTqB5wRYhIdabZ0bKBCchd17zwaqhw==@lists.infradead.org
X-Gm-Message-State: APuU4Z8nKIHiIQwg69umG/ztnqsQWKQ9yyHAVnpNa2ke1m5Se8+sOwxZ
	Na0e8WhFeUCdWpgcpZKMVCf1N0/4dq8iKDKUAAUzUAzZ4mkY8gXwWXq+UbnCKXOCnRIMOEEHvC9
	1Awf+G6YJavoYoPIxqvru3Sjk/zuUYuOQ7YIVZzMu8Ey9K4SX7JQCw1dtjSBpcx2Q8DQrq5N7zw
	6OiyAx
X-Gm-Gg: AZFdTZdIa1qUieCf+onNgzk+UGdFdPFTcAKlNg9MhxRSQjKj7/hOT9i7OxCTx1CBf/D
	0CMHlX+k2A8XK8TiKAVxKFd19Y6cyxhluiSkGlXnDtbzSVqN6E5ytX2Kv8v1Lu1hzsI8DbHQUd4
	CHIckS5CVzotuDJMrLmJQZ3s8s/VQyjraWTWPUqLieFlXEDVw3EKarD4Hd/h9dY56hqRfERYhYX
	fbor50dQfTcM4PYcj+oC1YvV3qOpoeBTP0D42RQmX1F7KwCWwnSBxPQm3g+2a5g4WjTL5bVbi3T
	KYgjuWVLGK08xaVWeVP3Y0EtktuiW3qk0afiOgu8/ph8W+d1A/5AfK4zKIXW2TNClU7IpgtHg3G
	zMh28Lz1X0iXtUn6h6AhoSYgHZ68MMxxNkio5zgig/NYFm18E4LTMaU6XUyCWWUMPwlUSRRDoAg
	UCqQ8U3uJLkOvScwHD3Q==
X-Received: by 2002:a05:620a:3183:b0:94a:42a8:da04 with SMTP id af79cd13be357-94ac2ef87b8mr656442785a.19.1796844358779;
        Wed, 09 Dec 2026 11:25:58 -0800 (PST)
X-Received: by 2002:a05:620a:3183:b0:94a:42a8:da04 with SMTP id af79cd13be357-94ac2ef87b8mr656437785a.19.1796844358300;
        Wed, 09 Dec 2026 11:25:58 -0800 (PST)
Received: from jberring-thinkpadx1carbongen13.redhat.corp ([2600:1700:f361:20bf:7f3b:b380:d0a3:dad4])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac4331d07sm251683185a.6.2026.12.09.11.25.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:25:57 -0800 (PST)
From: Jennifer Berringer <jberring@redhat.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Yixun Lan <dlan@kernel.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>
Cc: devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Jennifer Berringer <jberring@redhat.com>
Subject: [PATCH v2 0/2] riscv: dts: spacemit: Enable PCIe for K3 CoM260
Date: Wed,  9 Dec 2026 14:24:06 -0500
Message-ID: <20261209192408.2214327-1-jberring@redhat.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: nMBGfpFpbeMGVkuGMNSf549f0sRUqM7b2i0kEJ-wR8I_1796844359
X-Mimecast-Originator: redhat.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_112726_463801_827CB760 
X-CRM114-Status: UNSURE (   7.42  )
X-CRM114-Notice: Please train this message.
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable PCIe controllers for both k3-com260-ifx and k3-com260-tq.

This series requires the PCIe driver and dtsi nodes from the following:

https://lore.kernel.org/spacemit/20260727094726.890179-1-inochiama@gmail.com/
https://lore.kernel.org/spacemit/20261125041523.242588-1-inochiama@gmail.com/

---

Changes in v2:
- Drop USB and rfkill patches, which merged in v7.4
- Add a patch for CoM260 TQ (K3 Shelf cluster server)
- Rename the 3.3V regulator to better match schematics
- Rebase onto current spacemit dt-for-next

v1: https://lore.kernel.org/spacemit/20260928231807.1757995-1-jberring@redhat.com/

---

Jennifer Berringer (2):
  riscv: dts: spacemit: k3-com260-ifx: Enable PCIe
  riscv: dts: spacemit: k3-com260-tq: Enable PCIe

 .../riscv/boot/dts/spacemit/k3-com260-ifx.dts | 45 +++++++++++++++++++
 arch/riscv/boot/dts/spacemit/k3-com260-tq.dts | 27 +++++++++++
 arch/riscv/boot/dts/spacemit/k3-pinctrl.dtsi  | 33 ++++++++++++++
 3 files changed, 105 insertions(+)


base-commit: 88a521f887abdac4c7a1ec447f69b9da41647bf5
-- 
2.56.0



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
