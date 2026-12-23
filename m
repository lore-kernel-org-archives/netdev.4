Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.80.4.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998281;
	b=H7ShrtAx4us0p0RDHtpVcyapyDNlp2x+K5LX2gaZVOwyYUoWKAXdyYz3UyPAREXzWVU3
	 5ZHNSQUhfq+k9qAg8wCD2vWCUbsQqpDs/nEAnlUXnmORjHeFhhXTOwWaKJnwAPU66YO+t
	 W/KW1W5jwe5JdmB2ui6JME0ITgcjuyvftIY5xAqcGhjoM1cOCg1XTX4/LGxUTGlyF/UV7
	 J6z/4B504jpafKvmhMMdugnF00lEqbIT2JkthzsKkYbFAJPyUrm1h1KVYBFy4bTPRoNNH
	 IEu5KCZBLgY5od1GwV/DJi/tvfTp6iVJB76MkvA9OdUzXLGFmiZIJwJ0kuUp2DnTr2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998281;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:Date:
	 From:To:Cc:Subject:Message-Id:In-Reply-To:References:X-Mailer:
	 Mime-Version:Content-Type:Content-Transfer-Encoding:X-Virus-Scanned:
	 X-Virus-Status;
	bh=guEGsAzRr5q+e1XQU1564kIY8l7Wp+g+LkMGh2p1wEg=;
	b=3fDYcYQ9stC6mfrwtAQ1BV1MiQ5Y/aqT7fGEMrf4gPlko+rb8mRHdqyjHZk+PyC2uRxU
	 iTmB2qeeogbfyY3/Yg/LnFd7dQ1MzsZZs66ukGhdEoQSdbPwxyiIaM+/HRDhZ6tI3WGQh
	 fdIlflbPDcViy8D7ZwqHHZHHQ0MoG5RBsDvSuV/UdsoicoQy1xFqE7HHYfhTwsuvmBXjT
	 /uiXOdF9MAQ4sk6dE20UhzLwgTBMGBUpjxayGWYqjQVkr8BeDJ84EjYpUWCkyWzayUage
	 GEeZPwoyni+ZXAhbZpEy8aWEReE5xRBOpH2A9r0FZmoTEvz661fCvYHeifoltbQg82g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniroma2.it;
	spf=pass smtp.mailfrom=uniroma2.it;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b=SoRa2u6M;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b=ktZS2J7u;
	arc=none smtp.remote-ip=160.80.4.32
Received: from smtp.uniroma2.it (smtp.uniroma2.it [160.80.4.32])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A64A3606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 03:57:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A64A3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b=SoRa2u6M;
	dkim=pass (2048-bit key, unprotected) header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b=ktZS2J7u
Received: from smtpauth-2019-1.uniroma2.it (smtpauth-2019-1.uniroma2.it [160.80.5.46])
	by smtp-2015.uniroma2.it (8.14.4/8.14.4/Debian-8) with ESMTP id 6BN3vT2p026278;
	Wed, 23 Dec 2026 04:57:35 +0100
Received: from lubuntu-18.04 (unknown [160.80.103.126])
	by smtpauth-2019-1.uniroma2.it (Postfix) with ESMTPSA id A2CDF1200AF;
	Wed, 23 Dec 2026 04:57:23 +0100 (CET)
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=uniroma2.it;
	s=ed201904; t=1797998244; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=guEGsAzRr5q+e1XQU1564kIY8l7Wp+g+LkMGh2p1wEg=;
	b=SoRa2u6MRDKuIMpyJNqbuXJrikZAo4QV350NLgKXcC3OukweQqorPqIqtjBOL36PSJcDtX
	jDBFKt8Cs057I0Cw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniroma2.it; s=rsa201904;
	t=1797998244; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=guEGsAzRr5q+e1XQU1564kIY8l7Wp+g+LkMGh2p1wEg=;
	b=ktZS2J7u4MxPjWxNBi3/BM3P3A1DkDYi4Y4WqAhylsq0QdLhudUqNF3Puy0fpS4DYSeDSg
	zIZ0vcyvq97mKa77ub8PabrdOpHOCgXy/Gbns1ILQ+rDihiAWXRDsZiRjRhymUp6CXLcVa
	g+bDHgYKpgvMQVhcRsvnq5EAyUzYyiMNWuGaztDXzfPgL4YwWCOJV6jcMZ/WN0nCoZuM6T
	mHIp9/UfNTTzq2NvR5xVEngrbdQFazfwJHGb4gYGt4wW80dg5fULlt8o9zJdO1lytnQY8Q
	ufM73bXennj7BqPPAN/CiQbGhcmPVljGmFZjPyWbPiiKerEXS/9HAVbSNsUXVA==
Date: Wed, 23 Dec 2026 04:57:23 +0100
From: Andrea Mayer <andrea.mayer@uniroma2.it>
To: Justin Iurman <justin.iurman@gmail.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
        kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
        horms@kernel.org, liuhangbin@kylinos.cn,
        Stefano Salsano <stefano.salsano@uniroma2.it>,
        Andrea Mayer <andrea.mayer@uniroma2.it>
Subject: Re: [PATCH net v3 1/2] ioam6: drop the packet if no outer source
 address is available
Message-Id: <20261223045723.aafd2541857dacaa68d9a9c3@uniroma2.it>
In-Reply-To: <20261218160850.12793-2-justin.iurman@gmail.com>
References: <20261218160850.12793-1-justin.iurman@gmail.com>
 <20261218160850.12793-2-justin.iurman@gmail.com>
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

On Fri, Dec 18, 2026 at 05:08:49PM +0100, Justin Iurman wrote:
> When no tunnel source is configured, ioam6_do_encap() ignores the
> return value of ipv6_dev_get_saddr(). On failure, the outer header
> keeps the source address copied from the inner header, so the packet
> is sent with an address that may not belong to this node.
>
> Drop the packet instead. As a result, a local sender now gets
> -EADDRNOTAVAIL from sendmsg() in that case, where the send used to
> succeed.
>
> Fixes: 8cb3bf8bff3c ("ipv6: ioam: Add support for the ip6ip6 encapsulation")
> Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
> Signed-off-by: Justin Iurman <justin.iurman@gmail.com>
> [snip]
> @@ -328,11 +328,14 @@ static int ioam6_do_encap(struct net *net, struct sk_buff *skb,
>  	hdr->payload_len = cpu_to_be16(skb->len - sizeof(*hdr));
>  	hdr->daddr = *tundst;
>  
> -	if (has_tunsrc)
> +	if (has_tunsrc) {
>  		memcpy(&hdr->saddr, tunsrc, sizeof(*tunsrc));
> -	else
> -		ipv6_dev_get_saddr(net, dst_dev(dst), &hdr->daddr,
> -				   IPV6_PREFER_SRC_PUBLIC, &hdr->saddr);
> +	} else {
> +		err = ipv6_dev_get_saddr(net, dst_dev(dst), &hdr->daddr,
> +					 IPV6_PREFER_SRC_PUBLIC, &hdr->saddr);
> +		if (unlikely(err))
> +			return err;
> +	}
>  
>  	skb_postpush_rcsum(skb, hdr, len);
>  

Hi Justin,
thanks, LGTM.

Ciao,
Andrea

Reviewed-by: Andrea Mayer <andrea.mayer@uniroma2.it>
