Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14610606A31A
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 16:10:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vnj8OjcG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NWD1rVv6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Duza8s0W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IMDnBPEfgDvjHrOlBkhCzaW3z3nQEnakgli22QtO8Nk=; b=vnj8OjcGX0gUd6FP7ajIbjlBB+
	gyqEWxhULZPEISGxrimLrGZk612hXqonyZ2JLjlk+iGidewbsx7H10FIjI5j2zvDxp04V9vSIdL68
	dsFqH4dyuCeu+iL+2mNCOIqbSEviv6/SUp36zeQ09RFuiZXt1SLpbDrfCW5Z96Gs0Ye6gkO+TndjW
	/FqzZbJXKTdi4XJFuQLTNvA00g30XjeBM/IVej1XXBgLqX5uWvGjTWqgVtmDHLcNNqvTdQxZ/fm1T
	zYw0Supuo+nOXqZ+IsS1XOyz4kZSQdx94PlrhyHhRpebFJy5ETWa1zTKMXznLyedI/CRxbc+agfIp
	HKWWN2hw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmu7-0000000C6MH-3hx5;
	Wed, 02 Dec 2026 16:09:59 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmu5-0000000C6Lw-4AKe
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 16:09:59 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQBen948788
	for <linux-riscv@lists.infradead.org>; Wed, 2 Dec 2026 16:09:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1AGv1lmgPc6hmaHq/ZW0A2yRYR7QckGBtBZIjf+rkPo=; b=NWD1rVv6P/oRBUyV
	cTKe4t+awjHDsPxRdwAIrxUs6OoBVpnMAvtGVHvhPXuXB0Lctyk7RmNpAU0VCC7A
	MkGd22U9tqAxIm/ccnWTW6l/Ls7B5CVOmfpghf9SRjiTfIZK6fMF0Ja1Dypjdrw0
	w7ICTWDGbbLZn9KL8vxJaR/tydReEJ12B/BMcaYEKZ9A3DRfbRHv8F64IOE8mIy2
	8gvTDzFfYV1gm4/5efWF4DaQEk2M1PUrubGERwIWNYNhPSYlJxXv5CjZ7hTFLmvJ
	dS6c/8h509EKjz+phN9kkRfucna7pyLbgO/ifQ8oh15Zi51agASAak7qMN0Vv/Yk
	vLNMhg==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahwjs9da-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-riscv@lists.infradead.org>; Wed, 02 Dec 2026 16:09:57 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd5fd34fee0so7889073a12.3
        for <linux-riscv@lists.infradead.org>; Wed, 02 Dec 2026 08:09:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796227797; cv=none;
        d=google.com; s=arc-20260327;
        b=tBOc3hHt7grygpwpccRK9S0Xy9QEEWUU2yPzrKJ7Qihw20rWudwN0z8rKS7QLA8Jfk
         aCoGM4XXeKf3tDlDF4KmqY9mGKHKDiKkPyMiwtjDMuHjS2AMc3wL7eCgfTLuvoRIGA4S
         nnO+T2amXIzKIpKRmxaeTdzwcFpOIk/+a/HleXxK1r6WvFB6I7ZC5ywV6BrOnvGyjJhN
         4fGLrtIt/g5UDlT3oAky0FDpp7QA5fjy5TgSU0EKiB/ND84jXZPcgJYl6+gLJuB/I6cx
         AS+L+sDKAf6BcETcng4EvrWqkJ8FJgnWTVEqWtvKxA1Qr3k4BlKF7OZB7rDtLiFhQzTu
         3xEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1AGv1lmgPc6hmaHq/ZW0A2yRYR7QckGBtBZIjf+rkPo=;
        fh=eSPc/XefW+JZLdI8BNGtjzzPSe1Xc91QISWUpllBHlc=;
        b=l6Etke0joEzFCvOywirYUnoK8dRmRJYgh33+1ePxiCVBG6OtKuminLv0WOZ9O3fozF
         JyzQyBBiIrAbuBk9o9o7H2BRcp1nSZx8crWfyOrkAwtcGiiDzAuHk/NMmLNl5lJVvvt8
         9dtgrofnCxx8h6V5D9hRTZItWgyRK3HkJEESO49I9Vj9t1yU1xZzh0jPCLeuBiGuUnJB
         bIwdYn5oVt18psHzBLtoAAh7H0Ybiw+QOk0cvgHvicPjCNyXjMhOEK9P5INkAN+BkLVB
         6ng0w9h4G9y3CajATDbuxwPq8nHOy/b/ivUHE8O55atLRLF7oPF7fyKq3LLB/hbkpgmr
         d1kw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796227797; x=1796832597; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1AGv1lmgPc6hmaHq/ZW0A2yRYR7QckGBtBZIjf+rkPo=;
        b=Duza8s0W1q+/ZaSc2uVUAoDR3yDCXJZGE1tMPu1htJuwCrVqfU9xDuxEXNgdeWUsMT
         t/Y99R3YvNAu0zAyE7AY7THsIgRFcgKMslhfADwYb2h+1GCZ8eTW9erwPi3U0o80IZiJ
         CBkpQxi3VwWOv4NztWAZPc8ofrlCf0qaNS12OlE+AH1K3V3Tb5W/YUmBDxbnRfwnH4lO
         tYPSmH8YkUWPq+27jRI122Ufb+yJp0jUy4ZeMq+qX5KzKr4P3Y1GzmOZW2g2yMMV64n0
         LFxr8tYrJp2SUaFSvGydGyLj0jRDxNJcbeWuif1/sIJIYFJp5KA9YnPoJGG0gGBEv73Y
         Dz1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796227797; x=1796832597;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1AGv1lmgPc6hmaHq/ZW0A2yRYR7QckGBtBZIjf+rkPo=;
        b=omr5I0YQv+QbKKDNOc1DCfE5BxZy9UFc6r+f4t3oVs5UYxqXmFS+ikbpHcn37oqQMl
         91ZYTkEiYMSKF3AHoOEzdBaDlZ4ErMmuMeQUwIsiyju5WOZFaAqdiPNiGAq6je+QJA2Y
         7eZ5kzweryyUk8LilU9TKit3T2fr+quGM/pIMfY4CSU8fgQVsXeRqESF/GpE/aN/3vLF
         0w6Bbr9Cka53UhligLjEflpOU/aLFI1MCd5kqver/6joqKkWb5BS1rNZkb4oQckZWnH3
         WFMxyGImQB83IQya/9FEPwIK0a8rJZqGYyRixE7QqKQvwMq+0G9ICGlf3DQl77d+SzMK
         2clg==
