Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589367;
	b=YO8op9LYbb4Ty1OBA+2YM1dZYr0nMOdouGg6axmuvVJh7+hvlo9Edtscnu9fymM2GyZ9
	 tMPyIFpCfkLKglYqUZQR+VHPiP4pvIWOVIAVDfCR4TR7QwYcaQuKzuFJdLmb8EQwHsAmF
	 EuZp66uN5Ss9IxKh0xa6vLVA8HmCcYFZmX1gykI0zedQ6kA9sRZlN5+E8YpkCUcnOKXFs
	 YUYXEXmwnMcT0yjZyt/Kk5Nk8ZoBkULD0DVKbCYYkKh0I3IHVj1aKI7suk3t0BIQpvyvM
	 dszqBH4yNt+P61n+TtMNy4r7YQKz2UIF6ph7qf1y8uXQlZcjJHL8+8d0HmYq6Salh2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=et3/5Qlcl6pa8+eVo5SYFi2d1Cesp+0HnsTZ2rR9AnI=;
	b=JZbBPURpfVOGIRsE/SBZqvwbiBWnoA20uw/HqFE918M7V/x+3k8qhdS0OTQ/IO4HgLZ0
	 3lohKzxJDR/99eDWdxoyRZsMukbjkKb7e77xEqYcfCsZwbRjMt13u8HhtlM5hX2bZX34Q
	 V8ahwimmUh79ES1VCjyc+MOhUpfGNPVNfBiX3kDoYJ+6Lxe43e2wfJ7ujT+vMRsO7Ee7h
	 d7kkxoMyrWdR8hUf4+NwB1y2rPH2fKn19787Bn70pQ2fzHSytGtssM2/ZriVev9nKDu20
	 GERgcae+w2lnnKSoFcpHP3UYsjNK3AnYQaRNrmYFQnsJqQwBVJgOYsZ6fH42rcvSBSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=NIJjcBSg;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C74DF606A686
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:22:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C74DF606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=NIJjcBSg
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so684762a12.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 02:22:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797589365; x=1798194165; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=et3/5Qlcl6pa8+eVo5SYFi2d1Cesp+0HnsTZ2rR9AnI=;
        b=NIJjcBSgVPROLY0hymsY4wHNay0R+0uhP4fNkdirLJeiV/UcGOszkd1qG49pIIwTe7
         N/ZQSpQPCrPaeh8DGvgSN/RBVSomqZKb/NLeRQ4DRFJbjrfQzHooI7Kk0IPnmpsZ3/l7
         UmV5PD4/nJ333b8AmcMKkLTajLQenk/E3UCkQ2KjA8+/N9aMFcpqvNCP9aInwkF9b8Ll
         u3jRSJG4yBuHsU6JkCYT3jzw7dGf7xD7ooyYKhQP/HHrakonGzVPEN6bhYH8w5RIAEPt
         DyIilLpsQgHv0n12h8RaFwe+1fxXU+PvcQZXNLo+KAFjFJEUzErK3PozlXI/jMklRo7l
         u+og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589365; x=1798194165;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=et3/5Qlcl6pa8+eVo5SYFi2d1Cesp+0HnsTZ2rR9AnI=;
        b=YAetCA7nyaJHs6L6LxR31u2ABmyYuqVX5kc0QszDDKqloXpcuKsGBCb99M/K0DhwV0
         h5xAn7FHtmArtzBkh9xSfNDObSjp9HNtJoIX0wRPYH4Pgh6uPfGcYh3U2XOtK/r3X4EM
         OtvXw80sAp/k4bEOWwnSIPC7UFIXj3ZqDVxzRGxn9gIs2gXUj0WUPRa6+iLyNAA3QMwP
         aUFSBdWIQvApbxHMVK4I2mqlM8OoxLJ+3Tp2YXPoW5fjBl3LTwJL70glVp4RjOnxmVBu
         kzcaxyvx98KlFAm8+vwtpn4hO2BjDmo0u0IYFKVkp8sHjqSbDfkk7Q8xun3qVNj9KeiA
         U3xQ==
