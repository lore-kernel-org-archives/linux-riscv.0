Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99332606A6B1
	for <linux-riscv@archiver.kernel.org>; Mon, 28 Dec 2026 14:55:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qGmC0Q7a;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fImuVALR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:To
	:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=tQdldgbtNY35aFHoR/jRnPqSrtkflMjXTn+xeJiITGs=; b=qGmC0Q7aW814Y1/cb4tWZGInM1
	gTv6DyYsnqEgrxmFYBKQu3M2HrUNcOt1jK0Wmjm22bV2Q8uG93tdo4TaSJ9kY3o2vzhikIpKVFODw
	Az4lmdeMp7XPvnkhAXqDmgxhSBBVWYXs6QvZkvUbBUGViIwqw3vceVpmlzyrdfIYiacmzly+eZoa9
	LrGxZ81Op0m0bME7jOVDKqYe7t2EVq9uhmEbRL6iVVAF+O7lwUBuYWb0fyJnzei98PRaY/i1UtZlK
	sGA1vD5TD51h9YRSoQQjixvfeTANz4VBb5LvBAPVbqKWIcUtiLNyRfqvOjsBjVIHnEV9IYBh+NmDQ
	c8wbNQOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiC7i-00000002TtY-2qSc;
	Mon, 28 Dec 2026 14:54:54 +0000
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiC7g-00000002Tt8-00Kp
	for linux-riscv@lists.infradead.org;
	Mon, 28 Dec 2026 14:54:53 +0000
Received: by mail-pj1-x102e.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso2506100a91.1
        for <linux-riscv@lists.infradead.org>; Mon, 28 Dec 2026 06:54:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798469691; x=1799074491; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=P8E/v+GVc9evwaIn94OH17j1arV4vMVr1mnCiX5RsQ4=;
        b=fImuVALRlNLSyqZwu1dV9ecfYWYGkKPh2SzUcRW25Dsz52ZM3Wcsm0+w7t85wvMg+B
         Y/DKYwkeqH7zg5eM27q2ffZZNG5mR0KZmjTmTFM/ObxxSrFTT9AN69V390L6vxkXRvNf
         +xY7x5Rs/3xvc1OqwEJ4YX0r5MDPphb5D4k3OKcVn3L83JG+J+yZyQhuNjXMFZVE3A0N
         eBikKZrry0x0HI2R3nx39WI/wh/olAv+LLzrAVNW75PfzQ4qNswozBMDi80RPXs5WGnG
         teqLeB4jTm8Mipll4sfxMQR/jDsUxJk8MekM0G8RoMy6nOm6n2GFukOA83771T/l3OJY
         WjXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469691; x=1799074491;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P8E/v+GVc9evwaIn94OH17j1arV4vMVr1mnCiX5RsQ4=;
        b=tWEbk7h5wGXjrhNu7NqmaTCL4Q6DzPBZFIMJdpYBuCHA8PMoc7s7CNOfR54QD2q2H6
         tfH+H0Kc3yi18v3c7aXqneoa21PfidM93QqU9Ff+ySUgAqcxOy6JpCgK9VwgmvKzpE1s
         t+5/TnXbCZ5JhlbtQUya8TZQOi9+0DLwIzWdOqDqnaF/uAkdArLBO3kLaDrdYpvrxvgc
         zgnj2MlKhQptuLGbz5ifRQduT/o2E7xztIi9FCyIz4Ay3J50h9y+leLcPmV3jkwUJ+OA
         GKncbJhPPoSWA5/hSGA3P2TUWB6770YPx+JIQ/sdI2lQhkUt2oWRq4kbkz331a2BI9pl
         69eA==
X-Forwarded-Encrypted: i=1; AL+hErGp5PZ2bRAA4vBeogOrUU0o4R3mxOw00H4x6c3AIoY/yCon0GH38bJ2C2nU3eFsPtzRj22ZIs/vhe1nmg==@lists.infradead.org
X-Gm-Message-State: AB4q+uH0z7rBmgnucf07QF1P2kO5PQJpEE09b/h/egwDfs0anvZGh0VX
	+71On30oFDFWbX6zNsDQ2y9e+1ADjofm6Cyf+OjGTBuaoevhZNaPo3OGsPKOTINH
