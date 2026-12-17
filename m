Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797551304;
	b=YedefTdvCpSqAowBrDSrNC8D85Jy5VBZqM8sfY3CJcY0oqzN10boN9BnIBRgG5tdFLif
	 eyTk1MUpYprpVKG3Yg3s1OYUXaoLBQDaRcJ75TbQ8ssn6pJ+FXYh1A2jxv2y/3raKmU34
	 g2Qt6L/2jrzIxxOJnchLdbl7WYj7Xz7kd9HF8XeLedbCeZo9qQi+Q50Q5C1wwUCdWuOgr
	 TY/3Tkc/3/Hq9t7r/Pca9YaRWxrtyh/zoaavoRPB2UkDytLswPkv8SpyXJ48nX99s6X7T
	 +53WQlAIpybcaUxLzu49V3HZEvHZ9b4KN5MOqbOY2E2fuAz1jTmXPNTUDEFKuI5G5Ng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=vJBC5cs92m226jLjspe/hNtqWBrH0Hf8GmodX9QBrfE=;
	b=FvMm0/+rG96/uKuuZCOvl0vUByV0ZNRXJOmEvVSLSqpxiidwHPPCl5zOMmpK6XuQ5yNj
	 RZCSUIxj/qZ7T2qrIl6FjVVeN0h+0rMPLVg0eDvH++Yt8RWY0raX3TEFKWC+/E3aV6arZ
	 uz2U49oZCNIi55A2Vc/In8meVBJArsILbSABegT3dO3x+vSC4LDNr4/7TouY8hKjkOVj3
	 kD/Fn+FJsGcpSW4AIG7rISAIiBjI7cI15pqE7sWJf/6m0/kz5axL+pLFn8TGjcIzTL5hO
	 heWxx94x+AchHin3k8qlGsGlh+Axp18a4yXJ+wCwSkM/SbXkAQkMqU3rexVb8O4EzoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b="peJx7/Ak";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 870B160A5BC8
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 23:48:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 870B160A5BC8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=peJx7/Ak
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-680b930cf8aso1282782d50.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 15:48:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797551303; cv=none;
        d=google.com; s=arc-20260327;
        b=X2ir6PH07f5gcQuTe67dbRgD/bpqsSEBta0APpajyUMZnlIylaetkluN+nNuQsQ6GQ
         Vs69PxHJ8LYt3ZwiKTbOJ+OBIHbIjjYYtmYz/bwvHUSenSCEclhPxbwzjUXoNGbGzguZ
         Wv2X+YaZC0luwXW3v/fVqrw1DJAApidm1WOJde3MznAeIshz7BiuxnErIx7vFQImq1rI
         1I6NCH0PZguQP82XHLX4s3oXkfS8EaM39vHTjb0Ivng80aKnkGg56iXb/ihyxW3+KFQA
         iqsjDpSVpN39/2IJ3vL2qkzRFVtEkS/CHBYDs2oTLI6lFjqYguPT1BhAZzskM85tkqiN
         Q+WA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=vJBC5cs92m226jLjspe/hNtqWBrH0Hf8GmodX9QBrfE=;
        fh=MIv7lRo0PB/IhNXkbcUagDKuzkn1K8/UINQ11DPMdwE=;
        b=NhwWSJt/Dm3kTrxTCOOEf5J337m260xbGKIbt0zGQRvsDTDS26IxjE7jiLm6SEJkyw
         io/FKgnScleOpvo5uTyjdn8IV8lMJH4vy/FiGyMgMn+sdie2A6DShjVzgj28f/XyhLKg
         SN+sGLVdU9My3QNhRzp8wj5SjNkkTbnf+CYeut55ZKoARnbQHFU5InYRuN6hfj5AQO8k
         2MBATaS1lT31j8yZHIMkOUj+P/jpiAdZDjnEIBshOEAyJeEXcIZhaZNXTND5BZ/GyCVw
         wlwIeh+6V/x779qcbmQdXnPwKYZZZBSDPlrZp/AU4VyzcIvS+BlPE0fk/k1aJjQIW/ZC
         v40Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1797551303; x=1798156103; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vJBC5cs92m226jLjspe/hNtqWBrH0Hf8GmodX9QBrfE=;
        b=peJx7/AkYQCoojGUtvIRlif6sKxML5RUm6XsKz1nA6QkAuZVu7AiFqsO7kBoRoayE+
         j8b4Kh7TNYIQjYzX+XA8pu2Bld5rw/bRjY/fQwEHJ595jwR66XTaTUkEE2n+iWjSLERg
         BOevnhdm+o+/2FF6Cyb4Owjx0Rpb3Zt6qJ0ANk89CCKMEofDvIh19MNbvCmOo10YQGqf
         c45u9jpRRMGfWMu2zUTXMxOumdznrahYCnpSFlJ5bQjeqJe0lBBjA5RlRcmyQRnu01Hl
         P4jt1NCISEJG7r8fkZaGFUY0UO2jDObE7f8lDx3XFfzdXq6WYT9rai2ZBGH1IL6i1C22
         QM3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797551303; x=1798156103;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vJBC5cs92m226jLjspe/hNtqWBrH0Hf8GmodX9QBrfE=;
        b=su+VhFOq0MunIYwBNcHQEmRioWkVd8FsmQxaON4Fk7+HJFSUsNjruMxdLsVymLT6jT
         omA77M+19w55rpK81sk5lRxDwa/L33UJIxtp8uP/fKb3S2W/3rYg8YagSBUtrfqAAh5Q
         EolKRx6NtI9iGP2QfVUDJk9z9gvdDDA85Z6yx+hAsf5fYyRWdg3DmDJPl9pAPHsJN/FJ
         lXXHCR7kLVYkLQqpaWQLfOFek6nH+Xz6THdwXDag3SHG2Hmi/Z4x+surHtYSgC9nox4A
         ao8lziie+LCElGwon8jlz05u3kNpGsVOuVqRI16FuFxXiRsfSiBHxJ7GGNo2RSHIlHrd
         MnUg==
