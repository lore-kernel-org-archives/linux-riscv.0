Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28097606A31C
	for <linux-riscv@archiver.kernel.org>; Sun, 29 Nov 2026 03:54:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4MBWJQoO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=opr8JQL7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PM2/y2Iq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DAQ58BTDVPN4buKquODyLPlk0CAt2ZGQCfZUJ8kV/J4=; b=4MBWJQoOZX1E67xKrugSkWO6sw
	J/MjUYkhR4V7lxL5KPsCu/EJL59PasVCmwF+A/fKW90c7lqOramptAcgBeVeGeF/qGcKfOUovq6uj
	S6WenUu+HMFP1j5zzHk4hc6KhsUuf6HhHFRxWvHKMX/QZ5dMJhXjmyNuHFp7kQrzDkiPKYPK4MF0k
	I242o7YjEEsAwtrSThAMFY+dcK1FkErUEdg5azrPM/uSKnf5L/uu1BpMlYa8yaFv8xS7WKtEH62ae
	smnuV12xYyB/38n0fRc/6FSVG6BTU3cxXx4Gg2oblSG+Wv4h7zcgx0GY3mQIjjgfJSTC3/Mmq4135
	OjsBO+aw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXVzG-00000001YWl-3Mdn;
	Sun, 29 Nov 2026 03:54:02 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXVzE-00000001YWP-2oPN
	for linux-riscv@lists.infradead.org;
	Sun, 29 Nov 2026 03:54:01 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AT0GILY2095113
	for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 03:53:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=G6rXwO+Cvsmxzkql9KXZdFE6
	06rMztFeTGHWyEXDUd4=; b=opr8JQL7DM2MoHs5BO1eJrzC9IyRXvuWVXgvT2qR
	J8rcyb7bcGv9I2qYqbni9cfrW2oyCK2fFG8txHEEn1qgVUl5fh7NtZ6Pqm1hZd8Q
	h402DnywNFusGkGPUq4cD1bebcD9HVLr0yKT/27d6EXVWdxME44gbmQOs8vIjDzB
	b8lkgxvXNvNTrNKX4xvRFn73jcXVSKr5/fGdG0Ju9k/O9EPNvoy1KoNcW/QFDPIL
	NwScQs6gPiRVYJHNAmr4V0BZTWNXM28hTw0HHVDncN3yS6xjqrHWEssCz/1LHbYU
	G7r2zQ3zvZHwiTFceEtInNqugtmSLQ+T2UFkgYa+bV/Ntg==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7p9gjbp1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Sun, 29 Nov 2026 03:53:58 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92111028a03so161629676d6.0
        for <linux-riscv@lists.infradead.org>; Sat, 28 Nov 2026 19:53:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795924438; cv=none;
        d=google.com; s=arc-20260327;
        b=KDQiJqe9gKqUKhcIeYHYBjuC07De9NINWGt1Os3yQGdf3d10SKqnmE29kdahPaFGaF
         nblQchFSLM3SE+wcMFqaoPi80zQtUklY2SCm2PjM1RePD2ZhfV4Ya8x/6Qp0O1eIA2hj
         WezKGxFj6oH6IFkteNzh6OJgkmK5BHWsxCeLKuj506C53kepK9SSM1HZ5y2KYD+Y6NW3
         sJSN8gwRYNSoSJXrERsduLW8hvRlW2wiIuvm8LYUhIXqqH/ZDUDqnCtXlzaFNUCYuUYO
         EU5X5CpU9DKuGhevGMouHUw5aeqhziHMX+jjdI+5Hen4/4i1HKekajNoQPAs241M3V21
         U+aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=G6rXwO+Cvsmxzkql9KXZdFE606rMztFeTGHWyEXDUd4=;
        fh=ToXb6CBhEaVAqKvJDH4GGxXFr6nJK5ZoHVXqpU/5mwc=;
        b=gkh3/Fjw3OvcwbrJ2+6W6D4fBemnlKGESX6hn2s4840cw5mnyC9X0Xx2oNHTwVUJcV
         O6Z+n+cgxWeWA9a62mPcEpI2BVTLxdQRqFo4Nmc/2v43PX6WPDHzoig9vyrCzkZtPmTX
         2pz4B1C4IgbMSPK5P1FZM0klSFJkqoeWqfOGgF86VishiCkBvf0uYWNPF/4jv+8P7chr
         0bnd7wp4becPJnC1+dgJhqI8KoSlNIWiN5GspWl7Jb/bGJ7JA2tmAgN2DndjTbbewqsb
         zbk8veoUvN6VIjsZ3QW+XWrUghsZgvWCEm67Zf4RzAS7mTWevkWD0xE7Bv6xKuVYYI2p
         p4fg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795924438; x=1796529238; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G6rXwO+Cvsmxzkql9KXZdFE606rMztFeTGHWyEXDUd4=;
        b=PM2/y2IqvcjhzCL2GFzAyzP+lIEAGkLJhK6Z+2s+IvgHBKpQq/bH/wwj9v49rJ5tcR
         m5eJUAqAT+GXXWvwjVYNy5MVHl5eMKqIsX/FlkrSYMN/mMxb8Id5ZnkKj2ipxpVC9dXD
         Gk8rSEd2PjEP6xJjshPjq8Vr+17UmJIlLizGwHvxQQs83AHZ/3sHoRSaFVaQ42i3EqTH
         BIZxrZBTI4f4SzNUgI16AVzqNasZukmGxiXQdVY0o1Yr9IQL9qqaLS77t8LmH41sIrlV
         RI1qB2ifwkLhRRx11le9Rg11s8mAInEuOmlr3JT8yF17YloCAEtf1nQytAKStKajx2ar
         bMaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795924438; x=1796529238;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=G6rXwO+Cvsmxzkql9KXZdFE606rMztFeTGHWyEXDUd4=;
        b=E/4rCepmGCXz8kB6g5bhjMn1H0HrlROLJzHxEATxvLaIij18vj7UH80TcZzZ2PToeH
         cCflolT9QlCXqiuzV0juuQhozhI+vByaL6WtzVaI1tJjPFeLsxDUrwsD7VdPCp5/bfE4
         DsJ85M6PCKzKYq65y4p8c2ZTgbyXTYlRJh5En1gBfwGoihPXmhhxGeNPK1orUzj8tb79
         H4Z6v5sfvFZrjCEKB59uVj0SY9Xbu8pFpr3bqW5mMk25TXZeFXWwtFaFfzZW4+IaCc2f
         SFNTjwEz310FLiqXXDDuQw/iinh6wyIx+C+2vTxcyXoxIez6cr6oGpMWtZbFmZjtj6VT
         0PpQ==
