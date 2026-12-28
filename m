Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798431917;
	b=i82K6DIWjVMGN0swp1wilONGgnFrkyquXre+snC2KLfXrKcx83wCr8/p4piAvTAItcKT
	 WKJPZTyWhRtAIO/MX/+nv4ubYaaBFlSAzmVIBUeOVMS1NT+HX9+tdMRn4Wxpu3mtb926q
	 cnc7K8gkee7rgoEkGd3eoCaIolgkfIFlctsWq3CzcpZtkDrN6sbYbKXnFaY1SzAdKzJM5
	 kdoau0OfLEwQfvGOYAvjxSJ1aqPDPGhlX7y0j12a9x75X5ZvGW+i1qdy7CQeBbee0UE5g
	 hQ7hvl/OLEPMdgxhR67Vya8Z1aDL8z2ldtEcoPQ4p0/A9/voeCE7nxhZ2aKI7DduNNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798431917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=ooFJnV+q4FoyoCQwv7R7+fAJmcGJrUImrVxRtCS++cA=;
	b=f2lG1eH/xX1jJpreOy6hOQ+HUY3EPKQ+weNeFM72O59qOS3IkJsCRwZxIXNds7X4NUfY
	 hjO+CAdDWIfWbpA4KgkVzYK0qEvKO958DvS3j1wN/QosQ3x6WfkuTCBSi2i8eZaI48DaC
	 N/PM0MNoPIVx1z69jZ0oHZr8WU+9uBN8N/cCX675QGCdJ9BeBzs0RSe6Sy+c0820x68pb
	 jvcQX+qUn7M6GouskNteZZ5QJ5Vb5KpP5DFzZVXwcftn8x6jbga1Kg2rRSuXgizv0ZpwH
	 itNubwWaNqIbWhci19KIb8/RDQ9dKh15dzcWVXV1d7MlCdosKevgoegvmbZYJEmacpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DS1BMFxH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB7A2606A682
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 04:25:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB7A2606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DS1BMFxH
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-68253fd6136so575779d50.1
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 20:25:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798431916; cv=none;
        d=google.com; s=arc-20260327;
        b=KMOLk1VuTatllOMbPOqhApQQrLoZw6qCL4JSFJKzlqvuR0u3MXgTWFTf+1L5UKwQUL
         lVi0juLtrofzbP7JxjGZy8vZQBIY5eD4Xh5OfXSeTtDgwP5mma7jmFEVERLAdzNfPiUm
         JvdA14c4+eLiPaiV85ZZPXmZZ8tMmgf2bcWnwwn29rxfMlDxMZcFpjTsqMKOXny0o7Z3
         8f9il3x0mXH65rU7YM/uwW2z2tKDmJcsgt6qRFTNsW9Ma2C9W0sl7Z6hU8JRjCAbZhiQ
         YLCD9JauB0slYFfa/VwDFbZICFGPo9drwfcr59gXnRV8INlIXSXWltc70rL9yLmiJ1HZ
         4NCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=ooFJnV+q4FoyoCQwv7R7+fAJmcGJrUImrVxRtCS++cA=;
        fh=i7O17yM7dgojHRAbJJmPpgUy2Zu2aaUceNEyupJlY0o=;
        b=jyrallI9nPdX4EKMrofIXsgVgHNega+unhoYr2nanUhxsvh7lti2ulZWN++ezqi4aw
         D0zW+ycF9EB7yuYCDc6GGNhSzW9FyYMSfYsKxg+PMQguVVGCOSrsN7f7zJeh8h02tka+
         5SMJw57sVawa3XCs/njJEw6HNPs6KSDqXNhPUCDBJ8TwUmar1cJyUQ8l+DZXMdJ8GBQH
         n8nJPPL/6Nqjks3vcm2zU3FFavRl1YCi1wDz0fgDYDSye2q8kI9e0JEWf0sagMGQlNZG
         z12adWOyKzPumqkrWHKuBBAq+wF1eQoAKM4eHrbfgTa47J90cmAoGJIwgp7e3D8vBDlK
         q9Dw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798431916; x=1799036716; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ooFJnV+q4FoyoCQwv7R7+fAJmcGJrUImrVxRtCS++cA=;
        b=DS1BMFxHOtqJZ4l8Mh1TyhQ+3A+dSPRKS9dvfVOPdmHUkHkfGpte+c1CufZ2PeYuXp
         1GNDtC2ZDuQNdmMxjZq5cBUGcMI5c8/+H92VHR9ctIZkfwV5qCpJUh/HWHGLDEfIU08T
         1uuVQgWjLs4+wE46MwwdnsJKY1TnBncI/Bd9DBpL8VV3+L7sV9tT9rKqSrMd+QUEXuIi
         abKYa5yeXB1LjDbIuasTTGQd27DPrmwznHOgVQQTNrebHydrmol4Dvz2BLOvCUa082Yh
         YP1q7ZtdKEXQtMQMyEOunykej45kioBOUpib2XmbNEerX5tt1UZl9bcwiMSGJUg3gOrP
         GkSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798431916; x=1799036716;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ooFJnV+q4FoyoCQwv7R7+fAJmcGJrUImrVxRtCS++cA=;
        b=umErFfZ6lM5s4P3VlndcNaat7yhWWkQm/fMxZbRpgE5OR9MMYAoMmOIZ7GtCentOFU
         ya+pPXD4DWYZeEXm1I0N9pl1pdhDJH2MPkZ1+ED5Yj2AM8tubnKe1U92Z27DV0Stxi/T
         GQud3lsGBCLbB15t2F1ttb8pvDcVuTM0ycJ8Ig628ldAnNILoZaBEYz+PxYmY1BAhuYi
         eTTzsDzEqJklicqoIQFYLAUkX7NAWMAtbCyM/UJZbqXuXpGB6Q2mJkRVVGAadmkrL7x4
         NjGs+X+8c6bv001okdVpTI267QJO6kW2NHjKoE904SUyaTOmGZwn0iyYpRxLRMkSVWa7
         0jAg==
