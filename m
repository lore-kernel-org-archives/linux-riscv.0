Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AE48606A31D
	for <linux-riscv@archiver.kernel.org>; Wed,  9 Dec 2026 07:46:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=agF1mO8p;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J9AkC7LX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:Message-Id:MIME-Version:Subject:Date
	:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Uie6AJj9l/DVWIs3dJJeq5k2yGB+N31HpS7sTF8/19Q=; b=agF1mO8pQOPLY/6PE62H1ODmyH
	kwbL6ZdZ9KPZd110kCS4xof5lywtMQnLKAXBMphGR/Y/4BB8z7xNAKphtJEMgtICTwMXpimS/g0eY
	uSLSs4Wpu+oo/PyZVGMlUaGtcOSoq5WTCWqpwZGPD1GiBWryBY+1Dprs0frOFf6ijLL23wq8HfN14
	OxdXx/PCbG0m2tGUuGlU8W4FPp1nj0NhLqrpoauRcEw3Mq1RcVejLun9zgowPuQoBgR8qhL2sIYkI
	XeUqMCcPIqfeUuu8UgROzv69YXoxwNyaR54lvGtvfUUWjxc5fofb1AjVGKutfKPhgAyCTGnfIUS5L
	dfpp1AYg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCN9-0000000B8Vg-3g9S;
	Wed, 09 Dec 2026 07:45:55 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCMz-0000000B8SK-0jQa
	for linux-riscv@lists.infradead.org;
	Wed, 09 Dec 2026 07:45:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4BD42600EF;
	Wed,  9 Dec 2026 07:45:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 157B31F0092B;
	Wed,  9 Dec 2026 07:45:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796802344;
	bh=QBQyMVGu4gUVIXZbteYpQwtzCMcTBgytHIfHDiHZ8iU=;
	h=From:Date:Subject:To:Cc;
	b=J9AkC7LX9j21Dh9kEKRp47aUqdk2QchFkAPLXxI8Fu/b37AdVPbkrvSHEx9nlJrOl
	 SU9R9Yd+orRvr3iHpOnf0XYkICyR/SFNp6gIqsiiJ/qWYzAq8hAC8aKV4/YyjY7A49
	 8aemNOQ4Zx3ToTEiIhqiXuaeoutU/7mY11kGY3YYd2CYheq43YXke2qTMu/NU+ErOH
	 lp0nK8DTyIYHzON5mGlAAY8Ohrd5VJZ9kKXT2TQjuDBy+ZUDXtoMODol1LJ7HPdAK2
	 7fXYqx5MZ4mOk8T0Mix1TSy94H1a07WPWaT9JlaYbTHii2ZNmSMiYdGGe0rU438Udy
	 Z3/Lb47Apl2Kg==
From: Yixun Lan <dlan@kernel.org>
Date: Wed, 09 Dec 2026 07:44:36 +0000
Subject: [PATCH v2] pmdomain: core: connect consumer with supplier via
 device link
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-01-pm-device-link-v2-1-283d01c154b0@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NQQ6CMBBFr2Jm7ZhOUaSuvIdhgXSAESykRaIh3
 N2Ce5cvef/9GQJ74QCX3QyeJwnSuwh6v4OyKVzNKDYyaKVTItKoCIcn2qiWjJ24Fk1lrar4ZIq
 jgbgbPFfy3pq3/MfhdX9wOa6h1WgkjL3/bKcTrd6//kRImJlEs8pSnZyza8vecXfofQ35sixfR
 QblF8UAAAA=
