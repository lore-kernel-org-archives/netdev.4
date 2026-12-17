Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489741;
	b=sC8biyNJ1F+M+U/VjgvS8ptWkTNzKLjY0QcUsvQe5A7/TgneAyrNjJ4I6WH7abF7AYbK
	 AslDB8jKOwyUVD/iLEwq+XjYKBz1W1UTKV8AViSlnzpb9rc6N4y/wioX+8HucxtrKld2v
	 YEw2cAnxt11iPYZn1YYrYXV/rEaXVSf6sMp02LIrZVn7wvncOd+l3bZF3JbzpWitIb5pH
	 TSoIefpM5xC9VKwnXKbfgoNL9dbwF15/DsYED06zf8Ap2e7qsW0KEmmem9wMvbth6SRDj
	 Jr338lUIA8l7EbQJUzep1iQG3sr9dU8itusS+tN4LCal8vFF9w0zjgRbQQHctRMpntA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=VYJ+BMnrgGoW8KfYN06ZLp1v8ueHEhpE1Syh5bhtDVw=;
	b=oxXhhIHmu7ADVaIIkhI7UoJ8+LxvULxbvBvthhvDaeDvsP3TKVTrCR7K4B77p1eyxAVk
	 AaXEDrjhyva7R6pNep+SqvzWlCVr7q2QIiPbrobbcALo3gu0OidYJIlFrqRvsF/26wZrw
	 oR74MjUS1MmI8cjSLeQs5KKfhZ5zrmbKYsxnKQEUeKXcw51OYOx/Y/xI7/lfO587YL79D
	 NekPc6gqqy0g5gOPVavgCYmWujx7jcb64KegEFNCjE09iZRopXVzBkm+bo9H0pD0bVSvb
	 qEjaVpknP+MEoDFrzlbeuKnvX5Atq+g6kv3MBUr3u7XTkXylgt/bHWiXrvNUg/0ZpDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=ixOn7lBC;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0CAC606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 06:42:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0CAC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=ixOn7lBC
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so3694695e9.2
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 22:42:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797489739; x=1798094539; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VYJ+BMnrgGoW8KfYN06ZLp1v8ueHEhpE1Syh5bhtDVw=;
        b=ixOn7lBCx5bHeM9cTEbEEWY+349N3qdxiVLZcAwbaFjPjiH1RUpue8U1CJP9M5+EMF
         iZ5D9ec/QHGXCEntcTtk7rhOBkgP30gOfAZSQ4znMVQyyqor29R8C5KebOxwl2fcDz0Q
         ZNd3UEY7c3W/qaaANVQeaziKEfX8RRsg3mB3kqKjs1ixnS16gJNsTSB9agAop0ZGRwF8
         muyPG/AjYsDj6GYKxYnjL8/qQggmD8qBqidwJVFgR3m+SHQ+gvT7kLAsrGTdEJQhtwKi
         p4DheM9d5JcY4XId6RISOaXy9NkKXlrq13efnr8RMOBPsTTS3GBK02PvRTHyPfxY7IPy
         h7eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489739; x=1798094539;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VYJ+BMnrgGoW8KfYN06ZLp1v8ueHEhpE1Syh5bhtDVw=;
        b=RMubez90IJdtPyBoxPVHfObz50Nejd8xNVPHmHab4Zn8gMfWdYad6iw2Az/vRHo5gw
         nCpuTgKJhl5TPlne1hrmMYw/QRelqqLsQE3y1ylPtdSLzsgYkZegVfe816/rZSnSCl1B
         ePgePCGILsuHyTf9/0Mxqh+5qHrHParI14LAPeGgcCad4bEpbFgNhrGQGjUiMWqdkIqh
         zh9weAFmUonh5KBZkcyTWwNOlrP5yz6jgwRYtuwDjW+rvGP+eByM9Gt1KBsp7PvqVtJj
         jw1GQ6hkD6GQpS3uXjjZ3kVzHfcDzRaZ8d8N6a5F494rrKW2JgrMkPMh3gHH1/xXF3gU
         /GVA==
X-Forwarded-Encrypted: i=1; AL+hErEEGFg56QadAOz0Rp4MmBmAR5RMiI213BBFmbFxUwgC4C8vuh7j4HgH/Aq8+jarozpyNBjWV0c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqHt9PTQVPd/rdFpSRlywcd5kaUPE4pwMYALNJqYKaMQVflO+o
	LOXOeTaWADbEJyNk2+PBQ0roMd3Iqncl+xiYC5HbxY1pIYGfLIvRY2Q+/LGVe8FHN95k4M7gXV+
	0Xojy
