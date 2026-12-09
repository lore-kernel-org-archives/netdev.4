Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796782542;
	b=meu9pWBhH3TM8GP8rWlSvxxbg5ijl3zS1NzR8d0HNacwofw2P7HmwC3tYOIyVh+5297s
	 uAon49Em11iyrdAWjFsgs0jWzF6V6xJlFTArKk12C6YvYSsN/+8R3V1QKd2WhkoOxh+Xa
	 LrxNJlBwJBKGJlAX/zMeyluvx9y5y8lcxWiCgnbmcHgcBnohfKn9DQM9DGkJ0IxZ/2T2Q
	 Sy4EQPGcjV/rg4PzyB81jNoWFYOoFBKFSHsk3p1igp88IHcGGng6NZc7Eskyo7OTKsTkW
	 xNCMSQY3wTA1wYUw4Mlrtd8vupTXLb+DVftB6pcv52UtE3SZu2D3QpokT9C7R/eaJng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=uKcTGlxDkoFovDA9NWEbGFjJbC6BbqB609Q5IFEcgrY=;
	b=Ma6tnGBZNgNtfaPIW/IqPbPoB8S02+8z9d8gt32LRY6YsnlIw+G8RqMUhKwKDLUrTe9e
	 BuVcewYbdGicHCIGV5pNQ2CMNWq+t4A5484Uhmt7ltP1ZxP/PImi+NVSqUQYy57aiMbuG
	 ALU1HycX/sUTJbm5q63NS6aXlkbEaeUYUT3AVBBHII20mq9UiOoT4D0SdzB225zI2UKdv
	 xMVabzqGCm9lMHYdgm0KCs6Tn6GJOdnX6h0c6tiRb5Uihx4VdyZwgIpY6Tc4Iph3f+uWf
	 0h6+SwWp2raIxH5guW6OWHfhP8DYXTX3CRdrrVyvMiGg1fHF6o+OWXtg0Ue98a/V+Ug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=e9ndUKrT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9E01606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 02:15:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9E01606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=e9ndUKrT
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-54492d8a988so116281cf.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 18:15:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796782541; cv=none;
        d=google.com; s=arc-20260327;
        b=SKwECo3ENw8QbxZx7rHaM/JawXsF0roem36I2csKReKPeoBGoZPCvebLxBP4dPNFyM
         ei/rr5DmZcnZSEF4U9Ml2ffiU3EtiZ217KzV76PsAeq/gG/jzHk2L/9FYsFaW11qNFoc
         mVfJAwGAR23OAFBXqktvfXmFei3iXV3rCQWCjMkq13TDuwip3LNK0uLqa1BVXCYORhaX
         Q4GuSMI3FPwkbBWDbfW6MjdtdPW097Q3u5UlZZiiKq9+M6y5B7jZIequr36xTGDOu83/
         6+NjIbbKxc+LSlaCjl1gGanMl2rikUc6vEKp238XXix6S2wN+fSrg0tnZfwuXg4SOIng
         usGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=uKcTGlxDkoFovDA9NWEbGFjJbC6BbqB609Q5IFEcgrY=;
        fh=lOhRavQSgAnQkfiXJIlR7UU/WVUJAC8BpDFpnNXawtM=;
        b=mBNUShRgy7Jkve32RP/gOMypjer2SR32skKZL82sDlQUbhJoh41KFiDdC6+EhUuCjT
         r2aTF6VMVwKInIEOX2PJ6bt7HV4O/hi2nKchy+XETTJGPv9vyEizQCNoxhM63FjycTWt
         yTdggY+ILXQ1N81F7pjoc7I8jGbvKc2Miu/DW4vq3cO+AY7R1jFMVUxkSc5h+5SJ68PZ
         3IYAkEj1JsohA/L8w3jKYIq0COgqj/gZyYIPj/Y2PhNB891zDVIscdEBye1ofOTP/SQK
         whTA21ohlmCpQH9Ga7qU8Y6tm63YQYuwrUZfkJYwte3+fXiHJAD3k3PC6cs1ofwqMgpG
         Ob5A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796782541; x=1797387341; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uKcTGlxDkoFovDA9NWEbGFjJbC6BbqB609Q5IFEcgrY=;
        b=e9ndUKrTPGWs9tcjl5uXM75rnMCcgTetLtRr28Zp4svWPpMEfJePIaCFUheVRvd1f9
         ZWD0Ht7pn65ErAEXMcF3e6s/Rj9+wjPPggI6Wgjyy7RK5w5kZRyPeReb26YZjyj+rJa2
         yNr6u4wq3Io0V8d7XPtMUWKvE4ytzv7d0JGQ+VEirP/f/h/1XFmr561c5iXVvJsFsK9n
         FkVUwXzv1KGq1/XnMrgOCNsxW1+7V3n7LTrgJM51kt4drPrkQn2z1LVOnseDfQG0nWPL
         1l/eh2AXDLrj3lW1+pL2imFI8UclhAONx+G6e6mFodgt+8GfxTsSn0ChBMmSLcAki+cu
         WrkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796782541; x=1797387341;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uKcTGlxDkoFovDA9NWEbGFjJbC6BbqB609Q5IFEcgrY=;
        b=Zm8hwJ9ozPV+KbXjamDyfGJPQbMaM2adgQtZBZ5mshf+TuKVJD7IywrHh/a/8Pw6ia
         1h6VJj4gGNWGPhJjCQG2InoiPBWWevCj+S50BqsayklugHnaORoDJgXtkUj9xG0UEaNf
         uvX/SIF8Kt8q+s33gYHUwdZBzp6Xnw8zaRwqfxWHD2iKpjj4EtI9pfc7rMNa1S0THQXk
         aGY85VZOsX3aSBsAdn0eRUkOTO1vNWXvGTULZApvJR5wm4fIlbQhEOzga8batbBgvkOL
         9pkUQoFGgiLGdLTI8nBkCK1l75+sY6nHLD7PO4vHWCXZ9y5umuc0UavHBfuPDQwtjCnD
         SKBw==
