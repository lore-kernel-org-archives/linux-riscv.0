Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E259606A323
	for <linux-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 10:27:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gIhd4LU9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Hs8VRmwW;
	dkim=fail reason="signature verification failed" header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=r16GG6qs;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Hs8VRmwW;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=r16GG6qs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dvHzkvfTdyknbzU6osx3ay27vJeMtwV4WO1N9FS1G0s=; b=gIhd4LU96pKTHnrT4K8WhLuQM7
	YA51HGEOYARcWqoHLr08TP5PKud2ecSUy3QtpDjqCliEE2qytJ8CL2B+qeAduCh21D5HnO8dK0cfZ
	1enTq/wls3MlZ7v4EtfST4Uv5fuVrr/O2hYbJWTgvSzpuRgg52z+lKhPu3YRC1oB3OByaREpSpO0P
	6erFNiaYQoBvg8DcL+h5p3axuyA5ZGA+gMA0sGIvTaUSZm5mLtXJdVjkJIiq1a3vTNn+mruUu1KEL
	jVdXUWE/cOx7FpOkhcP8i266Km90nZvRTocMz4ukIWsh82v7zO9c+iFeo1b4MH1DFpoDo9Z58+R6v
	etz9EYvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhYL-0000000B9Xx-47UJ;
	Wed, 02 Dec 2026 10:27:09 +0000
