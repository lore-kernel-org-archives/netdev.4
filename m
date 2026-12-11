Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011405;
	b=2uZ3qPaqPO5Qu5YE378mvRG4GHUlh2W7/S++27GIogxdm2BmpZRvToJ8HjAkFoTqYG+h
	 97jJoaO0IsEGpIzC+aPgDQJFXTYA7JGvpD/FZQHJZhpZBd6AUmTk5PiC2JDngg7BcnQwo
	 nkw64VNEz3y+3uEa6W2mAC6IKF1/ZI+6qjDZQ9Mi1q0S8mx93pm1UMR1rgPW2ivbEkikZ
	 bMIcWR9EtyA2LJnUEhiodyJMj6d24vk5SrarK1Q1bGR3xcvxHuoRF9NjWd1dYmPP94K3P
	 OvzlrETcInsxloK3Tf/LDjAJJYkqgWJV4YwmiFsh3zGWyapoO0w6V3oj/b43Xhth2Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=PllQwwssw4MQ+6NeQbWeGT4O+gwM7ktDvtG4DPV2VMg=;
	b=k+HhCjArcHOwoOQoE5Lciuip1FigI6iD/fJIqME+nNUA1Nhf6DpLdwBVWKuX7THrpZFG
	 1TWwsIG3sZ1IkzfXdl/Sjt2Oaf7zGCzWfQ7JokoNByns4vU2Puk5rTFv3Fqm3bTU4R1H+
	 Ez/IakG0XXUvClccWllRszrx1lOgq0lJvpoWpR4BeOVWYDvMAniGnY6CtLXmrBu2VmnMo
	 U+JsGFNKCEkUMAU1hPvqBsnqG7hAMJMjCWvpVmMkWDwbArzSeGQrAdHKcJc13US/ghjC0
	 GRLsEbLQmkQ+rVpLsxErs9R8bUYVl0rFP2YqOBwdgYSuENPRyeqAlAsDSg+y1myw4Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZDapJu7j;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65CA5606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 17:50:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65CA5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZDapJu7j
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so858076f8f.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 09:50:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797011404; x=1797616204; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PllQwwssw4MQ+6NeQbWeGT4O+gwM7ktDvtG4DPV2VMg=;
        b=ZDapJu7jS/5L2vWIscbFVb8fUuHlK16337d3yeiuonm6LgX9Mumsw7AhePZVZkn4Y9
         Vncu7Tm/qhWcI3jM760KSThBhZzODTl5aY4OwD28kHQgA0ydGIoReM3myT0ekJCw08VX
         OkRMiUAWRcg6rYlOdhpK1rbl4YprHZzQdv7g2dFyigwtzkG0aHexx31TZuqF+AIXKrVd
         5Igj4uBpLWfI80k98MnOX+L+55ULunhbceeT7ggC/6Pq6iEBGASM2We1KeF0TXuv9D35
         UT9hmQ5hTwMFZmMYIf8GGZbkt7WOf17klrv1NAZkujRLrHDe2cEs7t64wMURd2o11Y4G
         IbBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011404; x=1797616204;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PllQwwssw4MQ+6NeQbWeGT4O+gwM7ktDvtG4DPV2VMg=;
        b=iHp2an5COE+XAVqQdUX1MA28u6Al9vjSAeAiyJ2UnrkrO69ZeKLTzdAYHPbpGvCTrt
         0inmykEB0mnYB37PmV2yyjO16fT3SRqZ5RHmitcmCFdc/sZvMdrXPaJcdWEfItSpjYJj
         WW1KNk/aymAMlTVM78Xaa1Bkemf0Gn0F83+CLwo8z3sYb7IsS9xkAoCTMsPec9XDPenj
         aGINABCbCvqj5MVJu4YY8xrjwaSGp34kI7z1ihKU9cH3znWN7/Po2+z7U/V+o1Neda95
         a/eBVSOySxBdgE3Zmuh7Cd73rfGTzxymNWlW23ngdo6kf1k3CdJhItwVWfMs0S3IDNW4
         spnA==
X-Forwarded-Encrypted: i=1; AL+hErELmeVAMTj3ws6TKE29LFNOYdlEUEKJEWrL0BATPpww4liNevEcyH15FTzggoaGdHSdSOAE6G8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHY0qiTn0NVlZx/JokQdtRFAj40rx4DhXIoItPGBc3M6o9Fku00
	52o4YIzABUO0kPXNgP2ItHZJPt7zZh7AaxhDN1p2xw/Cj62mzNk+U3rg