X-Forwarded-Encrypted: i=1; AL+hErG5wSDDaBYX4tN8t3e6PiLvsRz+TnOK6fgyeKZyAgj9+OAFG3bhyyaVnz/37DfngDfjhLFaNgv6cXMRBg==@lists.infradead.org
X-Gm-Message-State: APuU4Z/mkfPn61MTOe+jkD2sZMcUXLVU6ZBlLHf5pNYX3GgfpdflrerX
	ETFqcW7WqfFubcgEghWtLx6raRDC0X40RkgidFfIKeZ2zKwGab0aRXMVCsjavrk1X3QQJT9UHEe
	HvGuPMcRtuM0UTFHteZUUfzHH8bV8G4tGXoGydkWbB3GSLPdQxLAj4BzTxIQV6nbc8RTvnzDFJ/
	O66lw/+uo2/947w+w7tfGn6B9u2RlI22tpHmFe2e4H9LaNvw==
X-Gm-Gg: AZFdTZco/cvXNlEPxcd03u6nu4mU+ohaqcU5KWPkNTtV/tKKIGt1Gge888HCciAiQ8K
	Pwyo8v7uekCIgaeXW/j3DecEuRaXTjgii/NJ/llB9FW8sMM8ILBRQsCm7MSuIp912PC/kH1FqfT
	XNa7kykehMrleusJAlmA0pRvvg2thEAUEpMmzoDDIHWlXWZWfnxrR/htEO3g==
X-Received: by 2002:a17:90b:3890:b0:3aa:548f:eb77 with SMTP id 98e67ed59e1d1-3b41c97deecmr42090814a91.56.1796227796591;
        Wed, 02 Dec 2026 08:09:56 -0800 (PST)
