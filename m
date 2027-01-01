Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798811494;
	b=dfbdPQZio6EhXhFvhWYvWrAmCZBctYegtlgjDJxu2FgZbHFbJmGDl/6/2hpob0Ijaw0Z
	 M1w5GNa5GSqKiqRlLGRIlizW+ouJKamliIlZ6kltSGrOZztRW8DH6GB5j+iowiYLnQg/w
	 /KjwtUijQ6b1AkqH+Xj2246nV3krnqagCJDZUCXkBbY8KUUtwfVfFRyCuPQyvxIIY3jtS
	 NAigFhyYlXFS92sSUfqSmL1HF+rYIGFs1pL4+fFR/5cRCY7F8AmbYHS3r972Ew/AqLreK
	 CzVJrTxeRVngRogw/tx9EMRuXpPY08SFn0Uq1GmoEWK8Ipqw6Y81jRVAdvocc5a/Pdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798811494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8gjHLGtIo2IFLralsI2KQ+vp8yCB2WPDuIaeNaSNlD0=;
	b=1Ro2CISS0r0htEziZKf1CNAoe895YANUBMdlOeoUKETmFvzjb10/k4SWIH0qTMpjRp+H
	 pT0ASBZLQdYLsjMTku8rfrjrMGrEuDyGxZZ9iZUGVWkUAAuaJ0wVZWLZuK5wznYiCVQZH
	 3FDjU0lcNtGguzWPHCdToLbXfBqYH+xi+REGjPeS7glHrWssx6aSrWJ3LSDJWnNotWmaD
	 CmIl/VXXMgsZeeCiFgcJdumYx4tSMOjurWCv6hHH/Biro47ofXheihRXAmgNfQDC4OPfR
	 wnhVuWE7JImtKt5D+N1ihA3XJznmBtNzH6Z39u5TZZTGHsNGJPyYkOD7LeBa98PkWtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HCsMO76B;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 657C3606A683
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 13:51:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 657C3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HCsMO76B
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so79440405e9.1
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 05:51:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798811493; x=1799416293; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8gjHLGtIo2IFLralsI2KQ+vp8yCB2WPDuIaeNaSNlD0=;
        b=HCsMO76BuW0BskAJzVGOAT7KJPYFM6bRFpChjKi9YrDAcXRxrqeDdjoy4/PzGvJHXX
         1KqiL75ahj3DsPgyfUMT8UUwboUM//J8wKKSGI2VNeyav63pR7TGZPEqqMp1JewizW4D
         kdmnrGDpbvcS4AFRmEw8tUSrN8Xcmbns6oR0wymHNgiZNzu7TkiOiEMuHvVyEEvp695h
         ZqNqDDPrww6z83qb9u/+dfxevtXioTjsp9pZbgodyH10xiT2FmmwTklSmOqYvx8t3vIS
         Cz8Vt5RhpQlTTjZ7kNpt05f9NC/2gy6PfFdUcAtgMSbDVlCYxSSXH268tlqZGwo477iH
         TR0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798811493; x=1799416293;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8gjHLGtIo2IFLralsI2KQ+vp8yCB2WPDuIaeNaSNlD0=;
        b=1Qmz8yKJyfvvensXm0hgts/310bgO5TDBNuWZO1ZaIp/CtcZdc2vrqMc9c+gtBcm6H
         RpIB9u61qaMpo6uYVAW1KGpzvybZq5qTVInj7cNSxeqxw9En7t+24LjKz/9acgtkV7N+
         RFQ6nbJRdAAD3fwPGP3uwkWPw1+qiWEOSIUoDESjFpKPQod1zA82b2Le5uq+3U0BR4j8
         KuEr71t/GnOUkQaRfVtxc8K1HSILDNf7SYXzrR0eI/1RRJb2j7Xm03e6sZz6Vx3BVVIe
         1gDH/g3+wn+dN9rHOH3gByWIK9ycQDjv2X1wFYdAe32E0s5y0QgVLCeyh9v+sCrnmKmV
         3veA==
X-Forwarded-Encrypted: i=1; AL+hErFkuHFzJH8EoPdNhWGWuLaDO1Bwu2rvbuKj14sRnXzsN9CNWvpOR8yG5hoCYdt048e83SOOhS0=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1iD5ATmJ8jodK3mOtDd4bxTYQ6I71rWPtnoX0aOuEJ/cKFd8F
	uNG7n98hQVkp5YIGta0nz1hA4np1aPto/o1FZFZNdyTldcH6e6Pxi09g
