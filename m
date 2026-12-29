Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798557978;
	b=aateJZcIppR9wa1CsYFjaYSAUYiJWdkM9fWhI/SfvEvoU5QUX/3p2Hkz5KSFvlkbHGuz
	 q33nebNr0Q/bYQMJ/u527GDVLwu+QEAtJO0GWIg09ORiqphe56MJm7Mv89GX6gvzetNm8
	 /GOGNr6PUAN6xXTkulLRkHyX7k1D7OZHUWuKHevRx9PDEHRXscyeI5kVpZL826DBI3SJa
	 tCaNXTTqRDCZlMCjKcQRRbma3kSaAahRMPU0HPhieHVAX/5oQn/F6mPjrONnVwdGLoCvf
	 49NiWAtZgxqdOpzmM9/qcd2tKRYX4eAMaS400qj9j3p7o7Um3c1Az3RcN9NOIM4g+7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798557978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=EDKNHpcpbemLgkGGmVkD51SxrBP2BBni7VS8vVuWW8Q=;
	b=5C2WyBPumgyK1uT/5/8uC1DvV38nTvqB1oAuj+w91aNs88vEHMuFmC4KLpH7cPBNXoFd
	 9Z4icDiEndaWHMSsZbIj1XwWc/nWmtblstnXZP/iCCbteyQGd+vhQGSHWkGJfDcbTNcY2
	 uV9H+dsFWiowq8VBm8WRoyjDmrUrt1oI9AFUPUDb8vJCXbrCWvo8O8rn0oGWxKlgw5SkL
	 D6cCFQc3C2HTfNBpOsnnHQTdw3tHObeJDeJM0cYE+VhcTHa81cP970u9IqXIeSHhB+zag
	 nOjBp43e0IdHT2Da1QtCvfm6Y0AY9eUY4BW9+1B/Yb2udwda90Vc83FZLu4VZXZci1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=G+ceceAe;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6A72606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 15:26:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6A72606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=G+ceceAe
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso45401175e9.3
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 07:26:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1798557976; x=1799162776; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EDKNHpcpbemLgkGGmVkD51SxrBP2BBni7VS8vVuWW8Q=;
        b=G+ceceAebapvSLDF/Ce269ZfzY+hBK9DI5H98djuvXBTgekIuRbq+7xpKYQoUx44ek
         J6oxltm7jwHAUc5xe/IUjvo5BgYs5CVkHU2nlAp2t64ynk+aauGkTZil5A+6vOlsI49W
         anfUzTzud4SbWYiJ8bpoCYNmEQHrhvqO0ECd+IWJ/7shIat1PXDANmtmo9X2EX54eT09
         q7E0nyaD2+ulMufBkawIpeWkh568ND3FziQi057xKL92hkOaLgdDUBiik97SXdyVlxFQ
         66j0YP7u6q1FFoO/WEX82elgG01e8RWzzO+jaXKOoLVjxv8VnFnn+CQS3fhtqZRfed+Y
         sZqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798557976; x=1799162776;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EDKNHpcpbemLgkGGmVkD51SxrBP2BBni7VS8vVuWW8Q=;
        b=suOlC54HXiqsdg7hB3Xfhxw4GUsRlO1G2MajzkPbJhWtVAxmncrs4FYD990YMmFsVD
         ifVJHO89s5Lu1AGXXAnvnn2pdkCq+1zDqjrrMPa8KDIt3huZx5wfyJX9NAI6h5UW18lh
         103U4luMlkRXQ+vFGbiagJDOzqpxPWA0Q8vawTVJGRANdhIjelk6f4CQDm8s5kcVst+R
         Cm46Kwnfy3CxnTFyWQB22GLIOAadpNLlQ0V9y5jFjWzF0fdNOi0P3SAW2nILHi5kFE8n
         ISJu7jTXh21LbB5wOHcu2YzyrrGiBhx8egaWP/GzXeYtsgwsDdxhoSVdvQsaDOFDnI/s
         nYPA==
X-Forwarded-Encrypted: i=1; AL+hErEkeHQ1ujZ+Kh+iHU0G/EY5jAQB/RaL3f84eEHMe72jl/oLR/insQhzJ5viYKc4svj+ooOR3wE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuW8K50+tHHQnLO0B5B+tbMrNNlAzhryLidk7vz5nIDvCr7KKU
	SXR0veZ//+xxtVdayM+6DOm1H8OxytBgCsD6aFfpeqQUoJnZvI/sUQwFPtegE7BPjpQ=
