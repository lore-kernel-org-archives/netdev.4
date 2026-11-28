Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795884729;
	b=IY4sIX7vHrrWP50/N7FfzpNsRdgKogExGagz4LqiimJoIfiydDjMQhLkxQ1psYZ/SEpb
	 7/d9DEbiBJdTc3xbdBNNp3UaoSvBQijTAecMDhWxtxMobuEydDEIh4/mAh9h16gnDb08W
	 Mi6pU2uNkq20tLVDpr48fk+4sbCYXSztygbvIazleMWxMPfZR/GHzvVA7o+L6jFMq2Rdy
	 ukADv3TWCpCvD5TYzR6ywIUox07au6ZpnfMcFSNluqDnZzZpEMJb34/GwiEqlhhX5CHz3
	 u6ncNZEvZVQ2V5QJnUsX8qoCTD20QaG2nmOa1uB8g6O8NCO80P11M925nlm1yGls/+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795884729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7aKxz4tIl1oHn3UmDCWXIsWmjmNKo3P/L8xrY/Al+Zw=;
	b=O93QnRjg0xyZm5iFg3PxAAvOsA5QcNap/nG2LOScHcm5bw+aSWDJmpsa2xLLxad+q2kD
	 bViZpFb13metYGeccuDTIJlHutVoR5U9Ip9iI9CA6e9uAuOH5XsJd9V/EL6bG8oI+p3ux
	 9xDwzjbD7dvXzxIjSgMIiDMv0xtnrRSbfiNLFM70TbJm6uXgtsr2dQ9sUa4qWpZGrF4wK
	 p3tEya5zBVJrzmjBoyirEAKoiXzs8aF0FL4U7uZ2l+TYZnW9+3XxYrTHwd0maneEtN9kT
	 BLRXgP4u+SpVfV9hxId9uezVEOnJyF1fMKkqi5Q6eFvolJDIHJxP14yo0D8lB012EbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=cb3DBnGI;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE0A0606A6B3
	for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 16:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE0A0606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=cb3DBnGI
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c511c0e2826so1037481466b.0
        for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 08:52:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795884727; x=1796489527; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7aKxz4tIl1oHn3UmDCWXIsWmjmNKo3P/L8xrY/Al+Zw=;
        b=cb3DBnGIFEgHXtMds4mzJ98BmQMj7Y5+EkURzsLIAueRR4KOxNSKuXxs3bREFRlYXA
         S/IKyLG+lA371vXS3CPV7NiKYau9absfwKAAOAf71VNttlZccZSy3s5p/SJHqhcO9qQF
         kExL/araUhQ0FqwRaT0ZNcyRjvHRXZb60d2tRzaXwVucs9XVZ77MZq0BgBC9QjEvXAzN
         McDzLdZkDaio18M37SY7tmpIKEfXm6pyQwwYpyMaGn2EkPrrVFoSSui+NH59BPcwXOmB
         dXVhKvi0eaA8a3J+LthiMtDKfTLPIuj57WLLvoKtaqter7IJ1OBRcRVXxL6WRQJPFe0B
         w9xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795884727; x=1796489527;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7aKxz4tIl1oHn3UmDCWXIsWmjmNKo3P/L8xrY/Al+Zw=;
        b=zRRIlhu9P2yHzI8ycIIkAvR6Q4aLiKPo2tnWBcPDFWd41uS9Ss4Zixb4jJNyOW6Vhn
         zvHCDS4sTLhBQEVVgXm3rPrc+AF8rYWu6db5rsKtAcIou9l+om/zEufCcuxr9xCJ+gKZ
         FEQ9omZBls5QC+AaiHd0EtPS7Ul8DV0ABRmszHAscp2b2MXWdEAObGRezTRb7GLy8moP
         CPJbmjWWjRzjU5EzSN6kv15OUdM+ZMWJVRcUTDriqtyIT0y7vovje3BPUlo/kkLrhW5m
         8joN/IGRpJt7zQqUtlBvg7TVuN890bLuYKSM5rFBJvq0LbfQpa4kps9OhUgVm+kMh0l4
         3FWw==
X-Forwarded-Encrypted: i=1; AL+hErHTSG6V9GSkFBnmoQkOjNDE0IyuvBBRRHPrlcdkwYU1bk811UjGiZNyLFCMPOBt6KQEHwpiXyw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9dajmYOq9Ajam+v6pVDMKud/j7U/nuXzQGIbWf7y9T8U1LwiWA
	fTdM9QWKP2bJG5RcjDIi2g78OEgRUJ6naH5Zp8Cc/Z9j0zFzYIua08OVQR8OrtkXKw==
