Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1A3A606A31F
	for <linux-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 01:13:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=llSAhSpp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P/uRJvst
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nMYQJmL/GHYqmUZHLDSOLvTjeEE8fRepAvv1KEsibiI=; b=llSAhSppK5k9/ag2rkKuBMdVeA
	4eXzLmSop+QIAQCeF6mpXIAEkBJDhlTxpfjc5Mfgp1wO6TQ1m1kXdWnjXRSZprxJRvbd5wof0P4g7
	hlXQW9Ryy4prdY+8x4OeXIauAOXdXlh4njkhsbWzHxGvwZkCTnZOQkoIV6+reL5NdLiSFPTuUser+
	6oQucLnY77xWvp42Qj89q/51xSGJi+WXaD/ANNa6yqUc90kjgiitlWlaoOi3GoQCw1CrlTj4ToCen
	zSQd0MY9WAevY6d3MMnadxEBjo0TNF8w2rp0pOrgnEsejfkq5aYg0UOBfk79fjB3NuWu+SbQzVB1R
	ph6+RASg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNHh-00000004Ihk-10QT;
	Mon, 07 Dec 2026 01:12:53 +0000
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNHf-00000004IhO-0Uwt
	for linux-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 01:12:52 +0000
Received: by mail-pl1-x633.google.com with SMTP id d9443c01a7336-2e9ae391a05so17913455ad.1
        for <linux-riscv@lists.infradead.org>; Sun, 06 Dec 2026 17:12:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796605970; x=1797210770; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zaQaqCZrIJ5ywX2KqDQ0eqpfd5RdnE4Era8UUTt6AQo=;
        b=P/uRJvst9SMsicr7gmurAMqWDXiPeNFeFA9ech8sm9UmL05nr4Hh4OZpUtR0Af5Oc6
         oGCiQHpiJhua7nRY9xJRASh69aekMqI2B+BPZrqKvPGMkJLVwZq1vd+B1otDb8d2SVUH
         8GoCHAljmW7MCbrp5Vc5cwYTrWTQeZV0VMu2AtEqkUto9q2lvZ3yRH23UYmWqURB2bP2
         fVIwTZ1dACWLp60MewzQ3lRQSbwjAYJ5jQCqmE10aT/oiAzEPveZlw9gLKDOfS5I4DGj
         NNhZzi8sygXADKAFamj0KUCNBMqslCKcbiwnOL+7jBSt0XvD8yvXePwlMklG5N5TqHpW
         NBOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796605970; x=1797210770;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zaQaqCZrIJ5ywX2KqDQ0eqpfd5RdnE4Era8UUTt6AQo=;
        b=omRXOBj1ehk8AZm2dqTk/2nlLFNIzmA/OTDuqVrYfMfgpTAlmbgCCpfYIN+wUX7YFd
         xGsgC7HUBl00cZc1uZh84d+7T/ddmGsi1dSxt909IVEdH32LipeBfVnrEpEe42MLtoLf
         yJbAQO0tdpMXgRjwZVu0c+O9U6+7rPWT17826OHL0ctRkBvjcBdsWQV/61cjF+wv/mqB
         TeB3u8TldHf//6K3yVOysaksZdw3tAeSHQB9RbmwLJRi8f+E3IJwE947zQKlbRKjId0I
         vYT9uFoi9Tx+p5z9AH9ZmLJucVxoqn2tqeQ/gp85vdTT42ghgGIIbu4SSivLJLiY+ZtT
         cNLw==
X-Forwarded-Encrypted: i=1; AL+hErE42eU1sx5qZU/b5GVLKIWDCirCbPKQT6kpfSb/E/6bgQOZ7jIu4qeEb6zSSwZM/uv7P1fnnCQi3ouoZw==@lists.infradead.org
X-Gm-Message-State: AB4q+uF8/FUgANEpBawb9sybkKmkitY2ifl5d1uBgVESmnBGHNiUnmKo
	5Ute0kOfZrW6qzE6mlbqqz6K5ngPmuvlzZ1KBb5NQVGwf0xoFNK/JxkK
X-Gm-Gg: AZFdTZc4NHql7HPHlMlh3hXUlbrdZPBVUB2mBerMZy2Tyz6b4dk2jsaSooxm2LWmiKr
	1npHXcZ1k4xaEH6lYDa1MNWrpA2xCLrKj3sdryDoRDm9zYVh5b5S9T1OPqjo6TgmpzLwhbWldvD
	YoNrBGSXysIoeLuyEWoIMTVVHchrw4JwLTO3+Z4koZo5Nb6kognjpib1YuKzghV0UefkneWuAC8
	msiiMHwVFLhfUis2b1YQmsKu1EQadS/X/gQImfxJOLIlmHurJcqV9eH/twV4ECxnd+WOAXaZ/ZY
	cLGBf/FuYBBfPbZRbLixW2rZNOMmvsb7kngQ/ZBhZrCwX7dTWKlgic7zuECscgJlNZPGIct5mty
	tX6wo1BeoIBbcO3PpsSuxap/Xlt/ptwAjgnW4y6ppP/D53x3G31NHpjfIuD7Sc13LS7LRuRzWgW
	A17KqWTxW0uAHEQWixIqxaBPsKaeC5q9qPwyD6WWpWkNxds91eV88/87dmyw4FiIzJWA6doGuaK
	qdQR1Eq1RN6O9dmz+8wMYHPG37wNWz0hO6qvpdGHWkP5VQvrVDxEa/k39P2uad8V1pLZ27j4GB/
	9h/DKwCmZ94pBH58WM51tUjyhFSCk4lLcMKahwyvsfCsiDtM
X-Received: by 2002:a17:902:ccc2:b0:2ef:dc41:8a2d with SMTP id d9443c01a7336-2f1ba05b81dmr58746435ad.3.1796605969821;
        Sun, 06 Dec 2026 17:12:49 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793e77csm40918225ad.43.2026.12.06.17.12.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:12:49 -0800 (PST)
From: Inochi Amaoto <inochiama@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Chen Wang <chen.wang@linux.dev>,
	Han Gao <gaohan@iscas.ac.cn>
Cc: Inochi Amaoto <inochiama@gmail.com>,
	Han Gao <rabenda.cn@gmail.com>,
	devicetree@vger.kernel.org,
	sophgo@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] riscv: dts: sophgo: Enable the RTC on SG2042 EVB v1/v2
Date: Mon,  7 Dec 2026 09:12:37 +0800
Message-ID: <179660593393.190466.4785475451437212946.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261122-sg2042-evb-rtc-v1-0-f222c64cc7b9@iscas.ac.cn>
References: <20261122-sg2042-evb-rtc-v1-0-f222c64cc7b9@iscas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_171251_163518_26AE694D 
X-CRM114-Status: UNSURE (   5.95  )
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 22 Nov 2026 21:33:50 +0800, Han Gao wrote:
> Both SG2042 EVB boards have a PT7C4307 RTC on I2C0, same as the
> Milk-V Pioneer. Enable it on both.
> 
> Datasheet: https://datasheet.octopart.com/PT7C4307WE-Diodes-Inc.-datasheet-180988416.pdf

Applied to for-next, thanks!

[1/2] riscv: dts: sophgo: Enable the RTC on SG2042 EVB v1
      https://github.com/sophgo/linux/commit/c6f30c2efce67b24cd9fa6a45d171e1877e301a3
[2/2] riscv: dts: sophgo: Enable the RTC on SG2042 EVB v2
      https://github.com/sophgo/linux/commit/78d7a045c43035c1360cc5a8280a2c77462abf33

Thanks,
Inochi


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
