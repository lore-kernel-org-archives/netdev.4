Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619541;
	b=0+F6zOY990zhOfllHQpKnH7zOCpqdGGNVjyrBVsBUlsh8eSZ95P9CpGSGgVAqNEB9Amr
	 Z1GOT+UOwK7qdcmyLY7HzMKxLyhMVq1umiXT7VIv1gdD6kjclduQoUm9U6c9BSypAi8UI
	 JRYzcylielqxPhsUE1HYVkNMfC6b1LJDH2QxXet3WykRsC6tF4l7xMSuubZujLbX2pkmG
	 5vBftus5xZCal3NVBj92BEq0t1F0WQjwsvn9Lo5wDOlcZPzRMZNLCG5iSM2Yq98xBSpys
	 NHiTApUT05RxbvdYtKaGXUiTn9M9+fAks7LvLx7SqMt1hlLVFYtPlyF9QG+0khRvcqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7U/gpmDFv//XrHLIT6k4u5sAPqZIS8XTYHY9iJkbAys=;
	b=ahzJjtp0XHxyVYU8q/TfYJoVib5u4+OqpCMAQtbIXrOp4arIIbIdDoVwEGH9z3kYwMLO
	 QN2nxRbD57eiYU5fM1hbYVkfuvI2Ka9MJj9Na/f9wi05wSLuGuI1l2oBHrqsUgpixlAd2
	 tgbWzqxur/b4M/xjAfwsbdl8Ocer5gHC+xocxqxvdGTq4x/ukuFrXhB7vqxTxyC12a59z
	 yKdReqqyGTA3RqHpzI78e/NvVdEmcs/ZiB2SEKaPhoI3r7vwMVe1sjD/puPAYhBK+4cmq
	 8AAktckXKV+NJ9ObeJ70Kb4v4rBawNOfrK4hKMBr9dsE3YHB3Rde/JCUq/E64FG5q2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=NzUsfZcA;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B4E5606A33C
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 18:45:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B4E5606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=NzUsfZcA
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c55e81a5ecbso401351266b.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:45:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797619540; x=1798224340; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7U/gpmDFv//XrHLIT6k4u5sAPqZIS8XTYHY9iJkbAys=;
        b=NzUsfZcAkXIzL9vMOYxUHbYk83ReO/YSD/Z6d/i3GoFX6SHt/EQjSzuoP34wxKPBYR
         bGKE4sqor43Sk0dKz4xtyT1K74NwWoyyb4+LQJ+oBdPDH8/wsH/aykS7QZC+OLMf1p4D
         JStQb8WSwQPAUhzzg+rURM0sSMZflYuGhA1PMubzcPg7Gs0V8uMI6uZWAhRd/PORUrai
         SgXLoivPdBkFHOL6q7S+tKDd/qu/Ls3BI6OyTsaUVI9rsPPFrKA8qAHwaLO67ZeXPpNR
         KTER45XYpDuZd51B+qCoPZipqbl1/fUN0r5UyqG4d1RRwTzM6w64DLcDIUsR1mRcVD7a
         3mLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797619540; x=1798224340;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7U/gpmDFv//XrHLIT6k4u5sAPqZIS8XTYHY9iJkbAys=;
        b=lGV7V9yBBd3q7I6HZvo8YgYWjQr/PhL0TwgcHhfPJ3zHpkkgOrA5/j9HHGB1lnf1bz
         f482WqFQCvkTbZqxjnxS6T9i++7Ye0RU6ozJ04xN0yg7n79b/Inti+DSGYgWS04nR8fM
         LPu6tvx+TJegG9mPl8tBMxZxDxNPVlrJ8su+qf3OQiGhceDeQiC3954AB4Vae8xtHSMT
         tmHZv+bmZEbYrdkb/ezGZJ+RV4q8Uov+d2ordcAtcll1jDGutR7pIv6gXinESXOf1rSx
         cIg0lsxdf9rI5RIO4WwBg/jJvGPQh0ehaSNyUkBDgoKx55BvHQHimJZVLeJKOyrpkWZD
         V4Tw==
X-Forwarded-Encrypted: i=1; AL+hErGXhAv8NIE/dK/jItNRvWeERODgSiH66fCZQf3y5rsbpTArHmZ+AEpWyjuaI5Ai1QDU349WeHI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHomg9wAvFTD/SrjL6mRXRCYwvwtsYawSg3f6KghaDsT5sj3ZmQ
	2IwAMFdKQu3RrW9PZFeX43sYs6iYWhKQ2Nm9H1Yg+HOMgNA+TaeCKZyLJ8wT8DXaOA==