X-Received: by 2002:a17:90b:3890:b0:3aa:548f:eb77 with SMTP id
 98e67ed59e1d1-3b41c97deecmr42090776a91.56.1796227796018; Wed, 02 Dec 2026
 08:09:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261112-01-pm-device-link-v1-1-8932e0862378@kernel.org>
In-Reply-To: <20261112-01-pm-device-link-v1-1-8932e0862378@kernel.org>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 17:09:44 +0100
X-Gm-Features: Aa3M54oBfUBoCNNPLQeGg1KuuUd7YdYJwSaY76LMikL641nMoorFyhq0I3yihsg
Message-ID: <CAPx+jO9+5r-1Qes+euXM+vJY8MhT0dMhw-vYj=Z59KONjj0f2Q@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: core: connect consumer with supplier via device link
To: Yixun Lan <dlan@kernel.org>
X-Proofpoint-ORIG-GUID: a3tX-T1Jl8W7cLiDVtsEjnKP3lP4vZcs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2NCBTYWx0ZWRfX3N+Wz7uoPr2N
 rnerDv28u5ypkUQ9bsmvPMq+sD50GYbkiDcaNAujgapAzyvHNrqzQVIexA8aY9B8RSR79NaLEyk
 +TluTfYYBkpDcAvuf8L5YDUpOp5I8Ww=