X-Gm-Gg: AZFdTZcOL8Cj0bGXysf6MmIiIGvg8GvUkSPx39X755nviGNznEgMdWIHeNqIybb2VFM
	//dFtDh10lNl1DpVeB1FtZ3MjGyj32zhlu1Ec7pCXvTcLfRtwOuh61DUtzxVHptQErH4gv28jkm
	Lb7waiwSwoOZrweZbC/emcwjyYbt6aD8ESzqchofApkfmWBz/GHf/gEwmuEeGXK7hJVRVOXxcBU
	DMjuN2aopDIXCQsVKJ5Xp0/mbTNVhwlLH5pE+P/k4YTWY71Iv/deSQcHZJwfiPv2lO4RHIVkuiw
	xLsrQepGREZqCMT0Z350Lmoum5w8shGsvduaPBetMwH84xkDz2dKKLKv8MGgtTKuix+ZQoukwCZ
	HQvm4nIhemnJHvWn5m2GfYGzA3CZbDv+uxcxzL1MhftiWHhrLHICfdJ4yEo5uaVGx8Vwr85akWw
	LLIUpTzmgVVCPeQMffoY3rEGlmqQpwNXfNwJhYT/GQ1ONo7S2/P3Ow9xEetSsD1vwbnZ3dN374O
	3+T3sqQwp17tqCtocwp8KmkUpDYX+Vof26QnxZ/qtI66bw3JHvPOTGXbgUsggDkGOiRYJKMdZxM
	f5RQLvUbqBB2pTcV6IARaZjFOlIHc+S3E8NqdsDxK4TC5/jDPsg4w3sRBdn+zJjEo+nPT/Oy1Hz
	v4nzQ
X-Received: by 2002:a05:600c:3b8b:b0:4bd:a0a3:4dab with SMTP id 5b1f17b1804b1-4bda0a34f72mr5993075e9.29.1797489739108;
        Wed, 16 Dec 2026 22:42:19 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd934852a2sm53711445e9.2.2026.12.16.22.42.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 22:42:18 -0800 (PST)
Message-ID: <24ac407f-ebbf-4453-9531-ac53a8cd94b6@blackwall.org>
Date: Thu, 17 Dec 2026 08:42:17 +0200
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
Subject: Re: [PATCH RFC net] bridge: match the leaving host when shortening
 the group timer
Content-Language: en-US, bg
To: a2071264258@gmail.com, Ido Schimmel <idosch@nvidia.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Cc: bridge@lists.linux.dev, netdev@vger.kernel.org
References: <20261217-bridge-m2u-leave-v1-1-458a646acccb@gmail.com>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261217-bridge-m2u-leave-v1-1-458a646acccb@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 17/12/2026 04:04, huanglicheng via B4 Relay wrote:
> From: huanglicheng <a2071264258@gmail.com>
> 
> With multicast-to-unicast enabled, a bridge can maintain multiple port
> groups for the same multicast group and port, distinguished by source
> MAC address.
> 
> The final loop in br_multicast_leave_group() only compares the port before
> shortening a port group's timer. Unlike the preceding loop, it does not
> use br_port_group_equal(). A Leave from one host can therefore shorten
> an unrelated host's timer to the last-member interval. Without another
> report, that unrelated host loses its membership prematurely.
> 
> Use br_port_group_equal() in the final loop as well. This matches the
> leaving host when multicast-to-unicast is enabled and preserves the
> port-only match when it is disabled.
> 
[snip]

The change makes sense and it seems this case has been broken since mcast-to-unicast
day 1, so I'd suggest targeting net-next.

> ---
>   net/bridge/br_multicast.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/net/bridge/br_multicast.c b/net/bridge/br_multicast.c
> index ae4fa050b..3ea377643 100644
> --- a/net/bridge/br_multicast.c
> +++ b/net/bridge/br_multicast.c
> @@ -3833,7 +3833,7 @@ br_multicast_leave_group(struct net_bridge_mcast *brmctx,
>   	for (p = mlock_dereference(mp->ports, brmctx->br);
>   	     p != NULL;
>   	     p = mlock_dereference(p->next, brmctx->br)) {
> -		if (p->key.port != pmctx->port)
> +		if (!br_port_group_equal(p, pmctx->port, src))
>   			continue;
>   
>   		if (!hlist_unhashed(&p->mglist) &&
> 
> ---
> base-commit: c4d02c5edb1218ccb97c886b0ba2034689c677dc
> change-id: 20261217-bridge-m2u-leave-bbcab0c8e475
> 
> Best regards,
> --
> huanglicheng <a2071264258@gmail.com>
> 
> 

