Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717279;
	b=n31dVPdtYYIPYTL7rVeUqb8Wx4OyaHwLWwD0EKH7xanqbLPgqrOGCDYQjcIentmQFowJ
	 y4HK4r2DxnA8m3p/QUMWPOpziZvlPd206Xq0+LdEYarbK+K1azOFCoIPDR+M39EcNaWqN
	 WVWx48qnOi3li4AqDgPwPgrp5IBgcsVwN/M5yeh1jLPomCWJ4tDcNBaOKdlgYFihbz2pU
	 rcntY0nsC7wJeNH86xOMYHoOPB2YcbfkSXTu0CdkVwatTMqmhGZ4BBprJ7fT+NXTqUhLp
	 v6cB3bFZaDAxHsjJYtE77jnRHKh/tvXYIMC4Dtwek9At/lxqOZ9n4ZOyHQxwA9DnsUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bToOa9k+MHEQa6Yz7gGCyFAQfnRJyvCIwNQ1OFxt8kw=;
	b=VyvYFTUZHpntxEnbbh37iPi9r8AxYNPbJFPU1Y0PnRdI9YMFFY/nMueS4E+YX/kV29dZ
	 evGxP14VMX/ZE8fWWKvczQyLTYJ/92tRcs9xsAMexu2yRgwANyRjprWcnMppMrTq4ZvK4
	 RU10WYKChZhhPn0q/vIp5iA463F5zUhWOlJ5CW+/y+I13kk9axhTXeqQQY6s3CZvMhZgE
	 1rHiaVnW8u1/t/C5H+3/JK3xW5s8lWoYqEE40kKPLWdqo6QrvsFKDAkOqClbnJHT5/qz8
	 DFRhMM7Z9s1IpRyJhJwAF+rPDrsYbmyWZcmAOADupt7sOoZbcz5enUP6OQWFts8/5ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SLPtWD2S;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89B47606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 11:41:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89B47606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SLPtWD2S
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso12538689c88.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 03:41:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798717278; x=1799322078; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bToOa9k+MHEQa6Yz7gGCyFAQfnRJyvCIwNQ1OFxt8kw=;
        b=SLPtWD2S1sQjz59hUaR64LUfC5mZump0hxQ/L+NhtSZrUHS4bvBoAVd38H3/wL9Gms
         3Kud6X5UIXTZFuRp8BDLUTUa9C9bB+xBYSQGmVLKF1dD5f70bMQ1A72pJ5CTWK/a3m/+
         BjKhlFL/AQJVX5Ge5ZghnbBp+lENzRY1qwJ5mqiOoYc5fYtfao/sQnLjE5f9soYwd6bn
         q6JfktWg6qrs1clCZuTaaiKziLwIOWa1l8Sb9njhvrOoHwJy3ueJs9mxYKBeWScjuH1H
         x8VonIk6WxUFOh3lFYH3ARaPxa89t6+6smHZwueXvrZy1oQNHN6N/JRaYWIs6pJ6BgSg
         cJaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798717278; x=1799322078;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bToOa9k+MHEQa6Yz7gGCyFAQfnRJyvCIwNQ1OFxt8kw=;
        b=Mgbw3ZuDRr06AXLQjAtIeZTsgpbL6lEf8H6PSZAcx7l+DupGTCdBOOX8Sq4yL2EMGa
         ZcNsxy0GZlB0KNmGY/Jz03TgRNgUBqNp4vo0MhT60cwB7XLzHP4Yqv99GC4Bgssd+i7Q
         T7099LyvJlNMEM3zgcdzmaq3LAxt1/1dpL6a9Sl+rcaR6BS23NeBEGsFsXb4UKQFZJgX
         zcIeMjzXWYKlzdmm7QQ+uR9r8ADyBcDhkf9SBDxYSBsbaHfFRUA265tuD9IGAg6+9s0O
         PC2esYjb5W7R+WfUywfeyXFqf4YIf5eAlZI5TPq5Syt62aMvWHz3DwmtYUYlZ5gOFdli
         QbTw==