X-Proofpoint-GUID: a3tX-T1Jl8W7cLiDVtsEjnKP3lP4vZcs
X-Authority-Analysis: v=2.4 cv=JLuuIMKb c=1 sm=1 tr=0 ts=6b1042d5 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=bC-a23v3AAAA:8 a=VwQbUJbxAAAA:8
 a=nlZyq_OYU-uaVmQewFEA:9 a=QEXdDO2ut3YA:10 a=bFCP_H2QrGi7Okbo017w:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2NCBTYWx0ZWRfX8Oe3DYh/N427
 VQmTShiYK1LeuxGsa01/fTD4V5a3GIiFzRodqUq/Bnil53gVtuZuzIoJ84COM+NwXlY7mWNTfUF
 LYLIIYTflIbk2J1JGfz6XG/jojTdsAUwG4cwhHLKG1iTFkLNk+0NRBvOX15PVPUgeJp8iYyXiSc
 ERraR+NCtzI9W00ry37YXq8Fbd7cWI9Vc76gR+wZxIgDI+TJDi6BxFC3vR+qKYoNLn2oPZel5NA
 pIA3fYq0ddwpmDG4RiVD+0Z7RtSykkNl3k3X0I5TEBPpVIfB3b3dObeGxyYkVbEeAI7PlK8GgSp
 ngUcsm3LIBsvAF0msyxCVx63Jw87k7z682UYSdHWCU+gPpFVg2whC3tclCUpLhzIRHp4CunWEmV
 Sr9S0JxKkRgVMpCl/frZdtxMTuv3PxbpWqGN8lkyRPR2IaES3oWoPd8222RP/L0W0I+Wy7IG1jV
 uLpPaWILRW7t+7NS5gg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020064
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_080958_054808_809258F9 
X-CRM114-Status: GOOD (  26.62  )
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
Cc: Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Troy Mitchell <troy.mitchell@linux.spacemit.com>, Paul Walmsley <pjw@kernel.org>, spacemit@lists.linux.dev, linux-riscv@lists.infradead.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-riscv" <linux-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBOb3YgMTIsIDIwMjYgYXQgODo0NeKAr0FNIFlpeHVuIExhbiA8ZGxhbkBrZXJuZWwu
b3JnPiB3cm90ZToKPgo+IENvbm5lY3QgZG93bnN0cmVhbSBQb3dlciBEb21haW4gY29uc3VtZXIg
d2l0aCB0aGUgc3VwcGxpZXIgdGhyb3VnaAo+IHRoZSBkZXZpY2UgbGluayBBUEksIFNvIHdoZW4g
dGhlIHBtZG9tYWluIGRyaXZlciBpcyB1bmxvYWRlZCBvciB1bmJpbmRlZCwKPiB0aGUgY29uc3Vt
ZXIgY2FuIGJlIGF1dG9tYXRpY2FsbHkgbm90aWZpZWQgYW5kIHB1cmdlZCBncmFjZWZ1bGx5Lgo+
Cj4gU2lnbmVkLW9mZi1ieTogWWl4dW4gTGFuIDxkbGFuQGtlcm5lbC5vcmc+CgpPa2F5LCBpdCBz
ZWVtcyBsaWtlIHRoZXJlIGFyZSBzb21lIHVzZSBjYXNlcyB0aGF0IGp1c3RpZnkgdXMgdG8KY29u
dGludWUgd2l0aCB0aGlzIHBhdGNoLgoKSG93ZXZlciwgdGhlcmUgaXMgYSBwcm9ibGVtIHdpdGgg
dGhlIGNvZGUsIHNlZSBiZWxvdy4KCj4gLS0tCj4gVGhlIHBvd2VyIGRvbWFpbiBkcml2ZXJzIHVu
ZGVyIHBtZG9tYWluIHN1YnlzdGVtIHN1ZmZlciBmb20KPiB0aGUgcHJvYmxlbSB0aGF0IHVuYWJs
ZSB0byBub3RpZnkgdGhlIGRvd25zdHJlYW0gY29uc3VtZXIgd2l0aAo+IG1vZHVsZSB1bmxvYWQg
b3IgdW5saW5rIGV2ZW50LCBsZWZ0IHdpdGggc3RhbGUgc3lzZnMgaW50ZXJmYWNlLgo+ICBDdXJl
bnRseSwgdGhlIHNvbHV0aW9uIGlzIGEpIHVzZSBidWlsdGluX3BsYXRmb3JtX2RyaXZlcigpIEFQ
SQo+IHRvIGRpc2FibGUgdGhlIG1vZHVsZSB1bmxvYWRpbmcgYikgYWRkaW5nIHN1cHByZXNzX2Jp
bmRfYXR0cnMgZmxhZwo+IHRvIGRpc2FibGUgdGhlIHVubGluayBpbnRlcmZhY2UsIHdoaWNoIHBy
ZXZlbnQgaXQgZnJvbSBiZWluZwo+IHRyaWdnZXJlZCBmcm9tIHVzZXIgc3BhY2UuCj4KPiBUYWtl
IHNwYWNlbWl0IEszIHBsYXRmb3JtIFsxXSBmb3IgZXhhbXBsZSwgd2l0aG91dCB0aGlzIHBhdGNo
LAo+IFJlbW92aW5nIHNwYWNlbWl0X3BtX2RvbWFpbnMgbW9kdWxlIHdpbGwgdHJpZ2dlciBhIGZh
aWx1cmUgdG8KPiByZW1vdmUgcG93ZXIgZG9tYWluLCBhY2Nlc3MgcG1fZ2VucGRfc3VtbWFyeSB3
aWxsIHJlc3VsdCBhbgo+IGtlcm5lbCBvb3BzLCBTZWUgZGV0YWlsIGxvZyBiZWxvdwo+Cj4gZG9t
YWluICAgICAgICAgICAgICAgICAgICAgICAgICBzdGF0dXMgICAgICAgICAgY2hpbGRyZW4gICAg
ICAgIHBlcmZvcm1hbmNlCj4gICAgIC9kZXZpY2UgICAgICAgICAgICAgICAgICAgICAgICAgcnVu
dGltZSBzdGF0dXMgICAgICAgICAgICAgICAgICBtYW5hZ2VkIGJ5Cj4gLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tCj4gbGNkMSAgICAgICAgICAgICAgICAgICAgICAgICAgICBvbiAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgIDAKPiAgICAgY2FjODgwMDAuZHAgICAgICAgICAgICAgICAgICAgICB1
bnN1cHBvcnRlZCAgICAgICAgICAgICAgICAgMCAgICAgICAgICAgU1cKPiBsY2QwICAgICAgICAg
ICAgICAgICAgICAgICAgICAgIG9mZi0wICAgICAgICAgICAgICAgICAgICAgICAgICAgMAo+IGF1
ZGlvICAgICAgICAgICAgICAgICAgICAgICAgICAgb24gICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAwCj4gZ3B1ICAgICAgICAgICAgICAgICAgICAgICAgICAgICBvbiAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgIDAKPiAgICAgY2FjMDAwMDAuZ3B1ICAgICAgICAgICAgICAgICAgICBh
Y3RpdmUgICAgICAgICAgICAgICAgICAgICAgMCAgICAgICAgICAgU1cKPiB2cHUgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgIG9mZi0wICAgICAgICAgICAgICAgICAgICAgICAgICAgMAo+Cj4g
Z3B1ICBsY2QxICBwbV9nZW5wZF9zdW1tYXJ5Cj4KPiAoZ3B1IGFuZCBsY2QxIGlzbid0IGNsZWFu
IHVwKQo+Cj4gWyAgMTgxLjM1MzY3MV0gc3BhY2VtaXRfcG1fZG9tYWlucyBzcGFjZW1pdF9jY3Uu
azMtYXBtdS1wbWRvbWFpbi4zOiBmYWlsZWQgdG8gcmVtb3ZlIGRvbWFpbiBncHU6IC0xNiAtIHN0
YXRlIG1heSBiZSBpbmNvbnNpc3RlbnQKPiBbICAxODEuMzUzODg5XSBQTTogZ2VucGRfcmVtb3Zl
OiB1bmFibGUgdG8gcmVtb3ZlIGxjZDEKPiBbICAxODEuMzUzODk2XSBzcGFjZW1pdF9wbV9kb21h
aW5zIHNwYWNlbWl0X2NjdS5rMy1hcG11LXBtZG9tYWluLjM6IGZhaWxlZCB0byByZW1vdmUgZG9t
YWluIGxjZDE6IC0xNiAtIHN0YXRlIG1heSBiZSBpbmNvbnNpc3RlbnQKPgo+IFsgIDIwNi4yMjgw
NDVdIENQVTogNSBVSUQ6IDAgUElEOiAyNTYwIENvbW06IGNhdCBOb3QgdGFpbnRlZCA3LjMuMC1y
YzEyICM4MSBQUkVFTVBUTEFaWQo+IFsgIDIwNi4yMzgwMDJdIEhhcmR3YXJlIG5hbWU6IFNwYWNl
bWlUIEszIFBpY28tSVRYIChEVCkKPiBbICAyMDYuMjQzMDI3XSBlcGMgOiBzdW1tYXJ5X3Nob3cr
MHhhYS8weDMwOAo+IFsgIDIwNi4yNDcwODFdICByYSA6IHN1bW1hcnlfc2hvdysweDI2NC8weDMw
OAo+IFsgIDIwNi4yNTEyMjRdIGVwYyA6IGZmZmZmZmZmODA5ZjUwZmEgcmEgOiBmZmZmZmZmZjgw
OWY1MmI0IHNwIDogZmZmZmZmYzYwMTI3M2E4MAo+IFsgIDIwNi4yNTg1NDJdICBncCA6IGZmZmZm
ZmZmODIzMzNiOTggdHAgOiBmZmZmZmZkNjAxZDVlYzgwIHQwIDogZmZmZmZmZmY4MDAyNmIzOAo+
IFsgIDIwNi4yNjU4NTldICB0MSA6IGZmZmZmZmQ2MDkyZDNjYjAgdDIgOiBmZmZmZmZmZjgxNjAx
ODEwIHMwIDogZmZmZmZmYzYwMTI3M2IxMAo+IFsgIDIwNi4yNzMxNzddICBzMSA6IGZmZmZmZmQ2
MDFiOTI0NzAgYTAgOiBmZmZmZmZkNjAxYjkyNTg4IGExIDogMDAwMDAwMDAwMDAwMDAwYQo+IFsg
IDIwNi4yODA0OTRdICBhMiA6IGZmZmZmZmQ2MDlhZTgwMDAgYTMgOiAwMDAwMDAwMDAwMDAwMDAw
IGE0IDogZmZmZmZmZDYwMWQ1ZWM4MAo+IFsgIDIwNi4yODc4MTFdICBhNSA6IDAwMDAwMDAwMDAw
MDAwMDAgYTYgOiBmZmZmZmZmZmZmZmZlMDAwIGE3IDogMDAwMDAwMDAwMDAwMDAwMAo+IFsgIDIw
Ni4yOTUxMjhdICBzMiA6IGZmZmZmZmQ2MDkyZDNjYjAgczMgOiBmZmZmZmZkNjAxYjkyNDcwIHM0
IDogZmZmZmZmZDYwMWI5NDA0MAo+IFsgIDIwNi4zMDI0NDddICBzNSA6IDAwMDAwMDAwMDAwMDAw
MDAgczYgOiAwMDAwMDAwMDAwMDAwMDAzIHM3IDogZmZmZmZmZmY4MjIxZTNhOAo+IFsgIDIwNi4z
MDk3NjRdICBzOCA6IDAwMDAwMDAwMDAwMDAwMDEgczkgOiBmZmZmZmZmZjgxNzJiOGM4IHMxMDog
MDAwMDAwMDAwMDAwMDAwNAo+IFsgIDIwNi4zMTcwODJdICBzMTE6IDAwMDAwMDAwMDAwMDAwMDAg
dDMgOiAwMDAwMDAwMDAwMDAwMTdhIHQ0IDogMDAwMDAwMDAwMDAwMDAwMgo+IFsgIDIwNi4zMjQz
OTldICB0NSA6IDAwMDAwMDAwMDAwMDAwMDAgdDYgOiBmZmZmZmZkNjA5YWU3MTc4IHNzcCA6IDAw
MDAwMDAwMDAwMDAwMDAKPiBbICAyMDYuMzMxODA0XSBzdGF0dXM6IDAwMDAwMDAyMDAwMDAxMjAg
YmFkYWRkcjogMDAwMDAwMDAwMDAwMDAxMCBjYXVzZTogMDAwMDAwMDAwMDAwMDAwZAo+IFsgIDIw
Ni4zMzk4MjldIFs8ZmZmZmZmZmY4MDlmNTBmYT5dIHN1bW1hcnlfc2hvdysweGFhLzB4MzA4Cj4g
WyAgMjA2LjM0NTIwNl0gWzxmZmZmZmZmZjgwNGI2N2Y4Pl0gc2VxX3JlYWRfaXRlcisweGUwLzB4
MzkwCj4gWyAgMjA2LjM1MDY3MV0gWzxmZmZmZmZmZjgwNGI2Yjg2Pl0gc2VxX3JlYWQrMHhkZS8w
eDE1OAo+IFsgIDIwNi4zNTU2OTddIFs8ZmZmZmZmZmY4MDYzZGVlND5dIGZ1bGxfcHJveHlfcmVh
ZCsweDU0LzB4ODgKPiBbICAyMDYuMzYxMjUwXSBbPGZmZmZmZmZmODA0N2EwM2U+XSB2ZnNfcmVh
ZCsweGFlLzB4MzgwCj4gWyAgMjA2LjM2NjI3NV0gWzxmZmZmZmZmZjgwNDdhZGMyPl0ga3N5c19y
ZWFkKzB4NmEvMHhmMAo+IFsgIDIwNi4zNzEzMDFdIFs8ZmZmZmZmZmY4MDQ3YWU2OD5dIF9fcmlz
Y3Zfc3lzX3JlYWQrMHgyMC8weDMwCj4gWyAgMjA2LjM3Njk0NF0gWzxmZmZmZmZmZjgxMDFmYTZh
Pl0gZG9fdHJhcF9lY2FsbF91KzB4MTlhLzB4NTE4Cj4gWyAgMjA2LjM4MjY3NF0gWzxmZmZmZmZm
ZjgxMDMzYWNjPl0gaGFuZGxlX2V4Y2VwdGlvbisweDE2Yy8weDE3OAo+IFsgIDIwNi4zODg1MDNd
IENvZGU6IDBhMTMgYzAwYSA0YzA1IDRiMGQgMzc4MyA1NDBhIDM4MjMgZjgwNCAzNDIzIGY4MDQg
KDZiOWMpIDg1NTIKPiBbICAyMDYuMzk2MDUwXSAtLS1bIGVuZCB0cmFjZSAwMDAwMDAwMDAwMDAw
MDAwIF0tLS0KPiBTZWdtZW50YXRpb24gZmF1bHQgICAgICAgICBjYXQgL3N5cy9rZXJuZWwvZGVi
dWcvcG1fZ2VucGQvcG1fZ2VucGRfc3VtbWFyeQo+Cj4gPT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09Cj4KPiBXaXRoIHRoaXMgcGF0Y2ggYXBwbGllZCwgZWl0aGVyIHVubG9hZCB0aGUgbW9kdWxl
IG9yIHRyaWdnZXIgYW4KPiB1bmJpbmQgb3BlcmF0aW9uLCB0aGUgZG93bnN0cmVhbSBncHUsIGxj
ZDEgd2lsbCBleGl0IGdyYWNlZnVsbHkKPgo+IG9yCj4KPiBkb21haW4gICAgICAgICAgICAgICAg
ICAgICAgICAgIHN0YXR1cyAgICAgICAgICBjaGlsZHJlbiAgICAgICAgcGVyZm9ybWFuY2UKPiAg
ICAgL2RldmljZSAgICAgICAgICAgICAgICAgICAgICAgICBydW50aW1lIHN0YXR1cyAgICAgICAg
ICAgICAgICAgIG1hbmFnZWQgYnkKPiAtLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0KPgo+IExpbms6IGh0
dHBzOi8vcGF0Y2gubXNnaWQubGluay8yMDI2MTEwOC0wNC1rMy1wbS1zdXBwb3J0LXYzLTAtYjlk
YzA4NTcwMzliQGtlcm5lbC5vcmcgWzFdCj4gLS0tCj4gIGRyaXZlcnMvcG1kb21haW4vY29yZS5j
IHwgMiArKwo+ICAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspCj4KPiBkaWZmIC0tZ2l0
IGEvZHJpdmVycy9wbWRvbWFpbi9jb3JlLmMgYi9kcml2ZXJzL3BtZG9tYWluL2NvcmUuYwo+IGlu
ZGV4IDk2NGU0NGMyZjc4Zi4uODcwZmM4MDgzYmNhIDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvcG1k
b21haW4vY29yZS5jCj4gKysrIGIvZHJpdmVycy9wbWRvbWFpbi9jb3JlLmMKPiBAQCAtMzU0Myw2
ICszNTQzLDggQEAgc3RhdGljIGludCBfX2dlbnBkX2Rldl9wbV9hdHRhY2goc3RydWN0IGRldmlj
ZSAqZGV2LCBzdHJ1Y3QgZGV2aWNlICpiYXNlX2RldiwKPiAgICAgICAgICAgICAgICAgcmV0dXJu
IC1FUFJPQkVfREVGRVI7Cj4gICAgICAgICB9Cj4KPiArICAgICAgIGRldmljZV9saW5rX2FkZChk
ZXYsICZwZC0+ZGV2LCBETF9GTEFHX0FVVE9SRU1PVkVfQ09OU1VNRVIpOwoKVG8gcHJvcGVybHkg
dHJhY2sgdGhlIGNvbnN1bWVyLCB3ZSBuZWVkIHRvIHVzZSBiYXNlX2RldiBpbnN0ZWFkIG9mCmRl
diwgYXMgZGV2IG1heSBiZSB0aGUgdmlydHVhbCBkZXZpY2UgdGhhdCBpcyBjcmVhdGVkIHdoZW4g
YXR0YWNoaW5nCmJ5IGdlbnBkX2Rldl9wbV9hdHRhY2hfYnlfaWQoKS4KCj4gKwo+ICAgICAgICAg
cmV0dXJuIDE7Cj4KPiAgZXJyOgo+Cj4gLS0tCj4gYmFzZS1jb21taXQ6IDY2MjhlN2Q0YzZiMjVj
OGQxOGYxMzQ1ZTNhMjBkMjE4MjlhYWU3ZTQKPiBjaGFuZ2UtaWQ6IDIwMjYxMTEyLTAxLXBtLWRl
dmljZS1saW5rLTlmZGQwZmU1OWE0OQo+Cj4gQmVzdCByZWdhcmRzLAo+IC0tCj4gWWl4dW4gTGFu
IDxkbGFuQGtlcm5lbC5vcmc+Cj4KCk90aGVyIHRoYW4gdGhlIGFib3ZlLCB0aGlzIGxvb2tzIGdv
b2QgdG8gbWUhCgpLaW5kIHJlZ2FyZHMKVWZmZQoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KbGludXgtcmlzY3YgbWFpbGluZyBsaXN0CmxpbnV4LXJpc2N2
QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9s
aXN0aW5mby9saW51eC1yaXNjdgo=