X-Forwarded-Encrypted: i=1; AL+hErHJSa57dbY1LjhObdHrt2atBPGUP4Rv62aCYj9h/DvtE6EpulCw9b6DVFi5dk9yc/EF0jmE9kg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSjKYdRRfeCnLbLm0aCDcqjYoBIY4Di9JwYKz2ZVRcMoNNi3ph
	JGZWjniMjjKGvVm1jad02gYb3xKz0HxjRq0Q6kulDKOgG48mLuNGgHA/J0SWx13cNZE3jNfE8aA
	F0RG09vGfj4e/Edd/VtV/BULtP6FUIop1rHgLrAUq4g==
X-Gm-Gg: AZFdTZcmsEwdWQgwdqVqZH/yJmJsTP036XgRej7yclD+UyNNeOCvmJcWSLSgpapab1h
	jt3cz0LbFB6gUMt+HZIBUL4V7r3NbMvI9nkk2d3y6a4dDm/G2BV1bx5HViVsX7cPBOfzjy6J0W4
	A+kTBYzLKECz6GHS6Cdp83iuLidNcFWUNWAkwIQpz8sY+45+LMbep1uhZlpphWu9NETW4c5a1iY
	w5N1V9svTbUexck612f+aTA+lYwbtxUE6Ya6T/tbbOh8WShyhp0M8y3U0JNz8TdaEPshavzLgud
	T5wQl/bVeGjw/xgk+jPX4MwdUeyrwhByGAUEhwYekO4NWeqwIqtXpQXa1Z5SteD+4pZHW9im9gX
	KA7KuJxA7YDT0pGVOKNDD9pQJ0Kk1h8MgcTUMuqIdXuAJWFIW092xMAVdBnAWPGnbtvvMU2yp2X
	ohABhxDxTasBuG4fdwQIfrAWf3TTM21d/g9A6N/rXzgVjnn3bWpy3rtjYgdzaLsx9D+d+EM3TxM
	tDOE/IQwm8THaNN/vxHd9gWTt+L0qfdggqff/qSwIvmjBX3ONE=
