Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643928;
	b=c05fjcHBL2FymcSvwjyUp266LNSmbQ2P2VocA7aK0CNfoY3CydG7HaVgwagOTOApRdcf
	 qwhsXVK8lfQRuxI3q9EEvl5031NP2ou4RymNd47QQEbi2ySBv3CU4u14c+/mYRdBnn8Gk
	 /V+ELIR2PDr/jxTOR8Wt+q2i/3XhC2Fy/EwQ/bw+/LNtGDIrk0Iz3cm2Y4kK1DnWRWvqP
	 ywduL8Bd28YW8msSmzdnjzBCHRaeT0QVGO7CqYxO7otq0Wo+C1eRnn6cwrX0ACicQMIx6
	 /tGhJWQ9LnJMUS4liN1ZMm8M/g56e4lfZ8pextNu84PpTZfU9nZ9k1XfQKsqhCjAkTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=5XXCFgzLtIV1TfP4xK8u4ylHoSf27XscG80RjmhvuWw=;
	b=uG59N34RjxcwC9+ncyFWY3N2O2VtIdHQK7tgelNQh3yzr1tNZXLyMytebyWwuB8+/qgM
	 ZT9jhWKUqSl+mhAPLDuwAeBB9oCH0JyrTvQzw4fAjcUf55H/HqgNEk5ZAI6MWPqJ1RCVb
	 ifeFywi0l5WMpHwAO5xz/ZcSijlC/qyofEB2noCF/OGvmDNyJkL1AfoW8QuygIxn+qmQd
	 8IF03bD/BgY+B7H2dilKEeviggkxMAN4OUmzTKuDiHBZ7E3lWOYXMmxgNpaXgHcXRQ7tw
	 8G2fGrE1rsPhXhMCyrkCqELN4X+yR7Z5LXMgA7EjSiMAGRkuqykTy2/YVw/IHPl8low==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="WB2tz/IP";
	arc=none smtp.remote-ip=209.85.219.69
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BAA3606A687
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 15:18:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BAA3606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WB2tz/IP
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-926a66fa4c0so3402946d6.1
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 07:18:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798643927; x=1799248727; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5XXCFgzLtIV1TfP4xK8u4ylHoSf27XscG80RjmhvuWw=;
        b=WB2tz/IPuylTc2EfBeOwKEkHSdt+x67IQpNsL1x6JFUDFYLGuynXufXCMWvNBW7PSv
         BwcKD5hvxEIZLmy1hkWvPRbhHNYIG9fFBkUbBEqQYPDgmW1g9HYsWFvorfAiMQWWWiVa
         2eo66z/J4al8pcJCfuZwl4OWs3GgBOV4xeDq7FVGOMPjfNy2EVfz99MzxDU5U2GNF/9k
         Yh6UD0nvAS9dq2P8sKiruMDTffdFgi8QtPjgen9ouit3SDVdVibXhUfAnFb6ykIKV/Xk
         Dwt1Von/XrlddTmWxRiWvi7FI3oBF4Q9jayBBLfllT1c5X7lzEIEgfmttz9YRimq57Cn
         Sqfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798643927; x=1799248727;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5XXCFgzLtIV1TfP4xK8u4ylHoSf27XscG80RjmhvuWw=;
        b=VC1cDzTLBzL/rgQFytYcbofvKXYp/9jz1YoQn1RjPTXkkr2xM8man1zbpppgALitiO
         f52QSMa9AG2iflLgc/XALAqyzW2DfOFdjsEEkgEzeBEqIRlUpaN2o4dcqyN75YSdXSKv
         BIwrMusRTidxeC7MuyJlXELLmsOUlt+0PhuTbDdto5Pa5e2czLXufAtaXfGoiQDeCLYB
         dUO954krVEqZt0Bewp9GGezri4xUqFEv5r7VgsIEkiTEIjwGq2cQ4CeJxdd4pP/aqAGH
         AbIssTKiwPchfhs0cReQrTY+D6//xN54zc2fBu/urVYvE6UPMUQakVqbuBPScEmzCkRX
         t5qg==
X-Forwarded-Encrypted: i=1; AL+hErGCxhWyLu5i8+fiuvaeQlD8OFJLpdXYDmlqln4rRzm1hXAmcEReq50pV4g3aJZfvZl8ErEA0p8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMec2qA/uDw/OvGSU98gBB+drZt4mN5JMvIBZijIHbK0UhlGG/
	a9mVZUAG5KlX52HzEyPs0xRtjk9vRJwcLE4c7R9Qnd3Z1vDkDnLsjuDcVorUlH9srPpPsvP30no
	cUqUPpYUpUA==
X-Received: from qvbef3.prod.google.com ([2002:a05:6214:a63:b0:926:8556:b075])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:5094:b0:926:4fcf:5904
 with SMTP id 6a1803df08f44-9264fcf5bb7mr394325796d6.5.1798643926890; Wed, 30
 Dec 2026 07:18:46 -0800 (PST)
Date: Wed, 30 Dec 2026 10:18:46 -0500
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
Message-ID: <willemb.100f2e67771df@google.com>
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

The same is true of four more of your patches.

Especially if new, rate limit your submissions to avoid making such
mistakes at scale.

I'll mark them all CR.
 
> pw-bot: cr