X-Change-ID: 20261112-01-pm-device-link-9fdd0fe59a49
To: Ulf Hansson <ulfh@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5390; i=dlan@kernel.org;
 h=from:subject:message-id; bh=xHIvle5WDnfeBfXNLWGHvi1JZsxFFuWnzH7w5XmhfeU=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrGQcDQ+26s/mH1bOZBDKvv6joOJF2sEyddWzLn
 dR5oQVoqESJAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCaxkHAxsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+0qWhAAiCKBzjp6lZXPWelP5qE9p8HTINzQpwFgBOnASo+QNC+tudFM9WlMY
 mIn7YzhvykjUByxqhhNGEl2YiuU7IfbIewn7rNofQUhGPxup0Unxo1250LbHxHzo59OGToTI9Mv
 oYMMw/sywmN76eM+9lRiGVgSYX2Jl1RlaIA/Ls1ZZdtitxJ1pxbM8Rr+LUDXeS/gTjijpkM9X8v
 BQIrXvjgUqutxWdGUTJl+HDUhwcXbnaahR7XFi+pWvrRN5r6HnuqKHOISEGMWKu5MDrX4JegpPK
 FWyywKyabAlBrWJz/3TdiDwGvMgMSkCf0blFVk53OzZ0/xK4MEOas4ru80j2N5RiTxoW1FdLCjW
 PGk/VZz20uQPRjZ2fNSzzf1gD1qGV9p8CabbuZAoSuNdq7zzeLK+FnL4UeHhTg5Cg07qYadr5lW
 yI50yB+6Se+VLf+fkSdnbnAiBCCXZcabqcSkpeIb0SsUKbLNQx99ZErk7SAW0wkq7ltGvo/319m
 Q0Bu6gYNto3OhkzkFbcEzkLj/ZlIJA0/GDcTWC8nUmmWNM6uqEph4Lg+JLePL2QbyUoxKXrtPGe
 +7IhBZcv6RI9kxx/YJ/9hvkMgeOOIi4HlCY3pC3+orQodkNbqV/51f+4Jl47ZKMaw7/+c57qzJN
 RmzwzRX8UAHncBca9wPmhstVrXqzi4=
X-Developer-Key: i=dlan@kernel.org; a=openpgp;
 fpr=50B03A1A5CBCD33576EF8CD7920C0DBCAABEFD55
X-BeenThere: linux-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-riscv/>
List-Post: <mailto:linux-riscv@lists.infradead.org>
List-Help: <mailto:linux-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-riscv>,
 <mailto:linux-riscv-request@lists.infradead.org?subject=subscribe>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, Troy Mitchell <troy.mitchell@linux.spacemit.com>, Yixun Lan <dlan@kernel.org>, linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Connect downstream Power Domain consumer with the supplier through
the device link API, So when the pmdomain driver is unloaded or unbinded,
the consumer can be automatically notified and purged gracefully.

Signed-off-by: Yixun Lan <dlan@kernel.org>
---
The power domain drivers under pmdomain subystem suffer fom
the problem that unable to notify the downstream consumer with
module unload or unlink event, left with stale sysfs interface.
 Curently, the solution is a) use builtin_platform_driver() API
to disable the module unloading b) adding suppress_bind_attrs flag
to disable the unlink interface, which prevent it from being 
triggered from user space.

Take spacemit K3 platform [1] for example, without this patch,
Removing spacemit_pm_domains module will trigger a failure to
remove power domain, access pm_genpd_summary will result an
kernel oops, See detail log below

domain                          status          children        performance
    /device                         runtime status                  managed by
------------------------------------------------------------------------------
lcd1                            on                              0
    cac88000.dp                     unsupported                 0           SW
lcd0                            off-0                           0
audio                           on                              0
gpu                             on                              0
    cac00000.gpu                    active                      0           SW
vpu                             off-0                           0

gpu  lcd1  pm_genpd_summary

