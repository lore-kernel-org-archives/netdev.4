Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785669;
	b=zEdKyoByorIOaCvVa1NPRUYBqsJJfqEqvHSj1KEpQ+8VdgMMUCcMBWiBXwtuXYD0pei0
	 nNj8kJSVwGeKjkU7AeIGYSC4xE//LIyYbZgynhlHvVvEYJMl2tCKns8WbFhMj8LBl5HvT
	 DnkpxFSfmrPEPDmaW57nbpKTsmCF8jqOsLCmDc1AmqRL2EsIv1FoIZazlLUGz74qFcZae
	 Lt+7PmPr7FoemnxLg0xdsX0vi2WbeEdonzNPTz+SjZS/LhnwmiUa1IL1cJvuBYZoyudWG
	 JfitMouCmA81nDiYaQ3a9ItOcWa8aPMBhiAHTk0T5HnrZykh6OZPLAbpSt+8dOcbafw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=+toDwysxF4l5T3hvxr0PMKQAURSZS0nfRObMAexkRmo=;
	b=z5zv4Wfni3ylTtzJwrJJP0lf712qFGyZCye97x+JkObYiJgS98BREEUP6A1Le58puLJ/
	 vNwqUHO84DQybS1Bpf2ApJ2+4BO6CFkLijyjbZDU6BeJE3hojAXxx7Lt+jXZFBhqSNGd+
	 77FlNV9ggX5hy2ZV5nKnultmNtahzYnE/fveqXr8+8Vld5v+Rz3FGoeKQZaIYbtVU2mUI
	 sbqlr3fxabXLkEJMVUzuA3yGzn1Ry5C+BqZnsYGlrpPo/Zffb5ohOk0gTReLKMBoO/iGv
	 1/AV2TarWtuzu4UUbp/o/MmgrzIgy9txBQvSNCU9hBMauIlBPQml2B27YafBarzGUoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gHLFAPH4;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43E79606A33C
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:07:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43E79606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gHLFAPH4
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f02c63901aso5012615ad.3
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 19:07:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796785668; x=1797390468; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+toDwysxF4l5T3hvxr0PMKQAURSZS0nfRObMAexkRmo=;
        b=gHLFAPH4eGzIFchNS/Perp8ryUdNiRpnKRMuIRHYGq5/5ELR2lSmRJ/x0pw85Bn635
         pD+5C18jJDzeQD7dt6DzqnO2JWJW70FBdM9ZYVceJ7ju+lWNn2ioCPBqXx8cDm6C0r7C
         0XY+6Yl/ovoXrR4+9CmJKYmxAUqYkdyxWahJuHEpLD1EOiM/Ubc32lgjVIfpFWdpTtyn
         M9pvbBuCGy2+sW0cCu+nRP72Ydg4cX/o2mxdsHFHqU9rEOktLQ8FgSpElNZMHE3OJPm2
         jun9lPqXlznJVchpffFiKICbPRgywyRo10FtHLEmJlJQGi8VzfyC5KkAK8EnTWjgS5XM
         K+0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785668; x=1797390468;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+toDwysxF4l5T3hvxr0PMKQAURSZS0nfRObMAexkRmo=;
        b=bv2bP1sJq3/epvLhURFOcqZKEfig5vTGjO3JPZbf4XDsbmOejJF1CdgEgJfcvwkQyo
         HwO74iLUoJa89/Cu8l1YFZUgkDAkhgpWdtIve6u8J0zPyWSQdaeg0HpTX6jfOd6J1Fm7
         UQo5iWe/JOxgXpsfjAqqicmFWx73KQPvZMxqaxnYRkh+v5K+csdb+P0aUSa/qoSGV3SZ
         HNb48x+/YawqD18AD+PrhdWdqNs9LfUWXS+85euGXdWmE9f0xUbGhPVlYTsQu0P36X9F
         sATVMxWDo0SKKJffvrHyjg6QOwxSpqWhSvhz0SAZOwOfvDvZgUMtC8lOiwXvUGjAEFXm
         SwzA==
X-Forwarded-Encrypted: i=1; AL+hErFXzk2z1Ezj4Q2gQlg093kNeNYaGysvlodERkf1WsbwzvWBZkj6HhdYCFA0n/ah5VzGuUaVqLk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQdmBvBvX3g4mFhrK/3Oo76IYfy3bfyIcjdHml8jLS27SnMMlc
	LIfuqJQCOOZ0F5jGYgSefpd7HHC3DiB5eA/2QpaavbXPKH+IQQJQDIDRYoV10ktgJftqcsFaL6e
	zZA01sQ==
X-Received: from plld19.prod.google.com ([2002:a17:902:7293:b0:2f0:c19a:ffe7])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:ea10:b0:2e2:e3aa:7a35
 with SMTP id d9443c01a7336-2f42c5487c4mr13860865ad.36.1796785668398; Tue, 08
 Dec 2026 19:07:48 -0800 (PST)
Date: Wed,  9 Dec 2026 12:07:16 +0900
In-Reply-To: <20261209030745.2198852-1-kuniyu@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209030745.2198852-1-kuniyu@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209030745.2198852-2-kuniyu@google.com>
Subject: [PATCH v3 net-next 01/10] tcp: Return early when tcp_plb_check_rehash()
 does not rehash a flow.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, Yuchung Cheng <ycheng@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org, 
	Mubashir Adnan Qureshi <mubashirq@google.com>
Content-Type: text/plain; charset="UTF-8"

LINUX_MIB_TCPDUPLICATEDATAREHASH and LINUX_MIB_TCPTIMEOUTREHASH
are incremented only when a flow is actually rehashed and
__sk_rethink_txhash_reset_dst() returns true.

OTOH, even when it returns false, tcp_plb_check_rehash() resets
plb->consec_cong_rounds and increments LINUX_MIB_TCPPLBREHASH
and tp->plb_rehash.

Let's do nothing when __sk_rethink_txhash_reset_dst() returns
false in tcp_plb_check_rehash().

Fixes: 1a91bb7c3ebf ("tcp: add PLB functionality for TCP")
Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
---
Cc: Mubashir Adnan Qureshi <mubashirq@google.com>
---
 net/ipv4/tcp_plb.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/tcp_plb.c b/net/ipv4/tcp_plb.c
index bcc2f0add6af..0cc14cf41f8a 100644
--- a/net/ipv4/tcp_plb.c
+++ b/net/ipv4/tcp_plb.c
@@ -78,7 +78,9 @@ void tcp_plb_check_rehash(struct sock *sk, struct tcp_plb_state *plb)
 	if (plb->pause_until)
 		return;
 
-	__sk_rethink_txhash_reset_dst(sk);
+	if (!__sk_rethink_txhash_reset_dst(sk))
+		return;
+
 	plb->consec_cong_rounds = 0;
 	WRITE_ONCE(tcp_sk(sk)->plb_rehash, tcp_sk(sk)->plb_rehash + 1);
 	NET_INC_STATS(sock_net(sk), LINUX_MIB_TCPPLBREHASH);
-- 
2.56.1.987.g2ec0ab4260-goog

