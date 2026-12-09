Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796776428;
	b=GExU19VjqWEewfUpESpusN5wu3z1PFumWt1uYxmjcxkh1G0G4OwKbNTRMt6wnc7s4pOy
	 bitFrJtcMT/NZZDvHdIdrlkM9SR7c2sK+EpclEe50u2Q3Akmm/rYuutcNZ57clT5jB5+K
	 zUbu5oaRBrUKzzcF6bhwufAsFcKWDG5lyoFn+Pem4UYb+U6dg7pLLxtRWmnb2j4OnnZv4
	 RNBzxlvVAxYTrK0p74pv6ekOonkdWcMOH9Sz8PLe6FZofd2c164K8qco/E06b8izWxKjN
	 7qmHKyH4CDkxSc+oRBazvPrHFCjy7yNvtUh8Ye9QoadDWbOihOziCu9hDxRVPKdRppA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796776428;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ePqGqYkMxXs8emC1RM3wmDizFKQs0XS73n2XACTtPlE=;
	b=DZcxVOQPommkl614ko9JGJEWxH0/GBweuVtJTpOUYk9dOprlub+CU6hcpRq+46Jf4DUZ
	 qPp4idQMZ8Lw35Et0C2lyRFqR7pgUwAw7psgjLg4pf2UQjtlgvhZXwy0n0M9Bg+Z5bLdY
	 hxYohAaGVsSBCg2Z7zp5oTNhDVz9Dr1GB1L7dpqVMNLZB2WY8gll+ycN5A15l87v/gxMa
	 fOMixRNqjjndOiv2jYG+gMXu1G3azbWostbVFbzFPU1VCJeu6H27osb72mnga134XHGHR
	 kFD3piyLN7M524QKp5TQOyYJR7iC82nP9UPQN/qXJNR5z3MHNdmAIeFGxRn95NlnCbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=I2Y5qPAi;
	arc=none smtp.remote-ip=95.215.58.154
Received: from mta1.migadu.com (out-154.mta1.migadu.com [95.215.58.154])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAA57606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 00:33:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAA57606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=I2Y5qPAi
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ndPWG5qt1t2o+qEmApnyFf2p0v5T72492VlwfnP3mGE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796776424; v=1; x=1797381224;
 b=I2Y5qPAijHV0035tc9wRbevFw7fwrWcULnT35PNhWxe2t0L9ET/Uz95NL0H04LLPwM7oeB6r
 IYdmDMQiblJrrPjDna9zOpPMugxiP1Mk4NE6p74UNbZ4acjqyCCNNvvkpPNYDNO4UKcc8YOshyL
 /6PjOH47gIRvJNj005j3Div0=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 3ebeab01adaf274d;
	Wed, 09 Dec 2026 00:33:44 +0000
X-Mizu-Trace-ID: 3ebeab01adaf274d
X-Migadu-Flow: FLOW_OUT
Date: Wed, 9 Dec 2026 08:33:26 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Andrea Mayer <andrea.mayer@uniroma2.it>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>,
	Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Alexander Aring <alex.aring@gmail.com>,
	Hui Peng <benquike@gmail.com>, Dickson Wu <dickson.wu@certik.com>,
	Sashiko <sashiko-bot@kernel.org>,
	Stefano Salsano <stefano.salsano@uniroma2.it>,
	Andrea Mayer <andrea@common-net.org>
Subject: Re: [PATCH net v2 2/2] ipv6: rpl: unclone the skb before modifying
 the packet
Message-ID: <axih1p7g1Ln54m1V@fedora>
References: <20261206184514.38-1-andrea.mayer@uniroma2.it>
 <20261206184514.38-3-andrea.mayer@uniroma2.it>
 <axebsGU__VpjpxLY@fedora>
 <20261208213955.ad269a6a6ef67597b6a3f2cb@uniroma2.it>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208213955.ad269a6a6ef67597b6a3f2cb@uniroma2.it>

Hi Andrea,
On Tue, Dec 08, 2026 at 09:39:55PM +0100, Andrea Mayer wrote:
> On Tue, 8 Dec 2026 13:54:56 +0800
> Hangbin Liu <hangbin.liu@linux.dev> wrote:
> 
> > [snip]
> >
> > > Fix this by replacing the existing pskb_expand_head() with skb_cow(),
> > > which also unclones a cloned skb, and still makes room for the new
> > > header. After patch "ipv6: rpl: fix skb->csum updates in
> > > ipv6_rpl_srh_rcv()", Segments Left and the destination address are
> > > written into the packet after this call. On failure, the packet is
> > > dropped with SKB_DROP_REASON_NOMEM.
> >
> > Would you please help explain why the "Segments Left and the destination
> > address are written into the packet after this call"? Cause the code
> > is upper the skb_cow(). Do you mean the change is after looped_back?
> >
> > [snip]
> 
> Hi Hangbin,
> thanks for looking at the series.
> 
> The lines above skb_cow() that update Segments Left and the destination
> address do not write into the packet. They write into the copies of the
> SRH in buf (ohdr and chdr) and into addr (local variable):
> 
> ipv6_rpl_srh_rcv
>   [...]
>   +-> looped_back:
>   |     [...]
>   |     buf = kcalloc(...)           allocates buf, outside the packet
>   |     [...]
>   |     ohdr = (...)buf              points into buf
>   |     ipv6_rpl_srh_decompress      writes ohdr
>   |     ohdr->segments_left--        writes ohdr
>   |     [...]
>   |     chdr = (...)(buf + ...)      points into buf
>   |     [...]
>   |     addr = ohdr->rpl_segaddr[i]  writes addr
>   |     ohdr->rpl_segaddr[i] = ...   writes ohdr
>   |     ipv6_rpl_srh_compress        writes chdr, from ohdr
>   |     [...]
>   |     skb_cow                      unclones a cloned skb
>   |     --------------------------------------------------------------
>   |     [...]
>   |     memcpy(..., chdr, ...)       writes the packet
>   |     ipv6_hdr(skb)->daddr = addr  writes the packet
>   |     [...]
>   |     if (... IFF_LOOPBACK) {
>   |             [...]
>   +------------ goto looped_back
> 
> This does not depend on looped_back. On every pass, Segments Left and
> the destination address are not written into the packet before
> skb_cow().

Thanks for the chart. Now I get the order and what you mean.
Before the patch, the Segments Left and the destination address
are written into skb directly. Now we write the Segments Left in
the ohdr (allocates buf), and set the destination address
after skb_postpull_rcsum()/skb_cow().

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