X-Gm-Gg: AZFdTZfjYXv9FMBKxFhoiGlV01geu5I/lp5Y+LY87GSxU+ZnE8s6/MMLWPvuZWrvKdj
	3aGG5cR9P8T3WukJOlhxk5iGqW04STty4dNW4w0eYI3q0OkUrVag1SBVderRrKYp6hnqyGuOW+W
	dyZFuH+OccbsBfdvxAMzIFLGWaLx3mrIXQkuxetgJL5IRGr0zuXvswVFo56RMFrqdt9guTAS6ZF
	+/VWuDQF9VP/JSddVyn3OAhCFp07IQh4QaaLWIyE3KMEGK61caqzeEoszojm/N1hjGGM+AUM3yQ
	HpgMOmEJxNoF6gp0HnooHsfgKidyA5BKSrGSMPrkHttdNB42b4hKDu9gkcm6t42qBetUB/Gu61p
	3TT1dFnCE3FQqlAS6iN2tpzZitej0ugXFhBsZdjB6N8sMKzA6kZ1jUfks3vhFpFkDA1J17XqvWp
	9Lk7+NhA09ns8+bFGdxAxRqTzouqShGbU8QPdYZ5EGXu5yov8yWW/Rk3DWaVsrKsRP79dYBaANE
	cHvl5LXIIJn6dKlMSnXfGTgXy2ZcSapMPB7oDWYy4pQ1w+uGHi/n4+UJk+H8MGnfWH5DU+4ficn
	zeRnjsRq1c62swnH+JcDRL7vaz5FCJjbWGxK6cpwhndjW1+xm0XCNZ54AxSfkVPs/FDZ/qWxKcv
	JVcQQc9s1Hkn7FVCQs3Aw/h/4UAJb
X-Received: by 2002:a05:6000:4508:b0:4a6:67e2:5c6d with SMTP id ffacd0b85a97d-4e33d82bc82mr4403538f8f.13.1797011403586;
        Fri, 11 Dec 2026 09:50:03 -0800 (PST)
Received: from ?IPV6:2a02:a03f:a75e:9a00:da47:fc67:f4a2:99de? ([2a02:a03f:a75e:9a00:da47:fc67:f4a2:99de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34290bd2esm7540461f8f.47.2026.12.11.09.50.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 09:50:03 -0800 (PST)
Message-ID: <597be878-f1b8-413c-b237-920c0a56495e@gmail.com>
Date: Fri, 11 Dec 2026 18:50:02 +0100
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
Subject: Re: [PATCH net] ipv6: ioam6: skip inline insertion when the payload
 would not fit
To: Sasha Levin <sashal@kernel.org>, netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Alice Mikityanska <alice.kernel@fastmail.im>
References: <20261209020744.3733546-1-sashal@kernel.org>
Content-Language: en-US
From: Justin Iurman <justin.iurman@gmail.com>
In-Reply-To: <20261209020744.3733546-1-sashal@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 03:07, Sasha Levin wrote:
> Since commit 741d069aa488 ("net/ipv6: Drop HBH for BIG TCP on TX side")
> and commit 81be30c1f5f2 ("net/ipv6: Drop HBH for BIG TCP on RX side"),
> BIG TCP packets no longer start with a Hop-by-Hop header. ioam6_output()
> used to skip them in inline mode because of that header. Now it inserts
> the IOAM option into them, and ioam6_do_inline() stores
> skb->len - sizeof(struct ipv6hdr) in the 16-bit payload_len, which wraps
> for anything over 64K.
> 
> Software GSO rewrites payload_len per segment, but when the aggregate is
> handed over unsegmented, as on veth, the receiver trusts the wrapped
> value and trims the packet to it. With gso_max_size 185000 on a veth
> pair between two namespaces and an inline IOAM route on the sender, a
> 64 MiB TCP transfer doesn't finish in 30 seconds and the sender keeps
> retransmitting. With either setting alone it finishes right away.
> 
> Skip inline insertion when the resulting payload would not fit in
> payload_len, the same way we skip packets that already have a Hop-by-Hop
> header. This also covers packets just under 64K that the IOAM option
> would push over.
> 
> Fixes: 741d069aa488 ("net/ipv6: Drop HBH for BIG TCP on TX side")
> Fixes: 81be30c1f5f2 ("net/ipv6: Drop HBH for BIG TCP on RX side")
> Cc: stable@vger.kernel.org
> Signed-off-by: Sasha Levin <sashal@kernel.org>

LGTM, as it restores the old behavior (i.e., BIG TCP aggregates were 
always skipped due to the jumbo HBH). Supporting IOAM on BIG TCP via 
ipv6_set_payload_len(), as suggested by Sashiko, would be new behavior. 
I'll send it to net-next later (encap mode included), because I still 
have to add GSO support for the encap mode. Right now, SKB_GSO_IPXIP6 is 
never set, so ip6ip6_gso_segment() fails. Anyway, thanks for the patch, 
Sasha!

Reviewed-by: Justin Iurman <justin.iurman@gmail.com>
