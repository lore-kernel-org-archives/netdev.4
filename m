Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798586225;
	b=t66BLp1DVnX1TYLIKX/M6aME/sL/va5Ig4NQ2kwF6hruNIXG2t1Wn9IqZwZV0ja80ne0
	 C43VsXyHmZgAQlS+f/XZitNaUnU6FybJtscpXa9H2OUW7c6+yF4qgIx5kcCB2Rix1w3yg
	 oW+rLk6prCAOoSy9vbOtq8tnmWoyWJKC+SyzPb0zPP7pu5n4xOXLpQR+iMfINsSCvTJVj
	 AG2o67HgNt6rtEUUFWZ6/JIlJ4GLDPxsP3lEyHQGylf8ekUI0EoYD683AwtAL6xkHuvCc
	 HMy+H4xB09goSLmQTn+W8VsY6cRI0MMEP6Tth+2jDEVTl9e5TkOitYc2YOWb9Ns+JQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798586225;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=1BZpyShNfr9XYAfZie5BQbGtfHjV2dCP5F6YGJzMCfA=;
	b=U8RaFONfZUOVlofjfvn+z/ewE+2p21cb8afsKn3k6TPlrFavP9mL+MZpU74HDhJtBw+H
	 7P2U+CdxMoeJH+I+oK0Yx1/2Yfue+7g77qQWhmpTIK1Ox5xiLwNuoZDCPmdcK/CNXC7op
	 KxGgDqYza9ZtsmOF+H7OCbvLR673VLpmtwyThhY9/lmotyuilSHAo4awZd7LdAD1IVs4b
	 PZI6+X1QrQX/i9qAaINYCo7SE+g4Ip+Nebs5+IOpb4vUHLNcirrj8OaGpsGKncH5P2ZHD
	 V+PHcUOEtKXqw5XiS+URgAKggj8gPjOmq0IyxHraP0i54jkzPYrlcOPD2J0MFzzVyGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fLqaalQV;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=MWEiq1MB;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9503606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 23:17:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9503606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fLqaalQV;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=MWEiq1MB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798586223;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1BZpyShNfr9XYAfZie5BQbGtfHjV2dCP5F6YGJzMCfA=;
	b=fLqaalQVkUuaAozthz+yBnYaKYqd8tI2opvcDar27h6oyW9+ONeb8c6BlzkJP9Umr2z8Mi
	l2aV8D5v7/r8xXEU0UfBwInzHldvvv7aV87FpFwsY6eiHvCHkd97HMFv12j3u5ybh3Aonv
	xn+dxho/vtQaU/rTWWol4ZwM3cJ6naQ=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-296-33xvrz89NrKRhtE2ktdApA-1; Tue, 29 Dec 2026 23:17:01 +0000
X-MC-Unique: 33xvrz89NrKRhtE2ktdApA-1
X-Mimecast-MFC-AGG-ID: 33xvrz89NrKRhtE2ktdApA_1798586220
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4f16e3816a2so1037171f8f.3
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 15:17:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798586219; x=1799191019; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1BZpyShNfr9XYAfZie5BQbGtfHjV2dCP5F6YGJzMCfA=;
        b=MWEiq1MBZpPhRDTfzKO6Iw2z1zCDKZsIvs50f7xAtaPz7rHXUBEvCHwpcb+Ppd0oZc
         9FxyPWCU3ngIHr18TqcPhE2jCTKC7TtQ+o4Yg3Kf86xn6+AiMqGHtqLXozkCT0J0eQS0
         z+P3XJ3ZmDwLb6QsctxQ3TI4h4DUW5lzHKtBAyYKUbD8SDFeQ0utda8ltaGuJJQl0ltv
         hXu6qJd5fM5n+PgYivFl8ZkLrxa6gf5q7o4CVEvwUsKrNcQIVswqRdIxQkpH1odyq4sS
         wOBkza+BY/L5FlxAv7CPCGaofUoVntICWpain0cfYGhRPxGIZEWjCSMBpMpd0L0Ow4X9
         9dyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798586220; x=1799191020;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1BZpyShNfr9XYAfZie5BQbGtfHjV2dCP5F6YGJzMCfA=;
        b=C6YT934tRpC0mzHTFU5Vr+rqidW+jYpsGsaO71YqcNrM6yYqLwxTa26p2En1aQzS1B
         vHVhQQL6e8NDKIDbCeF3DRPlrVvpHg4szlk3U7k+Ep+QhGH2VUyN4cnZm+8gQepKzPYS
         1V2eO9uKNM5WkkoatazugzvhwIADWRK6oxaaIqNSq+1lFe6BR9ekwjr+hg/Ut1LSl+B0
         UladrLAuMmabz+NwGjeP1NCCfOZQMqctwpqBRbAf5qewNJIxPrVDu5lYgQG6vL7gmn31
         Sm5ZAYiPOTqHMTaYjXi5Zfx3YEC/C+bWGeWKivVRQmjykkKx4U9GQ8UwvFHygH8rTQWp
         V5Kg==
