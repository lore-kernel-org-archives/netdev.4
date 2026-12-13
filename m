Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.159.188.251
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797170638;
	b=bCs/kFgKLj3u8boUt9R55E3RMxyU/Tj5Rzxa4KdODXYKuJg9gQsV1qPrD35+Ji5qzSzH
	 hjupz8DQgF3Y/WPBNojg1rF0Do1ChhpZxFpYTMRm9YacSnKknHQkxK4xM4lpVSgQYLbhU
	 CiJa+rG0Xrg5mRlhlydwuBNay6A/cCIWcSUoAnEp7ADTsD/5TSrVEWUVieQK1ya9MVIKm
	 T2vbvvhhmi0SftA7lK1lqIhcioKvEL4TSaiW8EeBUpX8zrW162dRHxmWkjo4wBMSg8DHl
	 SkgBGC9BUChLhZmh/GsnFSR+CFgNEPRpUT7w0HDcJUsOvJwRJb34z2Cycn+U4ieOUWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797170638;
	h=DMARC-Filter:DKIM-Signature:Received:MIME-Version:Date:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Message-ID:X-Sender:
	 Content-Type:Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender:X-Source:X-Source-Args:X-Source-Dir;
	bh=Bx7z4+bozuWY9y+1W//05qq/2flMMdJU4RFnvOjgFmI=;
	b=a3/V4JQkdYSFLn9SONiAYTjuQRu/R6IH0kAoxiywM+asfVq+kbuy9VT+hw/j6PPInwQI
	 hN9GBNVWcbmYzy51jFyFYYFnuU8jWgPXOi92CkrJykPvHO4SgsAN+MhhrpwbJ9QK0xs2m
	 BZq1ClmMmxil/I576x8tD3pt91kHm167t8ViNEduwe9ZZ+CMCOGbW20xqHjm009uJtHcF
	 WOlClNPd+9l7frZI0GRZfU3G9w3i3AfEHsC2aKWJc4XaUOkE5IkdLbjOIVmtB4vBU036Y
	 SWI6/sJF7/AMU6htDXo15oGbnCkHu/V+eHt/5iOhq7Gp1NsH57MHcS2Svt2hPJxUI/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.cyber.gouv.fr;
	spf=pass smtp.mailfrom=oss.cyber.gouv.fr;
	dkim=pass header.d=oss.cyber.gouv.fr header.i=@oss.cyber.gouv.fr header.a=rsa-sha256 header.s=default header.b=XeKQPnWq;
	arc=none smtp.remote-ip=51.159.188.251
Received: from oss.cyber.gouv.fr (oss.cyber.gouv.fr [51.159.188.251])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5985606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 14:03:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5985606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.cyber.gouv.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.cyber.gouv.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oss.cyber.gouv.fr header.i=@oss.cyber.gouv.fr header.a=rsa-sha256 header.s=default header.b=XeKQPnWq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=oss.cyber.gouv.fr; s=default; h=Content-Transfer-Encoding:Content-Type:
	Message-ID:References:In-Reply-To:Subject:Cc:To:From:Date:MIME-Version:
	Reply-To:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID;
	bh=Bx7z4+bozuWY9y+1W//05qq/2flMMdJU4RFnvOjgFmI=; b=XeKQPnWq8dZklHvdfDjYRB20UB
	WN1Hr3FsAWXMBvkyY2k3fLDYjwND7Tl8NQxJPAAQ3pYAGtfH/vLl8icHf7yzfZM76kAJGDWWsvvUh
	krwyCoiENG9u1/DS0Q7fCovO3dPwjjStGVNsH9Dpk6T0IV56Ab7XfKBTtKT2z+vScSOKxMx8oOUid
	I6hBZxGqxv4rkDkjGide1Q1/Y8WttaaOceBl4coOBtlZPMeXAzA4ApX2ciOI/ni9zDJ5q+4VULRRT
	r4DVRm2E4VWMrNpsk+YMjUdpBxCjWFdM/6xypty546L3ZN1dNuLaJlhDykvU55E0ly3uc0PeGPuaK
	f/NjsLZg==;
Received: from [::1] (port=43958 helo=pf-012.whm.fr-par.scw.cloud)
	by pf-012.whm.fr-par.scw.cloud with esmtpa (Exim 4.100.3)
	(envelope-from <jeremy.jean@oss.cyber.gouv.fr>)
	id 1xckBA-00000002Ypg-0aOX;
	Sun, 13 Dec 2026 15:03:56 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 15:03:55 +0100
From: =?UTF-8?Q?J=C3=A9r=C3=A9my_Jean?= <jeremy.jean@oss.cyber.gouv.fr>
To: netdev-bot+sinfo@kernel.org
Cc: Jon Maloy <jmaloy@redhat.com>, Tung Quang Nguyen
 <tung.quang.nguyen@est.tech>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman
 <horms@kernel.org>, netdev@vger.kernel.org,
 tipc-discussion@lists.sourceforge.net, stable@kernel.org
Subject: Re: [PATCH net] tipc: bind decrypted per-node packets to sender
 identity
In-Reply-To: <179717056140.3294.8593023704166031452@kernel.org>
References: <20261213135409.3851810-2-Jeremy.Jean@oss.cyber.gouv.fr>
 <179717056140.3294.8593023704166031452@kernel.org>
User-Agent: Roundcube Webmail/1.7.7
Message-ID: <05ccd934ce6e9c9703dd35d74cece749@oss.cyber.gouv.fr>
X-Sender: jeremy.jean@oss.cyber.gouv.fr
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - pf-012.whm.fr-par.scw.cloud
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - oss.cyber.gouv.fr
X-Get-Message-Sender-Via: pf-012.whm.fr-par.scw.cloud: authenticated_id: jeremy.jean@oss.cyber.gouv.fr
X-Authenticated-Sender: pf-012.whm.fr-par.scw.cloud: jeremy.jean@oss.cyber.gouv.fr
X-Source: 
X-Source-Args: 
X-Source-Dir: 

On 2026-12-13 15:02, netdev-bot+sinfo@kernel.org wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
> 
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel 
> messages.
> 
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
> 
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.

* Discovered using code inspection assisted by AI.
* Triggered with a reproducer.
