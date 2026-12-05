Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796435352;
	b=RB04Nt+/a4VznB84rNjkbdx0C0sFQAqVG0mMQxVzTcro48ssgGoj33fe6w++2uFbjJXN
	 1EisDpyP0z05V4VLlGgK5BjGUqTY9OHAl9vBY70pkYwWYWz4aYcUczHTCQ6k0Vop2rX6k
	 2Elz/l3jbiMGdQ94KaWMkvp65xXdBFNilWI+/3HZXuw/mdLJ5JPolbuIf3W9PnNOHgwup
	 bUhLU351SgERbsr0LRDSJyxDYLJ1OELbCqUc1X8wmVQHWx/Oimkn45EwruXaC51+GDf4s
	 zUd6F5Lg1aPuexoZxsSvXjSSoBdL65cxuE4qxrj2M3wm34ckLU3hGp9+lOCfzeMqpkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796435352;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:Date:
	 X-Works-Smtp-Source:Received:From:To:Cc:Subject:In-Reply-To:
	 References:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=NXuezV55Q/W/Ke7+mkQI9NgkApKScG1N77rGgol0n4k=;
	b=rvWaItJ3NwcDts/jE++MdvVw5ffgIviyUveLzGuRw+ejbN4H1Nr5ZDwNgcj60n4eB5mb
	 tNC6lq+Z0UgJnfoSmHNHKoHedb/HaeIgiw0cap8wl37T/D/FIadIs9pNJ2FSDxVYX3Pk0
	 WoGehIzC2SyEhjCVmXGs9CNAxKHNckixrwl0yScdCqA/1cx16oVZDX1EHcE8STVI/EqsB
	 m3qGI0x8SngDN7fRbXBhUik1H2m+OijSnnjrFGasrWGVlXqpQ1o0jjHYjQ1zY0mNTlp2U
	 Dq2yE4wDtfZIVDL6mYNYqH6GmSGEMW6y4c4y/wp58LJjIUHzl7vqKSxj6wdadsvKnYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=QorEZF3C;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=Mnshk+x1;
	arc=none smtp.remote-ip=125.209.209.46
Received: from cvsmtppost102.wmail.worksmobile.com (cvsmtppost102.wmail.worksmobile.com [125.209.209.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5110B606A32C
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 01:49:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5110B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=QorEZF3C;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=Mnshk+x1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796435349;
	bh=A4oKNvJxmDx28NK4Q8ZiHUhA0duoYX1OagRSXFHaPc8=;
	h=Date:From:To:Subject:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=QorEZF3Cbfg3jZmt/UKMf32mt0zYw5DMp0SDRMZj1Sxzs9wzCdqCod5aRSQuZUxX+
	 +7SVNGTZaUKZh79PvwCHRvMDTdBB1hjsd5TLD7FzzNjPXhFwDW4cCcB81gp3FvHods
	 9sb3a7tiW/Vy3nfqgm3Q1H9zCgEC7diarmn1lWF1GDPiFXaE18wdVv9h97tFtJQaGY
	 snWbqp3tl/qjXPwVnGY6o4tH2xDRoGzLgq/nZ3hNlBn3uQkJqysBMLSjjhgnAUNE2j
	 A4L8V3T60b+rW5rgFEdHa0PNyr0TcYMfGNtwa5ccvErVhk6EdQATsvIKLRAYNMXrcZ
	 aExWgzpB5uJNA==
Received: from kr1-hmac-real-4 ([10.174.201.129])
  by cvsmtppost102.wmail.worksmobile.com with ESMTP id 81En5HHDRuyVUXbqTLB8Og
  for <netdev@vger.kernel.org>;
  Sat, 05 Dec 2026 01:49:09 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796435349; bh=A4oKNvJxmDx28NK4Q8ZiHUhA0duoYX1OagRSXFHaPc8=;
	h=Date:From:To:Subject:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=Mnshk+x1CyrAj6ZS+QdReFiD1CqE6BFfjnFtCdBK4fIC1ra7oX3724EMkTutkvDUP
	 3xqmrYnXIodqizCs3wViR7V883YPX12Y6kprLqpHTTgPYULxQ9InT3tQNpClw24B4O
	 hed2P8W6lacsEElKsTcOVmBGOlU3QFbE1Mo0okxP1HmfUIsip2j1J9W4uoC/XWpe+H
	 tmqIm0GU4ppFjrqLmJKcdT4Bb5VA4U+E5bL6xwpl+5ESGqA1yn4mOdzmeMZP9kQEAs
	 5LweiY69wqGQictARiThH8If9fLdtVzJ9sCOu5AXuOLKruh5vzO2nPdJMvCL7FyVJs
	 u91JWwwPr2Kfg==
X-Session-ID: vCKmL3sPQSmSit2KR6bYeg
X-Works-Send-Opt: wdbXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAuqjAuraAvqKAU/FokYjHmm
Date: Sat, 05 Dec 2026 10:49:08 +0900
X-Works-Smtp-Source: sdYmFAMlFqJZ+Hm/FAvZ+6E=
Received: from [172.21.0.2] ([115.145.173.180])
  by cvnsmtp101.wmail.worksmobile.com with ESMTP id vCKmL3sPQSmSit2KR6bYeg
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sat, 05 Dec 2026 01:49:08 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Ilya Maximets <i.maximets@ovn.org>
Cc: Aaron Conole <aconole@redhat.com>, Eelco Chaudron <echaudro@redhat.com>,
 David S. Miller <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>,
 Yi-Hung Wei <yihung.wei@gmail.com>, Pravin B Shelar <pshelar@ovn.org>,
 netdev@vger.kernel.org, dev@openvswitch.org
Subject: Re: [PATCH net] net: openvswitch: read the ct timeout policy with
 rcu_access_pointer()
In-Reply-To: <99874719-ad1d-4303-adac-274581b6ae78@ovn.org>
References: <179607207065.562302.3053229720477342352@skku.edu>
 <99874719-ad1d-4303-adac-274581b6ae78@ovn.org>
Message-ID: <179643157796.1720717.14959718985263131270@skku.edu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, Dec 04, 2026 at 11:47:43PM +0100, Ilya Maximets wrote:
> This doesn't cause any real issues, so may as well go through net-next.
>
> If we're changing this, we should also probbaly change the other place
> in skb_nfct_cached().  It is inside the RCU read section, but it's better
> to be consistent.  I'd suggest to also add a comment to the nf_ct_timeout
> in the structure that this pointer should not be dereferenced.

I will target net-next in v2, use rcu_access_pointer() for the comparison in
skb_nfct_cached() as well, and document that the stored timeout pointer is an
identity token and must not be dereferenced.

pw-bot: cr
