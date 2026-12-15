Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325872;
	b=UzwveC78CpFBQxKSAVccQgaab3YJQCb+RUn/5ZUijMfjCpHWfsPEpwig1svOY7JWj4Zc
	 D5rgyznpbeQOBXL0FoWgLEnINdhiDrumH/2N+xqkFuoEeUl4WSNx58StXxGnhRIolJjt/
	 Zc+pxUgxN/s89UiiIeeKGdTVAWpVI9+bM5XG09sRC5UY2V3Lb4mD/z9TkGdpFqcXS+UBK
	 CZQbxvaR94jLRdNUqncqYhb3QqgKoIdT6gx9TDkoOAU726wmjKrb5NjhZziWuIBFuQ+jj
	 c05yXHBRvt/yYIn5BJsUJDV4zW2OwN4zN3mhJy3vcnTavW48/ulwGwKXO9EisKiCTKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rFz+AXK6LkhWLU033Q4tN7zmu0AaKXhfn/lOnBZY6zw=;
	b=ezkaJO2GkeYZG4F2CmGc1dAvA7gl/+YdV4IaVCqiro0eLfwvKEZrW+OaVIafqMW+AY9o
	 2LlYptYAq5+zCqjUgw4ujPQ/LbgSvNPOUMMjAVl4J03GXrYEE8kA5uSFU6ZkKhTQq5t1S
	 WFXxW1Yv2PgGVSeVMI/HhE5jRWRwUnGcgdhdBjFVUhNgtmxs2fYwOzp1zjzCHtyuQXgfz
	 fHvqEk0YM0vajp7QDdA2+KakpbCNRdC3SFPBFwZLltcYSJv3ULcis5OFXaJzJM7eURZcL
	 Sg3FMOAyazfhc0pvp9qaNDWOkuEl1Q25+HFvoc6c16jad1l2S23bgDA4wEHYqZL2KZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=F0xvcMGG;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B04AE606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 09:11:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B04AE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=F0xvcMGG
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso584859f8f.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 01:11:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797325870; x=1797930670; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rFz+AXK6LkhWLU033Q4tN7zmu0AaKXhfn/lOnBZY6zw=;
        b=F0xvcMGGp0i8/0zmOObf2viyi5PI76E9tXL37Sfiu7pG4HJkHeag+XM18pChgNSYZp
         vyeyQQ4ev55Cf7zNCzbS6/uI/5MDJCRFFYj3WSUaDrdGzaT7S7RaFXlLJL2Wnts4Xwe8
         D8dxY9Ije1h3o6vPLAGu//Evlcdg7uha00v58K8d14EKYGxyeYcHMx8aj/OSw/cPdj5U
         JIusG6oZMctAF7msp4qwMXOFuFBQsnm0pDBjreMEoL3cSbvV9XeJRVqZbr9Uv8zL3iMY
         6SiU7CZYptSUnBpIi1GD9U2WopOSir05zK66wkFXZUvzIrs15Ckgz2a0aFVxobE2PTvR
         lh7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325870; x=1797930670;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rFz+AXK6LkhWLU033Q4tN7zmu0AaKXhfn/lOnBZY6zw=;
        b=h/nvFuiECocZqoScmBE6fhhv0bgGpCliOjFUJ8ZMnsm2fU03nsZ+rBwAd/ppvQMZOe
         ddMaWSy1IYRU/QM5V6A3+apHdK1yBqjqdBYzAdP5RwEG9AYsBqbZse/NrkNcmZuQkaXD
         IuNUXAldecdZgOglFPor3SASICkEjPEvCsGTFv4PfApFd2Gz5fMbDGu9txPE9VyzEXN7
         fuRmAAGqYWiQVAM8yhkrG0mDMz5HE3VBVd5uDhVD6V1f9wUyTuFzOqXbjIGlPC8RWaCr
         myHsioPb7B0s0CdxxumEtGNh3pUBnHTJRDz5lTawf7LGrD9liz0TDy/WmAMo866GA7eT
         F5TQ==
X-Forwarded-Encrypted: i=1; AL+hErF36Pzw6MNC77E99AhRehhUhPEqPwIjw8xVkYOr9dtcvA0hG+tvIp5wyxxdYAGCpwkY0yd2z3c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGN8weMIhwpfbyYfzm4YhnZVMleDlMp7CNlKYMt8/HDRSHyy7xk
	XIZS78VXIh3IbSrk6RxMT0RhonitSQMFM+iY5ouDaybA47cHksliLb5ZKDoPG1sC/WU=
