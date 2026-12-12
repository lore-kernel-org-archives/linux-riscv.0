Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9754F606A693
	for <linux-riscv@archiver.kernel.org>; Sat, 12 Dec 2026 06:34:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xfwERUII;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FP39cRQc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OAHSmTuK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Subject:Cc:To:From:Message-ID:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=j0J1WUzC77FL96/Ptpo/3bOBXyF75dR+Wrd5SsGlvUs=; b=xfwERUIIsibmK5nFb0ZGnzeEyx
	jaOv1GXP+R15IkSf0m6LcB1WTs6RdT73HSXWt1pAjC5YmdaVvFfeLxRB4VcVRjsFtHl2ifM53YlFo
	cu0uyicDRjh1IkKn54UCk2BKPpyxTN0l6jIhlUC8yjcEU/Pu7GQaSA/pWn5iFBkBfFkRNDijMTczQ
	rBeTVtcv5OV3l498KheIR0RpvrTEo1X5AQ0JqYPYMXKdeCTnlJ6SBO3uMyvphB1ZjidYHcQ40fXdI
	M6fcipV28kaAUKfhdAQfor4A7VLRwamhnp0ijBSCCO6G2TEFKybEsFqoWd6zyuyZg0/ln8QSRO36t
	E5Ue808w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcGgc-00000002bFp-3ZcM;
	Sat, 12 Dec 2026 06:34:26 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcGgZ-00000002bFU-3A5G
	for linux-riscv@lists.infradead.org;
	Sat, 12 Dec 2026 06:34:25 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58and161314
	for <linux-riscv@lists.infradead.org>; Sat, 12 Dec 2026 06:34:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IAPImLgSt74yYNaUpNlgDSOlnqRtn6izYvrrUVSMp4g=; b=FP39cRQc8qlbaMK7
	TH1mHmdfWMWlhj+vwtnOy/UKiQJFBHmBQwb3IbOzlZWVZCvc6iHdMDxfDEpKOQ7G
	Fdcww7m7JgI98B0Dw5Twu18iZqiwqzcexR0dpADS4pnDC082ztJUwGS4DGAXNKoH
	QLpTRHtMhYP69gSvdASvXH8kQYM+uyByTXDqHbYNegFOmdBxHkEbwPOpc8ODT9Yc
	qIP5eZfns04L4C0orKoY0A+g3xgH6eCT1JZ1eT7Ir7ScEp9b7HjDT9XFtzpOepFb
	jrTMrGOKDhzZjVUlVfEzoI/CWlSYpYB6DgBBL0KJ8DQ1H1EJK4W6Kg/tbUPANyKe
	kT6pKA==
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com [74.125.224.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjq05bj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Sat, 12 Dec 2026 06:34:22 +0000 (GMT)
Received: by mail-yx1-f70.google.com with SMTP id 956f58d0204a3-6798fd97f3aso2967823d50.1
        for <linux-riscv@lists.infradead.org>; Fri, 11 Dec 2026 22:34:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797057262; x=1797662062; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IAPImLgSt74yYNaUpNlgDSOlnqRtn6izYvrrUVSMp4g=;
        b=OAHSmTuKWW9CdV2Z6lQw8j9/1YNLRqHTTlEEAE6AFUJ94/NPRulaFHKUwDq8hd+m16
         8nO9KmxL1dYN+tkns70jYarwruynFOyLlmUfkvQ3kZyZFWi9NCZkjN1B+7tC+nIlAe9B
         WoqsGrDWPg0lzkUcSzQQwkjJccgAxPj2zUC9TRrW08b8GUU6+la70tzAn9/lkMN2eMMo
         EX9u4p/dd+MNR5U9SbYGP9A7rryrlnEAgS9FULsbdBxpv/zVC2p98Ttnz0bTH09UAI9Z
         Wv7vc0EPJHou3t3qUuq1o8yRWaPaBKq1EmLRsiXQ9G4huC7au8Lz6nz/Enr/NW8c+nm2
         xS6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797057262; x=1797662062;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IAPImLgSt74yYNaUpNlgDSOlnqRtn6izYvrrUVSMp4g=;
        b=E8l3ev7YzwAG6iYW8tU2BES639tdY1Bq03NyX67+BcNSHlQz2UOHrr5+48QH2yz3oJ
         dMO4ExAF19S0yXipf2XkS2NlaHo/pud1uR8skXc3mOOfqOe5rD2FRRW8abzxSN+tt9Rd
         LHlzKK03QYq6lN6lf1p0YGBUyqSWoFdbKhnZm0sX/Hac1k3UNqyRBSGE2yV/1WjCuAB3
         XYmcvmExwWibWGMmvEs5ut0NZy0wL/+fNOdjwcsSfdmCybQz3RrUm1vOPhG7OeovvXhg
         qVwp1hrhLkJGRiDqXO6m+zvd2KRS3yl9+9ike+/5Li/JOfb0ITovEa0j2baIP/APpI60
         4c9g==
X-Forwarded-Encrypted: i=1; AL+hErGX/MWmeF6EgrZJSQ0WUIYmQZYc4IjeCBN1MMoUoYB7NJOfIAm3fLFOLv/EF7/uLrPpV0I2rI4rRi8X0A==@lists.infradead.org
X-Gm-Message-State: AB4q+uFASU02AuYhs8L6YvNYeontcazqNi4regeWc9fOILI+XQdI90ne
	L4ZkOz8XFa5TdgB7eJwYuxPy6kqtayXwSKUMZUdAl9o4m8JpXptflU5JI6F+Fx5Gzd9/SyG06Ns
	TIbiAsaBVGwU05RXGWPaS+XiJK7sfmN0UH5vvEKi176J63eMz8vQJQW6B3MlooHMpkA3W8nhWsn
	vQqkp6um/b
X-Gm-Gg: AZFdTZcAoq+KYLEetNfX1v9rGaR8/0ghckYWU85/mtsfWDAL5uXIOVD9dNphwDQJvAk
	ayys3WrOEuVYH5RWMieU3LWTtPhscHcRdeTz+G5V5wLF10TQvfwlOv4XDBHlHMEKy2eMJFAAMmJ
	bX6bbo2NdI+bYXT3BWS2lW3+LbfOKglQdZ00T++Y2KTOI5lc/mJbrwEFt9hKrYPElcTXBzCIZ5y
	68KZPVCovWyXzGiNOyNx+DSKw95ljQ9ia0yseTxn986veh+RemX15N3TQ9Gd/67vVCXFezM/3rh
	i9hs/nG9fz27hSlrJ5XGktsrvZQS1JxT+msnWjlsx4JdjSMrkr9KA/o59Iyzq2JUuMeZm1uIQ+2
	TK/Nd5lZjVK4zVDQ5YHRKGqZVXfUdWCRL5zt9nF0fkEr5UOjuaALY2XjOv3rPY4CAtgWsyEr/5H
	y/114gTqbcXyGdM6rHp8gB
X-Received: by 2002:a05:690e:408e:b0:67d:927b:5cb5 with SMTP id 956f58d0204a3-68064485affmr211273d50.62.1797057261683;
        Fri, 11 Dec 2026 22:34:21 -0800 (PST)
X-Received: by 2002:a05:690e:408e:b0:67d:927b:5cb5 with SMTP id 956f58d0204a3-68064485affmr211260d50.62.1797057260994;
        Fri, 11 Dec 2026 22:34:20 -0800 (PST)
Received: from localhost ([120.244.9.50])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68050af3802sm2352790d50.12.2026.12.11.22.34.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 22:34:20 -0800 (PST)
Date: Sat, 12 Dec 2026 01:34:11 -0500
Message-ID: <dba6329fd1dcab98dc8b60f6317db599.guodong.xu@oss.qualcomm.com>
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
To: Yixun Lan <dlan@kernel.org>
Cc: Junhui Liu <junhui.liu@pigmoral.tech>, Anup Patel <anup@brainfault.org>,
        Troy Mitchell <troy.mitchell@linux.spacemit.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>,
        Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
        Alexandre Ghiti <alex@ghiti.fr>, devicetree@vger.kernel.org,
        linux-riscv@lists.infradead.org, spacemit@lists.linux.dev,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC] riscv: dts: spacemit: k3: Disable the ACLINT SSWI node
