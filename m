Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357427;
	b=y3v6yU6317FayNxyCtF6qV6t8W2x94Ig6oqWMPBTEHUIL8oeHVrqdV5yP5bCysI1e2dT
	 ExNJWm1GbivMGTNFztmVy8OymE8IvqpEIeaGgDHnsIjSH9OsjyAY/zSSG6wNK8+bf6vU5
	 uS7uw40PLVhsrJcDnnjTNbkN8FgXRW2ArTepe+i3GFLE8F4KXOapNQXI8QJkqOBhmLibl
	 arJT7iHBcHNBFRIPXeJHBorjWcEVef5lcAoVyXyq890dkJIRpEMHD95WWVDK0gYA0U3tw
	 Rs6PXJuWptCIZINIznp5pg3r69OenqJtMcj4lM4OacoFFka+Q3BVuna66MgmXlILiPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+ryrjYMXjJ1sL+Xn55BPpxgypS1u2nmxedjqsZ39JoY=;
	b=oS57xVCGJwh/B0XSZ0g00VZfMNC0I3fu9OkAkd1shvZEa+jjV0X3suYKfG9veUD3feZf
	 UU914sfroL+PArJDIlqs5AI653Co6uZBgZFOqI3OW3JnbgLChovvoBQohQbOe2WKKtH9a
	 FX+O1CtG4vDTHTOYNAbwOQLJ25Xi3hPxTNv4Avhoiy4BqQzxc9GeEDhuv5hC6CExFeCVQ
	 TwvU6zGPxtr6QTCJ8weBGBEdWxk1aV8HKVmJ61Gwex9U0uAP0vBn57nM2xtFnwCwPM8jA
	 Vy3zAjGfB2Xqv75jgNyTBDsITZNip/CJf+Xw7fIZEiJEhfE2zyVe2Z/+ci7jOA/3+GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D9PU58r9;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85926606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 17:57:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85926606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D9PU58r9
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94a7abed56aso104242185a.2
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 09:57:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797357426; x=1797962226; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+ryrjYMXjJ1sL+Xn55BPpxgypS1u2nmxedjqsZ39JoY=;
        b=D9PU58r9tqpYBKn2qNeEJ5/YFtEw9n+eLkSyGgcH1ozV+xkH7nvJTOiL3zvoHJFgJ2
         yC7swVAcbp9/tmvxJkJgNyaUhsw7wKiaS7HtNZbHofHdolXzTH6dS7UsIvgV6SEPQK0V
         wv/BeRYyLZh3HipB+Zp/FDAdzscQlGNnvOFDR7Z0F8AggaPkjqf/4tFbsBpWfkOTXl+4
         ihwcgQo8aTB60BrUNAyTXQqHhihT/VzRdknjK30uybYtwfDBr1AukZSwPh5ND8NcAp6j
         lZ5nSQ9+jsVpfBtqqjpKY2aQJQCr3UrgntVlOXKa2nmqQSe3UjRSR0VlMgo2yDWrGM1o
         jJng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797357426; x=1797962226;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ryrjYMXjJ1sL+Xn55BPpxgypS1u2nmxedjqsZ39JoY=;
        b=FuJGld2NaGB/X5QBe7rkfGDRRJ5pI8OEVxIvysRk3/Vi9gSG45OFIQ+tKqdGGki0Zf
         5/Ab9BvKWLa2DaO9o3XTr/hL5fEFV/lWb2y1WqdU7eLor+b/XbNF8z/y/FPzT0pzvp5w
         ptSAoVjMX2OiyC6/8DOXVWaVxjV8cjI69BydWaAl64jMyeOgvramGtSsXNYX/p6tExhK
         FaPSANMtPJGI5pPEontEXV+6jVXQsoZKHNLEPJGim7lxCYOdTDc430KLm3zUcLbjv6bw
         KZxy3NADsanzypqW8gii5dXjTEcPebjwkvB29AJ2T2t/4i9NVSi64OkwRcoObeqVH/h8
         8Lrg==
X-Forwarded-Encrypted: i=1; AL+hErEbVUbQhX+4ctRxhb9yjhdUL8WQ6rYKDFPmYlukPH3Wp5SHC7MJC8A24l646Xi5608pHJL3A8s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYdaX3NKRpNXHfAsDUtQx+zWxbYS0oetfFO++ONRDSNsyBvT+Q
	ZH5e/cSBsF/V8JRg5KOYHsjzwChGNePIuY4RmaOUwlvOKfDw/PjNKnBrSCgkU16Vztk=
