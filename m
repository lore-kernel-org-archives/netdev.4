Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796680938;
	b=f69eewbWJjnPo2ouAOhMV1tLD7IzkazR7lnbE5FftVRTJCfQi/e/8wotuP7vDQgI5FH1
	 2PsS/Ansz4c1WooFWzRyya59J64QzT7WXdbZwH4qlk0TQn05VPa5e74qBRSrj01Pvug+y
	 b/RR39K75twFDlJF41uhTcAgso+0dUpw+JIqZWEhmIx797PIM6zp8F+y+pVezy2E5GqvN
	 ok+chIwoJD/iRi1QEuf/MQ77gY0XCEPEhHsyMSiBvb3dFGgz6UL4pTRZLHRjJq9tAoCqE
	 U3RceGCkd0fyJoJHp/e9mCMo++sH2Il7ie7lwc+hcSQaw2RBB4/Y0J78Zgum3OWLKpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680938;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version;
	bh=ZT4EQiIdGiMWn9Ask1MZVjbfKDsCGAmHtl8lXYKGZI4=;
	b=xHnuy0Oq1rPMrDYEWqdlAu3G7MaxqRiNKQeHndaGH2Yyq/1a0rrLKgecbc/9G0h2VE1I
	 a88sNXDUpXfgD6UgCNe/5kzjAKKAFEbBtliQmUICE2YocqiGl+39YkblteIyGd2oaMkjY
	 jKE6E9niMtJ8dGom26ELC3ibqlRyMXlKQ8dDOnz3OVGTKEDMdLvDaoQbs7jHJYseZ6rF5
	 vA7uSeja9nLrzFlo35ta7sgFELEFjyyXCDcjuTacx/ZjoHjnr/Ua9M5V5GvZuoe5hatL9
	 cGDyL10Rq097TXfffpIw+UNC9jmAqQBECQ3QBWqqR1n/Nh11XuFNWi6Rjr7iX8mAqMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=EMd+lKvR;
	arc=fail smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98C9E606A32D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 22:02:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98C9E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=EMd+lKvR