In-Reply-To: <20261207074256-GKA170650@kernel.org>
References: <20261204-k3-dts-sswi-disable-v1-1-a852d915128f@oss.qualcomm.com>
 <DNCX31CXPHLC.37WA7PGMYW1Q4@pigmoral.tech>
 <dae3d6cf369264b2aff9defe3089cb0b.guodong.xu@oss.qualcomm.com>
 <20261207072305-GKD107080@kernel.org> <20261207074256-GKA170650@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDAyNSBTYWx0ZWRfX1gGdLSxKWfJz
 bQTc7QMF+F7LvUvakl6hPa79weic63YAvgZz8gdfvJK+MHRheJxEiUnWiWb281J+BHztVtL0l2w
 KSAriAGEHVN+cTPrK2hiG3Bspk3Ap4i0Z7hyI2wa9sN4H83AmeZeAGiFfopMbpU2dsAUdWZSnXY
 T1nxHe4vENbReruIgJO9BqIgGMXnLE+pr5g9Z+mzxZcnlGuWi/jqgDPaLECRPp2idVvXioDJNUk
 QOYuCPhGZrXtYbU1xV256zWlN9QN9NVmL58hJPPK9V8v7Ii6TvYAW8z31SnSPPQj1BBX/d0y0VF
 l5+4KVnHalaPWAD1ZNgiIrmgcfVCunJtzRjlYWAfp/wMA/OWCVZJOBgs3APi/2/9ekJXpyMqtiL
 +sDzaUfL2F74oJktVSnoicvSmXhKgjts+CS9LF/oEnzqQ99l6ndwY3+xVYOC7AMRGuCZJhAPHEw
 w9RzjXH1IPzGk8svJYA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDAyNSBTYWx0ZWRfXyLQToADuoQ2O
 M4VDNfk1LJ1TWLTxAi+6tp/EgPTXF8DynVVCpl5laAaffOFaUVogtu3Bai9KcnniHSyWrsDMr/Z
 2qObT5fXxNQxeBpwH+P1a7qywonj7eo=
