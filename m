Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798331141;
	b=nXhBcg4qLT2Vkh3ZFsVjNL8ce7sMyc6EII0lzO32+rNYFlf8YyvPWpltFP9rSzQlsVMC
	 91AVPPBv9ZeBAQMI9cK5mpJuOybz0Wxu1lxmA/3oCU58qjhUWavOCLzX2NP37ItwOyOW5
	 6XnrTPcCaBHNtxvcqiBGOdPafZuw/IGc+vQvLy0wxz8KLabovDvHZ8eZF204cfWf7/Csr
	 FGKmiJ/XyStRqjz7MC94w/yZOyBlKKJGPfuV2nLB9zNEZBTIOqY45d3nBDML530/ea3/P
	 qnCwpvKIw514uuu4/v5wz9ZzmGogHUm7vwqxoTZKB4uPWzjxIPLakhJeoAYgpFMWSNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798331141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=P/ryDPssFr9wp5K4ADRPidC6zIpV8bfGHIf8IDEHIdU=;
	b=MSzJD1GyU5c9Vai7DMRyvN0X6D4S7ls8ntGCK8Qovsy8ICb2h7G2wUppwBiF7c2odutH
	 kcZjkicmQ6vNRJnlkI4I/F/6Qr4W1vriEcWOjIczeW11xiFfJ/YfqE7IDT5gRkA2NYI2k
	 JXoG8L4nkcjN5uEWlb479eKVxW4UK2BzSQpmhc+KPN8UQ6gZ2IiTnSaBl7yo8whj07mX0
	 6FVM+4l7zKjWp8dfY4bVZSm9XaBuZie292Rg9RFq9xZ1op9oC0oT4/cAde9VoeFupOLRM
	 /UOsR0p8nD+EZWfpPrZ58PKUQ0ZApOtGUbvZsH13yQt1Mphg6XxcOVyFPD5fKOZuzNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eXZsxRaQ;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A973606A31A
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 00:25:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A973606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eXZsxRaQ
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38431138772so5193014eec.1
        for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 16:25:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798331140; x=1798935940; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=P/ryDPssFr9wp5K4ADRPidC6zIpV8bfGHIf8IDEHIdU=;
        b=eXZsxRaQz5VdXSkgKiP4AbSnzn3C1fVIlVehDe19i1yCgfkTNDEw2FedQ1doETipj7
         sTLM2B1X/9jjR4pvmfBZvrxBFEz+Jo0YRA6hKpnSp8RZEVlxuVThcjwL22snp6Z/OIUQ
         1rxocMjDkhjlg8lFthFaXRsVq+NBSSit60xKbwQbseEflysZi8nxFPkTemY6vnett84C
         p9I4DWDV7q5gdZW6s2TohgC9h+QcOEjIfFCpjebaI57Qb9sXDRWGPxky84Mj4dmOUvmw
         qlSb4gh+5cy4iYaIyqvpmWGawggS/4Abs1VbOfwDMQVXe53PQy1VFLmPPnoZ3xswwbnh
         op8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798331140; x=1798935940;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=P/ryDPssFr9wp5K4ADRPidC6zIpV8bfGHIf8IDEHIdU=;
        b=mvafKQduNvq5ns/SeQLG9jna8XVAnrJmrotwYVVVDb9T/Uqk6BfbHm0FwlL8oe/boO
         PdZuxnjUU4bdxsSZbJA1iLZht6kO3GmO1oisY3cwoCcXwxKIQMpG1Hmw3wN98eobydIZ
         /qvoPqudejgMKFS5TTwSbsaX76/7ZmqXKtrAOni6iG9fTAlbfad8z5JSXXeCdFgzhlyh
         V9q/1c3TGSNQk+1Qdz6vsqOB41EypyFO9qx9gvv3sXZE9qxHw6iMEXISL+MiVowPnjyi
         S/K/muRdvh2d3RndcaEEK+Rr7boqXdGFmqWnLFh7SwsRObhnoR12UzQUxWcF5L3uuyP3
         jZvw==