X-Gm-Gg: AZFdTZf74jYviXASD/9yqygxyLQfiN9Yf1PQ6z/oNW4DfR36AR98/cR9SWrdMTj+6RQ
	Mo9VS2reIj/KXDIA1PnCeHD1cano4s60Vupd9hIHHrPvzQdIdycj+7FSM9O446fx3yw6/xo9lVb
	zER59tY+Bn9s9WXQ48o5fyCa1EMFIu4zDa2pwv8huAbuYbchvyjUteAHe8xyIZUuwMTvjF/llMC
	ZDda/qkAyE+OAJ7yed9omv3OqZxhL1hdK4cATJf84Fnz1lX5e0Zv27V7T7XqzbaZ/tuoQ2LGm77
	0FPtQx7lVejDTq234Q+5aU0qurSVB9GsODeXRkqbZHyjB6iBwN13wzV5GLw90vAxKd+/EHg+K7i
	fhni1Sv13SC/uVYjjmXeN1q1SrhK7cNrTUvgsk6oesc2Cui9tixWI/ZABGL99nlHDOwGi3N/qpD
	a9wGxRu8MF/z21Bmosbz4u1ixcXBBNnS6O1rZnSI3o6N5G+AhcSrm7Zowg/1ZtDnU9P/y4fq5Vd
	2HAko4A7dqzA7KmGKutroTwc+cM3rKTIHhv4doKrYiQJQ61z5p/ARGgzXKL79C3cMXrewTPlOJ+
	HhEq0LNxWYy0waYIwsBowS1Rio3y0ObObuWeIjdZX10BC63oJv/E9SPU9wUf
X-Received: by 2002:a05:6000:4b09:b0:4e5:3ff8:841c with SMTP id ffacd0b85a97d-4e906644783mr3576262f8f.31.1797325868705;
        Tue, 15 Dec 2026 01:11:08 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b07sm2229986f8f.19.2026.12.15.01.11.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:11:08 -0800 (PST)
Message-ID: <2c33deaf-a740-47e1-80ff-c175571ec39e@blackwall.org>
Date: Tue, 15 Dec 2026 11:11:07 +0200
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
Subject: Re: [PATCH net] net: bridge: switchdev: replay all MDB deletions of a
 leaving port
Content-Language: en-US, bg
To: admin@wizle.tech, Ido Schimmel <idosch@nvidia.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Florian Fainelli <f.fainelli@gmail.com>,
 Vladimir Oltean <vladimir.oltean@nxp.com>
Cc: bridge@lists.linux.dev, netdev@vger.kernel.org
References: <20261215-mdb-del-replay-v1-1-70a5b248b604@wizle.tech>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261215-mdb-del-replay-v1-1-70a5b248b604@wizle.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 15/12/2026 06:35, Anatoliy Oleinikov via B4 Relay wrote:
> From: Anatoliy Oleinikov <admin@wizle.tech>
> 
> When a port stops offloading a bridge, br_switchdev_mdb_replay()
> replays the deletion of the port's MDB entries and stops at the first
> one that fails. The entries after it stay with the driver, and nothing
> deletes them later.
> 
> A deletion has nothing to roll back, and the caller ignores the result
> of the deletion replay. Go on with the other deletions after a failure.
> 
> Tested on dsa_loop, given test-only MDB operations whose first deletion
> fails, with three permanent groups on a port and the port then leaving
> the bridge: before, the driver got one deletion for the port and none
> for the host entries of the CPU port; with this, all three for the port
> and both for the CPU port.
> 
> The change, this message and the test were written with an AI coding
> assistant (Claude Opus 5.5), which also ran the test.
> 
> Fixes: 7e8c18586daf ("net: bridge: allow the switchdev replay functions to be called for deletion")
> Signed-off-by: Anatoliy Oleinikov <admin@wizle.tech>
> ---
> Split out of "net: bridge, dsa: pair the MDB additions and deletions" v2,
> as Nikolay asked in its review:
> https://lore.kernel.org/r/f3c31a1f-b250-47a3-94c4-370bbb49277c@blackwall.org
> 
> Unlike v2 of that series, the MDB is still not replayed with multicast
> snooping disabled; that part goes back to the series.
> ---
>   net/bridge/br_switchdev.c | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/net/bridge/br_switchdev.c b/net/bridge/br_switchdev.c
> index 10f3aea6a1f8..40465d4a800a 100644
> --- a/net/bridge/br_switchdev.c
> +++ b/net/bridge/br_switchdev.c
> @@ -767,7 +767,8 @@ br_switchdev_mdb_replay(struct net_device *br_dev, struct net_device *dev,
>   		err = br_switchdev_mdb_replay_one(nb, dev,
>   						  SWITCHDEV_OBJ_PORT_MDB(obj),
>   						  action, ctx, extack);
> -		if (err == -EOPNOTSUPP)
> +		/* A deletion has nothing to roll back: go on with the others */
> +		if (err == -EOPNOTSUPP || !adding)
>   			err = 0;
>   		if (err)
>   			goto out_free_mdb;
> 
> ---
> base-commit: 548a0565220f0d095aa203f03f0c84dd33f5cebc
> change-id: 20261215-mdb-del-replay-75b9f55bd6e1
> 
> Best regards,
> --
> Anatoliy Oleinikov <admin@wizle.tech>
> 
> 

Hi,
I said in my review of v2 that continuing after a failed deletion makes
sense, but I missed that the deletion replay does not necessarily match
earlier additions. The additions are skipped while multicast snooping
is disabled and are not replayed when it is enabled again, yet the
deletions are replayed when the port leaves with snooping enabled. In
dsa, host MDB entries are refcounted on the cpu port and shared by all
user ports of the bridge, so a deletion for an entry this port never
added drops another port's ref (and its conduit dev_mc address).

Today the replay stops at the first unmatched deletion that fails
(e.g. with -ENOENT) with this change it keeps going and can drop more
shared references. The additions and deletions need to be paired
first, without replaying additions while snooping is disabled and this
should go together with that. It should target net-next anyway.

Cheers,
   Nik

