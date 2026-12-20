Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728991;
	b=LxER39VHyQouxlWO4tz6bSOHpJzZK7c+cgeEIv6pqoLizrkOQuMkiLqfzT4G+jTf14uC
	 wEiba6EyhIVFnAlKk/0RHjXycwbeYt5nVc2VUNNYE+3gkQOdoTWNKCIY500gYa9a44fl+
	 FPJ8KGA0PM5bN6QHc+Kt3uytr+8YkQc3kOznpJ0d2biGKJWdgz+5hDfMTNUsmWo1lNGtf
	 Pgk7Kdem+oyDjZaLg3SyWoyKeBibbzLSIcilK5UUAdRWm/3NVfq0e/Mc4iAhzAI8H51jx
	 q9Sd8ghaI6iIsG+kH4yyWwjYX51Tb8lDyTmHKdNkcy4NV8+hOkDZPw+52xkC1CaulnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:Message-ID:In-Reply-To:References:To:Cc:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=L6uXnHQQ2am+nHpcGLcv1MRqNQyrDP3Pvxl27xD7iBI=;
	b=r6HfswPQYm/UIbb7OqSqhCoKfUFH/cCWLmSKkrjQz4/Fi3EBag77cxdEqsOj9Z3WbY3i
	 z6/0JuE4hPifIxXIp1BuVGMAecJ91p2gEhLG86aE+MfMA0Z8Fg4vhEbfBSJTawEV6hysw
	 cyiInB7ZGjUazLlhkBYVgxcJxpUFBthCLN9P0w52dvgVks3ePNHYwXhtj2hHwO6BfWCm2
	 e1UzneL4JfNmYYbYo7bTDGtz8SnlYrqz5dzLtL0lVP8IA59+OKoaMQjQCmZKtTP7RyzBl
	 sn+OrXHNtaf3KFwR9KTRhCassACcpGTHpyHEuyoVdxPDfahi2DLiI9FeetWVAqUv51g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fLqTkXcQ;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75687606A32F
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 01:09:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75687606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fLqTkXcQ
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-387486ad5abso5536501eec.0
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 17:09:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797728991; x=1798333791; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:subject:date:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=L6uXnHQQ2am+nHpcGLcv1MRqNQyrDP3Pvxl27xD7iBI=;
        b=fLqTkXcQ/eHgdtWsqqdY02yUPUoJNbdKjWawdUIxi/6q1A3/ayBgFymu/1Ewq/TnPu
         3TUSkMRAXCXuBjfoCcEltQ8rb7usuCjiyYo3i55QsIXWyoxT1Og6syXMzeErbD6vMmFt
         g/t+AChfkwiTP99qJ8ahZ2Vyc7R7jcQgEhuZb5J48BxlPnqmOnUP9goFvpV6PUdiYmVq
         3HkKAnhq+jZJJ9Pp6aviC9Ykyh9CMe9pmr5aX3vcQ1y1vkzdw0rQguT16jBHrd12E7V+
         tbzPl57z2N8WvnDYP+2IegTRK0il59Rvvmgfqo4BanvN73z5kqqdA9Gr62PtAloBNwcO
         Ypow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797728991; x=1798333791;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L6uXnHQQ2am+nHpcGLcv1MRqNQyrDP3Pvxl27xD7iBI=;
        b=AUTZj0oycxk+p1/qdm4ZE1OOqASFHJwON2o98DEQklmoBCGQGh3yym0u5XVbY/ZRxK
         ++Xy2KWKwbKyU7Hmx6/YoYdYjGDy9nWmZaXLP1LvWrRuZCcEDH/0kpHlBPmSlLrfMTiQ
         W29du6U0LeCFvmQniLaxKEQlM9vT7ZmepO/NFkGyDHzL/q78r6VG1a9NHExKnyiy2MSZ
         pNA1/Ob636++wgAMVgSkWwokLPewhgOn5GfC5VJjlmgyCS4c0FpxgvH9kiQu8LUu4Lwb
         vkI2/nZ8t7uRehtAOdf6btFjC+Q9CGoxfzzxHFwLbAzaMBZkSqrDRbxHBhMhIfGCXhFi
         qYYA==
X-Forwarded-Encrypted: i=1; AL+hErH8+gDQmZB11NKpKzTKmAdmQyOQdwsPVEyscjJiHwTf2rvb/oMLzCquh7xofEkUaGN7XQTVRNo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVmEf0R7mJAY/Bx0OthF4X6nGpG2GiXbsuxEj38vuUdzAxbiNu
	Fa3T0/effDp0NTC+on4n8Dtd2i7NLYZr0ov658TGBOIX8ublsc5ANAGO