X-Forwarded-Encrypted: i=1; AL+hErGrWEQtMqZYsSXu/UeMGLUgiK2cTQTH02WHLZWIjrbAqH/OvtKtZwOg5m4tLvUikSQC8ehh+O8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdpihR1gqWx6IYDr8E8Ik74uZShecPiH8C9jJCG3q3PSrfkKUh
	8xjn1M7NNYLgy63XTpqBNSDBuzRLy3WLOo3dReJDBkvp77xsm/QFBzD0u2nGWxD70cRyWN94QNw
	6MZVLZSFeCOsXJw7fTsglTNoHQu6ZiXNjlmNgJhlVqaR1dd2vAdQgTGBqGg==
X-Gm-Gg: AZFdTZd7jW2lSk7mw3gq4P9Te9S/MIJ0cnYJGjN1OaJqa0AwYj+xtJQCwXYeavarLCG
	H668h9M9ufHFe00cM/5lMRA36qcl7jVlhZ4AK+J0RXNFBaNISl9pcBb8/Wzgvzs9eyIYynZ0ffb
	TXVvPbPasKd53jVZzMa9c9NOdY8Qy/sBhFKTFA6/XZ2972fIsypwmGEi138R8/Tzs51KkOfLD6X
	5jTSO+uTC1wbhyRwImNP+jJNMAs5SOuMHJqZQqxsQ1ej/A4BDeo3IAnk6JPAYBwXW9x4J+dN9Fm
	Yjevu6EjhyaJYESYH8w5DD3sXJ6vPlsKCUKyfGQyLenVQMRII/ZA0vw7J4QsyZm/CsWrds2vFjI
	iwIAju3UWVt7d3NJpXR+9f9Si5wggQ/9JUZ/DhfCDTS1wY7rfwrAI
X-Received: by 2002:a05:6000:4283:b0:4e9:2d8a:31ff with SMTP id ffacd0b85a97d-4effbcc8640mr36720139f8f.25.1798586219598;
        Tue, 29 Dec 2026 15:16:59 -0800 (PST)
X-Received: by 2002:a05:6000:4283:b0:4e9:2d8a:31ff with SMTP id ffacd0b85a97d-4effbcc8640mr36720090f8f.25.1798586219074;
        Tue, 29 Dec 2026 15:16:59 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1401:eb00:f6ac:f9d1:6f57:bfe])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f17c8b435asm351436f8f.53.2026.12.29.15.16.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 15:16:58 -0800 (PST)
Date: Tue, 29 Dec 2026 18:16:55 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: =?iso-8859-1?Q?=D6mer?= Mete Kaya <omermetekaya0@gmail.com>
Cc: Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Jason Wang <jasowangio@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Subject: Re: [PATCH net] tun: purge the write queue when a detached queue is
 closed
Message-ID: <20261229181558-mutt-send-email-mst@kernel.org>
References: <20261228202335.412249-1-omermetekaya0@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261228202335.412249-1-omermetekaya0@gmail.com>

On Mon, Dec 28, 2026 at 11:22:35PM +0300, Ömer Mete Kaya wrote:
> A queue detached with IFF_DETACH_QUEUE still accepts packets from
> tun_get_user(), and with rx-frames set they can stay in sk_write_queue.
> When the file is then closed, __tun_detach() skips tun_queue_purge() for a
> detached queue. The queued skbs hold sk_wmem_alloc, so the socket, the
> skbs and the netns are leaked.
> 
> Purge the queue in that case too.
> 
> Found with Sashiko. Tested in QEMU with vhost-net
> leaving one batched packet on a detached queue: the netns was never
> released before and is released after the change.
> 
> Fixes: 5503fcecd49f ("tun: rx batching")
> Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>


This has a potential to break workflows where people
detach reattach and currently do not experience any
packet loss, right?

or for the benefit of an issue no one has seen
"found with sashiko".


> ---
>  drivers/net/tun.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/net/tun.c b/drivers/net/tun.c
> index a177a35ee..2780a8512 100644
> --- a/drivers/net/tun.c
> +++ b/drivers/net/tun.c
> @@ -643,6 +643,7 @@ static void __tun_detach(struct tun_file *tfile, bool clean)
>  		tun_set_real_num_queues(tun);
>  	} else if (tfile->detached && clean) {
>  		tun = tun_enable_queue(tfile);
> +		tun_queue_purge(tfile);
>  		sock_put(&tfile->sk);
>  	}
>  
> -- 
> 2.43.0
> 