X-Gm-Message-State: AB4q+uFXehvysaRVmu3ZP+89Ddy6RzyelokHceC01VTcgBzSa+Z26d8Z
	eEwcMDSBtL+pVFHof005aFTYbWifex7yA+/KuX41bR6SQ48xzGkWZl6BtJasliOmFktbXpcYTHg
	XWreLQuL+
X-Gm-Gg: AZFdTZfgB0BEyXFFuu2xRewwvzDBDPadaJGR7lpFYXi9Nk7qwlAV7tmaZ/Rns11XGnE
	utdZOjFSl1tRC9LyM60TQk3CaNKvqd/rpSaWVeeH4Xks3twDjseqSmCDs6mqqjkdDbRoQDa1vPw
	8UYglCr1hedVtI7bFkhhc/PMQmtkBK0vyBPtQY3BFTTsnXqx7uvyE6EXIzUwZZcHfo/vy4uZaiY
	6nT+N5aLLxYa8EEJZ1BjF/tioE5i7NDP+S/ulGgA7yTkVnTm7jiMqQfzFO+Xe+mpz1XLlXg6Nw2
	yHF0VojnVGuP30W5eIrEx+FHdF/9vugW7xS+Q03eTVJWcw8lhPu2FQlJoPSUWZPM5aVwm9+wYwE
	gtgU46Is+QjsMLaXZz1H3xIea3uCrhbgoFwIgIxNZ1TD7KFyJIBj01Wi0ZW9g4U+YF2IVso5gLO
	f5/i+FG5KbfvXGT1aAlBsPjNSLbE21LtoQ3WLc2hmN5Q9xgkADzkz/znOrA+pW5mWtePe+AHTry
	iY0Hewp6bpoqUXCQuJ9L99iEB1gKvoVlHRYmc9ySDkNAMOaG+EgZt6Hcm91P0dyW8BQsY4vdYLl
	9HTRbkn/JJdWgsOdLumd2HlwxOnPMSTIA9xYzZjo2KpzHm0UQrdtXiTk+bPS5YZDt9jE0MzhkD6
	NQOdnBqMn0rPizkh284uKTN/eYCiwRgdpYhDBrB3S9g0jlsFzzWx98zx05RxmuI4bvDVzse8NAa
	hE5iyJROw2J3/yTss6/ma72aOe674rYoRHhn/PkRB2jdEQT3xQW+iF9fKo3e1A+CelnfEcdWdI0
	+rJ6U/U5vi2+6Lnkhy4hmU/iRLC4yCCderARlc5YfZHrlMor4JK5jFbsO37ifLyLr9nG20SDJe8
	xdwYGmwskRRY7zPWr7zdJUGy/U0Uhj4bnDw=
X-Received: by 2002:a05:6402:13c7:b0:6ba:be00:b9b2 with SMTP id 4fb4d7f45d1cf-6cb352938fcmr2875544a12.10.1797589364949;
        Fri, 18 Dec 2026 02:22:44 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d8c37sm3810373a12.33.2026.12.18.02.22.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:22:43 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	andrew+netdev@lunn.ch,
	dsahern@kernel.org,
	idosch@nvidia.com,
	ncardwell@google.com,
	kuniyu@google.com,
	steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	ecree.xilinx@gmail.com,
	andy.moreton@amd.com,
	alex.austin@amd.com,
	linux-net-drivers@amd.com,
	saeedm@nvidia.com,
	tariqt@nvidia.com,
	mbloch@nvidia.com,
	leon@kernel.org,
	linux-rdma@vger.kernel.org,
	alexei.starovoitov@gmail.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	nhudson@akamai.com,
	mboone@akamai.com,
	ameryhung@gmail.com,
	izaiahsun@gmail.com,
	zirajs7@gmail.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	shuah@kernel.org,
	bpf@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v8 1/3] xfrm: make the head private before the output path writes to it
