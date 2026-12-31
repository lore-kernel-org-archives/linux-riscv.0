Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58AA8606A31F
	for <linux-riscv@archiver.kernel.org>; Thu, 31 Dec 2026 14:42:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I8aOIKPk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lnI5CF/P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0fmC7Tce7WEA1jxicBkw+1wXbVzrXL+HBfsM7bTd1hA=; b=I8aOIKPkgypXM2Jvc9miE5jH6y
	9E9CRYNBJHRL0L2NfUK5Qe91+Pz/PdcPMZOlzRYW+83YOLCs3IJI0FtY5eKe9LhMh7gVeazSG5Tb8
	duI4nnYOUUCR3tKvtk6y9pqK+5LuJNZg+ppplKUA+YpE1cojdffJ+NGiwnBQrH5OsP715Ah4izg8v
	2OwOnlhfQwl8Uo3i15sn9vN+nlh/SKglTGmcn7TmDRLpsXOdJCUo8BoRg1SCMnlI93dYOpuctWcje
	a3nw3zTShrNiBTZFIy1xfXWzios4oQBgZAovDOTIdnRppuMiCNYCzbaiECBiS/5IQe1Kx6PCPACaw
	9D7lG6qQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjHM8-00000000CQ3-0Bbw;
	Thu, 31 Dec 2026 14:42:16 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjHM6-00000000CPf-14eZ
	for linux-riscv@lists.infradead.org;
	Thu, 31 Dec 2026 14:42:15 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso62344105e9.1
        for <linux-riscv@lists.infradead.org>; Thu, 31 Dec 2026 06:42:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798728132; x=1799332932; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EgsXC/V5qD+rfS8TdB8+GUTgv8+bVy+3NjuwgFL1Koo=;
        b=lnI5CF/PGOan42L8//6IYHzDlgIBCBGAanKu//1s9anyl61V3UC1UUbWVB7Mfxv0Kf
         ylsC6v41E0DQioU1nePF4DNww2/QIfX/+UUwqVtmB6dqVDsrlwki8tbff4TbL6/ZvhAo
         uMXjUvofWONCNzBIfqGgLbRjucvihqbQw+03+RlEKcy11fXVngu2q5qI8OZmw1VVWLpl
         ANMBboS3iPA0qakpBTdHklCJN/EeJuA7lPb/olAJP0mhjYTy8EI9M4ecJG6xS46kVWQh
         qJ6yaFq8zhpSVnQK8gww6IoxiJW2LGhT3+s4Gj28cmlmG4HdZct6k/wF1nqUxvx9R44p
         cneQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798728132; x=1799332932;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EgsXC/V5qD+rfS8TdB8+GUTgv8+bVy+3NjuwgFL1Koo=;
        b=1JBDEW3VOadVnNoiK7o9xmip4tar7wdbaWuTJawv+X3fC1wQtq+TuwYoJFo7/5fL4F
         dift4MPwaWSLFJcLL0lkYLYZswt/rYF2CkWXe+gb5gTilfejOSAvAI+4MQghQbby7OpV
         N6DCas8SG0GzjmpTNkurDOIKoV8xpHSaf/J30jyoSeBdMswwtBkzO26io3rsLfS2tayU
         j9lAKhfmwBVdqd8ieQMdt8kl9wZ60z3vfDvwaaL+jV5Ic+aCftnl7Ns08ihUD9b49MUq
         i63LnUwP/iNTtg3ieVtcoaNaNyagC98jDV4i6f6SQB6Rx5s4oR9AZqmaxehnC0bQ8Ilf
         dOCQ==
X-Forwarded-Encrypted: i=1; AL+hErH4GMRW51SZeB+pcl/+cyYOIWucaoi9ajpn8Dily9FgO+/+67CGTJtpaY9/wVMzH0ZdYDjwagc85k6xbQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uEOIKD4uE4wMYj8wnYmA3R/AlpS2Z/lCBOyzpJc9wB3d/qCSe9y
	/ncRlB4dOhloVLuAS7wF5/kTkbo1gG+gIzmJ1TJQ2l0hxfmcM36YwPFl