X-Forwarded-Encrypted: i=1; AL+hErG1PDepnPQIOEphPWtjZADbvvvJD7c9wB2zDxsjsFjA1CjNZpaRTIjdHkOMwVssua+07aLcoF4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQsdkY2JSf8G+dSQGxXRSlFGB2mPSRiXMqDJUQSoERJwfiTSEB
	Rtkc1gIWHorZ/NbE3ehMz9s8rpsiBMlslKp6aJlW1O5ybBqIRuHHMqJUFBm9Zgbiyn7vW7UbtKr
	iShWKRQLoqRbYc2zrRa4PhoDWD0duCFc=
X-Gm-Gg: AZFdTZdp1NCdLUuFbFXa+5Oq9nN9xyK4qgs5uLJ8EihmYldR8N9MTPJrHYEs3rNX+/l
	g2lKQFmOg4TFEdH/1Sanp0PjCImNbJMtyikqL9GPFo35pdrw+InLJxkFz87pRpubf34SzF6bZZq
	eyXWkooVp3DrjqF82VBU+mXFPzpZpa838IXTGD+JcVuHjnh3boZWGLmlaT0bzYfqDaTBIqnM42u
	WQ+wUdN8qGQrqadMqfjQHLphdJ2dcuLLw9pARTgFn85a6Ghn424Q+VMRDux3L9Z3HFMfE8pGQfW
	TiqoGzZcSqZRzzJAetLEeVSP+E/t8e2X2U1tOK4upMgt7kELUyvFlOuW0bgTsAF917xj2dalZzh
	SQ00wMpv1eHy4D3lEy8JMnP5nAfGZCutrzn0iM4pwPWo/QlPA356MPMgg2hmIzTPXMCsJTPy7RX
	/QXdLoMz9Q7nHOlfHEAKcf3tRsHk+lFRPPiF1RwDDs9pgsC2seZeTV+A+TYAUrelnJyzavI4s9C
	dt9UqBKf0IIWplhFXisOLDRrgpJMjAt2kurZ/ybrgw=
X-Received: by 2002:a05:690e:a43:b0:682:565d:f584 with SMTP id
 956f58d0204a3-682565dfd5amr1026162d50.95.1798431915534; Sun, 27 Dec 2026
 20:25:15 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 28 Dec 2026 05:25:14 +0100
In-Reply-To: <179828493221.3287.13577670663713795617@kernel.org>
References: <179828446712.377.14245712116673847307.ovpn-tcp-ulp-v1@b4> <179828493221.3287.13577670663713795617@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Mon, 28 Dec 2026 05:25:14 +0100
X-Gm-Features: Aa3M54porLGR-hpOUokpvUStOv9_WETTPYkJUhQ-tbkCQ21fMz7ZUmZnMBVO70U
Message-ID: <CALa7h7G4EGGL-VdRORkyUebHD=jb7Qm_yBCUUNr6d0x-5XXupQ@mail.gmail.com>
Subject: Re: [PATCH net] ovpn: disallow TCP ULP stacking on ovpn sockets
To: netdev-bot+sinfo@kernel.org, Bin Luo <luob87709@gmail.com>, 
	Antonio Quartulli <antonio@openvpn.net>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Neal Cardwell <ncardwell@google.com>, Ralf Lici <ralf@mandelbit.com>, 
	Sabrina Dubroca <sd@queasysnail.net>, Kuniyuki Iwashima <kuniyu@google.com>, Simon Horman <horms@kernel.org>, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

This issue was found through static analysis and manual code review of
ovpn's sk->sk_prot swap/restore lifecycle against TCP ULPs.

It was reproduced at runtime on v7.4-rc4 in a KVM guest over loopback
by attaching an established TCP socket to an ovpn peer, installing kTLS
via setsockopt(SOL_TCP, TCP_ULP, "tls") with TLS_TX/TLS_RX keys,
sending a payload with MSG_MORE to leave an open TLS TX record,
deleting the peer via OVPN_CMD_PEER_DEL (which restores sk->sk_prot to
tcp_prot), and closing the socket.

This bypasses tls_sk_proto_close(), leaks tls_context, and reliably
triggers WARN_ON_ONCE(sk->sk_forward_alloc) in inet_sock_destruct():

  ovpn0: deleting peer with id 1, reason 1
  ------------[ cut here ]------------
  WARNING: net/ipv4/af_inet.c:162 at inet_sock_destruct+0x5d8/0x7e0,
CPU#0: ovpn_tls_qa/95
  Modules linked in: ovpn
  RIP: 0010:inet_sock_destruct+0x5d8/0x7e0
  Call Trace:
   <IRQ>
   __sk_destruct+0x76/0x6d0
   tcp_v4_rcv+0x333b/0x3d00
   ...

With the patch applied, both stacking orders (ovpn->kTLS and
kTLS->ovpn) and concurrent attach vs setsockopt(TCP_ULP) races are
rejected, and closing the socket produces no warnings.

Thanks,
Bin
