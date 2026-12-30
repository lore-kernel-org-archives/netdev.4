Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643730;
	b=vjNkzgrziQd/I30FL/qHlhdP1Mef+TWnQMhmOr8bWS6+7CpGd5WouvRR7+O47KrtikSR
	 obzadVa4dGmlEIlgg3W6RpdaGh5uivKLM7YT/md4315p7CqZTo2J6xOKW1kS81AxCeQyA
	 xH06pTb+DfojGox1txmqBdhpnMZtb0Gz4smuB3/+UYU3JEGB8PHtTRqToFDEOR/31EWFR
	 osvUnpUWjfFNxwgrGF5FikWr9pGMha+quUWUn+4giQRGCHRmXdg7o1vUfQNf0iBsMXjd9
	 bFhoDgRc1KqiGgkBBsZV1IndsYOpCkCnYWod1kQziFk+62jm+lu2x0fcZzpDERJX2gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=xR0Qh1V3PgXnGVsd5rEykIj3Eu6CBjkibJy9CP8+LpE=;
	b=GFi7O1+YRKIe1G7cFck1cPiXWrtgZgL4/RTE1JMWLMrEUbBlCOXVY19S8YQQdk5FQco4
	 T6ZaAzfrK5OV0u9PlImZSLA2JYYzCYUhEfoqFhCJces+Yg/R5scDa1ixNUtFAiZKIYcWA
	 lWi+wjQWgC0FK0v0+BVY5SoXhs5B9co+y0wnfK668WTQcPFLGQV0KP44DFbu6NTrgtdF0
	 QhS9/GPg26EjMAUnC07pqFil9gL/L5+9xW/ogzHNgSBs4ApDMKK2xJUJj/k+9Mi+0Dzv1
	 XJmFOBc771yFQn3MvjTBkuR8DIoS1tlkEj5WcypYaW5xww41OmmZc2ykoX9dXM75qSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nTQVzR7e;
	arc=none smtp.remote-ip=209.85.160.197
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5257A606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 15:15:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5257A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nTQVzR7e
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5608ec6bd0eso94345631cf.3
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 07:15:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798643729; x=1799248529; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xR0Qh1V3PgXnGVsd5rEykIj3Eu6CBjkibJy9CP8+LpE=;
        b=nTQVzR7eAPABcTuMCcvtjEF5hiVMX61X2QxP+wzDg4zulrqAYpAnaJBczE4tdg+AOn
         CK9PmVkk3Y4VBYgAJiiZ6x0fojsZxZ+cgCX/UBCFguDtH1ETavnyYq1izvEDDO5sGE1e
         pDkLe1xGowQcOw2/fY90+/PDEYziaCKZlWwAlGRoKykytiu51xxoBcCtxHOMvRNW2jVu
         8P0ySOOt8oj24dhUZlvSjILA/o9mD586xbi1v9SEuBgM/Efh0gtVoXelAhxuC9iNo+IM
         gPi+8CmEWdiUKFU0qU29/HhIsbDIKrLpdKVdyz+1BaiBFZUqUSsUtkHIHwN4J3WiGpIZ
         8rrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798643729; x=1799248529;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xR0Qh1V3PgXnGVsd5rEykIj3Eu6CBjkibJy9CP8+LpE=;
        b=AeqX30MahGDkWrCC8j0Emz9fodBr+ZJGEHQxR06D3RCoKSBvI6MrkTstNbPxRqZoY2
         b7xEWRUFfoMnVqwTnrSxKUGPFo8lsydk6cyJVRKr+2lMcqjHbKkNEBaiL1WVmuqFMSu+
         HI+CZ6KOiVkgIK9hlN0WSZJ1KjJAhZ1k9Fz3dwIIzeKassOeTGIzJ7E1ktAhXhWgeoZ7
         vzAXYTD8tQvo2o/Vtj6PtblCkI1JnhAtOnYX+uU/MwxJ47aCaRQK8PlqyWDg+o4ObcGk
         FhgtDhTYAuPJxgajP3euY+Fdcrdet/tU4ii47V0ukefLg7XrD5cUoJoaq+3f7xnmaCqM
         psZg==
