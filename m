Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC09C606A31A
	for <linux-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 15:57:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VClZA6fS;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aheadcomputing.com header.i=@aheadcomputing.com header.a=rsa-sha256 header.s=selector1 header.b=Q89RxWTK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:CC
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Z8Lv4q4wzqtN03ivGEfTS3l6KISX/EFx6a0WFrK/vQk=; b=VClZA6fSL5d9oplacam+g7b7bL
	J1hCHN/PqPc9wJ8scm48ZNlSR0ddRFSZpsOFbpEQNVeUND4oxyTH1Qf9l0JJ6vU9Z9HQ9KAeepPtz
	Glh4Ws2vwxd8tqsI9+EZRz8fUWB/WA8TFrRgxDYq4sDd33nUqqmo65GTdnVlNdFqXHSou1jzY+q0Q
	XD3G2B1ZOIupJG4H71YxonE0rVRvBNFW+uvJD5C5wUDMGvwCVsZ2bBr2Nd0ed2jKk5LNnPK68quyg
	fKmC0TVkg21DwAF2o/5ztTDA8dkfx8VZi7Yhr6qYi75ndAc9y3uZgkHFiGFBC5q7ihxiZgh2icgSM
	40JWiGRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQEZ-00000008dIu-1BJO;
	Tue, 01 Dec 2026 15:57:35 +0000