X-Gm-Gg: AZFdTZeQOft9hrJzZNJWwSgBYtCWt8gRN8rVoLgsmEu4DT40Gm+jlYWkT4VkTMETacc
	5SBCe9KOV1YkUPUUJ3VhIiVow2I2HCZDH7j1WqvmFzqYFoIWM7HMf2hMMw7gdAU9dHyhdXbpnAG
	Y9N83u1zwKXEpUUK9F9UOc6goE4jkgJwQN8gvwJDZpF8fUSSEJHmNr6whxClq1R8dAu3fN/x/QA
	9lqamYaGGNQrvXsqXHoEF3JP1QeEuDEvn6OfRTqsz0FzG1HzZnIXsgpAc+SYgNw7BU0gfGQFeFN
	fAyT+VDGhIJD21AF40nS3e9SaDfiuG/CYDj+m/1ZVS6jhwfbS4Ep0ZJoHZrXrdP8+HUrTqqpNRs
	GvL6615BGHgn4r87Pb8KvjEg7ev74MJwuEZZrh+dySKPPxLDckSO1QQEe8FXK3/cdvdUzb73bPt
	0J4+cytV06b4ptFuBEbPQXbtDyK87JoMKZe2JY2BSOy+YVNcdF2Dr6DwpzBEhGHKJ15xDl4oCf0
	wfy6l+5F2L6lk6S0iNniOclAHOCf7GToU5+EoAvJ/MRi3CFuCwk/DM5r3MH5yQyXm4iggK006sT
	JP8o5suJW2c3JBRXJAI/NCUEjgh3JWIXBu/Ty8pHUW/9XVkmxkDMwsvcYVsFTdU8PmCM9AL1gCD
	TpqjAlBsupxICMXj6urdb8Tz3ormfmO62DCoCQqOH47b7abtbXUMgnw==
X-Received: by 2002:a05:600c:4f06:b0:4bc:67b9:d1f1 with SMTP id 5b1f17b1804b1-4bdcf8beb44mr468289495e9.7.1798728132168;
        Thu, 31 Dec 2026 06:42:12 -0800 (PST)
Received: from jp-linux.Home ([2001:8a0:f59c:a900:3d08:6abd:3676:d81c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcebd9c2csm606882935e9.2.2026.12.31.06.42.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:42:11 -0800 (PST)
From: =?UTF-8?q?Jo=C3=A3o=20Peixoto?= <joaopeixotooficial@gmail.com>
To: amirreza.zarrabi@oss.qualcomm.com
Cc: jenswi@kernel.org,
	sumit.garg@kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	rahul@summations.net,
	anup@brainfault.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	marouene.boubakri@oss.nxp.com,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	op-tee@lists.trustedfirmware.org,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH RFC v3 7/9] tee: optee: execute yielding RPMI calls
Date: Thu, 31 Dec 2026 14:42:02 +0000
Message-ID: <T8-RPMI-review-p7-b778e68696d3@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261012-rpmi-tee-service-grp-dev-v3-7-975b574667e2@oss.qualcomm.com>
References: <20261012-rpmi-tee-service-grp-dev-v3-7-975b574667e2@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_064214_301120_3D333B1D 
X-CRM114-Status: UNSURE (   6.48  )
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQW1pcnJlemEsCgo+ICsJCWlmIChyYykKPiArCQkJZ290byBkb25lOwoKcnBtaV90ZWVfb3Bf
Y2FsbCgpIGluIHRyYW5zcG9ydCB2MiBhbGxvY2F0ZXMgaXRzIGJ1ZmZlcnMgZm9yIGV2ZXJ5CmV4
Y2hhbmdlLCByZXN1bWVzIHRvby4gSWYgdGhhdCBmYWlscyBvbiBhIHJlc3VtZSwgdGhlIGxvb3Ag
ZW5kcyBoZXJlIGFuZAp0aGUgdG9rZW4gaXMgbG9zdC4gV2hhdCBzaG91bGQgaGFwcGVuIHRvIHRo
ZSBzdXNwZW5kZWQgY2FsbCB0aGVuPwoKSSBvbmx5IHJlYWQgdGhlIGNvZGUsIEkgaGF2ZW4ndCBi
dWlsdCBvciBydW4gYW55dGhpbmcuCgpUaGFua3MsCkpvw6NvCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxpc3QKbGlu
dXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
