Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975308;
	b=zx/dDGgLKFW1ig80QEBjE3NQf0Lse8RPHuLdQMaZRcB30GjvbEzsZXFRWXZXMsJpkorU
	 nU8DGqjVnwwpoX+typY/rtVD9k9rRdcbCNu3nTDiUOJ1xnKoyWlAUnmYESPh9+61tykBj
	 XnYdb0FRVIthCVclUnc4P3um9WPcvsydKhEa00DzUmJV400fNQ3fATNS26GugqOp+76jA
	 iaJjmLXF43Es2ZYvHxfDmFP9HFxzZK/e+Eaityjl1yzE1gsjEfMkZIpFEcoVyGB3q011+
	 8ZqzqXMH61KmEF1NWR9JOa2y1M5wAfjvTxpRlQqWhrl198PePJZHvRe9EykDlfsSTZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975308;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=WcHXbCWb/IhN/zuw32RzonrFsaMVLZ2FovmOxVB3UKk=;
	b=PNM2BPrtG+vPsdPzpLirDi9fvB1mHviNBbCXJJctLeR4uZhwGZA+lnNOVFTP8HpkB6VA
	 eeCwh/ig/iUPdUNEZJ8ZYckJ1xfSlCiuNeucHWcCogvq1Nad6fOgkRE2A32cp9KGzZzCz
	 sVMS4h1sjvkaKhR6cjbMXpCbMDOGOALTjgPkpJC1l2JQegXPfgTPa1ZTDRJKBzkhcptgW
	 mify5LVJ3FrSaxfTZE1ClPL+UX15DUPNsPczQycoKmECGKQXhniVy9ivxH4Z50D7n9O6a
	 vtyw9Ryc47aV+NNQpYifPLaLWUsGFikFIDhPo8H3+COpMQfL6p6yZZr2AEMGmZKltWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=recursion.wtf;
	spf=pass smtp.mailfrom=recursion.wtf;
	dkim=pass header.d=recursion.wtf header.i=@recursion.wtf header.a=rsa-sha256 header.s=fm2 header.b=aa1I1imJ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=lwofLOSH;
	arc=none smtp.remote-ip=202.12.124.159
