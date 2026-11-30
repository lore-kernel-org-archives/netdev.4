Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796004336;
	b=LQ/okrXhPUcrVTpR98lVyHsTNJ9Qx7waxHKlZwIaVssRej5D4/PkaAGcFaVFO+cJobj2
	 sYeT+xYduCC3OyDRKcyKbp0ndvxUb7+HyjZ0wCdZ/XtnlbTHSGRxv2JE/PjX/xkFclZwx
	 Ml7UFNX1RYoLL6qwxzPoEWf6zOV09eOke1V+b+z/sLRA2tzoRbgdPPDPABozK2pkLyXMr
	 MxTDjmOoB1u1MQdExG1EdwEss9KI3O7Wbvgqd3LncyZVqcg/JuGChOA0YoaEQhjs9nyf4
	 UL/anrcxsxWUluDTCChIMwY2q03TAQPOo5S71s4KrK2fhzCInUc0AC8rbpSokHtrJRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796004336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=EZUHNOKVxxvyPbVALTYSeXafb3a3H80gYTGVGdoKnEE=;
	b=Lsm2yIVScTGybN4sn5r7adZNR1xvJvzzCFzOWbtjxvVgdYmaWADpaNc/8kUipXk8V8ZT
	 u+JZl+Ol1URtMkBBTd9QAMS0U9sJoKPONBL+5j86g7X/j1bja8XlaAr4UhQSGtUkeBWTm
	 FGYFjoOrQHH+u8bFLX2MChUHRKRDEQ3PVDzt54tFxU9YlymgC2tiDrXvpr8TbcjDQa7HD
	 KUG2Hjn8wJO4wbTjlXUC9Umm8wEZ5AcpGrSnPN3wvTjU0slppYluQn5bBunAdFJbq67PZ
	 ZNH4g6Q+Q1WBSePzYjkCdN2NmM3ye4jRUZkELsdSbKkm9qPO4sCouY+91Wn8biXbmaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=TgaDEGbg;
	arc=none smtp.remote-ip=209.85.215.226
