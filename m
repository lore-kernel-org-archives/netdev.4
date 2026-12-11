Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.96.220.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796972027;
	b=OJimz7VnS/SHJd8lpFfiXYeLqOxKmwG34jrjxRLyL9jaNoS9Q6jDw5AjOspU4tWj5Snx
	 QI+UALqOIyt/crz/vc5ntXFHkJOrlTsAl+6F1+cA0VgTjTrwL4zepwXjy+eq6uF35TbLr
	 6wbfYt/w528/0qtbS5JuTyNwFl7dYIKgaRZBJbzx1Q2qtqx5mG7dqg1JIkiPulWd0dmZb
	 CM8rqspBtWSco0sxnTMj4CyW/B3LeULiCociTo6pHtFsYs1gZ7fbtTKoXq/w4gO/FUdeb
	 qJf9836MlW08NNjW6FRtLIyQ3S6sUrycHElJ+SwobsOuTj3nCldfjqGeMjubk1uKOng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972027;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy;
	bh=84csH+XulPXsAIpFDvl4lI81gOEhwBAIqxvwwOcL4f4=;
	b=kYN4PE2oYcU8DPVCXrUKpKF6GlM5YOhaE6XlzQdLHSolCp1cwji/au+7Rk1Bh8l1WOpS
	 TObXyvZMe95SEV7zw70RACYx+r6997uYf3LgUPswmQLFBzNgxQm25fCDZcwzZzZphH5zg
	 mmGkEEbNPSE3HJaEttmaapyCxdYyvYUseAV8YkRb3ssk/MQML938oJmyEF5qHBlvYSS21
	 pp/LmKzmLr5Zwi1b7jHbzlA7SM5eKDOzDGJTa9QgUzEkNgS7tyEj/lzFS4dbuKLySxsyb
	 W3lYxedcux3HlDKo0IjI9b4np9YvbPZeB7pAktSbjuI4PZeqI5RwbfhS7eXDS5ImFog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=secunet.com;
	spf=pass smtp.mailfrom=secunet.com;
	dkim=pass header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b="Om6ZIt/o";
	arc=none smtp.remote-ip=62.96.220.36
Received: from mx1.secunet.com (mx1.secunet.com [62.96.220.36])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBCD6606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 06:53:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBCD6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=secunet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=secunet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=Om6ZIt/o
Received: from localhost (localhost [127.0.0.1])
	by mx1.secunet.com (Postfix) with ESMTP id 71BA920743;
	Fri, 11 Dec 2026 07:53:45 +0100 (CET)
X-Virus-Scanned: by secunet
Received: from mx1.secunet.com ([127.0.0.1])
 by localhost (mx1.secunet.com [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id rrgCM6afCFoN; Fri, 11 Dec 2026 07:53:44 +0100 (CET)
Received: from EXCH-01.secunet.de (rl1.secunet.de [10.32.0.231])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx1.secunet.com (Postfix) with ESMTPS id E8D5B20764;
	Fri, 11 Dec 2026 07:53:43 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx1.secunet.com E8D5B20764
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secunet.com;
	s=202301; t=1796972023;
	bh=84csH+XulPXsAIpFDvl4lI81gOEhwBAIqxvwwOcL4f4=;
	h=Date:From:To:CC:Subject:References:In-Reply-To:From;
	b=Om6ZIt/o+Wrj3XRmWBxP/RpNcraxeYMoKuiEzHW/QHDX1FoyN3G+sSnxOltvTZc9m
	 DQuSNhIlpK0kNd4u7GTUBCRFV4E1jsUo0v/f9pIQCZL0BUnAZXzXnke3M/ZOv+3uDf
	 Awgf063glzTY0Ty2TUZP0AkqKGc17eSIQCJH/7QNW9+iekRv5LCr55nA2TTszNkSwJ
	 0n/XhgzvAO7EMOYm6yzjJfnZzqS3HsGNjoQj0x1TwoO5yvhx5rzEb+zvpyx00i3G23
	 ZeqWWMj9Qi++d1Of/PiwghBEcOizm75l3LKGt/iHdUTOuu3L3xITl5YP3d/bMQeprR
	 N0HFyahX/zMFg==
Received: from gauss4 (10.182.7.102) by EXCH-01.secunet.de (10.32.0.171) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.49; Fri, 11 Dec
 2026 07:53:43 +0100
Received: (nullmailer pid 523675 invoked by uid 1000);
	Fri, 11 Dec 2026 06:53:42 -0000
Date: Fri, 11 Dec 2026 07:53:42 +0100
From: Steffen Klassert <steffen.klassert@secunet.com>
To: <da@citrus-it.co.uk>
CC: <herbert@gondor.apana.org.au>, <davem@davemloft.net>, <chopps@labn.net>,
	<edumazet@kernel.org>, <kuba@kernel.org>, <pabeni@redhat.com>,
	<willemb@google.com>, <horms@kernel.org>, <netdev@vger.kernel.org>,
	<ipsec@lists.linux.dev>
Subject: Re: [PATCH ipsec] xfrm: iptfs: don't take the sequence number's
 upper half from skb->cb
Message-ID: <axud9gH5Uzd2GgfR@gauss4>
References: <58edfdb35c1e4293e0e3f420a2d31e0a@citrus-it.co.uk>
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
In-Reply-To: <58edfdb35c1e4293e0e3f420a2d31e0a@citrus-it.co.uk>
X-ClientProxiedBy: EXCH-02.secunet.de (10.32.0.172) To EXCH-01.secunet.de
 (10.32.0.171)

On Tue, Dec 08, 2026 at 02:06:47PM +0000, da@citrus-it.co.uk wrote:
> __esp_seq() builds the 64-bit ESP sequence number that IP-TFS's
> reorder window works with from XFRM_SKB_CB(skb)->seq.input.low and
> ->seq.input.hi. By the time IP-TFS's input runs, ->seq.input.hi no
> longer holds what xfrm_input() stored there: in skb->cb it overlaps
> XFRM_MODE_SKB_CB()'s ihl, tos, ttl and protocol, and xfrm_input() sets
> ->protocol to the ESP next header just before calling the mode input.
> 
> Without ESN, every sequence number therefore has 0x90 (IPPROTO_AGGFRAG)
> in its upper half. That is harmless while it stays constant, but a
> packet that decrypts to a different next header moves the window: a
> lower value makes that packet look old, a higher one makes every
> following packet look old, and the SA silently drops everything until
> it is replaced. With ESN, the low byte of the upper half is replaced
> in the same way.
> 
> Recompute the upper half with xfrm_replay_seqhi(), as xfrm_input()
> does before it stores it (it returns 0 without ESN).
> 
> Tested on Ubuntu 7.0.0-44-generic, where this code is the same as
> mainline, with an equivalent change and a counter of packets whose
> cb value was not the expected one: over 190 million packets, the only
> ones were packets with a corrupted ESP trailer (from a separate sender
> bug), each of which cost that packet only. Before the change, one such
> packet with next header 146 made an SA drop all traffic until it was
> replaced. Only non-ESN SAs were tested. The mainline version builds
> without warnings (W=1) but has not been run.
> 
> The cause was found and this patch written with an AI assistant
> (Claude, by Anthropic), working from our bpftrace probes and the
> source; the testing is ours.
> 
> Fixes: 075694765446 ("xfrm: iptfs: handle received fragmented inner
> packets")
> Signed-off-by: Duncan Austin <da@citrus-it.co.uk>

This patch is does not apply to the ipsec tree.