X-Received: by 2002:a05:690e:4788:20b0:67d:b299:df5c with SMTP id
 956f58d0204a3-680cf883e12mr128357d50.22.1797551303453; Thu, 17 Dec 2026
 15:48:23 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210091732.4091243-4-omar@blockcast.net> <179724231455.3136.4045464550964859399@kernel.org>
In-Reply-To: <179724231455.3136.4045464550964859399@kernel.org>
From: Omar Ramadan <omar@blockcast.net>
Date: Thu, 17 Dec 2026 15:48:10 -0800
X-Gm-Features: Aa3M54qcAe0uAOF7IsiLvcBRpYUp1wXSVBTu-LLvh5OGwVnvXk700OO207Kwb1A
Message-ID: <CAEx2XGza7T77MoPMO6W7zyYjJ9MBiPVUcqvOs2ZCiuZjkK_L2Q@mail.gmail.com>
Subject: Re: [PATCH net-next v6 3/3] amt: make the per-tunnel group and source
 limits configurable
To: netdev-bot+sashiko@kernel.org
Cc: ap420073@gmail.com, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, horms@kernel.org, 
	willemb@google.com
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 09:58:34 +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Medium]
> Can this budget drop below the cost of one legitimate group record when
> the new limits are set very low?

Yes. With max_groups 1 and max_sources 1 the budget is 3,628, and a
record for the tunnel's group goes over it from 122 listed sources;
with max_groups 2 it is 7,212, over from 361. The handler then skips
that record and every later one, where without the budget
amt_add_srcs() would have stopped at max_sources and the group timer
would still have been refreshed. The defaults keep 120,320. The fix
belongs in 3/3: before it the limits are fixed at 32 and 128.

> Should the first bound allow for records that list more sources than
> max_sources?

Yes. The next version puts a floor under the budget: the cost of two
records, each listing as many sources as a full-MTU report can carry,
against a group that holds max_sources. At a relay MTU of 1500 that is
14,848 with max_sources 1 and 16,626 with 128. There it only binds
below five groups, so the defaults and the ceilings keep their bounds.

It comes with a test at max_groups 1 and max_sources 1 that sends a
200-source IS_IN record and checks that the group timer is refreshed.
My test notes for v6 also said that a legitimate refresh is never
truncated; that did not cover small limits, and I will correct it.

A gateway on a jumbo link can still send a record listing more sources
than the floor allows for (a 1500-byte report carries about 365), and
at small limits that record is still truncated.

> [Severity: Low]
> With the higher ceilings, does amt_tunnel_expire() now hold amt->lock for
> much longer?

Yes. At the ceilings amt_clear_groups() visits about 16 times as many
buckets as at the defaults (131,328 against 8,448) and takes
source_gc_lock about 29 times as often (4,608 against 160), all under
amt->lock with BHs off. I have not measured how long that takes.

A gateway that goes silent normally leaves little for it: its source
and group timers fire one GMI after its last report and remove that
state under tunnel->lock alone, while the tunnel expires at 3 * GMI.
The exception is AMT_ACT_GT, which passes the group timer's absolute
expiry in jiffies to mod_delayed_work() as a delay, so a source that
TO_EX or BLOCK sets to the group timer in EXCLUDE mode stays until the
tunnel expires. That bug predates this series and is not fixed
upstream yet; I will send a [PATCH net] for it.

> Could amt_tunnel_expire() also call amt_clear_groups() after dropping
> amt->lock, once list_del_rcu() has run and tunnel->dead is set?

Not on its own. amt->lock is what orders the expiry against
amt_dev_stop(), which does not wait for a tunnel that is already
unlinked, so the walk could outlive the device. It would need a
dev_hold() taken under amt->lock and dropped after the walk. I have
left it under the lock.


--
Omar
