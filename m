Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795972122;
	b=SSKMz6wedrKo9dnrQxHXaKfbYY/EP84lMvpmEl3Gnu0Bsku4nQvXOgPXLgIK1NbH/jLR
	 SfsPh4oWrFdfHhMzIA2wJY+jamyahW8IWP0JYnrgf6jbio3pb+yC4h/4TRaxXFw20qaAf
	 GLLO8TDLX83+oBqqzGdRhUHdZsjAXQgFv4s8fwHnbzSe/PyarVDRTG5af3sCepAtgcDG4
	 3AmoBKWkFcOhQgXKGoisxjDa0xyQmiZxSJsqtebG3anbBv+QHXk7UJ79v6rWzJoafHoCp
	 PCFXW6tfWoH5r4inQGtJrOyOwA+QYkgkWNDxBuBdlZ+85NYLpBK1IfA2o1Exnt4DRNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795972122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=p6B8qMnc9/9Pi4KKGkKp0alNPDpy7Zj7RXTVbxfMtvg=;
	b=YXBASEkXL6ldcBYoafjrETCqiqznKHCtndK3sZUQsiILCYOfXu2IZa5EkMviWLsWhbtI
	 8igz55od3UShdliHd3QywLABUGDeJTuqe7Vh4U1tB7/8+T/Sh2B/vez+gSnL60znXP/pt
	 eex92sZlEfYOSrXvGsqQ5Xa82frTKnueZEB6HAjkD8qNz3gJzCXDyo0qwBD1shkGAkYb3
	 DgiW2QHpbXV6A1rdqQ9FjQOs67WHqMkAchnZy8JzFX81KURzVqwAKPmoGGGQar1d4ua1B
	 dRoUJWFi8cOG2BNuF7Qr8f0vzMjFZB/7ZVXD36eVAt+J7pQ9ehzNCstV5GwnUfVWMUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hAAr96iu;
	arc=none smtp.remote-ip=209.85.219.71
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5775606A31C
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 17:08:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5775606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hAAr96iu
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-91b937ecbb4so154095906d6.2
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 09:08:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795972121; x=1796576921; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p6B8qMnc9/9Pi4KKGkKp0alNPDpy7Zj7RXTVbxfMtvg=;
        b=hAAr96iuNyV/aM/x2HjKrzJIPP6M35ykR6DL0hgyHfwzQTGc07a9YxF9Ecye1DuliG
         hCrdUtP33llwi31fzYvJVV3prubVmlDCmfDwhG1EVUp0X11o5ITFHjoMruktnd5qmfmm
         US4QANQ9xeTEIF6n1ztKnhHgN1U7NKJIHnZO1705lznvhcvDLozdHay2orqdYf4nSUAt
         0KT4U9YCu+FbOudNOJf2dtwk7kEMX/UHfjbE9cgRWVZuOgZxtNCYsuK4bPZOK1HOlS/H
         5NOwEZg/RKVsyYCLpBiIUt+A8nVM69I74xoBtRLCXMMPmuebtNag2RXdkJeuhtL5+tSJ
         HTsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795972121; x=1796576921;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p6B8qMnc9/9Pi4KKGkKp0alNPDpy7Zj7RXTVbxfMtvg=;
        b=vcwF5WH43Wr1olNbQlBpAHuk86KP+ODZIoypLKazYz0nyC8LKUk46kUSrMbejulv0M
         5Cx/D3YU13br2Sa3hMIhamieHcVpsnnpzBqfEpekYc0hsPHfPnECNfRNDa9nH3eiVrH1
         muTYS+kFLtXFb472b+jflIMbNcSilCr0SezEjk1Ni9wQx+Z/mueOD/mCOVYjHVsvN0Op
         OVM+6Wrzs4kT0R33QTG7nUD70GBY7vo3L+2FMiz2kQ95mMshtg11A3BsLqrmRZT25Tz2
         rW7kvvIqaLxRUpoxFdCHkWtMyj/eXoJFzkLo4kdUff+EXzBD25ZeFlYHJ0HDSnKQapsR
         A6ig==
X-Forwarded-Encrypted: i=1; AL+hErFfXW2gnuiONuaYzW/ZE0IadKOmdbArHOiaH32o1Q7lvuQbrhUwe4uCtf5Q8njY+Ga24iZqSrM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9MyQExTg9bYuenmkAJ3NCVDpCGD0dbp176DM19z7wMlhv5AS4z
	uw2/LN5UyOF+S5ZG5z08FO+sVXuSl5o20JEpSxU6NQapv/fFQhPUXWLBKyfPxdRy/r6psVLw9bo
	9oLH3gWHFiw==
X-Received: from qvnu13.prod.google.com ([2002:a0c:f88d:0:b0:921:1046:1576])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:ad4:5aa3:0:b0:921:3320:11d3
 with SMTP id 6a1803df08f44-92134ab82a4mr572739776d6.14.1795972120320; Sun, 29
 Nov 2026 09:08:40 -0800 (PST)
Date: Sun, 29 Nov 2026 12:08:39 -0500
In-Reply-To: <DN09UU4NHKLV.29WR92GGDPBP5@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <CORE-J9UK.v1.r0.20261120103344@mojatatu.com> <CORE-J9UK.v1.r0.20261120103344-1@mojatatu.com>
 <DN09UU4NHKLV.29WR92GGDPBP5@gmail.com>
Message-ID: <willemb.22774a928906@google.com>
Subject: Re: [PATCH net-next 1/1] net: neighbour: skip the stale dst lookup
 for a redirected skb
From: willemb@google.com
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, Jamal Hadi Salim <jhs@mojatatu.com>, 
	netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	bpf@vger.kernel.org, Jiri Pirko <jiri@resnulli.us>, 
	Victor Nogueira <victor@mojatatu.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes

Alexei Starovoitov wrote:
> On Fri, Nov 20, 2026 at 07:42 AM Jamal Hadi Salim <jhs@mojatatu.com>  
> wrote:
> > Skip the lookup when skb->dev is already neigh->dev; the parking  
> neighbour
> > is the top-level one in that case and can reinject the packet itself. A
> > dst that is a route via another device, which is the sch_teql shape,  
> still
> > takes the lookup.

> It doesn't. The check never reads dst->dev:

> 	if (dst && skb->dev != neigh->dev &&


Please resend with this revised.

Also, typo in the reproducer: `10.10.0.2` should be `10.1.0.2`.

Please do include a Fixes tag even if sending to net-next.

No need for a series/cover-letter for a single line patch, and please
do make explicit that this patch can be merged immediately, is not
subject to the other patches that the cover letter refers to.

--

pw-bot: cr