X-Gm-Gg: AZFdTZcIgGHVVhKRdYJhEC30szqF3TDAr/xs5PNwyHpr8nEbfHItfmrumM9DHIpNoQ0
	AzgatVzx3/xAAZX9UkcHrchXqEceY+EdSJrAl1rWa9BKmJFRWV25c1D5h9gqE5rNA3wVPULlBQ9
	2LI5Qc/R8SQXM/uBuBEvKHVpJY0wzFAqxLtIOYZPzB0gc+7JvcDRnL1I4d5p4tK+C4iTprW7P7/
	DZ2yCkhiRrrsaEbg4TVeCRZUO3ccgPEYgnmHMVZreC5zlCrSeSVDQEuUxkBLQ74+yE87rAtA4kK
	x5LDSHMacpJuLDlP2MrAIP71FKYH40558Sf1qivItQhCqv1vutF8UVr8S7PbVSyWfIEJjYb5O67
	/l+0RzS8H7De38OehfIcrul285OkRwK6odqMpQaB9pdn4pblZrTTXwi43TYriiOke6SUkE/6Tkw
	XnPYcIlF7RhnmP0xFMT3QTlqlTPekIWryD8w709gYD1IUxUi4OR6uMnXfhiOk1wA86yoLfWv/pj
	A77ncCVQNfGutraKMIHB5BcTJEinJ7W/zW3J14vQBUfSIN6lXyulhXrwt7Jq1ur9ext+aFbxMtf
	lstfut+fKa631j15gQcFkUGNmJGAC9H/OeorG5Nzom9K9fF183ospVIdHG7xlmB4M53RcJTpDs0
	BT2PX1zkiEKR45j9GYwV6V4Y6d34gfKWvERqTRQbldn5fTK1xahdAkRLb3B/+McNyqqCRBWIW6V
	Qi6bfJIrVO97PX/CqRbyHn2lRtYXyg7U1+mbqVaH9huW5IiNzHmnT3rpqwk7P9qxM4oU3Ni64UA
	fd5TBMi6WgHpm/xkASD73Ll1XFyGbiSVqmOaUNWKFEBoZCe+3H/y+Ly0J50T6uDbfwIvvGpVhFi
	ptme4L2UDIx+sA==
X-Received: by 2002:a17:906:f34c:b0:c46:9ca9:f522 with SMTP id a640c23a62f3a-c513aad4784mr1628075566b.26.1795884727205;
        Sat, 28 Nov 2026 08:52:07 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea3537sm954627766b.36.2026.11.28.08.52.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 08:52:06 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	=?UTF-8?q?Alvin=20=C5=A0ipraga?= <alvin.sipraga@analog.com>,
	Linus Walleij <linusw@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Pawel Dembicki <paweldembicki@gmail.com>,
	Tobias Waldekranz <tobias@waldekranz.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Russell King <linux@armlinux.org.uk>,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 5/6] net: dsa: do not take a bridge number past the end of the bitmap
Date: Sat, 28 Nov 2026 17:52:04 +0100
Message-ID: <20261128165206.3248835-6-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128165206.3248835-1-julius@bairaktaris.de>
References: <20261128165206.3248835-1-julius@bairaktaris.de>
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

The bridge numbers in use are bits of dsa_fwd_offloading_bridges, one
unsigned long, and dsa_bridge_num_get() searches it with
find_next_zero_bit() over DSA_MAX_NUM_OFFLOADING_BRIDGES, which is
BITS_PER_LONG. When every bit is taken, find_next_zero_bit() returns
the size of the bitmap, and only "bridge_num > max" stands between that
and set_bit(). mxl862xx sets max_num_bridges to 48
(MXL862XX_MAX_BRIDGES), so on a 32-bit kernel the 32nd offloaded bridge
gets number 32 and set_bit() writes past dsa_fwd_offloading_bridges.

Refuse a number at or past the size of the bitmap; the port is then
bridged in software, as one beyond the switch's limit is.

Found by an LLM review (Claude).

Fixes: f5e165e72b29 ("net: dsa: track unique bridge numbers across all DSA switch trees")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 net/dsa/dsa.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/dsa/dsa.c b/net/dsa/dsa.c
index 1c2a29678ac..67b5d2c42fb 100644
--- a/net/dsa/dsa.c
+++ b/net/dsa/dsa.c
@@ -159,7 +159,8 @@ unsigned int dsa_bridge_num_get(const struct net_device *bridge_dev, int max)
 		bridge_num = find_next_zero_bit(&dsa_fwd_offloading_bridges,
 						DSA_MAX_NUM_OFFLOADING_BRIDGES,
 						1);
-		if (bridge_num > max)
+		if (bridge_num >= DSA_MAX_NUM_OFFLOADING_BRIDGES ||
+		    bridge_num > max)
 			return 0;
 
 		set_bit(bridge_num, &dsa_fwd_offloading_bridges);
-- 
2.53.0