X-Forwarded-Encrypted: i=1; AL+hErFl9RDcT8x4qLztLvM+beJWdpp6DuDVNznUI3H3ObBMiOCj0AHHj5vhLKjSs6JAXsMeKm8vDRs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQxXe+3g6UzCF3sxJDuGdHNMVKb2FvUeYaGVZtiyWImrHS0Xzz
	M3mk444wN2UHShhdsp4dU3UF0ebEsxsfkONCFURyqBgkyCbS0KtQ+FP9
X-Gm-Gg: AZFdTZdQZ2/XrTlttYQn7EHUaN07GzUCfQOBolNOLiFJwT++qtDVQkwMqQQj5L2kU90
	E5+zpUyUCnClfCELiVHiafIb0eg9Y/0leNjI4B6wR5egcMQ9HlOyUt8b/wMjJe6ZlvW2KJnSres
	ywsxm59UtEk6umK21FfvOYLQQG1drVQF8GD3YoQ3xIUAP3rREphNCPjHKeMo6hesUKU1BZoMf6N
	qdIaAnyvdx43REAszpFfzVLzNfIlKTow5ujkGIqitWAY3fk+PoPB20WRU2G4YOpsVFq8jWXqPSY
	2ykB6Rc28JdBWA4bKFKnrt+7yblF3WIxh0dgpLEqaF/G14HhhwoREX9rdR3qXV/k8JwpSqdblWs
	hhgo6mF6fNPZBU/ia8SMcHCmgayANgXVrzWPAhjZrU87F1Fa99UqhIVarbcQfwJruQsnZzaS4cb
	Q19H+EG4zn68VrYefLTmdwu0bochDfVvCCbERwqvSweL0oPvX8UOa0F/YjlZivdjtASqo9eRJE3
	HwOgXrtVUWawXgTRv/zFVSEy/ufXsn8kqB+LEWu2QGj9Tx1g0k+e4JMzJ7RJEBtBdM+Km0Ma4j6
	haZ5MyYxC6cH2mzjTjm2LYgqhr/8FtHgjvq3saeFKpDH3YaeN0FXbaEA02p7AwNY
X-Received: by 2002:a05:701b:4583:20b0:1b6:15cc:b7ef with SMTP id a92af1059eb24-1c9b8c2a1d4mr27411760c88.25.1798717277598;
        Thu, 31 Dec 2026 03:41:17 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm103744619c88.12.2026.12.31.03.41.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 03:41:17 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Minjun Choi <sbfmt06@gmail.com>
Cc: edumazet@kernel.org,
	dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	fw@strlen.de,
	magnus.karlsson@intel.com,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: Re: [PATCH net v2 1/2] inet: frags: fix use-after-free of sockets in reassembly
Date: Thu, 31 Dec 2026 11:40:49 +0000
Message-ID: <20261231114049.459874-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231105903.1151-2-sbfmt06@gmail.com>
References: <20261231105903.1151-1-sbfmt06@gmail.com> <20261231105903.1151-2-sbfmt06@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Minjun,

Tested v2 on net at 32e1a4804, arm64 under QEMU with KASAN and
PROVE_LOCKING: unpatched, 1/2 only, 2/2 only and both.

                                        unpatched    1/2 only   both
  AF_XDP on veth, act_ct, IPv4          underflow    clean      clean
  AF_XDP on veth, act_ct, IPv6          underflow    clean      clean
  two IPv4 fragments from a packet
    socket, netem, vrf                  KASAN UAF    clean      clean

With 2/2 only, all three still fail as unpatched, so each needs 1/2.
With both patches, 5 of 5 pairs were reassembled in each AF_XDP case.

To reach the new failure path I added a test-only switch that makes the
reservation fail for sock_efree() skbs. The fragments were dropped, with
no warnings, no frag memory or packet sockets left over and nothing in
kmemleak. With the switch off again, all 200 datagrams reassembled.

I also sent 300 datagrams per family through netem and 300 fragment
pairs per family, closing each socket at once. Nothing was left in
sockstat and kmemleak reported nothing.

The reservation now happens before the destructor is changed, so a
failure leaves the skb with its reference, as it should. 1/2 also
applies to 6.18.71.

Not covered: openvswitch, reaching the wmem limit without the forced
failure, x86, PREEMPT_RT and real hardware.

Reviewed-by: Vineet Thakran <vineet789thakran@gmail.com>
Tested-by: Vineet Thakran <vineet789thakran@gmail.com>

Thanks,
Vineet
