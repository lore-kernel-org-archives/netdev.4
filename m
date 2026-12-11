Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.96.220.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796972003;
	b=SZRqea1DWLj0Ek2XSzV7PcqKMkV9i2Go3fblmhWnVOL3Mdz7FKdjMAolZ9Sq0XmKtxAa
	 w2Zcks6D8HfaYDaEolGPzhfQ457esbMrqFQW3mmnZlzhmlM5hgdDKG9aWUcVtlz0JkKhs
	 hD+j50NVCAlgU/5x+eiRPv0/m7VSaAuN+nbbmX79WEYyuVP1QjTBMFMRUEz5HCKiU9PFj
	 kdChY3zgeJRmUflbPRH/7/aRWOKnhq243IQthku96reYieYL+q9UoMeLgVQIynL1eCS5o
	 Lo2BmhG2iAMr3pbKei6060Zf/0s90NahVYXN3D94eXtEz17P1USoKd5uiPyhMHE8smg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972003;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy;
	bh=mH4IryRsvfAJB7K58CKdgWbmmnHXCqjclwrpG5rU+Pk=;
	b=Vklxe/n8Im5WomUIwXtYx7Wu2jmZtnttGoUUKVEugvxOP0BHWBEyxVXYZ9SB3Sajg0qg
	 xympnL6auNWnWhvT8+/lM6lNAG23MV/K3BcqADNariQdtSzRnHIFFA/F4yZRFrZgNTYbD
	 s+/dvjf+CM0f6LBsv/gldC2b/ixzIK0TK0I56QgRGpU1e0UNv86f5axgUwK9xTiG3CZ5y
	 pWG2Qi5SC7CLOXgg7SdYQNka/rHjoNw6Fxz3d/11J3OKWro2lBMXFC8sJ2vZIGxhDRZEN
	 EIiZsZWcPyX92gLVuv3LkPeWqBqVw5I3B9LddKzeonhx7xZwlqKyHR19cqKKZ9Wle7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=secunet.com;
	spf=pass smtp.mailfrom=secunet.com;
	dkim=pass header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=a0t+YGV2;
	arc=none smtp.remote-ip=62.96.220.36
Received: from mx1.secunet.com (mx1.secunet.com [62.96.220.36])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BB7A606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 06:53:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BB7A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=secunet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=secunet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=a0t+YGV2
Received: from localhost (localhost [127.0.0.1])
	by mx1.secunet.com (Postfix) with ESMTP id 8353E20764;
	Fri, 11 Dec 2026 07:53:20 +0100 (CET)