X-Gm-Gg: AZFdTZdeV8GE7UdFcorxVt62q23EAEuiebLpPJrvSnC0TNE+1lpYqwI4SSDq3kTI+Jq
	qMNUVDNvZtffZtKk8o4bYYWLyYkNkFl2Oh2KYOF059MXVH+QnwR0DKpXbWf1WLTxh92cLQo6lkz
	2UcCpXzl+sUndEG2Uhshr0NmimfQtAa/sXgf/rFEDGqF1l33+tAKsEO9wEkXNVMl3SURkQs7roD
	8mG6O9KY/nXRISHMOq3I/6G/c01WazeFE8bDnun3l5bGXfPYlPtSweZn14XYDWq6d2Cg76I4h5Y
	OZM9WGP/R1YOBqWUYJLp6RQlm3qJ6R36KZ29uOx8NgHZ2Q72OHot6HKkj7cj7sOQDou3EHoQsn+
	VAk66WyX/I3zTMv22M0sL1/Ypr9wFm00J7K3n/hqoy/OpI1drOiRhRuhes8FNCPoO1Hb2jboI9B
	GtFaet8ePAvfOIR2HtVGjvvIcQao3HyFl2nTLhqvVQMngyT2dnzp9ELBhOQzt4Dsiht/Ur2NN6d
	QLiSv9xgiuRMhAl/HVbd0zbpz8vd+3Rsf7Cp0YBuShHQMn03aUCSH0x+jC4xY1YVtLUQMN15q0K
	gT6HDH6csYfvA3SxTVsQCkb/2qIOG5kATtrXYarDHiorYK4UKGAor0+3sAXkV9zjte0WeaM=
X-Received: by 2002:a17:90b:3b87:b0:3bb:cdfa:169d with SMTP id 98e67ed59e1d1-3bbcdfa16d1mr15003933a91.43.1798469690575;
        Mon, 28 Dec 2026 06:54:50 -0800 (PST)
Received: from duge-G3-3500.taila331c7.ts.net ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcad1da1bfsm259912a91.3.2026.12.28.06.54.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:54:50 -0800 (PST)
From: Jiayu Du <duge1256@gmail.com>
To: daniel.lezcano@kernel.org,
	rafael@kernel.org
Subject: [PATCH 0/3] Add polling temperature monitoring for SpacemiT K3
Date: Mon, 28 Dec 2026 22:54:31 +0800
Message-ID: <20261228145434.47765-1-duge1256@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_065452_045259_5C9EF162 
X-CRM114-Status: GOOD (  10.22  )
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
Cc: ipedrosa@redhat.com, me@ziyao.cc, linux-riscv@lists.infradead.org, robh@kernel.org, Jiayu Du <duge1256@gmail.com>, alex@ghiti.fr, dlan@kernel.org, rui.zhang@intel.com, devicetree@vger.kernel.org, conor+dt@kernel.org, aou@eecs.berkeley.edu, linux-pm@vger.kernel.org, spacemit@lists.linux.dev, krzk+dt@kernel.org, linux-kernel@vger.kernel.org, shuwei.wu@mailbox.org, palmer@dabbelt.com, troy.mitchell@linux.spacemit.com, p.zabel@pengutronix.de, pjw@kernel.org, lukasz.luba@arm.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds polling temperature monitoring for the SpacemiT K3 SoC.
The thermal and hwmon interfaces report temperatures for the SoC, VPU,
GPU and four CPU clusters.

The series depends on the K3 eFuse v4 series [1] for the primary and
backup voltage reference calibration cells.

I tested this series on a K3 COM260 Kit with the SoC information
patches applied. Both trim cells read as zero, so the driver used the
default calibration. All seven channels reported temperatures through
thermal and hwmon. Temperatures rose under CPU load and fell after
the load stopped.

Changes since the RFC [2]:
- Enable auto-zero and select temperature output before enabling TSEN.
- Explain the interrupt mask polarity, how to clear pending interrupts
  and why the driver waits after switching channels.
- Specify the interrupt trigger type in the binding example.
- Match the binding property order to k3.dtsi.
- Inherit the interrupt parent from the SoC node in k3.dtsi.
- Carry over the RFC Tested-by tags for the DTS patch only, as the
  driver initialization sequence has changed.

[1] https://lore.kernel.org/all/20261129144250.3212056-1-duge1256@gmail.com/
[2] https://lore.kernel.org/all/20261204142313.137015-1-duge1256@gmail.com/

Jiayu Du (3):
  dt-bindings: thermal: Add SpacemiT K3 temperature sensor
  thermal/drivers/spacemit/k3: Add temperature sensor support
  riscv: dts: spacemit: Describe K3 temperature monitoring

 .../bindings/thermal/spacemit,k3-tsensor.yaml |  83 +++++++
 MAINTAINERS                                   |   6 +
 arch/riscv/boot/dts/spacemit/k3.dtsi          |  50 ++++
 drivers/thermal/spacemit/Kconfig              |  11 +
 drivers/thermal/spacemit/Makefile             |   1 +
 drivers/thermal/spacemit/k3_tsensor.c         | 234 ++++++++++++++++++
 6 files changed, 385 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml
 create mode 100644 drivers/thermal/spacemit/k3_tsensor.c


base-commit: d6bcfc94eb4da6e089c5473970cd96727292fd97
prerequisite-patch-id: 46efc135593cf02c0fe0e4ecee64414c6a0bf4ae
prerequisite-patch-id: 90781adce6b9f5e27c5460e3e49b0fa28455fcd9
prerequisite-patch-id: 54588ceef7a5671170d430e464d41ea2cb1cca01
-- 
2.43.0


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