X-Forwarded-Encrypted: i=1; AL+hErF7AyQmLyzfLukk/g39gCrNDDIWUALaZfT8mtlJP4FyTcLg1WeX+h6jOWovgQMOxP6UVWKVsRI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGr7a2bMaiWiJxNvP5qNon5ABvDStahWGqAmfvkjA4JGlNG5lQl
	T1u43pZ/8/vu9i2Mq7PDksKKvJV546X6f6KnifUkzT/ms/PMuxRXTY+y
X-Gm-Gg: AZFdTZdksGEA8dOCphw+/d00VgN8YkTIShSL37xmc0+SxWykfgpGHQTa2Pre9m122kj
	R64B9nImaJNpWqFdoge1X52AFoUo6GOGnE3ikpw0YWKEij8EBduYnY8hDNWvztGKROFh3q94cDa
	1G3PSsxNaPt/Nx24UyAW3Jyi6CS8+YVyrSK5hAus+pjPqBk7mhbxoI/gNMRnJXWMSHcDXZZMqwp
	JugURPK4BRm6bKf5FUpIFnPQ32vGRF4VIQh7wcefFU5v5qO8jYh13jfVrP3PVzCp1m3CfivH2Dl
	wvDLjJKEUv5qnbzHy1v49GrF6xvjLVoIDo/gjfnOUPHFOECRtDd97e0fVLyftrsSv+80ya0kuZB
	dNwH0eBEftpYhwR+lK7CzNbIHOgKV0ue+kSJUqELhJwlY8whvxb4yT460bxXf38BfdNK7Dh3tCo
	QZIYURSm97hv4PC6eOekepETNctC2gf52toNOBdYhW/AQye4beTruYeNag7QstcsguVvPQKJZQB
	zEDI/19WCz8Fd2cFUTXjx1wkDJbkJHRiIOrqgI9R/2J7qXKzkXWQfop50ZEDoqL44bWeNZ3RvQq
	bLLfywhNlGWii554Pk0Kdu2WvAWGcF5CfC0ERnNKEjK9WA7y5AzTYcGadULnw9JeHbA7N28or12
	nanf3J1yz7nwwyye/Ufo3Ns6MRHYbsbvRhvUgWulZHJxnRClBoI0o
X-Received: by 2002:a05:7301:5f07:b0:36f:202c:48 with SMTP id 5a478bee46e88-38b278d05d0mr22217734eec.14.1798331139485;
        Sat, 26 Dec 2026 16:25:39 -0800 (PST)
Received: from v4bel ([211.209.222.29])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d217346eesm28216227eec.2.2026.12.26.16.25.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 16:25:38 -0800 (PST)
Date: Sun, 27 Dec 2026 09:25:35 +0900
From: Hyunwoo Kim <imv4bel@gmail.com>
To: Ido Schimmel <idosch@nvidia.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, David Ahern <dsahern@kernel.org>,
	Ralf Lici <ralf@mandelbit.com>, netdev@vger.kernel.org,
	imv4bel@gmail.com
Subject: Re: [PATCH net] net: dst: keep old metrics alive after copy-on-write
Message-ID: <azBa_1oXMLqn3vOt@v4bel>
References: <ay4oAXB8BajDVUBj@v4bel>
 <20261226173929.GA3669719@shredder>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261226173929.GA3669719@shredder>