X-Virus-Scanned: by secunet
Received: from mx1.secunet.com ([127.0.0.1])
 by localhost (mx1.secunet.com [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id drMSWfnNXCLQ; Fri, 11 Dec 2026 07:53:19 +0100 (CET)
Received: from EXCH-01.secunet.de (rl1.secunet.de [10.32.0.231])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx1.secunet.com (Postfix) with ESMTPS id DCF7C20743;
	Fri, 11 Dec 2026 07:53:19 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx1.secunet.com DCF7C20743
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secunet.com;
	s=202301; t=1796971999;
	bh=mH4IryRsvfAJB7K58CKdgWbmmnHXCqjclwrpG5rU+Pk=;
	h=Date:From:To:CC:Subject:References:In-Reply-To:From;
	b=a0t+YGV2kcjVhKN55D8og34s/Le0EDcv9g8kyod0Mk6RaQ+RsVXzXEbEy7z4ogX0t
	 41J07+OX5rKycWeCB2OoKX/OPupjr1oK40PoKOpB1Nop8ffZrI6+EE7ArzSiqA641V
	 YYV9NN+HL+WBqmk9hRaeiFugib+pXQkz2LY8BFj/etb/douVpcJCx/7lk+kRftJOnf
	 afjuqb73vDcGUfItfmaJ1gGgPf7TKOA8gesLn1kAcaTrl+o0Lz93OFLDs8y/Rj1C8j
	 xPww/1TIiieyTMS5l1u0gRSHEjE0WgYyzOznDstRSCb4tVzBYm6PNIklBjYwsd2Qes
	 Tf91BqQsRstNQ==
Received: from gauss4 (10.182.7.102) by EXCH-01.secunet.de (10.32.0.171) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.49; Fri, 11 Dec
 2026 07:53:19 +0100
Received: (nullmailer pid 522836 invoked by uid 1000);
	Fri, 11 Dec 2026 06:53:18 -0000
Date: Fri, 11 Dec 2026 07:53:18 +0100
From: Steffen Klassert <steffen.klassert@secunet.com>
To: <da@citrus-it.co.uk>
CC: <herbert@gondor.apana.org.au>, <davem@davemloft.net>, <chopps@labn.net>,
	<edumazet@kernel.org>, <kuba@kernel.org>, <pabeni@redhat.com>,
	<willemb@google.com>, <horms@kernel.org>, <netdev@vger.kernel.org>,
	<ipsec@lists.linux.dev>
Subject: Re: [PATCH ipsec] xfrm: iptfs: unshare a cloned skb before changing
 its frag_list
Message-ID: <axud3mwT3AP-cS8Q@gauss4>
References: <1e2c2c647e8de6b5fbc7c534a072ffa1@citrus-it.co.uk>
 <28d47c475d917c403d8c9d774b7b0d61@citrus-it.co.uk>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <28d47c475d917c403d8c9d774b7b0d61@citrus-it.co.uk>
X-ClientProxiedBy: EXCH-02.secunet.de (10.32.0.172) To EXCH-01.secunet.de
 (10.32.0.171)

On Tue, Dec 08, 2026 at 01:50:28PM +0000, da@citrus-it.co.uk wrote:
> iptfs_output_queued() turns the first queued inner packet into the
> outer packet and attaches the following inner packets to its
> frag_list. It also re-homes the frag_list of an inner packet it
> appends. Neither checks whether the skb is a clone, so when it is,
> the frag_list being changed lives in a skb_shared_info that other skbs
> still use.
> 
> Locally generated TCP is the common case: TCP hands IP its transmit
> clones and keeps the original on its retransmit queue, and a
> retransmission is another clone of that original. The original and
> its siblings then appear to carry a frag_list that belongs to an IP-TFS
> outer packet. When a sibling is itself dequeued, IP-TFS re-homes that
> list into another outer packet and subtracts its length from the
> sibling, leaving it with len 0 (or wrapped below 0) while its data and
> tail pointers still describe its own linear data. ESP then writes its
> trailer at the stale tail, while the scatterlist maps the skb from
> its data, so the trailer actually encrypted is the start of an inner
> IP header. The same frag_list members also end up referenced from more
> than one place.
> 
> Seen with iperf3 run on the tunnel endpoint itself through an IP-TFS
> SA: the receiver decrypts the ESP trailer as pad length 69 and next
> header 32 (0x45 0x20, an IPv4 header with DSCP CS1) for 1 in roughly
> 35,000 to 550,000 outer packets, depending on load. Forwarded traffic
> was not affected (no clones).
> 
> Unshare the skb with pskb_expand_head() before it becomes the outer
> packet, and before re-homing the frag_list of a cloned inner packet.
> 
> Tested on Ubuntu 7.0.0-44-generic, where this code is the same as
> mainline, with a module parameter to switch the change on and off
> and the receiver counting wrong next headers: 0 in 24.7 million
> outer packets with the change, 102 in 22.3 million without; at the
> sender, outer packets with an emptied frag_list member: none with the
> change, present without. Throughput was unchanged (7.9 to 8.6 Gbit/s
> over a 9000-byte path). The mainline version builds without warnings
> (W=1) but has not been run.
> 
> The cause was found and this patch written with an AI assistant
> (Claude, by Anthropic), working from our bpftrace probes, instrumented
> builds and the source; the testing is ours.
> 
> Fixes: 0e4fbf013fa5 ("xfrm: iptfs: add user packet (tunnel ingress)
> handling")
> Signed-off-by: Duncan Austin <da@citrus-it.co.uk>

This patch is does not apply to the ipsec tree.