X-Authority-Analysis: v=2.4 cv=MMz1C8Zl c=1 sm=1 tr=0 ts=6b1ceaee cx=c_pps
 a=S/uc88zpIJVNbziUnJ6G4Q==:117 a=38Z97H8LnFdPCfNg/9Oelg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=qiASNBr_GpeWl76xmWkA:9 a=QEXdDO2ut3YA:10
 a=nd2WpGr1bMy9NW-iytEl:22
X-Proofpoint-ORIG-GUID: Qz403G4RQhuh267ZhZnHqkQhJGpaXvdH
X-Proofpoint-GUID: Qz403G4RQhuh267ZhZnHqkQhJGpaXvdH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 suspectscore=0 spamscore=0 malwarescore=0 adultscore=0 impostorscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120025
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_223424_071998_17DF33F0 
X-CRM114-Status: GOOD (  13.55  )
X-Spam-Score: -1.5 (-)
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yixun,

On Mon, 7 Dec 2026 07:42:56 +0000, Yixun Lan wrote:
> On 07:23 Mon 07 Dec     , Yixun Lan wrote:
>> hi Guodong,
>>
> ..
>> > >> +			status = "disabled";
>> I'd suggest to set as "reserved" status which mean it should not be enabled,
>> and can you add a brief comment for it? To let people know why we are doing 
>> like this

Thanks for the review. Will do in v2: "reserved", with a comment.

>> This approach could also apply to aclint_mswi and aclint_mtimer, which are
>> not used.
>>
> Correct myself, aclint_mtimer is still used by opensbi, so keep it.

According to Junhui, aclint_mswi is used by OpenSBI too. His commit
cc6371a7f519 [1] says:

  "MSWI and MTIMER for machine-level firmware such as OpenSBI, and SSWI
  for supervisor software interrupts."

and his cover has this OpenSBI log [2]:

  Platform IPI Device         : aclint-mswi
  Platform Timer Device       : aclint-mtimer @ 24000000Hz

OpenSBI skips a node whose status is not "okay". Would you mind if I
keep both as they are in v2?

[1] https://lore.kernel.org/r/20260918-k3-aclint-v3-6-cf4fd4050e14@pigmoral.tech
[2] https://lore.kernel.org/r/20260918-k3-aclint-v3-0-cf4fd4050e14@pigmoral.tech

Guodong

_______________________________________________
linux-riscv mailing list
linux-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-riscv