X-Gm-Gg: AZFdTZfmsHYgemYNQAtgFS1QthG+/1jdc2ugBFql8TCpGMlBnsL/kFf+nBj1/WemclQ
	zDZOsIbUvYeUk1Xz2zLhHqsmwuEtBPWm5P0AJopChwDwGMNa6ARigRfwdc+j1JsWqK/EOyw2uLT
	jI+aG/tZOJHVGwlNo+nwH404Lp+msDAXwqm0RdxBjXfsraioMqweq+/ztlA0caCXDPArwlVSafU
	krBDJ9MzEX+8nhhoIKt51aEfcVwDOcpwY4uEzJMRZq4gTvKfgnP/loQCFsB7+VBxB/Tmo5tcYac
	cyz0MUJ9cgV3xR2XivQIJG2t2xvBAJVNln9Vu7p52vN7ozcSdTlnvnPAD79Zu7oZb9GpA63MbhN
	EZaFnMkUiBor/li6w1eeatVhX2gmuwwWdxLf7VPsZJfLWTZkHUluICp7unEAik0v6YcGQ5gV5F8
	lflNzoMi3diMXdaG3QAboPZCRu7xCppKvBkLX+x5LT26HsdYkA153ywlxA8TBNRknlJclG00Rt2
	FiHQd16dwLSOQ8KieRUwNH1hjqZSPKT9s+7UCSmQHQz/5WIIqr47Ne4lb5QQu6fOGhPT/0n5wJY
	2CwdBY4v1i7mjzdTobedIqmLPPy9tLrWQ7hX3Ie89AS6DoBMyl0lwwk=
X-Received: by 2002:a05:600c:4e89:b0:4bd:b7cf:b1cb with SMTP id 5b1f17b1804b1-4bdcf8cc990mr389086195e9.20.1798557975912;
        Tue, 29 Dec 2026 07:26:15 -0800 (PST)
Received: from [192.168.0.102] ([109.160.72.185])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf61d5esm809288765e9.0.2026.12.29.07.26.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 07:26:15 -0800 (PST)
Message-ID: <16aaabdc-44db-4410-8944-9b751d3d371c@blackwall.org>
Date: Tue, 29 Dec 2026 17:26:14 +0200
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
Subject: Re: [PATCH net] bridge: Pass STP and LLDP frames through the LOCAL_IN
 hook
To: Ido Schimmel <idosch@nvidia.com>, netdev@vger.kernel.org
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 edumazet@kernel.org, willemb@google.com, horms@kernel.org, jiri@resnulli.us,
 bridge@lists.linux.dev, karol@lacina.io, stable@vger.kernel.org
References: <20261229112549.769437-1-idosch@nvidia.com>
Content-Language: en-US
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261229112549.769437-1-idosch@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/29/26 13:25, Ido Schimmel wrote:
> Frames sent to the LLDP address or to the Bridge Group Address (when STP
> is enabled) are passed up the stack on the bridge port without
> traversing the bridge's LOCAL_IN netfilter hook. Only the destination
> MAC address is checked, so any frame (e.g., IPv4, ARP) can bypass the
> rules configured in the input chain by using one of these addresses.
> 
> These frames did traverse the hook until the commits cited below. At the
> time, frames accepted by the hook were re-injected to the Rx path with
> skb->dev set to the bridge device, which broke the kernel's STP and
> lldpad. This is no longer the case since commit 3b2e2904deb3 ("net:
> bridge: fix per-port af_packet sockets"), which made the bridge pass
> such frames up the stack on the bridge port.
> 
> Fix by restoring the original behavior and passing these frames through
> the hook, like the rest of the locally delivered link-local frames.
> 
> Note that BPDUs and LLDP frames are now subject to the rules in the
> input chain and need to be accepted by rulesets that drop or queue by
> default.
> 
> Fixes: 56fae404fb2c ("bridge: Fix incorrect re-injection of STP packets")
> Fixes: baedbe55884c ("bridge: Fix incorrect re-injection of LLDP packets")
> Cc: stable@vger.kernel.org
> Reported-by: Karol Łacina <karol@lacina.io>
> Signed-off-by: Ido Schimmel <idosch@nvidia.com>
> ---
>  net/bridge/br_input.c | 12 +-----------
>  1 file changed, 1 insertion(+), 11 deletions(-)
> 
Acked-by: Nikolay Aleksandrov <razor@blackwall.org>