Received: from fhigh-b8-smtp.messagingengine.com (fhigh-b8-smtp.messagingengine.com [202.12.124.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8738D606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 21:35:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8738D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=recursion.wtf
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=recursion.wtf
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=recursion.wtf header.i=@recursion.wtf header.a=rsa-sha256 header.s=fm2 header.b=aa1I1imJ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=lwofLOSH
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.stl.internal (Postfix) with ESMTP id B37FC7A019F
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 16:35:06 -0500 (EST)
Received: from phl-imap-10 ([10.202.2.85])
  by phl-compute-02.internal (MEProxy); Tue, 22 Dec 2026 16:35:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=recursion.wtf;
	 h=cc:cc:content-transfer-encoding:content-type:content-type
	:date:date:from:from:in-reply-to:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=fm2;
	 t=1797975305; x=1798061705; bh=WcHXbCWb/IhN/zuw32RzonrFsaMVLZ2F
	ovmOxVB3UKk=; b=aa1I1imJmc8dbDJCagOR6/EozNjLYMtp4s+u04Vda1YUF3xJ
	xyqVEkYTQHL6HKpLEPw9gi5bOYiIAS5bSZ9oEmI8BGLYCbbxlUxVN8BQEOU4VRv2
	w06nYxoOgo5crJO1eeFjxqfiDFaq5zquxGN+NoUc9kBd3HQOMGKbrCkBCjKJvpnz
	4pVCGdWxyI33LulccR5/Kgn4YhvTaM+31v9Z/r67yDjtnhJuauNWKsuHNqdmYavs
	Gtpleq+Xtkohfs/armttYSYjrDTouKfJ/w9LBJhsFcmwr6JTn8c+HsKsM49NuvEp
	UvcYKJCvpscTmcejrYuuWziqQyyBUv0lw2Cetg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797975305; x=
	1798061705; bh=WcHXbCWb/IhN/zuw32RzonrFsaMVLZ2FovmOxVB3UKk=; b=l
	wofLOSHpkdpMUGpDHi5YAgFGilEdSPbfjto/+cNVQsrZlKwn/AOVLSjXNr6oouGU
	rjAMcjsJRAT5yfjgt701LzMe9TwrCIJr1OWb+uFJDTHcTCsCinzLlvCO/7z9Ab3o
	JLoyQ7ZNyyQKifQdC7RDxKZbF4IlVOovNzI3MoMiAS1mxiu2+NYHEaK+i2l7dsvH
	AbtvX/955v8gVIcOW4EmYGjGAiy24rLu+DYSsPFw4GeB3ahB3tqUfcVq6TRj66I7
	ChcY9ju0ouW/CxtQhuVAqcBdjomHpGpCMwhMsDVzKKZPSofWoCIpBTHLaL5codYY
	l4WhUxVeFIUxRhjRNLLdw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=recursion.wtf a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797975305; d=recursion.wtf;
	mf=PGluYW5uYUByZWN1cnNpb24ud3RmPg==;
	rt=PG5ldGRldkB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:JMg9bWDUkXrWMKccKNtJgl6Hhs6vPxq492+8eV5FlSJbyr1
	w5F6lLz3cZvnUbxuhUl6REQ8i+QX55rkpdfveiRcfZxq/52f+jit7sLdxhAZ3Zpx
	qBWW1Gh/0lrBkapCTL5UWj4NQqgFPC+RTcXJKPRg+nzFz3RkY72M2G33KMBs6NZS
	dkNsZgrVE1ELK1UTSDQ9q2WSLXUz9gq+aHOYULa0NBtCa1dksTJHbM65xzvK3EPA
	aVr3TFtSceh2KcAKPgnRRZ67OHqsBydNHON02Yb9bd4mdvLGMbyIRF5Z2e/y8TdF
	m+R4mZg5g6bQqObn2TDO9O0bjsxRKZdmQeFTcKQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:SZrxAZM9isuqjPPji8ceQ6beUSWDdWClKiNZzvfab4M=:tAEUgxMqokjpRrW/2Z0vTpOlDFOWCxjyDzNu281MV9c=;
X-ME-Sender: <xms:CO0qa0NuwVOpTr1j67lLvbM0q8k8ru4Ix7xQZVoiB-8Btbi-4P7yhA>
    <xme:CO0qa1z4vg0X63gds5kLirPe5_nB58HJGhggAiRP8Heqfzxh1jmW-LANcppT_1AbS
    J1XIqYsIm7R4IMVvxvDwyD8ZLBSXYjlHKlCgLacyAaITV_nHVWc_oxD>
X-ME-Proxy-Cause: dmFkZTFNuWyD8xvyntFwTVotGwh7OAzJAM9e4Ci1bAE++8wINz5FXn4xcDbCxc7tj4OsrP
    GF9fKnMvDaQUqid8yuZAc1+t156RxxJGre7hw1lsK8Ec3QQlVXYl9cTzpP/qp6B7xdwUk+
    TmKw3WUCr9Vcv40wWXVz+wqOgx7+EcUsFxI3PgPH9ha37sOQj747VawwgtJafJsrTUVsP7
    V3PXQA6bXQYWMRCEcT6s991QAF2eKpaOmegPIQU/TPbpR+cXYF67R1YIiOd5EOLFVjmFZZ
    OPKLEVgzTDv9aVXpCWJtWhotNRqI7tUNGWqArku/IFkwlt3k8XYPJQ8HyXx0U6Ku+Lvtm5
    tYY7dyw2evMxysxYeiaWiL57EGl9NH6F2m9ZGcDj0QtellCKCdIHVrfuxbtje5MtWKNz5r
    mkS0LeCPjNTCx/cZBPYetsAa1g+j8UTcEZji4ZVen11E32/jRCxP4jFmJ7HseaTdyJejzY
    iWoyQwUtS45HnN6jo7vcPnm3Jt8PVQ3ijxPHshKCBENt4E0OxKmZ5emFry2qZPPPzlbZAy
    9ApW+fK3Sgq/AAZEaorUkXN2ZUD7YmaVH22L1PMDxlyH5GXY0fMmr7MJdVcOE4SIUZLZmo
    F6Aye906aW7OCasm/YZp9WpJapPV9XOHwyKfCBbzyEWZt6QhkFv4ehe7Kbwg
X-ME-Proxy: <xmx:CO0qa_sMW7iFgW3mRl1qT7feR_BcRhW-oErhdSSRgMvBpXefa52xoA>
    <xmx:CO0qazgKRx7ZRO5EMhYXdu35zX4sM4E0Hk9tyCJ9nshzTyYl2xWvpg>
    <xmx:CO0qa9aBKw8w8cCnC8OzPTffhvLJtz5mFdIQ5FoHWFatsA69zAt76Q>
    <xmx:CO0qa6YDd6rzSg8Pej12RPqmbRz6WY1dWwTF0Ynl6hm0xg5iGngm3w>
    <xmx:Ce0qa-iQqxZzpa0tGBpnSztLDYoNo9Wy30AjO0meZqsVG2G-K8CU6x-Q>
Feedback-ID: i5cd146fc:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 54679216008A; Tue, 22 Dec 2026 16:35:04 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AHWGN8wB66Vs
Date: Tue, 22 Dec 2026 13:34:44 -0800
From: "Inanna Malick" <inanna@recursion.wtf>
To: "Davide Caratti" <dcaratti@redhat.com>
Cc: "Jamal Hadi Salim" <jhs@mojatatu.com>, "Jiri Pirko" <jiri@resnulli.us>,
 "David S. Miller" <davem@davemloft.net>,
 "Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>,
 "Paolo Abeni" <pabeni@redhat.com>, "Willem de Bruijn" <willemb@google.com>,
 "Simon Horman" <horms@kernel.org>, netdev@vger.kernel.org
Message-Id: <861214dc-3bf4-4430-a544-e99a0beb6fe3@slotpi10m24>
In-Reply-To: <ayo3fXS_EqHYQf7Y@dcaratti-thinkpadx1nanogen2.milan.csb>
References: <241af61c-b1cb-4748-8d4b-9a27cf4ec000@slotpi10m24>
 <ayo3fXS_EqHYQf7Y@dcaratti-thinkpadx1nanogen2.milan.csb>
Subject: Re: [PATCH net] net/sched: act_nat: release goto_ch chain reference on kzalloc
 failure
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Davide,

Good catch, thank you! I checked both commits and agree: 1e45d043a8bb
had no error path between tcf_action_check_ctrlact() and
tcf_action_set_ctrlact(), whereas 7d12057b45fb ("net/sched: act_nat:
transition to percpu stats and rcu") introduced the kzalloc failure
jump to release_idr:.

I will send a v2 in a new thread with the updated Fixes: tag (and
Pedro Tammela on Cc).

Thanks,
Inanna

On 2026-12-22T09:40:29+01:00, Davide Caratti wrote:
> On Mon, Dec 21, 2026 at 10:42:58AM -0800, Inanna Malick wrote:
>> In tcf_nat_init(), tcf_action_check_ctrlact() looks up or creates the
>> target chain and acquires a goto_ch reference via tcf_chain_get_by_act()
>> when parm->action specifies TC_ACT_GOTO_CHAIN.
>> 
>> If the subsequent kzalloc_obj(*nparm) allocation fails, tcf_nat_init()
>> jumps directly to release_idr: and returns -ENOMEM without calling
>> tcf_action_set_ctrlact() or dropping goto_ch, leaking the goto_ch chain
>> reference (and keeping the chain pinned on block->chain_list).
>> 
>> Add a put_chain: error label before release_idr: that calls
>> tcf_chain_put_by_act(goto_ch) when goto_ch is non-NULL, matching
>> tcf_simp_init() and tcf_mirred_init().
>> 
>> Discovered during an AI-assisted code review (Gemini and DeepSeek) of
>> TC action init error-unwind paths and confirmed by manual inspection
>> against tcf_simp_init() and tcf_mirred_init(). The kzalloc failure path
>> was not triggered at runtime; the fix was compile-tested only
>> (net/sched/act_nat.o with W=1).
>> 
>> Fixes: 1e45d043a8bb ("net/sched: act_nat: validate the control action inside init()")
>
> hello, thanks for your patch!
>
> LGTM code-wise, but there was no error path after 
> tcf_action_set_ctrlact(), before act_nat
> configuration was moved to RCU. So I think the "Fixes:" tag should be
>
> 7d12057b45fb ("net/sched: act_nat: transition to percpu stats and rcu")
>
>
> WDYT?
>
> -- 
> davide
>
>