On Sat, Dec 26, 2026 at 07:39:29PM +0200, Ido Schimmel wrote:
> On Fri, Dec 25, 2026 at 05:23:29PM +0900, Hyunwoo Kim wrote:
> > An IPv6 redirect exception can share metrics with its parent FIB route.
> > A TCP send can load the metrics pointer before a Router Advertisement
> > updates the exception's MTU. On this shared exception, the MTU update
> > triggers copy-on-write, which drops the exception's reference to the old
> > metrics. A subsequent Router Advertisement with a zero router lifetime
> > removes the FIB route and purges the exception. The purge drops the
> > exception's reference to the FIB route even if a socket still holds the
> > dst. Once the last reference to the old metrics is dropped, the TCP send
> > reads the MTU from freed memory.
> > 
> > The race was reproduced by inserting mdelay() between the pointer load
> > and dereference in dst_metric_raw(). KASAN reported:
> 
> [...]
> 
> > Transfer the dst's existing reference to the old refcounted metrics to
> > the new copy. Drop it when the copy is freed.
> > 
> > This issue was found through AI-based auditing.
> > 
> > Fixes: f5b51fe804ec ("ipv6: route: purge exception on removal")
> > Cc: stable@vger.kernel.org
> > Assisted-by: LLM
> > Signed-off-by: Hyunwoo Kim <imv4bel@gmail.com>
> > ---
> >  include/net/dst.h |  1 +
> >  include/net/ip.h  |  9 +++++++--
> >  net/core/dst.c    | 44 +++++++++++++++++++++++++++++++++++---------
> >  3 files changed, 43 insertions(+), 11 deletions(-)
> 
> A simpler approach can be to store the pointer to the old metrics in
> struct dst_metrics itself instead of adding a new structure. The
> reference on the old metrics is then released when the new metrics are
> freed [1].

Yes, I tested your suggestion with the reproducer and confirmed that it 
fixes the issue. I’ll run a few more tests before submitting v2

> 
> The structure grows from 72 to 80 bytes, but the allocation size stays
> the same (kmalloc-96).
> 
> [1]
> diff --git a/include/net/dst.h b/include/net/dst.h
> index a692fe85f4bc..a7c3da9c7a8b 100644
> --- a/include/net/dst.h
> +++ b/include/net/dst.h
> @@ -100,6 +100,7 @@ struct dst_entry {
>  struct dst_metrics {
>  	u32		metrics[RTAX_MAX];
>  	refcount_t	refcnt;
> +	struct dst_metrics *old;
>  } __aligned(4);		/* Low pointer bits contain DST_METRICS_FLAGS */
>  extern const struct dst_metrics dst_default_metrics;
>  
> diff --git a/include/net/ip.h b/include/net/ip.h
> index 4f32ad6d27fa..e419f1b09068 100644
> --- a/include/net/ip.h
> +++ b/include/net/ip.h
> @@ -563,8 +563,11 @@ void ip_dst_metrics_put(struct dst_entry *dst)
>  {
>  	struct dst_metrics *p = (struct dst_metrics *)DST_METRICS_PTR(dst);
>  
> -	if (p != &dst_default_metrics && refcount_dec_and_test(&p->refcnt))
> +	if (p != &dst_default_metrics && refcount_dec_and_test(&p->refcnt)) {
> +		if (p->old)
> +			ip_fib_metrics_put(p->old);
>  		kfree(p);
> +	}
>  }
>  
>  void __ip_select_ident(struct net *net, struct iphdr *iph, int segs);
> diff --git a/net/core/dst.c b/net/core/dst.c
> index a1b58850d56f..ed27a99f85a6 100644
> --- a/net/core/dst.c
> +++ b/net/core/dst.c
> @@ -204,6 +204,7 @@ u32 *dst_cow_metrics_generic(struct dst_entry *dst, unsigned long old)
>  		unsigned long prev, new;
>  
>  		refcount_set(&p->refcnt, 1);
> +		p->old = old & DST_METRICS_REFCOUNTED ? old_p : NULL;
>  		memcpy(p->metrics, old_p->metrics, sizeof(p->metrics));
>  
>  		new = (unsigned long) p;
> @@ -214,9 +215,6 @@ u32 *dst_cow_metrics_generic(struct dst_entry *dst, unsigned long old)
>  			p = (struct dst_metrics *)__DST_METRICS_PTR(prev);
>  			if (prev & DST_METRICS_READ_ONLY)
>  				p = NULL;
> -		} else if (prev & DST_METRICS_REFCOUNTED) {
> -			if (refcount_dec_and_test(&old_p->refcnt))
> -				kfree(old_p);
>  		}
>  	}
>  	BUILD_BUG_ON(offsetof(struct dst_metrics, metrics) != 0);
> 


Best regards,
Hyunwoo Kim