X-Forwarded-Encrypted: i=1; AL+hErFC7iFK1W08+AClPVTehtKcVnUoFY6YTVWuY1oZNwJBeW0D8iH+mu18OigOtw7IBh2MpVvrfXY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/60z0UD0/LbbAfb9p01AGA9KnNMNPpvOXh3/Oq17y1HcEYYfiZ
	KySDFwXmVTmsFGRJsCFxm8lNG1mRHB5qse/ousotK+B7syz4qa5o6/Kd4gJjTfxJiZ4sCpGT2p2
	3QQ6e3ewAvmu9bZn6Dwtckpq4IOq6yliGdrNbR9I9
X-Gm-Gg: AZFdTZewvVPtlra3QiRiPkwxUI4L92OVKxnTRaVXOCkr54tvLvbIgt3ByU1irlIcWv7
	p4UnbGLp9vBL2pYgKdK2MEGOJ3nTGXilSZAhbZCoKbmNgi9CnZ4wXvJjh2kmSiz6jbcVsORhGu4
	eJSEhsXD6VjxyE2FOi5kCC793YJ+OJTxk5IkgxzS7xAZwNwOZpdsVhvb92N87GPnP78vyWoLCFU
	sq4elSBQe+yVQ8tXtk7TVknhQ/T+vH9MfOSbXiyRRymLzP/M8y3QecBulJaXKoay6emh+qckU0S
	+Me1r1ijHsYr+pGK8S7dqwTsnH6zjJPt3+o0+w+9Ug0Jj2s2gZ+g+FWS98PRYUm2+KcEcpKCjQl
	m8QoAkmiCApkkilvISo3YxQ8ET2MEJrwUdZq0dNYtVs6xMcXAGBnGZXjE66DBK9+LXIgBu+GISa
	+cTeuhhJkaEdAaag==
X-Received: by 2002:ac8:6f0f:0:b0:535:84ef:2e26 with SMTP id
 d75a77b69052e-55e8059c70cmr2066421cf.7.1796782540134; Tue, 08 Dec 2026
 18:15:40 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206062639.1384561-4-yuyanghuang@google.com> <179677606151.3148.10306343819741897300@kernel.org>
In-Reply-To: <179677606151.3148.10306343819741897300@kernel.org>
From: Yuyang Huang <yuyanghuang@google.com>
Date: Wed, 9 Dec 2026 11:15:03 +0900
X-Gm-Features: Aa3M54o-izrT2thyMZxrhx_6lOsZuHNFQzUZ13w-0yBxqIdmkCStZoSc77PTufE
Message-ID: <CADXeF1GESs+Up2sdg0qUuAFhCgDG_tRaLhKBXgGrWHYCOo0L7w@mail.gmail.com>
Subject: Re: [PATCH net-next 3/3] net: walk dev->mc under RCU in mc dump and dev_mcast
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, aleksandr.loktionov@intel.com, andrew+netdev@lunn.ch, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	sdf.kernel@gmail.com, willemb@google.com, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 09, 2026 at 12:27:41AM +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Medium]
> Can this drop a live entry from a multi-skb dump without setting
> NLM_F_DUMP_INTR?

[ ... ]

> The commit message says "Changes between rounds are still flagged with
> NLM_F_DUMP_INTR through dev_mc_genid". Does that still hold for changes
> made during the last round?

Right, a change during the last round can be missed, because the
reader may see the removal before the dev_mc_genid bump.

IPv4 and IPv6 address dumps work the same way. They walk the list
under RCU and bump the genid after the unlink, so NLM_F_DUMP_INTR is
best effort there too. I will fix the commit message in v2.

> [Severity: Low]
> The commit message says "An entry whose refcount reached 0 is about to
> be unlinked". Is that true for every writer of ha->refcount on dev->mc?

It seems i40e can store 0 on a live entry. The old code still printed it
with 0 users, but the skip would hide it, which is a regression. I
will send v2 patch to fix that.