(gpu and lcd1 isn't clean up)

[  181.353671] spacemit_pm_domains spacemit_ccu.k3-apmu-pmdomain.3: failed to remove domain gpu: -16 - state may be inconsistent
[  181.353889] PM: genpd_remove: unable to remove lcd1
[  181.353896] spacemit_pm_domains spacemit_ccu.k3-apmu-pmdomain.3: failed to remove domain lcd1: -16 - state may be inconsistent

[  206.228045] CPU: 5 UID: 0 PID: 2560 Comm: cat Not tainted 7.3.0-rc12 #81 PREEMPTLAZY
[  206.238002] Hardware name: SpacemiT K3 Pico-ITX (DT)
[  206.243027] epc : summary_show+0xaa/0x308
[  206.247081]  ra : summary_show+0x264/0x308
[  206.251224] epc : ffffffff809f50fa ra : ffffffff809f52b4 sp : ffffffc601273a80
[  206.258542]  gp : ffffffff82333b98 tp : ffffffd601d5ec80 t0 : ffffffff80026b38
[  206.265859]  t1 : ffffffd6092d3cb0 t2 : ffffffff81601810 s0 : ffffffc601273b10
[  206.273177]  s1 : ffffffd601b92470 a0 : ffffffd601b92588 a1 : 000000000000000a
[  206.280494]  a2 : ffffffd609ae8000 a3 : 0000000000000000 a4 : ffffffd601d5ec80
[  206.287811]  a5 : 0000000000000000 a6 : ffffffffffffe000 a7 : 0000000000000000
[  206.295128]  s2 : ffffffd6092d3cb0 s3 : ffffffd601b92470 s4 : ffffffd601b94040
[  206.302447]  s5 : 0000000000000000 s6 : 0000000000000003 s7 : ffffffff8221e3a8
[  206.309764]  s8 : 0000000000000001 s9 : ffffffff8172b8c8 s10: 0000000000000004
[  206.317082]  s11: 0000000000000000 t3 : 000000000000017a t4 : 0000000000000002
[  206.324399]  t5 : 0000000000000000 t6 : ffffffd609ae7178 ssp : 0000000000000000
[  206.331804] status: 0000000200000120 badaddr: 0000000000000010 cause: 000000000000000d
[  206.339829] [<ffffffff809f50fa>] summary_show+0xaa/0x308
[  206.345206] [<ffffffff804b67f8>] seq_read_iter+0xe0/0x390
[  206.350671] [<ffffffff804b6b86>] seq_read+0xde/0x158
[  206.355697] [<ffffffff8063dee4>] full_proxy_read+0x54/0x88
[  206.361250] [<ffffffff8047a03e>] vfs_read+0xae/0x380
[  206.366275] [<ffffffff8047adc2>] ksys_read+0x6a/0xf0
[  206.371301] [<ffffffff8047ae68>] __riscv_sys_read+0x20/0x30
[  206.376944] [<ffffffff8101fa6a>] do_trap_ecall_u+0x19a/0x518
[  206.382674] [<ffffffff81033acc>] handle_exception+0x16c/0x178
[  206.388503] Code: 0a13 c00a 4c05 4b0d 3783 540a 3823 f804 3423 f804 (6b9c) 8552
[  206.396050] ---[ end trace 0000000000000000 ]---
Segmentation fault         cat /sys/kernel/debug/pm_genpd/pm_genpd_summary

====================================================================================

With this patch applied, either unload the module or trigger an
unbind operation, the downstream gpu, lcd1 will exit gracefully

or

domain                          status          children        performance
    /device                         runtime status                  managed by
------------------------------------------------------------------------------

Link: https://patch.msgid.link/20261108-04-k3-pm-support-v3-0-b9dc0857039b@kernel.org [1]
---
Changes in v2:
- use base_dev, as dev may be the virtual device
- Link to v1: https://patch.msgid.link/20261112-01-pm-device-link-v1-1-8932e0862378@kernel.org
---
 drivers/pmdomain/core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
index 964e44c2f78f..cca82ad7a154 100644
--- a/drivers/pmdomain/core.c
+++ b/drivers/pmdomain/core.c
@@ -3543,6 +3543,8 @@ static int __genpd_dev_pm_attach(struct device *dev, struct device *base_dev,
 		return -EPROBE_DEFER;
 	}
 
+	device_link_add(base_dev, &pd->dev, DL_FLAG_AUTOREMOVE_CONSUMER);
+
 	return 1;
 
 err:

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261112-01-pm-device-link-9fdd0fe59a49

Best regards,
--  
Yixun Lan <dlan@kernel.org>


_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