X-Forwarded-Encrypted: i=1; AL+hErF0J+Rg4WO0qp85TIciy/iC/mxvRYGlOeqwlXJbq8l/amVWBKZ56LebwO163jLZtxPIwwLSVR8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFff7bLK5SXt7HN/TcEel8kZuRSomNPfgx9Rh00e4a7YYqSbteG
	Hgyt7/XcOKX93oWsipG8E9ypfMkVUtC0MvjF84C6g/90jHai1STLN5V/amUJHo2MGKWAIRPi+Kt
	8/NQ869mm8Q==
X-Received: from qtf21-n2.prod.google.com ([2002:a05:622a:6815:20b0:53b:fb6b:5bc0])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:14cb:b0:560:4203:6a98
 with SMTP id d75a77b69052e-5608f463206mr445896311cf.27.1798643728828; Wed, 30
 Dec 2026 07:15:28 -0800 (PST)
Date: Wed, 30 Dec 2026 10:15:27 -0500
In-Reply-To: <willemb.12c73285202@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261227.bug105.2ce961a6b6ae77d4@jaeyeong.cc> <willemb.12c73285202@google.com>
Message-ID: <willemb.37cdeefb99060@google.com>
Subject: Re: [PATCH net] net: linkwatch: look up the lower device in its own netns
From: Willem de Bruijn <willemb@google.com>
To: Willem de Bruijn <willemb@google.com>, Jaeyeong Lee <lee@jaeyeong.cc>, netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Content-Type: text/plain; charset="utf-8"

Willem de Bruijn wrote:
> Jaeyeong Lee wrote:
> > default_operstate() follows dev_get_iflink() to find out whether the
> > lower device is the reason why an upper device has no carrier. The
> > returned ifindex belongs to the netns the lower device lives in, but it
> > is looked up in the netns of the upper device.
> > 
> > When the two devices are in different namespaces, the lookup finds
> > either nothing or an unrelated device that happens to have the same
> > ifindex, and the carrier of that unrelated device decides whether
> > "down" or "lowerlayerdown" is reported.
> > 
> > The check for iflink == dev->ifindex has the same problem. It is meant
> > to catch devices without a lower device, but ifindexes are only unique
> > within a netns, so it also matches a lower device in another netns that
> > has the same number.
> > 
> > With a veth pair whose peer was moved to another netns and then brought
> > down, /sys/class/net/<dev>/operstate shows:
> > 
> >   peer location, state of the unrelated device     before  after
> >   same netns                                       LLD     LLD
> >   other netns, no device with the peer's ifindex   down    LLD
> >   other netns, unrelated device has no carrier     LLD     LLD
> >   other netns, unrelated device has carrier        down    LLD
> >   other netns, peer has the same ifindex as dev    down    LLD
> > 
> >   (LLD = lowerlayerdown; unrelated device = local device that has the
> >    same ifindex as the peer)
> > 
> > Use the link netns provided by rtnl_link_ops->get_link_net() for the
> > lookup, and treat an equal ifindex as "no lower device" only if both
> > namespaces are the same.
> > 
> > This issue was found with static analysis.
> > 
> > Fixes: 8c55facecd7a ("net: linkwatch: only report IF_OPER_LOWERLAYERDOWN if iflink is actually down")
> > Link: https://lore.kernel.org/netdev/879af1e3232451feee4a306c1e757bef188b0ee4.1600770261.git.sd@queasysnail.net/
> 
> This commit misses your Signed-off-by

As a matter of fact, this is true for four more of your patches.

Especially if new, rate limit your patches to avoid making such errors
at scale.

> pw-bot: cr

