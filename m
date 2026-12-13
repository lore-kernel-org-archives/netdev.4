Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203137;
	b=JRXCZJH+VvU0Dp2gjc+dkDTXzVM/dt+JyIGXBoxLdTIvM7whkMV/1BEuCdbVb4o4MZlj
	 NW4dnujPmVaC0+FnKqnUlu3tBi7vUovpyOjyh8tn/1HaSh/mxqEsfcqkUwQDDN1EZWGiV
	 7Tv9nNroFG8Yxslg5rY6wfZzJLK+3h5Q6O6JDzx7Fu2KZ+wjW9bTTGjM9E3LcX8kRartr
	 sKJOLqm6zJicB6dXD/Gr2ZxUl3KygCTWgi3aOUy6czHdk6EJ5o2EUv5tm6h6qLRStVYOt
	 cZp3PLphMI7E+C4e8EX/pf9Q9NR2UR1Aik3xdLfdhj08gwZkNnopgP9Gk47pWRt8ROQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3AE3eT+aKVH2e+5oOG+IVgOrVHi958R9pIRI5MwwvXA=;
	b=iMicVGJrB2mXnyH+Ep0JMXQScZ8gCum2vITvmfvjwBfZMOGYrv2zk5qAN1gSNjfuX/se
	 NsmS7HHTx2VA7us7AOt0s0cs3vilNvopm5CHZzVOYKU92PVzukdcXBpHJVxrIdS+ZJDUq
	 h7iTVwt7vm9eYw18vs9isT+njBV2Bjz0r2AlN1BZF7fBn61JqH3GJWFXjrsSOo4qpif13
	 tOypCckbjbKn1odAPUy+r41x+Ea1RrKyOBMh0KwZbIOBzp4TUJ0iWJACnjhdQhUMpQwsr
	 9dKSb0yyIHGKRxkeaGkOH/tOzx9Rm1/91Q2l+Amt8UKsFHOWw0UhvBmiE/6b/Rt4liQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DmXtVEnZ;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61C5A606A69E
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 23:05:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61C5A606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DmXtVEnZ
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b589050416so3707528c88.0
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 15:05:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797203137; x=1797807937; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3AE3eT+aKVH2e+5oOG+IVgOrVHi958R9pIRI5MwwvXA=;
        b=DmXtVEnZgBVPmvZlqBBWHAIIANJozFj/13knQl8Q16Jy9cc3jsExiSa5n5bqedvPu3
         rQPEaolcEKiibJvlcB27GbChSLTh22ZrwuKRZxCsWAVoksrXR+FnGny3sUPxP+ult3ES
         p1CcBVR5qNWQFkxE6NQgJlv/oL9Om6OLLrW5SIDUAgwnrMpxTEuFMv/MBVRvoGYoECus
         RzGVkWbXmcGBVO6xbPwlUsaIe8Potg8fXym7qdGia1IsST6CQrLff28l50F5X7QndFLA
         6tUeAUY01ULwh2xq1bEI39x8LdpmJ7ueSqpWOm5V2Mi14btvjai9NxuCDRUW2uEZHy84
         3uiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797203137; x=1797807937;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3AE3eT+aKVH2e+5oOG+IVgOrVHi958R9pIRI5MwwvXA=;
        b=sLYloVDhc252vj9qQomE2a1Tx/cB08NtvW2CqxJ5T3MBjve0qF+9lxyV3mgt72QFgn
         uU0FqYlIBvcT/zDZjcyhJtmL6SazirQA81Z6cRxxyNcDx5HqtshwKxVb+Cu/82+wpftS
         KNTlBUiXh64g08c286QE9cJAPvOzBmnzF2E63zC/xLTxYb7xO8rwRCw+gcyiMP7o7E+c
         3XgmwY2IfVbIvG911/0p8WeMeGZLPsaCt+fRmd+RBzV0OYCijaUivsnmZYXYxhzfNPw9
         FJ2zWdNAQdS+xwkxwSsHD+RWaMJWBzhFvIpmqyfgmbyKQGHx/s5dIB1O40JrhYz10EVl
         KR6Q==
X-Gm-Message-State: APuU4Z/wOHKGV1/+VsN+ibzXUeC/F/FbJ2veT74QjZkO28YNywRz+L1H
	xGH/cUXXk0h1OHrMBM53Ea11LAnQeSRutNyOzYtJTwZ7JElbcVn1PrJenR699g==
