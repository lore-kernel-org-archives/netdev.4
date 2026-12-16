Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.80.4.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393504;
	b=Gp9T4WK+ldOmZ8fd+hsC85CC9b5P3Mya8HnaPaHq1ZPXAJN7VMbtHzysVMT0PhSP7nTk
	 fdQdUjWgOmE+u5HnChxv2cH6K+EiYiFvOLb2mnJa7S0n7ic13VjfazRGnLWM0Xq2cbr9o
	 HMdhct1u2zVbZecmkL7gS5ItthAIeioGxGcHP/xslW6e53BZrpENALHVl6jgA4fp9KVQj
	 4JBSCI3iy6TzboPe+1GTQ64cA6tNzsFby5rcknmOcHCxLY82g94fMkOeVe8ClROsK0Szs
	 PTMYFL0SHeMxiaW7FF38OKKGYYO7y/HDLFDiQgC3n516A/4m1l+fZYcy5k1cmJZVBcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393504;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:Date:
	 From:To:Cc:Subject:Message-Id:In-Reply-To:References:X-Mailer:
	 Mime-Version:Content-Type:Content-Transfer-Encoding:X-Virus-Scanned:
	 X-Virus-Status;
	bh=IPzsxSQ3vOAwxcyIvynj/1+ZZbud87NOn5UuYrzcpOM=;
	b=k+GaqAEb7s7wObRjdJ/KaH7+iUkpQ/SmlWS5IsjEVUBXSdwOEFEGqDPOea+/bEvrfhWV
	 QGNYFfnkRsCjw9B26EyTM0RfdwqcD5qiRK4geYR8Zp3PTAaDWAZMq9dMd6qlIgSHDj55J
	 d1nS2QsQp5qqiiYoasl9JWxkOb3MELsYb+uIqI0ekIdljOOhWiQnGzeLA533M9QraEW4o
	 PW0Uhp7QdFObSrUM8Vs3Lpqwr+DvLpKjtmuHcyA9IeEh14IODAnFSYd7OP+QoxTx3b+aA
	 h9TIRSmIaRt5zjeZSaCe8yu9RMQPaV3maRjBTVrbY4wv8/+VRbj6Pho9WT0yoHuBdxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniroma2.it;
	spf=pass smtp.mailfrom=uniroma2.it;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b=K+HxKAk5;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b=xNBtjr83;
	arc=none smtp.remote-ip=160.80.4.32
Received: from smtp.uniroma2.it (smtp.uniroma2.it [160.80.4.32])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6A4B2606A31F
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 03:58:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A4B2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b=K+HxKAk5;
	dkim=pass (2048-bit key, unprotected) header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b=xNBtjr83
Received: from smtpauth-2019-1.uniroma2.it (smtpauth-2019-1.uniroma2.it [160.80.5.46])
	by smtp-2015.uniroma2.it (8.14.4/8.14.4/Debian-8) with ESMTP id 6BG3vbvD030754;
	Wed, 16 Dec 2026 04:57:43 +0100
Received: from lubuntu-18.04 (unknown [160.80.103.126])
	by smtpauth-2019-1.uniroma2.it (Postfix) with ESMTPSA id 180161228A5;
	Wed, 16 Dec 2026 04:57:33 +0100 (CET)
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=uniroma2.it;
	s=ed201904; t=1797393453; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IPzsxSQ3vOAwxcyIvynj/1+ZZbud87NOn5UuYrzcpOM=;
	b=K+HxKAk5MVwOvJ4WWG+o5NIPyQYBMt6lZm01Aa//j+/HE32yWmn/Z9p1lHPEL+YGIG4tF5
	mSRJ4e3soKtDILCw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniroma2.it; s=rsa201904;
	t=1797393453; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IPzsxSQ3vOAwxcyIvynj/1+ZZbud87NOn5UuYrzcpOM=;
	b=xNBtjr83av/ONssyUGMULJMYJ3YvI1NwerhrZrm/FMMYbOWlBBj9dGT+EFa7TVrGffYglq
	fv9wzzrzIMX4lgJhskhJqGwPIZLXas2YFESAjIb+GlarUCKODTceSpSAwLWHekmayq+Wnl
	+e4mFjY+mIpC1/GPtoEmte2fSstJYVP2RXtFF+4cU5FJcr/L9UhB4rLciPkSMcrkRi2vOi
	3Qhc+hKl+gFVYoxOLEm9ywjjyhNT+yjmiI3EqDwwfRi+f+EH3AB2xLrre6W9wZ1Yt10gP/
	ohLrQGQe5G1ZnzWfTUIQ5/B0aZWbOs+VhJrKyWCnUx5LgwzY2uT8gkL3ofh8kA==
Date: Wed, 16 Dec 2026 04:57:32 +0100
From: Andrea Mayer <andrea.mayer@uniroma2.it>
To: Justin Iurman <justin.iurman@gmail.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
        kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
        horms@kernel.org, liuhangbin@kylinos.cn,
        Stefano Salsano <stefano.salsano@uniroma2.it>,
        Andrea Mayer <andrea.mayer@uniroma2.it>
Subject: Re: [PATCH net v2 2/2] seg6: drop the packet if no outer source
 address is available
Message-Id: <20261216045732.91ef3924acb9ffe7321e798b@uniroma2.it>
In-Reply-To: <20261212135354.6310-3-justin.iurman@gmail.com>
References: <20261212135354.6310-1-justin.iurman@gmail.com>
 <20261212135354.6310-3-justin.iurman@gmail.com>
X-Mailer: Sylpheed 3.5.1 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Virus-Scanned: clamav-milter 0.100.0 at smtp-2015
X-Virus-Status: Clean

On Sat, Dec 12, 2026 at 02:53:54PM +0100, Justin Iurman wrote:
> When no tunnel source is configured, set_tun_src() ignores the return
> value of ipv6_dev_get_saddr(). On failure, the source address of the
> freshly pushed outer header is never written, so the packet is sent
> with whatever stale bytes were in the skb headroom.
>
> Select the source address before skb_cow_head() and skb_push(), and
> return the error before touching the skb. The lwtunnel and seg6local
> callers then drop the packet. The BPF callers (bpf_lwt_push_encap() with
> BPF_LWT_ENCAP_SEG6, and bpf_lwt_seg6_action() with End.B6.Encaps) do
> not drop it but return the error to the program, which is why the skb
> must be left untouched on failure.
>
> As a result, a local sender now gets -EADDRNOTAVAIL from sendmsg() in
> that case, where the send used to succeed.
>
> Fixes: 6c8702c60b88 ("ipv6: sr: add support for SRH encapsulation and injection with lwtunnels")
> Signed-off-by: Justin Iurman <justin.iurman@gmail.com>
> [snip]

Hi Justin,

many thanks for the v2. The fix looks good to me.

One note on the commit message, the same point Sashiko raises. With the
source selected first, seg6_do_srh_encap() returns before touching the
skb when no source address is found. But for BPF_LWT_ENCAP_SEG6,
bpf_push_seg6_encap() sets skb->encapsulation = 1 and resets the inner
headers before calling seg6_do_srh_encap(). On error it does not restore
them. Both BPF callers in the commit message reach this code. For them,
the skb is not left untouched.

That code in bpf_push_seg6_encap() was not introduced by this patch.
It comes from fe94cc290f53 ("bpf: Add IPv6 Segment Routing helpers").
The seg6_push_hmac() case Sashiko mentions is also pre-existing.
I am looking at both.

Might be worth dropping "which is why the skb must be left untouched on
failure". WDYT?

Ciao,
Andrea