X-Forwarded-Encrypted: i=1; AL+hErFpL8VRW7uQOhEaA5WLteYgsznPorkybShPA31T79XTsoD4eszNGfL1s2fudu9Rruib4mPEwB86lvwLqQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z+ChyV+Fd+bDBlGKucc6l0UfgkZtgBPaNLE8eNlV/hUJPkJb3nI
	Be+0TyYAjFQa37+VHnAAWf+Ubp2phCmTUq1fQKsjH22AU7uUHJDooGBSMbuodxt40KRsYO1pFUr
	VRtZNXXWCDPISIYUd3nCyNMtKsHbuPHeOQLScvn/5s3X061TxoPrxeTawDCCwkI0I5kRQPBEXx/
	MWtxlLZZ6tOsyjsGvvYrptPjhOoaZdM7Ic1vM2eXtOIxIvdA==
X-Gm-Gg: AZFdTZcqAKthTu6JIFYYq7zBvSH2Duqhbo+/T2GS4lcyEYbFbUTuUlMpgR9qKRtYKU9
	BVvMjIl8auzumv6vp1QmI88B4lnr7rffYizQ1OiGNs9Y33o2abREQSaSbXt/ac9dEeWkcT8MgIS
	1FZOuyHPt+3FQIqOgWoTKjzOMqIvq5+Jexg24fCcpTICOfAzZKK0f4ycA5coorTm2X/35W5g8Tn
	emxJc8rYK7ciBI/Wg==
X-Received: by 2002:a05:6214:2403:b0:921:7a22:7bd9 with SMTP id 6a1803df08f44-9217a227ccfmr278244126d6.23.1795924437738;
        Sat, 28 Nov 2026 19:53:57 -0800 (PST)