X-Gm-Gg: AZFdTZfKUYqNg+W363rFW/oQUOvil0LymmUnf95mEaiyOtDzpKNAdy1RbC+NlyQW7Vi
	qWnC/dm5m8ohSSeVc3pqMgpMz+/r3xk83bp9pogJ9qovQOq7tP7F3iAWZiUbThtmrEn7mAbCbu2
	ymXrFBbeWtxh1ND3olhsQyDTdRoXxRjZmOoeJeDIWbod0y8jONeuPxUXajcYKdvOKVjEss+bxbb
	jNw1wBODdonySaqK2Q3EnwZCsrl4q9yOQ9u30r0JlKk8+/oHkq+BIorVuX5qcqG9rfzZDDOg8WF
	EZiIClbbad/gIbX8H2R99sfIKHSvTscFaQHMGtd93CZefwA86bKJ1/eEQonUSCHck7mTC/A7N2t
	uDOzue/a9RQpMsZFKOL1/iO7SMDWv1BkGlOOjagy8NiIh1KjjFYfxsbZMMmdGafRyzY46cnuNt2
	Pb7RXRn5ZaNT5u3hSlgghGA3/GqzKiT3ts5Vc/UijuPpZLTM8HmmMIpEgsYa86s+kEOnNoqfGcA
	Bx0Y41Ut5eTrpC3WLIYTxTxA737vty5ZhFXqFia39krAFEvLwsgEr3M+xIIDbWyHtwWHACbHnqM
	3wIGZYG4cFCX2yRd4LsyJBrZZywcy1SIOavLUnV/8XkTAgNlTBYQU81iKKopxSWp6MaeBObo6jG
	/+PoCMOiQ2wvD4y//+ehOseKMgH0+/Sm0Xrel68YYRHXqeR9c+SYPGR/TtwMpXqGYHgE=
X-Received: by 2002:a05:7022:b055:10b0:14a:8df8:56c5 with SMTP id a92af1059eb24-1b625341dd1mr3477454c88.26.1797203136448;
        Sun, 13 Dec 2026 15:05:36 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:f1fd:eb00:2fcf:8370])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622149410sm17902188c88.10.2026.12.13.15.05.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 15:05:36 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 09/15] ip: xfrm: send an output-mark of 0 when it has a mask
Date: Sun, 13 Dec 2026 15:05:23 -0800
Message-ID: <20261213230529.2107201-10-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261213230529.2107201-1-dave.seddon.ca@gmail.com>
References: <20261213230529.2107201-1-dave.seddon.ca@gmail.com>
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

"output-mark 0 mask M" asks the kernel to clear the bits of M in the
packet's mark. ip sends XFRMA_OUTPUT_MARK only when the mark is not 0,
so here it sends the mask alone. The kernel reads the mask only together
with the mark, and the state is added with no output mark:

  # ip xfrm state add src 192.0.2.1 dst 192.0.2.2 proto esp spi 0x131 \
      output-mark 0 mask 0xff \
      enc 'cbc(aes)' 0x000102030405060708090a0b0c0d0e0f
  # ip xfrm state list

Send the mark when a mask is given. "output-mark 0" with no mask still
sends nothing.

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
Before, "output-mark 0 mask 0xff" and "output-mark 0 mask 0xffffffff"
exit 0 and "state list" shows no output-mark. Now it shows
"output-mark 0x0/0xff" and "output-mark 0x0/0xffffffff". A mark that is
not 0, with or without a mask, is sent as before, and so are
"output-mark 0" and "output-mark 0 mask 0" (nothing is sent).

 ip/xfrm_state.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ip/xfrm_state.c b/ip/xfrm_state.c
index a67f9c86..6f7cf4d5 100644
--- a/ip/xfrm_state.c
+++ b/ip/xfrm_state.c
@@ -755,7 +755,7 @@ static int xfrm_state_modify(int cmd, unsigned int flags, int argc, char **argv)
 		}
 	}
 
-	if (output_mark.v)
+	if (output_mark.v || output_mark.m)
 		addattr32(&req.n, sizeof(req.buf), XFRMA_OUTPUT_MARK, output_mark.v);
 
 	if (output_mark.m)
-- 
2.56.0

