Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383924;
	b=IBqGlOc9dEJq0gtEYKdZX1ADhd9zQWsoV1oK+ewMtl54znwqgPlvO8QiG3OO0E31uv0j
	 oGS0X+5krO40QKT1SA8EUmTNsqdWbHkBO0Hk3IRrpFlnt4UBVqzknee9l8tPE33Wza2Cs
	 PgIgodjzHm2vwLKqmb9Wlu5OAKgohvHu0b6o6uj4LS4AU4uOts5PDxYpK7Mr/ki5etwm3
	 bkfA+hGpOBzc3hQipsnXQf77Q3cERUQGvnRH+Pcs9ssl2wyOssPjPLf1Y0zIE+CnF0S3R
	 UPKgezuN5VNT51kwaZAZ9ydI9hJ7vbZYn+f9s5rQApf2cLIFhBzN31QLFX/ao8xGeQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383924;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=A8/8xCkTzLHGU4WSktH7WYq1We0n5pcfp2I67KP5uJg=;
	b=pvsRLP/N8AF7wV3hs0bwmATDb4sqjjnBF+b1eRIf6aZBV0v8gYh4jcBfwfm1zYkhdhV4
	 cTB/f1oGXKuwANdE2YJPZ1ikSjyjqxPodwKQcOu2tN9rxqDBecvy7y6JidFof/CtEgLSL
	 GH7Aq5IIP0PvnY9hyxa0QAqdUEDhUNfcyujVKm0vAe1HUuyCN4nzde1ExrqqcFg7oJoTu
	 omZUqrFaDjYBhZnl3/U6lXXm9mKZFntveS0uf7DYPibbPlEhmxkvTN3SX9/dHQFtQ0pxE
	 ugCMosjBlzxngM5Q+E1qpmgwa+Fsl0ZTyjiWsJ5AlpO3omAEJfDcd+lgmHQlBPUFi7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="Xl/PXQvq";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=EzpfXPSC;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 443DC606D58D
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 11:32:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 443DC606D58D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Xl/PXQvq;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=EzpfXPSC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796383922;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=A8/8xCkTzLHGU4WSktH7WYq1We0n5pcfp2I67KP5uJg=;
	b=Xl/PXQvqwsWBofxfv3j0HMGAQEtjXYFb9XG13nLz5mlS+EzDa7HM+FjgH5UDuIfZdz5urR
	LwvEMbH1A3IW11R9T+9wb1SBj426wjXyti6ms40pcPxIN+Std90UIybT29G8lZd1BgTuQM
	PXhHsQ0VKElbHJ65VecXOUouqcRH13k=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-592-Xy-50KP6PGity8sM73SEYw-1; Fri, 4 Dec 2026 11:32:00 +0000
X-MC-Unique: Xy-50KP6PGity8sM73SEYw-1
X-Mimecast-MFC-AGG-ID: Xy-50KP6PGity8sM73SEYw_1796383920
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4beee84c431so619577f8f.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 03:32:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796383919; x=1796988719; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A8/8xCkTzLHGU4WSktH7WYq1We0n5pcfp2I67KP5uJg=;
        b=EzpfXPSCGHZvaDHCw7r53Sxb3SNHSCj5dYrmouUTiePHD2UekaKFC41wTKUMOxFee1
         Pb+xcBZh6QY1/YTgVwmojcVE7Sa54/nG1qSSXe8A0mP7bhYnKDkvifBBpiwZA2dcDDgX
         O1MyeURfuGWd41089yWAA2AgxkZbv+1bySCR/9mzd8KZ7P/vSU6zwANqgrv2pUJ3Uc53
         KIJYSHtM+iX9uQpdY6GG7BzsN1ccpb2vgZqV0qPc2nvhRQFnBb6m90uigWMFlAHPzVL/
         5DZfXckQNncFKgKRo2Cw7BF+QOlmtbL7CTEDUkBgznbosiO9afueXta65YswBme+7RnJ
         l+Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383919; x=1796988719;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A8/8xCkTzLHGU4WSktH7WYq1We0n5pcfp2I67KP5uJg=;
        b=O+PFn+O1SjAv0uLRIBYFahAZ4KYmzoZlPkygAxNrM/KYBqEXIIhDGfM7nyJRH6yFUD
         qIxZl/oyMTujFIqBPHAGzreyw6OAz5/JUSr8IsaX8JYq4Z/OFx+J8EH8hwZO5+Sk+9ro
         tz+jnH/qNINIve/VAOUM1VskEomW1UIr1lrLZO3ftrQ3HoPCfGJ9JXhSoPQ8mxeiII9R
         zXZ/OU1iXL9RkCToOKyGdDuBadPgVKTsAKH72ce6N6HgNoXNouKpp12UHCSqT123w4mA
         zM3MH8BbneJSE/QUkAgNIe+XD2WdjoeVLaHqejKGsa0/UYLHXNIhMUPWifDm/500tQJh
         5Ohg==
