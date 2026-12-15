Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF494606A31D
	for <linux-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 12:24:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iNFbS//X;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=HyfMGSoN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Co+wMQmX5/iJ97YQcSUUNDubv2lC2cdD7MiFfVB0hxo=; b=iNFbS//XxHV4ZcwMLDUjUVjFZk
	mZWj62FUwpViT3yQbXy/Aj54ESvSG5e5x1ZQ1vtovcmBkGRIvlESymoFg6fQ3Do3v3Rm95c2Yprnn
	QFAyQ88PC/sz5wemoFEC6WPdrt12cBDavzuuOkLe5py53w41mJPP9ZrV4x5+niFP1wSxq0PX0Q7v0
	Va7nRR7pEg30AeH/7w3Grz3AGhQhlnd3EzTOn0SZCEmh8gij7Bvn4srglOQHE0IxpUITrRPIzUQWq
	g8yNsOt0njwY5Og1cdNVW4AnAtU65vzQznk4cCoPvgr72IDuuwseGSbdQiGtHCMnpBDZAbOZpyo7a
	Dj35jRjQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRa2-0000000ATDB-261C;
	Tue, 15 Dec 2026 12:24:30 +0000
Received: from mout-p-202.mailbox.org ([80.241.56.172])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRZy-0000000ATBG-2l4x
	for linux-riscv@lists.infradead.org;
	Tue, 15 Dec 2026 12:24:29 +0000
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jpbnw1BGczMlsr;
	Tue, 15 Dec 2026 13:24:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797337460;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=jJtB5JrOGEL0VCn6/DiVLR8/u/jJO3NZ64tt+OjckQM=;
	b=HyfMGSoNxeohE8pN+OWQBG5DbygIj4a3ekrsa9joFcIUMQWSMmS102GIJfMNC1mmwJEVTJ
	k4hHlrgKu0ngJJqmuGhUq/zhUhCcHa5FIUtjIhA6J8YpnPOghKXjbZFyV5isGpy9VZDX7g
	BXiubMvuD41E90KvWnRjvOmhXSli8WZ8xah5em7P9XlfM+gFlg4vXWuhxBeJva/WcmxUpb
	Wowp1wGlbu9GptPEAHJJnZYjuHW3z8Rphvj/Dzz5WU3Ef+bEX4e5fauNSMYI9T8xSn9Xx+
	1U+Cay3BUy6LwYCPo6q9t+Td1Ob3elMNptCh5dLsOXbvCxA3ap0b5f6EbIpW1g==
From: Shuwei Wu <shuwei.wu@mailbox.org>
Subject: [PATCH 0/3] cpufreq: Sync initial OPPs for clusters sharing a
 regulator
Date: Tue, 15 Dec 2026 20:23:58 +0800
Message-Id: <20261215-k1-cpufreq-fix-v7-4-rc6-v1-0-a0a03cd70564@mailbox.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAF4xIWsC/yXM0Q6CMAyF4VchvbYJHVCjr2K40NFhNUHshJgse
 3eGXn45OX+CKKYS4VwlMFk16msqoEMF/n6dRkEdisHVjslRh09CPy/B5I1Bv7gesUXzjE0XuG0
 o8IkHKO/ZpOy/8qX/Oy63h/jPnoOcNyehmid7AAAA
X-Change-ID: 20261215-k1-cpufreq-fix-v7-4-rc6-35f6431f696d
To: Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>, 
 Stephen Boyd <sboyd@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Yixun Lan <dlan@kernel.org>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Shuwei Wu <shuwei.wu@mailbox.org>, Aurelien Jarno <aurelien@aurel32.net>
Cc: linux-pm@vger.kernel.org, linux-riscv@lists.infradead.org, 
 spacemit@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797337453; l=2129;
 i=shuwei.wu@mailbox.org; s=20251125; h=from:subject:message-id;
 bh=Ny1v1rSj3yvIP939ODnC77znHS0MbIPMfzPx/s1Ccvw=;
 b=CUffH7j7q0nOLKe/9RpZaQLWh0Cq7RW8CtGfJ2oWXfe7iXjhJmhxCLXzNivHa45HkTPjca5xl
 Feq958jelN+CE9g0HPZWl2cfsszSvTiZ+myf68m6JckGmizKFV6cvlC
X-Developer-Key: i=shuwei.wu@mailbox.org; a=ed25519;
 pk=qZs6i2UZnXkmjUrwO5HJxcfpCvgSNrR4dcU5cjtfTSk=
X-MBO-RS-ID: 1859efe73fc61ece44c
X-MBO-RS-META: szxbnb6h8z6ht8czga4yqnkqzoo6cusg
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_042427_704593_CFB9184B 
X-CRM114-Status: UNSURE (   9.84  )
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
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On SpacemiT K1 SoC, both CPU clusters boot at 1.6 GHz and share BUCK1.
If one cluster scales down before the other has voted for its boot
voltage, BUCK1 can drop to 950 mV while the other cluster still
needs 1050 mV.

In cpufreq-dt, apply the initial OPP for each policy before registering
the policy with the cpufreq core. Only K1 enables this behavior.

Tested on an Orange Pi RV2 running Linux v7.4-rc6 with Debian 13
userland.

Reproducer: on a fresh boot with the performance governor, before either
policy changes frequency:

  echo powersave > /sys/devices/system/cpu/cpufreq/policy0/scaling_governor
  for cpu in 4 5 6 7; do
      taskset -c "$cpu" timeout 60 yes > /dev/null &
  done
  wait

Without the fix, policy0 drops to 614.4 MHz while policy4 stays at
1.6 GHz, and BUCK1 falls from 1050 mV to 950 mV:

  buck1      2  2  0  unknown   950mV  0mA  500mV  1050mV
     cpu4-cpu   0                      0mA    0mV     0mV
     cpu0-cpu   1                      0mA  950mV  1050mV

Loading CPUs 4-7 then triggers a kernel panic:

  [  108.712410] bash[318]: unhandled signal 11 ...
  [  108.802763] Unable to handle kernel paging request ...
  [  108.869033] CPU: 6 UID: 0 PID: 322 Comm: yes ...
  [  108.987345] Kernel panic - not syncing: Fatal exception in interrupt

With the patches, both policies requested 1050 mV at boot before either
had changed frequency.

---
Shuwei Wu (3):
      OPP: Add dev_pm_opp_sync() to apply the current OPP
      cpufreq: dt: Support initial OPP synchronization
      cpufreq: dt-platdev: Sync initial OPPs on SpacemiT K1 SoC

 drivers/cpufreq/cpufreq-dt-platdev.c |  5 ++++-
 drivers/cpufreq/cpufreq-dt.c         | 13 +++++++++++++
 drivers/cpufreq/cpufreq-dt.h         |  1 +
 drivers/opp/core.c                   | 34 ++++++++++++++++++++++++++++++++++
 include/linux/pm_opp.h               |  6 ++++++
 5 files changed, 58 insertions(+), 1 deletion(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261215-k1-cpufreq-fix-v7-4-rc6-35f6431f696d

Best regards,
--  
Shuwei Wu <shuwei.wu@mailbox.org>


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
