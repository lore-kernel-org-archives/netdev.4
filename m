Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796437745;
	b=KqOyt4r/svb4Tx6eDBjbq8rSP8hO+6lo6/jaghynBT2pa09Gx7wmdRRDDxyZkF8oC1nD
	 1N9mTITGVMxtyOyPoXZxy2zfns9Vx0eeT5eeBmTkAcYOz6tICu8BCO3ZMPfKyv3PruK/F
	 9hnuhI+9+/W3BSOsnghpfrm5zgB89smuRlQ3M3Zh8PGi39g8YF3dMLSsSo20yEFPKew6R
	 07yGCZmWHEmWlXNy70cHDdGyDQU2QH3JMjHuf3lk3XUwfbG/1mmygKEuvIem1cQTflgDm
	 O4sw49Rhooh700EGUgG4JvRGkGiMMUuQQpYdEcnMREA1daxoyxccxjbiN/oUxxyMBiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796437745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=bo8xR4AsimBGCnv2sSb2eWFF2kuofiXbEqqeq4+3Rvo=;
	b=ryBBTZ8I/crmcJNvOP1M19/Fpx1UBIDOqCHAr0H6vma641ZZVoX6wPPae8REjaGDuvPM
	 9Ok9tNsE4VI5LhbQ70/XTehbMJJ0Y+iV8StJuzFTgQ1LSYqvJQgsFNdQmOuCgMmtonBKh
	 zm81LbrmYvTPrL3Cnaeu3dyK3vcvrQZ2eP3/SKE3VhlbFtppb16kZabjmgdcKPbJIy3oR
	 3rFD2oj+B+OH7CxkgzWdAclutQ6kS+WC/jkyBmhkhwCf6ngazOHnT0qCIF5Il4T1hhzCq
	 mxRwqFk1pBrUbiEs+fQ+kViy2bS0oc2WJrqFlRywJpsl/gKDHD2oJiOknJQssUXvqBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WFZmWMeC;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3A5C606A322
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 02:29:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3A5C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WFZmWMeC
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f03aa5ff3bso18951245ad.1
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 18:29:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796437744; x=1797042544; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bo8xR4AsimBGCnv2sSb2eWFF2kuofiXbEqqeq4+3Rvo=;
        b=WFZmWMeCZt4r7th4ruq21XuvSNORLfvMtpuME+m5/CEORBZjPiAGezLjGIppFLTRAw
         xILtx0WGAYNFAMnk6RH37aA4FuKBjuOz3h+9gRytOcmFY+lCNtxhDpxUcTRHwnSPnXOi
         ptIn/Uii5XXfJjgDhIFapkAU1zLNQMPjx5XHbKUvJArp5U9Ts3oIVqAjlYcNL1MpOQGt
         8HzC0BFF61xhBEn6kfE2IS62nUVMhNz5SnK5gpEP87FCmB7VQH4VBmYG66BW8LiG3Fa9
         +XJni0sLkah6etgkDwSwPlUwZjjO6dKlR4U3bgayM67k8fljs5cd2Y1W4KRsu6TbGkFW
         FeRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796437744; x=1797042544;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bo8xR4AsimBGCnv2sSb2eWFF2kuofiXbEqqeq4+3Rvo=;
        b=cl7zxnhuVFX7TDdIIoXHlcTfnq7LeDPd2/Dibv3ZKZ/TWn5tCiLDVCFAyfR99mS+Cn
         bgyXMuLYo1gVt720k41bknIf0kdq4/Jp2OBBWbloWXV+Nu68BXfr06vBrB6qivTeQO/C
         xtMyDxIEQl+USQud9zEQf61+ftDA0gDMDLr4bzA5kFGIBlQ3IOxQCPjjnzbW6eePunYg
         pRh4QHM+vF7uA+edWYY5O0qDsg/IEWKIBnEwIBKUlAMavBCNizPfQRH50jVtZn/tii/J
         RHUfRoNpxtTNYxLgfd/D8t0dqKssS/omErH1cXfHvh/LvsJM21wHAfg5nRNeWxYmkkux
         SIbw==
X-Gm-Message-State: AB4q+uGzbKvPrXgNVHQ4NC3p9KTfPp3uiuCcby7bDDSA8u0qDxT7IR7m
	8j5Yh+u7vVUH1EADHaxA6jx5r53ezzdzI7cILWDjLIoTe38WykrKeM3phFyK9xIq7Ohj+SkTTIr
	PMTsShA==
X-Received: from plau10.prod.google.com ([2002:a17:903:304a:b0:2ed:e056:7a80])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:e847:b0:2f1:9351:eefd
 with SMTP id d9443c01a7336-2f1ba16c0d0mr41469395ad.32.1796437743586; Fri, 04
 Dec 2026 18:29:03 -0800 (PST)
Date: Sat, 5 Dec 2026 11:29:03 +0900
In-Reply-To: <20261204104437.47753-1-jiayuan.chen@linux.dev>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204104437.47753-1-jiayuan.chen@linux.dev>
Message-ID: <axN26HgVj36BquVZ@google.com>
Subject: Re: [PATCH net v2] tcp: rstreason: introduce SK_RST_REASON_TCP_LISTEN_OVERFLOW
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Jiayuan Chen <jiayuan.chen@linux.dev>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Neal Cardwell <ncardwell@google.com>
Content-Type: text/plain; charset="us-ascii"

On Fri, 04 Dec 2026 18:44:35 +0800, Jiayuan Chen wrote:
> In tcp_check_req(), the RST sent when the child socket can not be
> created (e.g. the accept queue is full) and the RST sent for a SYN in
> window both use SK_RST_REASON_INVALID_SYN, so the tcp_send_reset
> tracepoint can not tell them apart.
> 
> Add SK_RST_REASON_TCP_LISTEN_OVERFLOW for the former. It is only sent
> when net.ipv4.tcp_abort_on_overflow is set.
> 
> Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>

Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