X-Received: by 2002:a05:6214:2403:b0:921:7a22:7bd9 with SMTP id
 6a1803df08f44-9217a227ccfmr278243946d6.23.1795924437286; Sat, 28 Nov 2026
 19:53:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261116040049.1795610-1-anup.patel@oss.qualcomm.com> <20261116040049.1795610-5-anup.patel@oss.qualcomm.com>
In-Reply-To: <20261116040049.1795610-5-anup.patel@oss.qualcomm.com>
From: Rahul Pathak <rahul.pathak@oss.qualcomm.com>
Date: Sun, 29 Nov 2026 09:23:46 +0530
X-Gm-Features: Aa3M54oLW1cl1F3yYWyJip_YFZ_g9jTg2MSslSQ53gNWXMFO94CanDo3C7Q5TiU
Message-ID: <CAFR3w357Qa1yk+Xdk4nFvaw-E9L53ieMyadanaZLqNivYPA2Kw@mail.gmail.com>
Subject: Re: [PATCH v2 4/5] mailbox: document direct synchronous transmit
To: Anup Patel <anup.patel@oss.qualcomm.com>
Cc: Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>,
        Rahul Pathak <rahul@summations.net>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Sunil V L <sunilvl@oss.qualcomm.com>,
        Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>,
        Atish Patra <atish.patra@linux.dev>, Anup Patel <anup@brainfault.org>,
        Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
        linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
        linux-clk@vger.kernel.org
X-Authority-Analysis: v=2.4 cv=BuYIUoX5 c=1 sm=1 tr=0 ts=6b0ba1d6 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=Wqm2jGcPuPds4WAVobwA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDAxNSBTYWx0ZWRfX2D4XorHVgawE
 Ljf9P5c/vSRx23dxzbwgMvyJcHFUYMEVwvTfBe3NBhzz9wyk9KP569g+NUMdoAOQ0fPVzwdtleT
 yZijIv8uLItXuq672jDC2svxSXg28pY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDAxNSBTYWx0ZWRfX4ctKV+6MFFFG
 strRZS3s5rl0CaiK/VNXiuQ5Ko4CbbaTD+ahzuX0vC/G7bmYER7ae6DfTmKTMN98VjOmKChRktZ
 eg86uGRsyjq1g9I7gTLIczhAxkxY63j0u3to9A4yCgF6h1UtOUO3TP64yusOZ+COMhmItAjca12
 BmJbmc7opB3oHNQaWPDNfHwSsKAPYbj8vo0XvD7lMbmnwHooShC78brf7DiEkPaEQQm9MpUzWs6
 yEKtNLyV1dCrVWKgHuzwf5LQV1NO3Sb5QQJNaZ1AKd24ZwgMHkOCTaXgWQm65AVxcOXuMjSSRZx
 tSE0LtK49SvDe4urdwhnEgca7R+Rs/GFNNqm6Wo5QoZXSPo8elM1FUMhR9djz8P4JU36Ky9rmty
 JMvo3t11xI82o+4Py6aZ8zxCTvui628BLKhkjcOhj531MsPkSi8ul3DW+Nq37ajqPyA5gM8ROAf
 138+I2/RFTk5ZVFr5Ww==
X-Proofpoint-ORIG-GUID: zIeGmZfmCur-31CzSEl7fzWGYEe8qHCF
X-Proofpoint-GUID: zIeGmZfmCur-31CzSEl7fzWGYEe8qHCF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_01,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 lowpriorityscore=0 clxscore=1011 phishscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290015
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_195400_847504_23C8EE25 
X-CRM114-Status: GOOD (  10.07  )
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>
>
> +     - Unchanged; it only reports channel ownership.
> +
> +Debugging aids provided by the framework are
> +``lockdep_assert_not_held(&chan->lock)`` in both direct wrappers,
> +``might_sleep()`` in the sleepable wrapper, txdone misuse warnings, and
> +registration-time capability validation.  ``CONFIG_DEBUG_ATOMIC_SLEEP`` and
> +``CONFIG_PROVE_LOCKING`` catch controller bugs that the framework cannot
> +detect statically.
> +
> +The KUnit suite in ``drivers/mailbox/mailbox-sync-test.c`` exercises the

I applied this series but couldn't find this file, is this a typo?

>
> +capability matrix, registration validation, per-call results, multi-CPU
> +concurrency, hardirq context, queued compatibility, and free/rebind.
> --
> 2.43.0

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