X-Gm-Gg: AZFdTZcPxScHp7wMoMQk5/q7iwADlw454VVBBca1IrgKN9U1XvdvypwVX/+LqdVajOz
	KywIrbX4R8LeRPdoyv8YGMk/fEXBMKoXho9vg5BMI20EG5HwzH3H1NBfFyiF9pjwbEwgego4QeT
	9S7h4j97kZ76u6M56WoSULNf6M/BcBWUKXWlSq657mC5tbro3X/18gm9su1BWGrmaYUmyfZ6KvH
	DHz/KWO1MU3YnGMmn0/3PEcJ8EFTjeWcio5uBH/ZZwRSRHAuv8nGP1QLgn6NyszR+YP0y4TFBqY
	u+x7/iaphUP37AECDoNo7m3gf0Q9X0V/yXJlwlwAGuQ3/IZjAq1m5ZQy2xFRRaUgMb3DUMnQPNh
	/JsZCahQtFv6vx1HmKGHEYqXYw7jTndntoPxLCq+xAi3Wdq6kMzpJk7tI9MPFDIXx+/Hkf0mLZF
	aA4fqSgy/5CmL/IEyGfbV4urQv3/m8lA1/jBUHGUp2i+LEqKAqbOPK8niBiLTedP23OmH7//ZDr
	lwc0JjbDgjrXXGjFJvOMRH8Jot4Gql5l67by3FC1lQmTpLJbo/IYUKiRo/tAjPWam5zENL7RLUO
	JP41i31w+f4fAfdD3VRZJQvkliSzfPHqcM0C41NYIliGQ7tlO198pf9zmrWNK+G0y+Wx2iO851I
	FNaVB3dfokof+3CuWdTMuOCnxzr2ecJ1bzcAhOyUweiWx4h20HBkINhkFH9V7h5q2j0cRtJGe2m
	Yx42rVl1yWydYjA8Oo0uSjnDHsfqxjD2G3aDUfrw/aWuwMu+txUvl4bY00BGVprMeB5J+Dd2sgL
	zNyu6k1muuQ85xpSQPre++mlrZMThS/zHyTpFy4LBBw55ZOabFksogLr8dih+QiHm7WSt14IOYU
	yF3t2nzgUdsdUk7G1CcE7wYHD/24kLPZEgU=
X-Received: by 2002:a17:907:3f9a:b0:c52:5860:b90a with SMTP id a640c23a62f3a-c56a379be25mr494094466b.49.1797619539136;
        Fri, 18 Dec 2026 10:45:39 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599117b734sm15305866b.34.2026.12.18.10.45.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:45:38 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: bpf@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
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
	shuah@kernel.org,
	posk@google.com,
	dsahern@gmail.com,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf-next 1/3] bpf: lwt: accept IPIP encapsulation of GSO packets
Date: Fri, 18 Dec 2026 19:45:29 +0100
Message-ID: <20261218184532.1340667-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218184532.1340667-1-julius@bairaktaris.de>
References: <20261218184532.1340667-1-julius@bairaktaris.de>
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

handle_gso_encap() matches the protocol of the pushed outer header
against IPPROTO_IP, which is 0, instead of IPPROTO_IPIP. An lwt program
that pushes an IPv4 header with protocol IPPROTO_IPIP over a TCP GSO
packet then gets -EPROTONOSUPPORT from bpf_lwt_push_encap(), while the
same header on a packet that is not GSO goes out.

This has been so since commit ca78801a81e0 ("bpf: handle GSO in
bpf_lwt_push_encap").

Match IPPROTO_IPIP, as the IPv6-in-IP case already matches
IPPROTO_IPV6. Under an IPv6 outer header, 0 is NEXTHDR_HOP: a
hop-by-hop options header was taken as the start of an inner IP packet
and now gets -EPROTONOSUPPORT, as every other extension header does.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 net/core/lwt_bpf.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/core/lwt_bpf.c b/net/core/lwt_bpf.c
index 72c86ff2a8472..34eb62da18e29 100644
--- a/net/core/lwt_bpf.c
+++ b/net/core/lwt_bpf.c
@@ -635,7 +635,7 @@ static int handle_gso_encap(struct sk_buff *skb, bool ipv4, int encap_len)
 					       encap_len);
 		return handle_gso_type(skb, SKB_GSO_UDP_TUNNEL, encap_len);
 
-	case IPPROTO_IP:
+	case IPPROTO_IPIP:
 	case IPPROTO_IPV6:
 		if (ipv4)
 			return handle_gso_type(skb, SKB_GSO_IPXIP4, encap_len);
-- 
2.53.0