X-Gm-Gg: AZFdTZdtDNiCojtrT2L58/eY3ilCtHxCg9jlLnP1X2j/tHQ+VMvk78D9aFrLdbcs/83
	YIJDuHHPnmS19lzb+H3CtaCviXDxBr9asnpgkFRV3v/Pz7+9coDXE/sAmdGENGQ+cXpVrZ1ub1Y
	UMoKlijr9p0bfE0lqW+nOTBhohVOrDxmDlsw69Ln/nnO5Ihz3aZupcNMGGCoP1rGy2g4m4g5MQQ
	Zlp+mQNTgaSRqLGOom8zl9+6tcXxF3v4NJseU1ZjcnBl1fnBzjiWo+MJz+M+3f27Ah851EC9prp
	RUdqJm0uacpQOHcxt2bc51OJLAdJCTrammU69WAAgGPeYxEjiAVBl5fHPiqTqyn8Col6jK67ZFI
	oKERqQpVL3CfgswJQU9ginUKdA6uQpItFuPSCv91sdZiJ4MT4I3u1ioPUMME19Cdus640UFbBzL
	ZZjqjcL2maXgM5fqCsKol/xoj2X56YWfbHEr746IXqtdD9gC1uBpRmDVnSjMjFrlZM14bBFfLJ4
	oyg5WKQSEr23PewQUwN5Lh/a3bSQGeNJtXfbFtw3c8YAQfXw7Fze0VIWgLlRrzZeQmlFpbWV6ba
	QErsM8JMp4yLHiNat1N4XuhuK5IPE8yeXAoGQCU9yQ28zYvgcvLWFmltzztsbKW5PvPmqd8savm
	M8gW/VmkogZPu43iejSNrvWwoqQ==
X-Received: by 2002:a05:620a:bc7:b0:94d:713:da52 with SMTP id af79cd13be357-94d0713dae6mr131838285a.17.1797357426383;
        Tue, 15 Dec 2026 09:57:06 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3aa7f5f8sm1217185a.1.2026.12.15.09.57.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:57:06 -0800 (PST)
Date: Tue, 15 Dec 2026 20:57:04 +0300
Message-ID: <bb80d0e966cab3adfa06ced3d1e679d9.ndokutovich@gmail.com>
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Hyunjun Kim <rlaguswns901@gmail.com>
Cc: Jeremy Kerr <jk@codeconstruct.com.au>,
	Matt Johnston <matt@codeconstruct.com.au>,
	netdev@vger.kernel.org
Subject: Re: [PATCH net v3] net: mctp: propagate local route creation errors
In-Reply-To: <CABuxg+htwhZ96R3KiEQuNFnpOAbx3RxDdjnHRvy3BE-oyZH5Dw@mail.gmail.com>
References: <20261211140139.10887-1-rlaguswns901@gmail.com>
 <4b3aaa053f1de8dbae8bcaf1e4f00bbc.ndokutovich@gmail.com>
 <CABuxg+htwhZ96R3KiEQuNFnpOAbx3RxDdjnHRvy3BE-oyZH5Dw@mail.gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Hi Hyunjun,

On Wed, Dec 16, 2026 at 01:42:03AM +0900, Hyunjun Kim wrote:
> I'd prefer to clarify this exception in the commit message and address
> the route lifetime and RTN_UNICAST conflict issues in a separate
> follow-up series.
> Would that be reasonable, or would you prefer that I address them in this
> patch?

Splitting the shared-EID route lifetime/teardown work into a follow-up
series makes sense to me. Given DSP0236 v1.4.0 Section 9.1.3 Figure 11(A)
and the existing shared-local-EID UAPI behaviour, designing multi-device
RTN_LOCAL ownership (RTM_DELADDR, device teardown, and IFLA_MCTP_NET moves)
properly is out of scope for a minimal net fix.

One distinction worth keeping clear is that the shared-local-EID
rationale applies to an existing RTN_LOCAL route, not to a conflicting
single-EID RTN_UNICAST route (which only hits -EEXIST because
mctp_rt_compare_exact() ignores rt->type). Deferring that to the
follow-up as well is still reasonable to keep this patch scoped to
preserving existing -EEXIST semantics without changing duplicate-route
matching yet; alternatively, rejecting a conflicting RTN_UNICAST route
while tolerating an existing RTN_LOCAL route during local-route
validation would close that gap here if the maintainers prefer.

From my side the scope split is fine; Jeremy and Matt (and the netdev
maintainers) will have the final say on whether they want it handled here
or separately. If you respin v4 with the split, I'd suggest documenting
the -EEXIST carve-out explicitly in the commit message (and a brief
comment in mctp_rtm_newaddr()) as preserving pre-existing behaviour, with
the follow-up plan noted below the '---' line. If you already know
you'll send a v4, you may also want to reply on the thread with a
standalone "pw-bot: cr" line (per Sashiko's note) so Patchwork marks v3
as Changes Requested in the meantime.

Thanks,
Nikolai
