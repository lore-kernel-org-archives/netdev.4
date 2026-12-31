Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798682644;
	b=zs5Jvn1RZbPygyzZTHjqRJCc+m/u8Hyqd4sKCCjufgEyuGSrPfnbfEbzC+9fNZJnucYH
	 bJT5uMqvmkUvV0DvqpovAevXwvaSenHp0AV7c+QhhV3HO32yqe4283+SRF+eLVin0NbUm
	 kvqLL8+gkJD+j7PytmAj1oM+bi/AWQqaLc2zdcOQn5tipF/wq9lxF99ZQ6LcVk49txdZX
	 wOepLA55uvO9Ipk4TuD5tUvuZnbkmdBwc+CoODL6AaoAEBJ3rPqqnKvYTF7hfBBDnBOsh
	 2Awfw5ubpzVpfE7WXnk3uvnHDNGM9gQ741YT1zzwq05gE5WuLzGy+Fd08XC0c+1EueQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798682644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=qOSpLnOTcHkaEZXNAi1rRYLxB2B8g70DQrCjEihO3Ho=;
	b=ijlM9IfnsXHeTzrSfURPstpsjOIgjGEtILhjVV9sFyepxY5AzIqFF1UvkSTsY009dwpp
	 tIJk5Xod3ZVZr7TkvaK4RsgYwk95Sa0XSYE9z3iU3BOfjJ+f+ldoqefKYegecIyUJFUqo
	 tobdD233iYpnEAklva4KZv+mZ2G+eLbjEnWYis95ACAAS5vSChyHpsSpxBZq3BkneYiec
	 km0pkEZpJv2NYut0OAXBGz0J4aOkVH5JzBlTzpsDqjFggLDM8jKb0sGyQMvaufmtLNKlh
	 ConFNSlv+qveMZHxI0vvufuZkXaWMrfSffqxjEJiwVgCwl83nhrZWlOFizL5Kmc9z5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PUI9KRHf;
	arc=none smtp.remote-ip=209.85.222.200
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCBEA606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 02:04:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCBEA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PUI9KRHf
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b075c37d7so1626664585a.2
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 18:04:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798682643; x=1799287443; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qOSpLnOTcHkaEZXNAi1rRYLxB2B8g70DQrCjEihO3Ho=;
        b=PUI9KRHf2EH1zIwghT7snPJjQXc4biXYGI4UWK0hZSxU+BAeFmYHcfoVR4S4Nr8PW0
         an/KU9OlyZSDCRlw5D6vP79BxSbGKjWs3Zu66+k+9ikK/AE1vpyHPlM0MV/GYdL3GqcD
         0XXNnetS/ufzY9wicq+8BlKtiJDONc+dOO8adiClIBKj4hlJjumIyDSSKRBdgRMt/nkZ
         kQ//J5pinBiICmVkUWtLdEvnlUhuP2HeigkZ+MPTQR9S45lqSEWS3O94QUvGch5D+dIM
         YO+5Xj7muK1D1zd80mT31oS+ebd0DzmMJiQXKLKIT6/JJ5QZ3YF2BtylNHf68qDixoQE
         J6QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798682643; x=1799287443;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qOSpLnOTcHkaEZXNAi1rRYLxB2B8g70DQrCjEihO3Ho=;
        b=Re2BaEZGmuX7jujyNUkP9ZiiiM+B6ba6FyHWS9/2YNxALTGA48WFdxey4jq486hyGZ
         rOFvgmtK4YLM/k8xDtx8lK/SA4ycor6l2mzN9CnMz9KyN71YhJhMA19lRlvw1v5ZbHQY
         Qs7L+qPMkFDn8YwKeN/jhfuJ0a8yhCL9WvJtBELzOezVAyOdgQz8y7eWECvTyRw0LNeK
         1udVLy+ygPe2+rKl9ZrNFJSSiq1wlGEs3naF8ceSMkhcE8cv8SCn+d+qcs5+UZsNeCfI
         oKeyUb1nClXWZwkLRSl2hsxC4H231MMGHAUtaFVZffDfx8WeHPY9dBBde8SEWghlO3Na
         mqNQ==
X-Forwarded-Encrypted: i=1; AL+hErHRc1OhYjmBdFj2ONey96T7JGKOEgLevsdR5zZCaWtPjS1WIxoE6yoVXRPIzy/+9BbZkf6/Txs=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4XguTFpPzUaeInj1Xdbl2maN2ZB/o1bBbpsqHV4z7glgGHu2r
	lwqhgDpLQvOPL0FBQ2F1SJ5Zshmq7QjTIQ0pK2zoeJn+AGJsW1on/eYoJLR1F0NOt+eHHamn4np
	DPTqeWH6PgA==
X-Received: from qkcay24-n2.prod.google.com ([2002:a05:620a:6f98:20b0:94c:71ce:d88a])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:f04:b0:94c:a2d5:4bc1
 with SMTP id af79cd13be357-9562cab5929mr5148507685a.58.1798682642550; Wed, 30
 Dec 2026 18:04:02 -0800 (PST)
Date: Wed, 30 Dec 2026 21:04:02 -0500
In-Reply-To: <20261230114359.61b94281@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261213142444.4623-1-fmancera@suse.de> <20261216113212.GA1917794@shredder>
 <willemb.332bb7b19078e@google.com> <20261219063938.29ef2848@kernel.org>
 <20261230124838.GA1367402@shredder> <20261230070320.04e72f37@kernel.org>
 <20261230164157.GA1549845@shredder> <20261230114359.61b94281@kernel.org>
Message-ID: <willemb.170fe3c77b90@google.com>
Subject: Re: [PATCH net-next v5 00/16] Allow compiling an IPv6-only kernel
 network stack
From: Willem de Bruijn <willemb@google.com>
To: Jakub Kicinski <kuba@kernel.org>, Ido Schimmel <idosch@nvidia.com>
Cc: Willem de Bruijn <willemb@google.com>, Fernando Fernandez Mancera <fmancera@suse.de>, netdev@vger.kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, pabeni@redhat.com, horms@kernel.org
Content-Type: text/plain; charset="utf-8"

Jakub Kicinski wrote:
> On Wed, 30 Dec 2026 18:41:57 +0200 Ido Schimmel wrote:
> > On Wed, Dec 30, 2026 at 07:03:20AM -0800, Jakub Kicinski wrote:
> > > On Wed, 30 Dec 2026 14:48:38 +0200 Ido Schimmel wrote:  
> > > > We are left with some hyperscalers that "liked the idea" and others that
> > > > "raised interest".  
> > > 
> > > If you mean me - I don't see any practical use of IPV4=n within Meta
> > > today or "known future".  
> > 
> > No. I was referring to the users that Fernando mentioned:
> 
> My bad.
> 
> > > It's more that for me the patch set lines up with the general industry
> > > scare about security. I'm not sure we're doing enough strategically.  
> > 
> > So far nobody said that they are going to run with CONFIG_IPV4=n.
> > Distributions will keep it enabled, so most users will not benefit from
> > it. They will only be impacted by failed or incorrect backports.
> 
> Ack. Only use case I can imagine today is someone building a sandbox
> for an AI agent and intentionally trying to cut the configs down.
> No broad-use kernel can compile v4 out in this decade for sure.
> Chances are sandbox builders will vibe code a new kernel in ${language
> of the week} anyway, so yeah, not very strong argument in the first
> place.

Not mobile? Or cloud instances. I can see uses for IPv6 only.
And it does cut down on the attack surface.

My bad for saying ifdef. I meant what Andrew proposes.
~1000 loC is still non-trivial, but perhaps worth the cost.
