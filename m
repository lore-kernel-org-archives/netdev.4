Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823389;
	b=TR2cQ0eergtADp+u+aWMgG0Cgdu4pgIyNAj7bTA0q/uwF7PT/YmAuzUmCqt0SEfOv74a
	 aNxTa6Nty9HQFh+/LjAkpytKhLJtbpF4kh5t4Za0yTsBGFMSuHy7lDsRof33N2neTtAOP
	 FPXcTTSsT4D8VFhm8hJzFB3ImxNpujjmqaPiuv+yMyroT/Y7Er3WLoCfWsmYjDNIl9k4P
	 0SDz1EpCllm2+0TcrwKgtKSg4DvFdmSyi2X+EEY5AA63QYakIyXCBHzCDif8uGrf+9iNZ
	 mXDEhCudJg7YyOyoTYdHr6Z7yfcTzZnDvxW3GsNxy2boTxM3NSF3+KLvWCkOA7iDrlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823389;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Spam-Status:X-Spam-Checker-Version;
	bh=s1I6igiL7uw9qYviW+aSOXSCB3PxkRlj45Sgcwt0ydQ=;
	b=m7xljfpX9Zpx9Mgcn/7hZiGxUiZiD+7ijdDmNRFZTb7vQlGBE9O/b2KPW9VAiGlX3cDE
	 iJm/HDemBlNeHAEBLm7HMeLWzyp1O+Dh9ikiSXdIfyknNL5WkIcFd/TSAVALRwnUFZhVn
	 1ophH6BUjrYoTQVpyKwqIw6COQytiVnAM/k7Y/C1CZR3zZVHLBqgfkVG+4esD65UuCD2V
	 xxwRAyUQj2lJkaOmv6bi8yITjnxfqPt/ZpPi1UvigkaGJlRTyfKbFzvKvwuj5hr2rt+S+
	 39GHr28ex7rVtPpq/ukTXJJcbivpjDSGMzmATE6zjwerS7SEdqFS8342012WB9goWQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=pL6oPOh3;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 2EC30606A32D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 13:36:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EC30606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=pL6oPOh3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1796823385;
	bh=s1I6igiL7uw9qYviW+aSOXSCB3PxkRlj45Sgcwt0ydQ=;
	h=Date:From:To:Subject:References:In-Reply-To:From;
	b=pL6oPOh3uRBYivjiRm2X/7Ajn3QNLsLtTKx/5ADXV1cEYmhoAl1LBBIJn6q1jFthi
	 Rr7/+PXGweGJRDVEkme0+3Fpvk6QGrcSgZaukMtOlRM5obyCVgldyD6uXocKrHKB8m
	 woHQhj0G3vN556XuxNc8rvauOALAyBKLgMOpjTJyqY5kKM3yXJ9WPBlDWuWvt/pS2j
	 Q/2x8fgUK6ESn0FGsZbuMdxJN1XFMl14R1KEJSEyT2SBhyeiviTRdFluCvrVK1Aw7o
	 eVTk0LXYKrtIZibdMmKAHyHbnHQR2xg69PsVKfl00oFYkbMSRS9z6v6IBdRldChAW4
	 0eM5Iiq4qkYlA==
Received: from netfilter.org (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with UTF8SMTPSA id 533F86005A;
	Wed,  9 Dec 2026 14:36:25 +0100 (CET)
Date: Wed, 9 Dec 2026 14:36:23 +0100
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: davem@davemloft.net, netdev@vger.kernel.org, kuba@kernel.org,
	pabeni@redhat.com, edumazet@kernel.org, horms@kernel.org,
	fw@strlen.de, ja@ssi.bg
Subject: Re: [PATCH net 0/3] Netfilter fixes for net
Message-ID: <axlZV7GtV508M5g2@chamomile>
References: <20261208204759.2493808-1-pablo@netfilter.org>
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
Content-Disposition: inline
In-Reply-To: <20261208204759.2493808-1-pablo@netfilter.org>

offlist.

-o-

Hi,

I'm aware it's busy times.

It would be great if this can get into -rc7, this batch contains two
security fixes for IPv6 defrag reassembly.

Thanks!

On Tue, Dec 08, 2026 at 09:47:56PM +0100, Pablo Neira Ayuso wrote:
> Hi,
> 
> The following patchset contains Netfilter fixes for net, one patch for
> nfnetlink_queue and two patches for IPv6 defrag for conntrack:
> 
> 1) Drain nfnetlink_queue cleanup work on netns exit otherwise UaF is
>    possible. From Junyoung Jang.
> 
> 2) Implement IPv6 extension header limits, ie. IP6_MAX_EXT_HDRS_CNT,
>    in IPv6 conntrack defrag, this prevents packets with long chains
>    of IPv6 extensions leading to CPU exhaustion.
> 
> 3) Do not set transport header to the fragment header when collecting
>    IPv6 fragments from the conntrack defrag infrastructure. Otherwise,
>    local stack misidentifies the transport layer when extension headers
>    precede it. Skip any transport header update during fragment
>    processing and adjust it reassembly.
> 
> Please, pull these changes from:
> 
>   git://git.kernel.org/pub/scm/linux/kernel/git/netfilter/nf.git nf-26-12-08
> 
> Thanks.
> 
> ----------------------------------------------------------------
> 
> The following changes since commit 6902a2bb708c4075d3de6ec18ab6a5864c4c1aa2:
> 
>   net/mlx5: Fix RoCE steering use-after-free on eswitch mode change (2026-12-05 23:46:52 -0500)
> 
> are available in the Git repository at:
> 
>   git://git.kernel.org/pub/scm/linux/kernel/git/netfilter/nf.git nf-26-12-08
> 
> for you to fetch changes up to e048a66805d89abb1694a6cdb3353a0ec2322792:
> 
>   netfilter: nf_conntrack_reasm: do not set transport header to fragment header (2026-12-08 21:32:56 +0100)
> 
> ----------------------------------------------------------------
> netfilter pull request 26-12-08
> 
> ----------------------------------------------------------------
> Junyoung Jang (1):
>       netfilter: nfnetlink_queue: drain cleanup work on netns exit
> 
> Pablo Neira Ayuso (2):
>       netfilter: nf_conntrack_reasm: Implement limits on extension header parsing
>       netfilter: nf_conntrack_reasm: do not set transport header to fragment header
> 
>  net/ipv6/netfilter/nf_conntrack_reasm.c | 28 +++++++++++++++++-----------
>  net/netfilter/nfnetlink_queue.c         |  8 ++++++++
>  2 files changed, 25 insertions(+), 11 deletions(-)
> 