X-Gm-Gg: AZFdTZdKRuYH4fdJQRvtr8PxuD89yHpaJ9CH1wilDgPVQsOrKTtjRA8hDs0/8Yo4yVz
	BpIpFHQI3cdVR4pyr2l0gxcfJBB47YHYGRyhEl1ObCADesY02PUHvQmGbRG8TeAcggXaOgDp3f9
	IfM/4bLRjJS8UQVtF7SPMR3TZufEa2tLYZDx3IpEMrv4ei3WA7k2WIp7QKcNSA/jPweKhxu83KD
	DKm0NmkoBHpxok5/WLArmV/MfiNm/iJ9BJibR34Bn01+aIAAP90hBT2Sq1S6/CP3RbbFATX4vkv
	L8E1UV+50gFIpIo1zGEGmvNQBrD06XKs1d0vmO9lzX0ejCJa8xOoLJ+jjkfq6+KafFB+LcjbogW
	FtgU/RMr+gm7oNytN9iR5TY3R3fAfdS8c4jbr2ljN/pieHxcvm5xleL3KJEffCeOuPgNjaxe8rX
	rH7yyBvOpRJhe71z31G8J6zUZAEQ92oG0kLZJAfIdonLdHTj9KxSSB2MgHUvOVKBEIuoRuTwENk
	qnYIs7CHVgwoD52JXrJNwgf1SHYYXMKW629Nu0qnc5tIDj2vCw8druiRYoFxefjFoL/cw7qbLZA
	RowKV9Pm4WmVV0FH/t5YyyeYiwOJHKel9L3ph+iJF11vlvEmairFIAD5UglekBcgiA==
X-Received: by 2002:a05:7301:9e41:b0:36e:b3e6:ebe7 with SMTP id 5a478bee46e88-38a9a516e92mr4229753eec.26.1797728990474;
        Sat, 19 Dec 2026 17:09:50 -0800 (PST)
Received: from [172.21.0.2] (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3c3413sm10520868eec.29.2026.12.19.17.09.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:09:50 -0800 (PST)
From: Kyuwon Cho <kyuwoncho18@gmail.com>
Date: Sun, 20 Dec 2026 09:54:36 +0900
Subject:
 Re: [PATCH net v3 5/5] bpf: clear encapsulation metadata after decapsulation
Message-ID: <179772807675.90179.1627585103980958387@gmail.com>
In-Reply-To: <179752403189.3147.17573078481350931796@kernel.org>
References: =?utf-8?q?=3C3e51e024c5bf5dd4846b440df46011e0c166326c=2E17972608?=
 =?utf-8?q?36=2Egit=2Ekyuwoncho18=40gmail=2Ecom=3E?=
 <179752403189.3147.17573078481350931796@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, dsahern@kernel.org, idosch@nvidia.com, willemb@google.com,
 horms@kernel.org, i.maximets@ovn.org, jbenc@redhat.com, ecree@solarflare.com,
 ecree.xilinx@gmail.com, jesse@kernel.org, julius@bairaktaris.de,
 andrew+netdev@lunn.ch, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev,
 song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org,
 emil@etsalapatis.com, ihor.solodrai@linux.dev, john.fastabend@gmail.com,
 sdf@fomichev.me, david.lebrun@uclouvain.be, alex.aring@gmail.com,
 nhudson@akamai.com, mtottenh@akamai.com, aglasgal@akamai.com,
 m.xhonneux@gmail.com, netdev@vger.kernel.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 17 Dec 2026 16:13:51 +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: High]
> Does this cover every shrink of a packet without active encapsulation, as
> the commit message says? The clear is only in bpf_skb_net_shrink(). Two
> other helpers remove header bytes through the same bpf_skb_net_hdr_pop()
> primitive, and neither of them clears the record:

Right. v4 moves the clear into bpf_skb_net_hdr_pop(), so the 6to4
bpf_skb_change_proto() and the seg6 adjust_srh paths drop the record
too. That patch also carries the Fixes: tag for 2be7e212d541 from the
Low item.

> [Severity: High]
> This is a pre-existing issue, not one introduced by this patch. Since the
> commit message names the OVS fragmentation sink, though: should
> ovs_fragment() also check for a negative network offset?

No. The same check was proposed before, and the reviewers asked for the
code that leaves the stale record behind to be fixed instead:
https://lore.kernel.org/netdev/8842a086-aa7f-4d2a-936b-59dc35724d5c@ovn.org/
A negative-offset check would also miss stale positive offsets. v4
clears the record where it goes stale.
