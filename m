Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861824;
	b=pbgcY1mmHbAqnTIC/hHscO/Q8S2rulFaqi8PV2iaaEuDqLPKMosd/ZX6iTuD7cUllTIT
	 IuB4hNg1nmwKcN0d46tv2QW77nGB5FakvWaXh8J0Fm4/Wg4dKRqCfPDaSftYexa9iADHe
	 n+QfmqsH+IFJGfyMRGNQZXZXXU7hLbOBTuhnzvR7N2Cf3e/7NKpvUoSiW6VNXVXUtZttu
	 rATED91ITKvC6TeBNHwRWMCE9ZBWpFleLn0j29m58xsp6/IYQtJSDO3JimpHwEtIr5kff
	 n6Fy6+ShNySWNi5HrCg5kY56TQd+aNkisU24hUvC5eNHS6m7ra7n5SJKvOgvceQ63CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Vic9zjLdJMxJgtOBWMS1RoVTpKU7lJq9n6HERNK2pZE=;
	b=Mq/RaT+K0Jnk7ThIX147xR9zJJjAiyr6QYzgpPFyGYrnqHr2G7tlT1WoUEm+qclq2gJA
	 OC77NU2J2tnBlQT0R0ykYSBvsQuL3CrGWTwZy/jFEkvNXMI5NJHjRpHOrL7PDUUN3bZzd
	 7C/Jwp/sz1i4nmqykIuf1dfg84/K1PfDQCzBSim6kYep9L/tyRA/DjUfsTmorZbQilDds
	 H9pSvIpytgNWz1eHJ75h5dD6XPYVCPvdy+rfKbsxQjylf2tthb02wRoe4uNmiF++APasW
	 dd9d+BtHugAmJC1Wruhsu22oLcW6U4B/QZCOhL8pbqKL/jJavX5OrFXsKoKWB511X1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="DdpxlCH/";
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3365F606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:17:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3365F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DdpxlCH/
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e42d1a7eccso339359b3a.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 16:17:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861823; x=1797466623; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vic9zjLdJMxJgtOBWMS1RoVTpKU7lJq9n6HERNK2pZE=;
        b=DdpxlCH/0kq2izAYs9VhvisBA08uwZh2yzHzI0Kel0Q+kRQdsKW28q2Ps+LFqhbE2k
         rSNMzOi9wD/GqHyPIVGbQaxBD2PXW3VPnRGr5WGqSM6JDeqxSVq2d6KNkkoHTRj9lyDs
         10JOA7fU7VER7l9VqnwNoj6qOi5v6+tPfE2Q/vNNzXDbezvnmpPfFyFaYSWGQ5SGLxf0
         Lg176B0vGfXMbLj13CgEzUtOZ2Wu3XWqwyOAiu+lryXq3DmoGGdlf9nLjEp5dfb+rTIF
         hJiMvNVq/d+2y4a67iKxeC6/MLFQ5CNb2lwXUIp5Sq2YSamLPx9m/SGhL1HyAV0tSSSI
         mb1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861823; x=1797466623;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vic9zjLdJMxJgtOBWMS1RoVTpKU7lJq9n6HERNK2pZE=;
        b=a4Y0c3/GdOMD16aU6o6KnEDjbpVr1/t5GpmRDRk1N47aLOr0pOf09pFYgY4mSY3o1G
         jj+TAZYe8X2djqiGVx8flnEW/keniMYg5O93rXnkuNKp6dpHhOT94pSrEttMKnO4/LsJ
         0OGcyYoDY7EEac3UAXPwE8pyc634jFDWxZcVp75lUTzKG7DrSqF7N62RWv1mKdun3jz7
         7Cw9ogQpFj2y+vOggqT6kQzgJht5+iqfoSw15eV/7jYBafk4hLT/YvoJkM5ARDXeToUd
         Rk+GPnGBE724r554rkMTtr2L5HL0gOhEXLb0YgtHjeYUtX/I40Ht0U0oG1uNbT2bwz/D
         SAPA==
X-Gm-Message-State: AB4q+uGLlCPVunr186GtiULeBwVbRZjyjMYK9YHnK3FnetYT5HuE698S
	ERWMATL/XNSNzjP3eF9smq62Q1iW+kDKlalGGeX/O61BsGIbe/IYAgwv
X-Gm-Gg: AZFdTZefBePIC1VqaJaeEaArA1/KpDWH1kUgfIxfkWKw/ftyh8aMjexC3jhcYa8c+cZ
	dbZjoyOwP6UWJafZViIhUh5ZPtW2HWRT8tvVD6HNayyqB5OGRJsyd9sOfjcUly6enkddWQgJsyd
	7svAQ69AIYEwo8WP2Z+l75L3w4JNksNWWwTS3Qy9lPzqGZoPccPEy1+PcMFGjVZmAXSUecmj4+E
	HqXgW7dKgncQ3m47YSq6JnqOsFCcO5y9Pp6nwvNbyUILNWC6XSLaFfO3RBVJoZiou10AgBCecrD
	gCW51nyT6HKhgBk1+WKByt2pvDJ0RiXb03ymhEGjf8LGTg/kcbuwOaWJ8IEG1L1obxpnyZNntVV
	pIy3hwKVHS8DRI75R90TLSd7rI5gPE3fERadSZiHDha1J9uVNw84seIdvcRyFgDL2FwS63s462D
	Ik7kRmumODRGIyrVY5FvLKUUcBNDwC+0Oe6PKI0jty1PN8X/+KcSrJWYOCCHrUCOiA35/mL2FbW
	d147N7MDWKhu14DbWISBS0QYBzFxzXJ6L7KP/olMBvgnXDnQ+Qr4mkTBH504Rb/IAA77AF5wtQa
	gFNPnKo4nqLSIFqbvKLch/3W8qnDXe850OWg7kHKeyFoxjZ3M6+xMI1h1mYs6iV6T8Bdw7oqO1v
	HN3xqyOXmPCzBmrZNRjUlSANAlPnt2cvln0g=
X-Received: by 2002:a17:90a:d00f:b0:3a7:a463:54bb with SMTP id 98e67ed59e1d1-3b880e10bbdmr5070059a91.5.1796861823501;
        Wed, 09 Dec 2026 16:17:03 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d35858asm1244284a91.4.2026.12.09.16.17.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:17:03 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	Patrick McHardy <kaber@trash.net>,
	Joakim Koskela <jookos@gmail.com>
Subject: [PATCH ipsec 0/2] xfrm: fix BEET mode output writing past skb->tail
Date: Thu, 10 Dec 2026 09:16:46 +0900
Message-ID: <20261210001648.1707-1-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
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

Hi,

These two patches fix two ways in which BEET mode output places the
AH or ESP header too far forward, so that ah_output(), ah6_output()
or esp6_output() can write past skb->tail. Patch 1 makes AH reserve
the same BEET header room that ESP reserves. Patch 2 drops IPv4
packets that reach a BEET state with an IPv6 selector, which reserved
no room for them.

The bugs were found, and the patches and their tests were prepared,
with the help of an AI coding assistant (Claude). I have a reproducer
and will send it to the maintainers privately.

Sanghyun Park (2):
  xfrm: ah: reserve room for the BEET mode headers
  xfrm: beet: refuse IPv4 packets on states with an IPv6 selector

 net/ipv4/ah4.c         | 3 +++
 net/ipv6/ah6.c         | 4 ++++
 net/xfrm/xfrm_output.c | 9 +++++++++
 3 files changed, 16 insertions(+)