Received: from smtp-out1.suse.de ([195.135.223.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhYJ-0000000B9Wf-1nGJ
	for linux-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 10:27:09 +0000
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id E26AF221D7;
	Wed,  2 Dec 2026 10:27:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796207223; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FMzFu87E/Yx2XCp8ozPcpTj8ZOM4flXDeWIvmZRldkQ=;
	b=Hs8VRmwWhYBr7XBFAyaHcLhSIpuWkoP/2dD1y+YC6qJIfmJefbwCNZEYnMfpet5TJxHWdF
	FmJHETGVe/vSrsviKXR4RKqhGAbLAHJqxsfX4Jrv3QkAY3nXYTqKVUY0BIexsVWm2Q418C
	zuf9zOf73Lm0AEHTs3S0AGtPo4hxjNg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796207223;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FMzFu87E/Yx2XCp8ozPcpTj8ZOM4flXDeWIvmZRldkQ=;
	b=r16GG6qsBgxc6+12B1liN7uUxwi5y3YtpGV+/5PbMN7YqItGVakvUekPqbTueEI+/v9oem
	PXFJUONRNc+C8qBQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796207223; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FMzFu87E/Yx2XCp8ozPcpTj8ZOM4flXDeWIvmZRldkQ=;
	b=Hs8VRmwWhYBr7XBFAyaHcLhSIpuWkoP/2dD1y+YC6qJIfmJefbwCNZEYnMfpet5TJxHWdF
	FmJHETGVe/vSrsviKXR4RKqhGAbLAHJqxsfX4Jrv3QkAY3nXYTqKVUY0BIexsVWm2Q418C
	zuf9zOf73Lm0AEHTs3S0AGtPo4hxjNg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796207223;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FMzFu87E/Yx2XCp8ozPcpTj8ZOM4flXDeWIvmZRldkQ=;
	b=r16GG6qsBgxc6+12B1liN7uUxwi5y3YtpGV+/5PbMN7YqItGVakvUekPqbTueEI+/v9oem
	PXFJUONRNc+C8qBQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id AC64F13505;
	Wed,  2 Dec 2026 10:27:02 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id hsX1HXbyD2vjZwAAD6G6ig
	(envelope-from <clopez@suse.de>); Wed, 02 Dec 2026 10:27:02 +0000
Message-ID: <43d74d02-3363-4c50-b567-6cdbaef15314@suse.de>
Date: Wed, 2 Dec 2026 11:26:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 5/9] mm/mprotect: add MM_CP_PERM_UPGRADE
To: "David Hildenbrand (Arm)" <david@kernel.org>, kvm@vger.kernel.org,
 linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org,
 linux-riscv@lists.infradead.org, seanjc@google.com, pbonzini@redhat.com,
 akpm@linux-foundation.org, peterx@redhat.com, ljs@kernel.org,
 imbrenda@linux.ibm.com, borntraeger@linux.ibm.com, frankja@linux.ibm.com,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>, Jann Horn <jannh@google.com>,
 Pedro Falcato <pfalcato@suse.de>
References: <20261112142039.907090-2-clopez@suse.de>
 <20261112142039.907090-7-clopez@suse.de>
 <3314e44d-dbfe-45da-a1b0-8337784a5e86@kernel.org>
 <5412ba3a-ff32-48e8-b5a1-d46b97cf5f8f@suse.de>
 <4b60cf7b-bf8f-42dc-979e-71fe6d00c5d1@kernel.org>
From: =?UTF-8?Q?Carlos_L=C3=B3pez?= <clopez@suse.de>
Content-Language: en-US
In-Reply-To: <4b60cf7b-bf8f-42dc-979e-71fe6d00c5d1@kernel.org>
X-Spamd-Result: default: False [-13.29 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-0.999];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	FROM_HAS_DN(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[21];
	MIME_TRACE(0.00)[0:+];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	MID_RHS_MATCH_FROM(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -13.29
X-Spam-Level: 
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_022707_624370_49375891 
X-CRM114-Status: GOOD (  11.19  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMTEvMjYvMjYgMzoxMiBQTSwgRGF2aWQgSGlsZGVuYnJhbmQgKEFybSkgd3JvdGU6Cj4gT24g
MTEvMTUvMjYgMjM6MDMsIENhcmxvcyBMw7NwZXogd3JvdGU6Cj4+IE9uIDExLzEzLzI2IDc6NTEg
UE0sIERhdmlkIEhpbGRlbmJyYW5kIChBcm0pIHdyb3RlOgo+Pj4+IGRpZmYgLS1naXQgYS9tbS9t
cHJvdGVjdC5jIGIvbW0vbXByb3RlY3QuYwo+Pj4+IGluZGV4IDg0YmNmZTAyODFkMy4uOGMwZmNk
MTBmNWEzIDEwMDY0NAo+Pj4+IC0tLSBhL21tL21wcm90ZWN0LmMKPj4+PiArKysgYi9tbS9tcHJv
dGVjdC5jCj4+Pj4gQEAgLTc2Nyw2ICs3NjcsMTcgQEAgc3RhdGljIGNvbnN0IHN0cnVjdCBtbV93
YWxrX29wcyBwcm90X25vbmVfd2Fsa19vcHMgPSB7Cj4+Pj4gIAkud2Fsa19sb2NrCQk9IFBHV0FM
S19XUkxPQ0ssCj4+Pj4gIH07Cj4+Pj4gIAo+Pj4+ICtzdGF0aWMgYm9vbCB2bWFfZmxhZ3NfaXNf
cGVybV91cGdyYWRlKHZtYV9mbGFnc190IG9sZF92bWFfZmxhZ3MsCj4+Pj4gKwkJCQkgICAgICB2
bWFfZmxhZ3NfdCBuZXdfdm1hX2ZsYWdzKQo+Pj4KPj4+IFR3byB0YWIgaW5kZW50Lgo+Pgo+PiBX
aWxsIGZpeAo+Pgo+Pj4+ICt7Cj4+Pj4gKwl2bV9mbGFnc190IG9sZCA9IHZtYV9mbGFnc190b19s
ZWdhY3kob2xkX3ZtYV9mbGFncyk7Cj4+Pj4gKwl2bV9mbGFnc190IG5ldyA9IHZtYV9mbGFnc190
b19sZWdhY3kobmV3X3ZtYV9mbGFncyk7Cj4+Pj4gKwkvKiBWTV9BQ0NPVU5UIGRvZXMgbm90IGFm
ZmVjdCBwYWdlIHRhYmxlcyAqLwo+Pj4+ICsJdm1fZmxhZ3NfdCBtYXNrID0gVk1fUkVBRCB8IFZN
X1dSSVRFIHwgVk1fRVhFQyB8IFZNX0FDQ09VTlQ7Cj4+Pgo+Pj4gV2h5IGlzIFZNX0FDQ09VTlQg
YSBwZXJtaXNzaW9uIHVwZ3JhZGU/IEF0IGJlc3QgaXQncyAibm8gY2hhbmdlIi4KPj4+Cj4+PiBX
aGF0IGFtIEkgbWlzc2luZz8KPj4KPj4gSXQgaXNuJ3QsIHRoaXMganVzdCBtZWFucyB0byBjb3Zl
ciB0aGUgY2FzZSB3aGVyZSBtcHJvdGVjdChQUk9UX1JFQUQgfAo+PiBQUk9UX1dSSVRFKSBvbiBh
IHByaXZhdGUgcmVhZC1vbmx5IFZNQSBzZXRzIFZNX0FDQ09VTlQgYXMgd2VsbC4gV2l0aG91dAo+
PiB0aGlzLCB0aGUgY2hhbmdlIGlzIG5vdCBkZXRlY3RlZCBhcyBhbiB1cGdyYWRlLgo+IAo+IFdo
eSBpcyBzZXR0aW5nIFZNX0FDQ09VTlQgYW5kIHVwZ3JhZGUgZm9yIHBlcm1pc3Npb25zPyEKClRo
ZSBtYXNrIGNvbnRhaW5zIHRoZSBiaXRzIHRoYXQgbWF5IGJlIGFkZGVkIG9uIGEgcHJvdGVjdGlv
biBjaGFuZ2UgdGhhdAppcyBhbiB1cGdyYWRlLiBQUk9UX1JFQUQgLT4gUFJPVF9SRUFEIHwgUFJP
VF9XUklURSB8IFZNX0FDQ09VTlQgaXMgYW4KdXBncmFkZSwgc28gVk1fQUNDT1VOVCBuZWVkcyB0
byBiZSBpbiB0aGUgbWFzayB0byBiZSBkZXRlY3RlZCBhcyBzdWNoLgoKPiBJJ20gc29ycnkgYnV0
IHRoaXMgaXMgYWxsIHdheSB0byBzaGFreSBhbmQgY29uZnVzaW5nLgo+IAo+IFRha2UgYSBzdGVw
IGJhY2sgYW5kIHRoaW5rIGhvdyB0byBkbyBhbGwgb2YgdGhpcyBjbGVhbmx5IHdpdGhvdXQgbWFr
aW5nIHRoaXMKPiBjb2RlIGhlcmUgdW5tYWludGFpbmFibGUgOikKPiAKCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1yaXNjdiBtYWlsaW5nIGxp
c3QKbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFk
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXJpc2N2Cg==