Received: from mail-pg1-f226.google.com (mail-pg1-f226.google.com [209.85.215.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE8CF606A325
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 02:05:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE8CF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=TgaDEGbg
Received: by mail-pg1-f226.google.com with SMTP id 41be03b00d2f7-cdb9f760337so5228812a12.0
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 18:05:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1796004335; x=1796609135; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EZUHNOKVxxvyPbVALTYSeXafb3a3H80gYTGVGdoKnEE=;
        b=TgaDEGbg9EZgjd6HpCKMMcUktY9tPuohqD6RS5+npJzLeTnEjiSQYyD2KcSR62mbO4
         Z+U2LjQzzTDPG/ndgOSpU8IgNrlu6kGk3VqBGbSD3Lzv0ErYlfC39cPFccmybZcRvoAK
         OuwK5s4Bbti+TSibN64CRtqC5wFLTZEtWCAoaVJ0BDtvBfc08Zr6iNnjUwChE+jgrZWv
         KITeQXrPSJCT7jBU3XJc7la0gx0ZpT4XZkBzG47tf7sIEOBHJTRTwXJ7N7UhXJAQQHHY
         5uISak+0mDrYqPTTuAY6eLK19mXzVN4evbUij+xD0UI1GOCb+fMQi9m/Asw3fxxQ1kF+
         26Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796004335; x=1796609135;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EZUHNOKVxxvyPbVALTYSeXafb3a3H80gYTGVGdoKnEE=;
        b=fdASbHCBR11sEgJf9EApMXscGbwvmRx9/C1OBeQ/T4i5sbMM/6UrUOPRcrdsCxjC3o
         /5ks3Y2Xw0HuvrDQ45dLobYLIXsYrdCw2ElKrOvmm0y+jEyHTtLzrDm+Mf3rfx2oB6SB
         JtDx2P9rm90WR3osvfiNNcLg+sgr73CD7jNg/W+m77n8BiHTI3wdWf3IApwhTqkNxHVB
         ys/GKSiQJj6AdqCqzEqwo/iUZJJ4FT/d5a+uFy06o+VFRh1cWzYMtSXzKQyjPD9YJ+KJ
         kwyBivnlDiEYOV45UJG2Phba6x7ZzcxLs6ZsQC41QcXjSq0GpJoF/g1RynX8nN1ia63P
         YcOA==
X-Forwarded-Encrypted: i=1; AL+hErECwj0tyQJzj5h2DHAWCYDtBpAi8SvTvOrB85qV5gq2L98k1svR1JGLWP0/Qbo7XOsNWGc2kdI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9XQR4r56coRfEnKMuLGqGCuoeEQNFWl/E3sCUL3pbXCJSP0Uzv
	2syNkLfDkpgj/SA533OkJZYF47tjnu69PtKXR6LMUBQpelB4BJqPMZqBKHhKuQamH25+gCtBQkY
	hw/Vyh8pKWWxwStRYpWFEY9Uv617uHYj7zu7lX/SIMhMNATMdKmXv
X-Gm-Gg: AZFdTZfW218iRBQ0XrwCPrra3AHVGvIQFFopWPrg2Rav7OFO7pDVSC78bIp+3pAl581
	4s30BYxeRHiR5XpNILRDkv66623ujuGUBzyFKputMxhyJEztRXUBV5BTRPnr+92Y3/iPzN5VEwQ
	mtLt31k3TPxVgOnXV1YEXsKfY/THMdRBpfHYUzNRLfxjFgxBIFY/eeNgm4eKVp81/q2bAHQFIl3
	3s/rDbtTw+reDid0LBt4hiVQFaFq6ygrWwqXW8iBKeFXCAxm0shzhmvbo83/n5VZ+uw1iFiQBTc
	kcVVSc6tfpxL17AOxmuth3Icd6Jn8kkrivl7tiDoOR0vQCyVNfC0SGyc4zluMjPQhUbkdyaH21R
	Ic56BvII9KGs9srmroQhlbRRHVCc=
X-Received: by 2002:a17:90b:554e:b0:3ac:860e:1af9 with SMTP id 98e67ed59e1d1-3b41c981a67mr21876538a91.41.1796004335125;
        Sun, 29 Nov 2026 18:05:35 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41ac84fd5sm21885316a91.2.2026.11.29.18.05.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 18:05:35 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: netdev-bot+sashiko@kernel.org
Cc: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	syzkaller@googlegroups.com
Subject: Re: [PATCH ipsec] xfrm: policy: avoid an undefined shift when testing the auth algorithm
Date: Sun, 29 Nov 2026 19:05:35 -0700
Message-ID: <715d488f-594d-4eac-950a-1aeabdecec1e@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <179593186284.3146.17226586054560246501@kernel.org>
References: <928a3d63-eb17-4192-8952-a9a74a89c5f9@mid.andrii.net> <179593186284.3146.17226586054560246501@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Sashiko (netdev AI review) wrote:
> On x86 and arm64, does this change which inbound digest_null SAs pass the
> template check?
[...]
> Could tmpl->aalgos == ~0U also be treated as allowing any aalgo? That would
> still avoid the out-of-range shift and would keep the "all auth algorithms"
> meaning.

Yes, it does, in one case, and "no functional change" below the --- was
wrong. The test runs only when the template does not allow all
algorithms (allalgs is 0). For a digest_null SA (SADB_X_AALG_NULL,
251), the old code tests bit 27 of aalgos on x86, where the compiled
check is a bt on a 32-bit register (bit number modulo 32, and
251 = 7 * 32 + 27), and on arm64, where the shift count is also taken
modulo 32. On 32-bit ARM, PowerPC and s390 the shift gives 0. So on x86
and arm64 a template installed with XFRM_MSG_NEWPOLICY, or as a socket
policy, with bit 27 of aalgos set (in practice aalgos = ~0) and a
restricted ealgos or calgos accepted inbound digest_null SAs, and with
this patch it refuses them. Templates from iproute2 and PF_KEY have all
three masks at ~0 (allalgs) and do not reach the shift, before or
after.

I would rather not give ~0 a meaning of its own, though:

- aalgos is a mask of algorithm IDs, bit n for ID n, and nothing in the
  UAPI or the code says ~0 means more than IDs 0 to 31. The one "any
  algorithm" the code defines is allalgs, set in copy_templates() when
  all three masks are ~0.
- digest_null was admitted by an out-of-range shift, so by bit 27,
  which names no algorithm, and only on some architectures. A template
  with any other mask that has bit 27 set admitted it too.
- af_key.c has treated an ID outside the mask as not set since
  f398035f2dec ("[IPSEC]: Avoid undefined shift operation when testing
  algorithm ID") in 2007, and 32-bit ARM, PowerPC and s390 have always
  refused it here. The patch makes x86 and arm64 do the same.
- digest_null gives no integrity protection. When a template restricts
  the algorithms, refusing an SA that no bit of the mask names is the
  safer reading; a policy that wants any algorithm, digest_null
  included, sets all three masks to ~0.

Steffen, if you want the behaviour change in the git history, I'll send
a v2 with the same code and the note moved above the --- in place of
"no functional change".

Andrii Tereshchenko