X-Gm-Message-State: APuU4Z+xIJIwUeADfUXikyzzIh6Oldn0Qt48svxx5NZU6iGSbGKSRGTC
	10vamrSL8njXokKGpi7B5TiKiorM4/mDxbH+beUem0gg9EeJUwEJ1J7Sq/ugsLMBzLoHrwmG6pL
	5bbP/LNvLY3J/lOLHHIRo9ekpCdc7KS01HI/voSseP9vhmyafFwRy5VGl2A==
X-Gm-Gg: AZFdTZeAz5KCmat0FnC8AmhOdQk/jxweEfGDHPrpQSfqQ44/zFUCp3xTjwEipESLegW
	Uin2KTek+TMlpZBkauUR0mx/PYAkDal1JGUQe8cQMAeOlWPEQk/0ixmqeXaGA4BnagvXxIuUa6k
	3nGuJ10r3Mwh+PfwBElkLXvtLp35ldVnVGebSGLbELSJzis2kClykDuIIQ6JorkdqZhzjui/Naa
	t2AKlJL4ej6zlOrAQhwXAwcf/8Zx1vloifRzXbGqkxJGbWAqsrzTe5EV9o/o3sVvz4lPEE0hcFV
	jK1t3rwbESuhM75zZjZnNGoISdh39UmGwr1g4oLBYmQGodkzYL+TxAE/YVTGg71pOTwwQ2Peu9m
	U0HcQ65AHlOkp+u80OksWHofQzk+dN+kQoxFXDlkbsUotMwWU7YJc241iRpcARXo9qSRNcC/4Gu
	BC2OaEQdgyctcPEx/LLzB3jlCVSK1yTppma4vIh3miPYs=
X-Received: by 2002:a05:6000:4209:b0:4d1:3fc4:c6cc with SMTP id ffacd0b85a97d-4d1ea3be936mr4030017f8f.15.1796383919639;
        Fri, 04 Dec 2026 03:31:59 -0800 (PST)
X-Received: by 2002:a05:6000:4209:b0:4d1:3fc4:c6cc with SMTP id ffacd0b85a97d-4d1ea3be936mr4029973f8f.15.1796383919243;
        Fri, 04 Dec 2026 03:31:59 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174fe6fbcsm4745646f8f.58.2026.12.04.03.31.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:31:58 -0800 (PST)
Message-ID: <b8d8c7ff-1847-4f8b-8219-5f7d34560f7e@redhat.com>
Date: Fri, 4 Dec 2026 12:31:57 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] bonding: check slave xdp_features in bond_xdp_xmit
To: Hangbin Liu <hangbin.liu@linux.dev>, Jay Vosburgh <jv@jvosburgh.net>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>, Jussi Maki <joamaki@gmail.com>
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org, stable@vger.kernel.org
References: <20261127-bond_xdp_xmit-v1-1-c2a7b622b95d@kylinos.cn>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261127-bond_xdp_xmit-v1-1-c2a7b622b95d@kylinos.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/27/26 04:08, Hangbin Liu wrote:
> From: Hangbin Liu <liuhangbin@kylinos.cn>
> 
> bond_xdp_xmit() may select a slave that bond_enslave() made visible
> before bond_xdp_set_features() republished the bond's xdp_features.
> Frames enqueued in that window pass __xdp_enqueue()'s bond-level
> checks, and the bulk-queue flush later calls bond_xdp_xmit() without
> rechecking anything. The selected slave may be unable to transmit
> XDP frames:
> 
>    - NETDEV_XDP_ACT_NDO_XMIT appears only once the driver's XDP TX
>      queues are up.
>    - a linear-only slave receives multi-buffer frames enqueued while
>      the bond still advertised NETDEV_XDP_ACT_NDO_XMIT_SG.
>    - with no bond->xdp_prog, bond_enslave() skips the capability
>      check: a slave without XDP joins while the bond still
>      advertises NETDEV_XDP_ACT_NDO_XMIT (built from the other
>      slaves; __xdp_enqueue() never looks at dev->xdp_prog) and
>      bond_xdp_set_features() drops the flag only afterwards.
> 
> Apply the __xdp_enqueue() contract to the selected slave at xmit
> time: require NETDEV_XDP_ACT_NDO_XMIT and, for fragmented frames,
> NETDEV_XDP_ACT_NDO_XMIT_SG, failing with -ENXIO otherwise (the
> caller frees the frames).
> 
> Fixes: 9e2ee5c7e7c3 ("net, bonding: Add XDP support to the bonding driver")
> Cc: stable@vger.kernel.org # b9d460c92455 ("bpf: devmap: check XDP features in __xdp_enqueue routine")
> Signed-off-by: Hangbin Liu <liuhangbin@kylinos.cn>
Given the 'broken from day-1' status, and the mostly theoretical
nature of the issue, I think this is net-next material.

/P