Date: Fri, 18 Dec 2026 11:22:39 +0100
Message-ID: <20261218102241.3268842-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218102241.3268842-1-julius@bairaktaris.de>
References: <20261218102241.3268842-1-julius@bairaktaris.de>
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

xfrm_output_one() writes into the head of the packet it transforms: the
BEET mode output writes the new IP header over the start of the old one,
the transport mode output moves the IP header towards the head to make
room for ESP, and ESP writes its header behind it. xfrm_output() also
ORs SKB_GSO_ESP into the shared info of a GSO packet for crypto offload.
xfrm_skb_check_space() expands the head only when headroom or tailroom
is short, so a packet that arrives header-cloned is rewritten under its
clone.

An xfrm interface hands the packet it transmits to dst_output(), and a
packet socket on the interface has taken a clone of it in
dev_queue_xmit_nit() just before. A packet forwarded into the interface
keeps the headroom it arrived with, and when it is not CHECKSUM_PARTIAL
nothing unclones it on the way. With a BEET mode SA, a packet socket
without a ring then reads IPv4 and IPv6 headers that start with the
outer destination address and the ESP header.

Let xfrm_skb_check_space() expand a header-cloned head as well. It runs
before every mode output, type output and offload encapsulation, for
every mode, family and transform of a bundle. Expand the head of the GSO
packet of the crypto offload path with xfrm_skb_check_space() before its
gso_type is changed, after the xfrm_output_gso() return, which segments
the packet and frees it; xfrm_output_one() then finds the room made and
does not expand the head a second time.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v8:
- Expand the head of the crypto offload GSO packet with
  xfrm_skb_check_space() instead of skb_header_unclone(), so that a
  header-cloned packet short of room is expanded once, not twice
  (Sashiko).
- Rebased onto net-next d3b2e59b37b1d.
v7:
- Expand a header-cloned head in xfrm_skb_check_space(), before the mode
  and type outputs write to it; v6 uncloned only GSO packets of the
  crypto offload path, for their gso_type (Sashiko).
- Unclone that GSO packet after the xfrm_output_gso() return, not before
  it (Sashiko).
- Subject and message changed with the scope.
v6: https://lore.kernel.org/netdev/20261206165742.2696132-2-julius@bairaktaris.de/
v7: https://lore.kernel.org/netdev/20261212162501.3576906-2-julius@bairaktaris.de/
 net/xfrm/xfrm_output.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
index 60ffe9549c094..fc3825b5500a4 100644
--- a/net/xfrm/xfrm_output.c
+++ b/net/xfrm/xfrm_output.c
@@ -34,12 +34,13 @@ static int xfrm_skb_check_space(struct sk_buff *skb)
 		- skb_headroom(skb);
 	int ntail = dst->dev->needed_tailroom - skb_tailroom(skb);
 
-	if (nhead <= 0) {
-		if (ntail <= 0)
-			return 0;
+	if (nhead < 0)
 		nhead = 0;
-	} else if (ntail < 0)
+	if (ntail < 0)
 		ntail = 0;
+	/* The mode and type outputs write into the head: make it our own. */
+	if (!nhead && !ntail && !skb_header_cloned(skb))
+		return 0;
 
 	return pskb_expand_head(skb, nhead, ntail, GFP_ATOMIC);
 }
@@ -814,6 +815,14 @@ int xfrm_output(struct sock *sk, struct sk_buff *skb)
 			if (skb->inner_protocol && x->props.mode == XFRM_MODE_TUNNEL)
 				return xfrm_output_gso(net, sk, skb);
 
+			/*
+			 * The GSO type is in the shared info. Make the room
+			 * of the first transform as well, so that
+			 * xfrm_output_one() need not expand the head again.
+			 */
+			err = xfrm_skb_check_space(skb);
+			if (err)
+				goto error;
 			skb_shinfo(skb)->gso_type |= SKB_GSO_ESP;
 			goto out;
 		}
-- 
2.53.0