Received: from mail-southcentralusazlp170130001.outbound.protection.outlook.com ([2a01:111:f403:c10c::1] helo=SA9PR02CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQEV-00000008dH5-1iCI
	for linux-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 15:57:33 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yhPv9EqoRqpRN2wrIYAB24gP78mzUQ+ib9Vf4nGFZoAGRGIyo3sAc/3vSorKYPJyuPfglBVt/dCGRe7SSS2+jCs/whu98nfPEpsk0r6HzDEeImOo0CGYV4ibPa25/cfhuOyyrlEZKhUAgm545zw2W45fdNS8BwJZnL4Vgz36N3D8y40SjdnA3umOmBTEIAITTRiazAoBgQyX3DUHRTw8x6n8vQgAVjt+Y2ts309OeVMuT4Q/3BuBVt3HjyG5pAfMzxA9JpFa9nvlGAQp1kcmrUSs7op5QpkJAfFN6Bpfdkn5jBPDBuzSnXCoZEZIjPw/yWIjAXW7gVd2l77BqMwBbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C44/PWWm4pCGJqLn8m9KPOMyq63fQox0bF4j1AvGEXo=;
 b=pZBeuqxJxw0EBzBrkUUh/Hwr6KOgIt79oVnrwNIDmbAbdLOG0bOS6dcU7UENcrrfRB2pXnQ6PbK8AzcH24G2pjbAYcvqspJJvpQ08K7z9K2Deddw7NA4lc0xI7V2LmijHCEB1behIxUs42kaWj9uYlAjDANjA9AHVq0apb/vnDeme4WD+msNjNZDPBUIo1kGixWJ4+zkRN2IhjCZJm2BFn8NMjGVnwZBrq8h4ZPsSQl9Jyziw0IIFz9+8d+LxbFUyIpRewwa3R2GdychCrTGP0FXxrtJ7r8WbhqOE5+dt3HcWu/8HxIMHoj+dKhhq6S1/dKyoYyUz2Qmy9T8awlgJQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aheadcomputing.com; dmarc=pass action=none
 header.from=aheadcomputing.com; dkim=pass header.d=aheadcomputing.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aheadcomputing.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C44/PWWm4pCGJqLn8m9KPOMyq63fQox0bF4j1AvGEXo=;
 b=Q89RxWTKKbMv9l5rN0wgp3mUucIasI6JTd0js9TcqjXcwLgy5UZWYfSlcKahRXwGbPQeH6vl4ujOKN08eB0eTaqHXmSlqD+6QQpOY4sPbDx6fnL45WoR80baNyhROeGkbBkQLY3c0Kv3fKMdXvRMXmCwleKzuR6d6XldyKF6alOn6qVAjqX9SYGigcmTTym4MveDebaOWcPxM8EcpVVyQFE1IfURyiNbKMrLVPN5Ssqh0ymyQyurkwhZDCurcl/DxqsAq3K/brrq9gFSv0uSZ2C2ze6bMHwA+QuuEitTKwVTjanyiuMIuuxkC+fuLWLgJLVIkV4i/HCCvYr4GGX3Dg==
Received: from MW4PR22MB3048.namprd22.prod.outlook.com (2603:10b6:303:169::11)
 by DM3PPF150E51E78.namprd22.prod.outlook.com (2603:10b6:f:fc00::e0f) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 15:57:18 +0000
Received: from MW4PR22MB3048.namprd22.prod.outlook.com
 ([fe80::a118:97a7:4de3:3d6c]) by MW4PR22MB3048.namprd22.prod.outlook.com
 ([fe80::a118:97a7:4de3:3d6c%4]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 15:57:18 +0000
From: Andrzej Mialkowski <andrzej.mialkowski@aheadcomputing.com>
To: Andy Chiu <tchiu@tenstorrent.com>
CC: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Oleg
 Nesterov <oleg@redhat.com>, "linux-riscv@lists.infradead.org"
	<linux-riscv@lists.infradead.org>, "andybnac@gmail.com" <andybnac@gmail.com>,
	daichengrong <daichengrong@iscas.ac.cn>, "gdb@sourceware.org"
	<gdb@sourceware.org>, "dfustini@oss.tenstorrent.com"
	<dfustini@oss.tenstorrent.com>, "greentime.hu@sifive.com"
	<greentime.hu@sifive.com>, Yong-Xuan Wang <yongxuan.wang@sifive.com>,
	Aurelien Jarno <aurelien@aurel32.net>, Anup Patel <anup@brainfault.org>,
	Guobin Zhang <guobin.zhang@intel.com>, Troy Mitchell
	<troy.mitchell@linux.dev>, Deepak Gupta <debug@rivosinc.com>, Sergey
 Matyukevich <geomatsi@gmail.com>, =?iso-8859-1?Q?Bj=F6rn_T=F6pel?=
	<bjorn@kernel.org>
Subject: riscv: vector: vcsr (vxrm/vxsat) across syscalls
Thread-Topic: riscv: vector: vcsr (vxrm/vxsat) across syscalls
Thread-Index: AQHdgas0dIcMBsDwMU6PyK32ecB9oA==
Date: Tue, 1 Dec 2026 15:57:18 +0000
Message-ID: <MW4PR22MB30489A40B8E92102F2C9EF17E54D2@MW4PR22MB3048.namprd22.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aheadcomputing.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4PR22MB3048:EE_|DM3PPF150E51E78:EE_
x-ms-office365-filtering-correlation-id: 750feb9e-82a1-4716-add8-08df4fc3c6e9
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|10070799003|7416014|376014|38070700021|10067099003|56012099006|261026140227099003|261021135927099003|261021123027099003|261022105027099003|261026121527099003|261028144727099003|261022075727099003|261021121427099003|261102123227099003|261009223027099003|18002099003|55112099003|11063799006|5023799004|6133799003;
x-microsoft-antispam-message-info: oXOshjZ0+V8kh9iAU9nriGFYtFe6Kc/3NqNTeLVAFNnKO8E2X7VML7O/8UGSLYgxzoT6a52dLwVCai0+hpSjfIxYa9wlNS9wyjZfjy9SeaJ9fGEbGP6REpqeeA0rSRKmf0QuT7jZGy7gPFgKtU6mz59er1NkXjwGS3TxOlMIeKfL/Jrjx6DmkWmt0DRt+mOcqfnraGfWrrmAPsq4ZzLz422BxyoGPVxIRoJkdB+u3IIkr3BlJ/x5Dd5EwnmAM8Lh7nKXl4CJYkqu3X0Z/XjViPB7ER35yIa4n46h6y02vmn7QAsYfKkcBksmHf3juGCspd7OwmDd94hEV9dRldcTm/IcOjdPxbIuN2U6nn9ZskiHi3ldMTfWHtWWszU//qqe62pYBXb7SOcSGl7BYyWE/X0DEos0YSM4tRWO/HXGco2ePNfjSPPwRFbNebkk4xOwQZR7aIMTtZMcFuINO+S8vQIbvDiSu6w1O3eMyal75qTEfTVQqpwTvelCw0PDOawzEYqZzjjy40iMpF0Qx3Q+wqVEOAzttQej0UrqAQIl7nriFeSR2UQRF7jZkv5Cg3vQdKzAkpBf1T1oFE0RA3GXQ1N0CDrzKeuwzNKt3Eh3BQVgPkySUB3Igf32WkBPLCtDGROcvx/CPMfA92wGMk8o3znuhvkIcywVzmjPkZFtX14=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR22MB3048.namprd22.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(10070799003)(7416014)(376014)(38070700021)(10067099003)(56012099006)(261026140227099003)(261021135927099003)(261021123027099003)(261022105027099003)(261026121527099003)(261028144727099003)(261022075727099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(55112099003)(11063799006)(5023799004)(6133799003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?kxq+4QCIjKYcoH670XVHT+LK3ka3pSshoY6Q5M4A8Zmz/3FCMjHD1ZG/5m?=
 =?iso-8859-1?Q?oaVSwIzhT68Cgki/THphg9lR0efFCPRiyS+NPdO+HOp0Ix0t2trDS9teUe?=
 =?iso-8859-1?Q?iINmdLMDf6mKj3AfCOxmoeDy6/XHKemrhkq11PVBsejjcylI9XzMjmLdtZ?=
 =?iso-8859-1?Q?+NzE2aMJlyZwxQ+qB7TA+4GJkXJ/82nf3Hcn6g14wHJLAlf485p/KPjpyZ?=
 =?iso-8859-1?Q?OFzd/ErJptJvzqAedHTIHvv6OU1GSh3kiL/HHicGq+eng2IhFnG/MhQ5wv?=
 =?iso-8859-1?Q?otJVbA52Dl/3MmdOytNcqNnUZ1jpYxBnzee6infLUT1h/2gItNdTFbLzKJ?=
 =?iso-8859-1?Q?XiZ0GFGsqT1ke4P09w2c1Qt1Pghi59RLnQgg7AAgQC0fL+AqnsKBILwN/F?=
 =?iso-8859-1?Q?kNuU2p863rsiVGz0ucM2CO8xpCaRHeOKD0FOljdaJ0MK+bmbJKxO3CzMBC?=
 =?iso-8859-1?Q?Gupy1BdehsyyFi8xXgFJt6Wjmu6FFVNrAD8ZQr6uvT5D0Y1IH9LWRddVS5?=
 =?iso-8859-1?Q?n+VlQkRO4O+b18aRBQfWMBQpBa74Q10MgS5cj73Es4DD9Wz2EC1q1zst++?=
 =?iso-8859-1?Q?P0UcVg7wQsFVHzJAl5nNTS28JrjoqrP1K5STdFmPGC6bkeiprkuTbN2OsB?=
 =?iso-8859-1?Q?82vbWdw4akK+288uE94iVIGW5Ky1YJ6+bavU79T3VSgndw0dPeFbiAr/y8?=
 =?iso-8859-1?Q?QyW+5w7WkUHACoeJOZVmrqTiZoi1Jqqpp5kzHByXGFicJBAHvucuftW+G1?=
 =?iso-8859-1?Q?beBDNP/2ad0h02niV37R5pDk85Qr4hhYzau/W8yDRntAz9lU97aXRlR1OZ?=
 =?iso-8859-1?Q?oYh8EauUORQyy9MbC4FI/yxuefmMhbxsoWVKQ4RUEk0IFtnnWki82p333O?=
 =?iso-8859-1?Q?VzmLCJOjUGkgSDZwb9DP9qh7LYzVadgepDn1kML5YaZrsroZ3DzCnHWGXw?=
 =?iso-8859-1?Q?9tkmDfIxz6fcF07SVUYm+lrYwSGx3H+pH22VJIzjnB0h81oBqibf4smv4F?=
 =?iso-8859-1?Q?/1LGh5VpV2kM4AuPvDpNQdMN2VcjP0Jl/gtYT7BKRqNri9Fr8zn0IRttib?=
 =?iso-8859-1?Q?MNiBc+rrhe98/c+GzyV+Tbm2x+lMUxqifG7o8PGL4ZayBdoIuAMbYxkqR4?=
 =?iso-8859-1?Q?NM6/R+mbRjop4DrWW32fmr32B9d382oMJARxIHtD6MwD90vUDUQcLCNpPp?=
 =?iso-8859-1?Q?JFLhNRGEBF0QlCMHeS12/liSq4gZdpRdIUDusNOuipDNMtsQQPv0AabEu/?=
 =?iso-8859-1?Q?Dzpokyh4TY4hzdme1rJaH6jw1kJSnor6q+5NBGgUmruZqG/av7tlE/vMsJ?=
 =?iso-8859-1?Q?IC0A/HXySrOAUKeB8WJQrdWQOc/1aGwA4e7IEk2wUKYonFEtoyGBfi4yNz?=
 =?iso-8859-1?Q?2S0FqMa5lbLc1RHf4CEgs/urgnuQwN+VULDn/MTFy3hMXikw0DcLpioIz3?=
 =?iso-8859-1?Q?Npiz/vFMholVeafTlmCQ39r65dL/uxEJvIcsQZ4WdnZKUxA1TyZbQdF/db?=
 =?iso-8859-1?Q?TuhUBuYg4clnOvG4gu/K7CMbCPo5NvUKJWgO+ZRWakxB/7+eFusFf0ZqRE?=
 =?iso-8859-1?Q?Ret524TbDHKb+OtM8UP8xy57D7olpNgGglPWDTv4Nb/Ex4gxszT7PZ9h69?=
 =?iso-8859-1?Q?Ad5lrnIREJoKDpdQQYvbBiobFKJiYuVsfpjb1HpqiP5bLlFyc4A5Vy6V27?=
 =?iso-8859-1?Q?By3xnTh+WA7P2HTpPs2aUa/oLy/NI+47hcnFSmP6icCeohPgnTWHBVZbmu?=
 =?iso-8859-1?Q?Rd5s7omM5Bav4WaGiyzjqqzDQtnSiLlkh3ehEPayYGxy7+WN8RbqBL+OCJ?=
 =?iso-8859-1?Q?QlrRFoYEVij2lnDnYImt+GHUU3v1cWpHC7lMkzh3Za4H9qJs9dHiPgm6Ao?=
 =?iso-8859-1?Q?84?=
x-ms-exchange-antispam-messagedata-1: saRn/K/MtsLKek1yZq4H9/VGhK3448XSZL8=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: aheadcomputing.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4PR22MB3048.namprd22.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 750feb9e-82a1-4716-add8-08df4fc3c6e9
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 15:57:18.3800
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53cf747c-7b8f-4d06-8b1e-b22383a3fabf
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: n6RlsPWpm24SsGnIr+9bJDm5dMlzwbRgoyXdmEPggzwR7ir5xzqOxU1FK07LQTslKz99JFd1VvDjM4gGJPYzNcAjXojHFJqXbi+04FcZLsa1E4W3g7PNw5x74loHfAXD
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPF150E51E78
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_075731_505627_B52B04B4 
X-CRM114-Status: GOOD (  11.84  )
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
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andy,

I work on vector code optimizations. Comparing my code with your v7
series "riscv: optimize mode switch latency for Vector", I found that
patch 3/6 [1] leaks vcsr state (vxrm/vxsat) across the process
boundary.

In v7, a syscall moves the vector state to INITIAL. This state is
neither saved at a context switch nor restored when the task runs
again; the return to user mode resets most of the vector state but
leaves vcsr from the last task.
This is new with v7: mainline marks the state DIRTY, so vcsr is saved
and restored.

The commit message of 3/6 says:

> The RISC-V vector specification states that executing a system call
> causes all caller-saved vector registers (v0-v31, vl, vtype) and vstart
> to become unspecified.

This sentence, and the mainline behavior, follow the non-authoritative
calling-convention appendix of the V specification (last changed in
2021), which gives vxrm and vxsat thread storage duration. The psABI
dropped that model in 2022 [2][3]: vxrm and vxsat "are not preserved
across calls and their values are unspecified upon entry". The
appendix also notes that "Most OSes will choose to either leave these
registers intact or reset them to their initial state to avoid leaking
information across process boundaries". For vcsr, v7 does neither,
which causes the leak.

The question is what should happen with vcsr across a syscall.
Mainline preserves it, which works, but it goes against the general
rule that applications should not rely on vector state after a
syscall. As far as I can see, the behavior of vcsr is not documented
on the kernel side, and a later change could lead to nasty bugs such
as an unexpected rounding mode for parts of a calculation.

User space already treats vxrm/vxsat as not preserved: compilers follow
the psABI, and glibc and the pending musl patch list them as clobbered
by syscalls. I scanned sources and the binaries of two distributions
(Bianbu 4.0.8 and a minimal Ubuntu 26.04.1). I don't see code that
depends on vcsr being preserved. Code either writes vxrm before use,
or assumes it is 0, the value after exec (the V8 wasm JIT, Cranelift,
some x265 routines). The latter is technically outside the psABI, but
it is why the reset value should be 0.

I would suggest resetting vcsr to 0 together with the rest of the
V state, and updating the description in vector.rst. It changes the
mainline behavior, but makes the kernel consistent with the psABI,
aligned with user space, and removes the leak. This can be a separate
patch against mainline: it requires a single CSR write in
__riscv_v_vstate_discard(), so the syscall overhead is negligible.
v7 then gets it on rebase, as it uses the same function.
The alternative is to keep preserving vcsr, which does not feel right
to me. Please let me know, and I can send the patch.

Separately, the kernel test robot reported a build error on 3/6
without CONFIG_RISCV_ISA_V (missing __riscv_v_vstate_clean() stub in
asm/vector.h); it is still there in v7.

Thanks,
Andrzej

[1] https://lore.kernel.org/all/20261111184359.1239821-4-tchiu@tenstorrent.=
com/
[2] https://github.com/riscv-non-isa/riscv-elf-psabi-doc/issues/287
[3] https://github.com/riscv-non-isa/riscv-elf-psabi-doc/pull/294

P.S. AI disclosure: I used an AI assistant for the source survey,
testing and the analysis, and verified the findings myself.=A0=A0



_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