Received: from pps.filterd (m0528007.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVj5B4105352
	for <netdev@vger.kernel.org>; Mon, 7 Dec 2026 14:02:17 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=ZT4EQiIdGiM
	Wn9Ask1MZVjbfKDsCGAmHtl8lXYKGZI4=; b=EMd+lKvRZVm17UFfQvxRg1/W9kn
	/joItHbLq7r1YN9SoIRN0GMjs5arbetIHPf1TC1TYkG/IcjY/VJJp5ggLzArSLpq
	sYOIXQ1wlipB9zU3udd6sOieFVQDl1nMcNOaleaLM9/4ylmd6SBg2ogum85M2maC
	Wz/CmhuTkyvuQwWE/527UyJCWlPmlUMfEzsghOt87eAnMj+2BWjoe3FcayAKxyzn
	ilVkW6yQi+aHhMlzBrQfiAwF/1Q3eynt49VxzcWKNY+SkW47tbfkOWiqxLDE+Z5d
	UNfDmiAVrW7hR7lYDdZmmZCw9jFCWf7ij/As00oUUgLU3GsHEK3ByDD3+uA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jd7gvrpje-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 14:02:16 -0800 (PST)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso3394504a91.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 14:02:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796680936; cv=none;
        d=google.com; s=arc-20260327;
        b=VIotC7mQFsX+LkJCJzOgOQoY0hwxNzlRdK85f5WrzVGCO9IZ24bSCdbmQAfgDg1mCi
         L4qgHI93SAEvJfdhZnjmPw62YE03KqpHZs2V2hy/VDNDq6xpIAnM/hQK4Rwhn+XzzD+Z
         zS2Vg+cc41a65v30/SEF9PuSdaUFG0diV1bTe/PvuYXO7x2VcTUnz8bDx3N3wnHYuQJD
         CQhYADeCbbmps5t1a6MowgtPruXb14V+/HeqsphMlKZKcHIV/MFuEww+YOV/DX1v2A1p
         mPoIZhBA67Qh25AxT16lIHGvntK70dQr94PdYPFLDts+xKPwEHUqQgAtZ9s788g9J01I
         zO9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=ZT4EQiIdGiMWn9Ask1MZVjbfKDsCGAmHtl8lXYKGZI4=;
        fh=UzovU/wFisaT/Sz5rBB1GGUDNwM701o1l6V6jTKmjGc=;
        b=c60421o7hBQ0D1rJnxgiZvdRDoBnAagYHdlOKcEnXPQaC7evQJ8dViCMDIjhtcjg2M
         a493AV29IDTOmFBJMAzqwRz1NxeqkUfeASVXDMtzQ1DE1uXk2a6GXEtdW5pivZ5qvMSC
         Dv8VU9hAFuvmQSCLx2nSRYJssB9os+Y0bQsLouMKQR+XkErPbFTVuyqCpXHJIt/ebD4B
         VCSaugMNi5++RhCbOiJUaJfUq9RfNObGd0BGpWD/Uf2c7Y7gU192N+vGdEGd+i0dANlh
         TSq7VQfvcm/HQBlkVAPtov+RK874Asx1IhYPYqmhtsZUD6q6xAF3Zx4dpqlFX3iA7MHF
         EXlw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796680936; x=1797285736;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZT4EQiIdGiMWn9Ask1MZVjbfKDsCGAmHtl8lXYKGZI4=;
        b=ATqNvvjFKk92QRlWtUg8Z+MITF5KyII97dJtCpzffon5yuhcBZ+Vezw/D7DmOgKNSr
         +vnpn+4tbXoorDiMxn7HdSLoCvur5/NqWBOOv7JS33zKsCgobZx9S2hrji4QGKCD9WAm
         x0iLZLFEVEb0RbpjANGFd5/Bzfe+gE46xv/ugWpu0zmZWS9TYUo9Z/A+gR1ekomLWZ+b
         PmG9xL2iHfTmHEmBKnYTQBdmDeZDECnELbHbL7JioVLiqpe/j+RapyDtCUWzBBdfiEYc
         ysblafzWNCYrqXtonIvEPeV9IlgD4XkHQJF83c1PWbmZ+cK6VIG0S7Or3pmFe71h9J7e
         DwAA==
X-Gm-Message-State: AB4q+uFYi95DuV18yu90R5TO50bEPw3B1I9L5fXQ7zpz7SbIdZ+9SX7m
	kjOMiY075hY5dOxsumiRcTWb5CcRL/EWiAeS/0N4S4YuKaYDzrwO2tQCG675LIOWRXDW/tkdA/V
	z3pwElIOmapa4y103lY6WgsX90TbjDN3MDyjhTTTJ5XOzSDwcY3ktS9PN5lt9d+veS4r3pBbNrn
	UCWDzpYq5HihioFzcg44gC9QGRXUAK4YQ=
X-Gm-Gg: AZFdTZfnHNmr3UFuIhuP0p/9OooJ+QpKKg9pJBW/P9z4uaQB5xnrIYU4rW0wgTd+psc
	8/FqeCo99Phu3f22z7/HlF3RE5Bob8CszX+aSoAtBHMG4dqWcNs9IieEWTMBVE3gCDCsSQCn9g6
	BQgmOKs6iEf5gJl9vjHmtiE6gsxl5jqAgJFPTN1LrSTcah+IaprKAziQ5sRX4jECBsN2W04Uqca
	Lo7PPtZGy74hUkiAPAHW19prct26rLcVQIvsP05r82hgxyYGNI=
X-Received: by 2002:a17:90b:1652:b0:3b3:8094:3221 with SMTP id 98e67ed59e1d1-3b5e064b515mr9733548a91.59.1796680935950;
        Mon, 07 Dec 2026 14:02:15 -0800 (PST)
X-Received: by 2002:a17:90b:1652:b0:3b3:8094:3221 with SMTP id
 98e67ed59e1d1-3b5e064b515mr9733503a91.59.1796680935375; Mon, 07 Dec 2026
 14:02:15 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-13-toddfreed@meta.com> <179591023298.3135.1979599296882627953@kernel.org>
In-Reply-To: <179591023298.3135.1979599296882627953@kernel.org>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Mon, 7 Dec 2026 14:02:04 -0800
X-Gm-Features: Aa3M54pL0_x4mokwdpjgRX-mpXKU9sNEVf5PEFml3x6kkPaoBFRQN4zp9z2x6xs
Message-ID: <CADh2yMzPvRT6BTAs1PbRwMExXujPZU1jLVf=C9UGeuL55JEBkA@mail.gmail.com>
Subject: Re: [PATCH net-next v3 12/12] Documentation: networking: psp:
 document socket-less associations
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, andrew+netdev@lunn.ch,
        bjorn@kernel.org, borisp@nvidia.com, cratiu@nvidia.com,
        daniel.zahka@gmail.com, donald.hunter@gmail.com, dtatulea@nvidia.com,
        edumazet@kernel.org, kuba@kernel.org, jhs@mojatatu.com,
        jiri@resnulli.us, leon@kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
        linux-rdma@vger.kernel.org, mbloch@nvidia.com, pabeni@redhat.com,
        pctammela@mojatatu.com, saeedm@nvidia.com, horms@kernel.org,
        tariqt@nvidia.com, weiwan@google.com, willemdebruijn.kernel@gmail.com,
        kuniyu@google.com, bpf@vger.kernel.org, ast@fiberby.net,
        qingfang.deng@linux.dev, toke@redhat.com, shuah@kernel.org,
        corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
        matttbe@kernel.org, dsahern@kernel.org, j.koeppeler@tu-berlin.de,
        hangbin.liu@linux.dev
Content-Type: text/plain; charset="UTF-8"
X-Authority-Analysis: v=2.4 cv=Mer5KJ/f c=1 sm=1 tr=0 ts=6b172ce8 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=4h92JMTCafKA-fb_NiOh:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=cNNLaiVbheLQIbeXvW4A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3NyBTYWx0ZWRfX+JbTXt0GVnQQ
 KiJec2vo8GGcjTU6uyFCYEp8dNdvJfzkAT7UNFY9ZeojblDE5eWDH1lvpykv/EE0Dy5OGxxcl7K
 zauBYrdaiYeVBJ0IvgDlPMPh0JRA0FI=
X-Proofpoint-ORIG-GUID: KFDijmjURwLOtHZAqpGbVl5finKzfgcs
X-Proofpoint-GUID: KFDijmjURwLOtHZAqpGbVl5finKzfgcs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3NyBTYWx0ZWRfX7yBE03StXyi7
 f98ETQE5Ndxl1k4gQ04+Xt8s5uYqrU5oddWVOurevul9eusywWB2Irw7q0Qxn+asqzrEIvqXke4
 bvXVw522MRAxG1/a8lLNHcjFJl9Djan3JXSAvDrfUgHiGMaM9kHA4tCJv+OxGkONmvKabW6hyn9
 n9q5UaBiPAd3AiWn5jiX0jT/kameUKDw7AjkMP8xee+VNTwdtvD0edz5AIYl67XECZ+aLzD0j/a
 CxqvM76azK5GulROa0u4BqXhFvxvWeVMiThbddrhHUqvy/bgmRHEjij1HkbL/ErLnTXbRwMQrl9
 WcKBO1jv/0F6Tbm9QjxwNVAuMf5UvOg3Rvj82LylacF0XAAa7pzORS6Kn86/AcNU3xkNYQ8mSwn
 nJvdO2P35mhxepNlG9vkw4ns1PZEcJycM5eSEvF7YVyGRAFF7QQtucg37tQlKiv7EtGGo+QJQ9G
 U40RojxgsRp2uHiho0g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01

> [Severity: Medium]
>
> This text says a stale decap rule can match another owner's traffic, and it
> leaves the cleanup to userspace. Is that isolation model safe when the SPI
> space is shared with rx-assoc, which does not need privilege?
> ...
> So the following can happen before the rule owner has handled
> key-rotate-ntf:
>
>   admin:            rx-spi-alloc -> SPI X, installs psp decap rule for X
>   any CAP_NET_ADMIN holder over the device:
>                     key-rotate, key-rotate
>   other process (possibly other netns, no privilege):
>                     rx-assoc -> SPI X
>   its peer:         sends PSP traffic to SPI X
>   stale rule:       strips SKB_EXT_PSP and skb->decrypted
>
> Once the victim socket has a Tx key, would __psp_sk_rx_policy_check() drop
> those stripped packets with SKB_DROP_REASON_PSP_INPUT and blackhole the
> connection?
>
> If the stale rule also redirects or forwards, could the victim's decrypted
> plaintext end up somewhere else?

Yes, if userspace leaves the decap rule in place across two rotations.
Note that key-rotate is an admin command, so this scenario is triggered
by actions of the privileged user, not the unprivileged rx-assoc that follows.

> Could the kernel tie a decap match to a key generation, or keep
> socket-less SPIs from colliding with rx-assoc SPIs? Either would avoid
> depending on userspace reacting to key-rotate-ntf in time.

v1 had rx-spi-alloc create Rx association objects, so that the kernel
could act on key rotations. Previous discussions of this approach,

With Daniel,
https://lore.kernel.org/netdev/CADh2yMx8MPjcH7Bpj72rNNd_tT=6uSC5Ow9JyGjTMjFgs499Pw@mail.gmail.com

With Bjorn,
https://lore.kernel.org/netdev/87qzg0olzj.fsf@all.your.base.are.belong.to.us

v4's psp.rst spells out the key rotation and SPI allocation more clearly,
including the expectations of userspace for timely removal of decap rules.

-Todd