X-Gm-Gg: AZFdTZe65P5+7GUAqGIH3WNjEY5MfoOCSD5LUZ9VK5FfDQFpBxZuzB/T16hlxtdF4CN
	qW0qs7X0L4pQN6+bEoo5SBb7J38NFn6vSM8jWYnbcEbliJ74ouYytNmm6uqH1Zy9LZ3JzDTMBGC
	+kyKzz817gsw7gDVZTCZlgQyOJftozWdLNwTQXfwcRaA9mfcLjSzjnGL+Sdl4osAtXtGnqiysOV
	o/6ulbyOIR0D4M2AKNsKfo6K+BcEYBxP41P25LOjllfg3rZNG/7DtMVtP9FEVhnACH4hmAcHSCL
	9yEJ2pDuDwA/jsrbR7M4LOR4uRxxeF6KY9ODSFHbk1X8WuB4WsRP72/JoQ3ydZUuYh8c9BFXp1Y
	lHu+WZ+3HiJicRc0ZNI4YlHvvpvCeyF5gJiNeyCxEKSxaeJpjleMm89EZEoRot0daRG4Q4dVUKj
	qx3JpMIBDHniB0rCj3zC9Lst9tP0ddiEqMtT6LOxkfBoslJn2D+Eev1Qm9s2tjNjfY1YL3rF5ty
	6pbh+dOmLvkCYxwbOc28F7lq+vT1xCAWlGh+OuvB9SrL2++So6zTAPYFGYXhI+1Yvio3dCuvhrx
	9ToufHcEgWYtCpCW6vmQxQN/2bQ8uCzi8osHec/1odW2Toe41g==
X-Received: by 2002:a05:600c:4e08:b0:4bd:8168:edab with SMTP id 5b1f17b1804b1-4bdcf891506mr498118695e9.6.1798811492738;
        Fri, 01 Jan 2027 05:51:32 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm1053155135e9.9.2027.01.01.05.51.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:51:32 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Willem de Bruijn <willemb@google.com>
Cc: stable@vger.kernel.org,
	Stanislav Fomichev <sdf@fomichev.me>,
	Toshiaki Makita <makita.toshiaki@lab.ntt.co.jp>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	Simon Horman <horms@kernel.org>
Subject: [PATCH net 2/2] net: clear stale skb metadata after generic XDP
Date: Fri,  1 Jan 2027 16:44:22 +0300
Message-ID: <20270101135056.525311-3-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101135056.525311-1-omermetekaya0@gmail.com>
References: <20270101135056.525311-1-omermetekaya0@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bpf_prog_run_generic_xdp() only calls skb_metadata_set() when the program
leaves metadata behind. An skb that already carries metadata, for example
from native XDP on the lower device, keeps the old meta_len on XDP_PASS
even when this program moved xdp->data or dropped the metadata.

skb->data_meta then covers unrelated headroom for tc programs and GRO.

Set the length unconditionally.

Found by Sashiko. Tested in QEMU with KASAN:
native XDP on veth adds 200 bytes of metadata and generic XDP on a macvlan
above it moves the head. data - data_meta seen by tc on the macvlan was
200 before and is 0 after the change.

Fixes: de8f3a83b0a0 ("bpf: add meta pointer for direct access")
Cc: stable@vger.kernel.org
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
 net/core/dev.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/net/core/dev.c b/net/core/dev.c
index c28fc8e41..0f741e3fd 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -5714,8 +5714,8 @@ u32 bpf_prog_run_generic_xdp(struct sk_buff *skb, struct xdp_buff *xdp,
 	u32 mac_len, frame_sz;
 	__be16 orig_eth_type;
 	struct ethhdr *eth;
-	u32 metalen, act;
 	int off;
+	u32 act;
 
 	/* The XDP program wants to see the packet starting at the MAC
 	 * header.
@@ -5802,9 +5802,7 @@ u32 bpf_prog_run_generic_xdp(struct sk_buff *skb, struct xdp_buff *xdp,
 		__skb_push(skb, mac_len);
 		break;
 	case XDP_PASS:
-		metalen = xdp->data - xdp->data_meta;
-		if (metalen)
-			skb_metadata_set(skb, metalen);
+		skb_metadata_set(skb, xdp->data - xdp->data_meta);
 		break;
 	}
 
-- 
2.43.0

