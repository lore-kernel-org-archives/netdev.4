Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795927817;
	b=gGuq0x3hhZ3qce2glfsAUICDJUsqgiXlSPTCUrPkIOLAhn3caTIxWQtsjMGMTGQg5sn4
	 2hgn2Ta0xx1ZjK4xNzO7hse8sPrAPkSM2o+fnF9WyMnGIhxhRT34lbitnaFMAlpq7E6Ck
	 bfybiU0oDzjU9nBYMguGQmehjDPSYaAxqDBTma9VKiOfSXCCk8NxiHU+kMKjzvNLKWg8F
	 g/6FeHYfRlmEaWBbJteqML1UM4honQhnjp+2advEd8E2YCpPOAD0YhviXxijFGcZp80eY
	 gg0EQqBmo/P0nhvyyifr132ph8NEthgFOauSx9u6TLMRp2J4S13TncUamRbbK8RvVJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795927817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gbrXwQs8XUqOqQsXAOf+RdWxjtot3nXgdtzKGTEtFjM=;
	b=WM+GHpWKjq10RW12DJfCTIyRnlut2ilStN8HUDVbZ0LXv7nt7kr6yGniFWo7/bUPBfuk
	 RAGtGQdalA/E2g2ndHnwwajOLJhH+yoQyybBFg5s6AFna20y3vNRI3VExe/LvU/e8xAWL
	 Ji2anPURdNAJsVrzdV05D5CiEuuD6R+sDqmduWYoTa/x4LWl9Wm4WxctXxI3P/bJlw8R6
	 Fo+WIMsuijlDKwKfOVzHVTaWNjLyIxwKfiQMFxl8L79R82sCPS13E7G/hvS7u5PcQCvCY
	 N7rEJwGkpZdpt4rcNErvl6F5uzsmLwHg48Xp/iNXvRU52OeyO0LbERDSq5RESCQMA7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=dr8hvMRH;
	arc=none smtp.remote-ip=74.125.82.226
Received: from mail-dy1-f226.google.com (mail-dy1-f226.google.com [74.125.82.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D774F606A323
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 04:50:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D774F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=dr8hvMRH
Received: by mail-dy1-f226.google.com with SMTP id 5a478bee46e88-386c71feeeaso6089256eec.0
        for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 20:50:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1795927816; x=1796532616; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gbrXwQs8XUqOqQsXAOf+RdWxjtot3nXgdtzKGTEtFjM=;
        b=dr8hvMRHaeJ1tD4ucU92fQXz0+lTkkvbt+HoYwjVvFlbbCTjs0BX3gZMJ0fdi1E4wA
         pZkKUpfb54yfUxRDm2wyHiSANoME+8lmHUv4pbCzYmuTkz+TodnJmnpm05zO3mZg6Ffd
         X0Vi7bCpXUkSoPK6ISePPjLt2mhrwQ0pwusTRZFOLG2spxMv2NcoCaK8d7IjId7zXAZJ
         tryQ4xJsy2paUPQDzvtgfyTyZgQpi3NW5qgrwHej5rywH9MDSJ9TC8ZVaYLuu+hk+l0k
         PwSsmWJHhM1bepYHT4s84H2YAI4MijNXuORE44XPyGG9U926eUmW4rI5yMkDtAnhCoTx
         xnlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795927816; x=1796532616;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gbrXwQs8XUqOqQsXAOf+RdWxjtot3nXgdtzKGTEtFjM=;
        b=ILJeN+OxpkO9oxhT0tz6ESEcWTNIMSequDkHwjpAiYMjokBMqyIiA1LfIZs6xTMTTQ
         uTGHf1xHWYQsil0ujX+mdmQV4HcVUyjSL1hG9ONXtLVaayg5727+r0HWbW94y656+q89
         RMmhLnjV0FZ1zjeQYP9mOAC2wez2E8li2TFryaN61j7p7NRqFqqI4OhYflDfdwZ/d9OR
         IRgvsL7Yfxq2pXQD1ob0klXjTHY/MDD/zZCqfoskpdSvB7OuvFhWixhz8CZGkNB+/zZP
         p9Bugad7qPJOqHqEIvYRG1lXXkbe6iszGkTdTqVIa/wGDIcTnaUK5Q+COoI3cfPqctso
         Z0CA==
X-Forwarded-Encrypted: i=1; AL+hErFoM6gAtPVI/owjerJX9iCz0wdmzEwA3bwqjNu5m5NFSrE+iSFxIMf4gUNde7hFCkLcCGIM3cE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/VWihV6cQJheGFMNWWpPyqKonFtNgCsxPxPj2f4oBP4AkHvE65
	RRTRn0EAPW/nVkKbL4GE3lvfHIZS0cEAlvOQY88UxlLYpj4t9rWHseLZOdDT9icOAP0tc3nG8kv
	agdVMlhA0Xs5/XRiEkiFGGr2uhQ6eJWiEOUOJPxZFzKyak57gVqnf
X-Gm-Gg: AZFdTZfDoGCq3Rc4X7JR5sttM31XrbMf1HECh94VTmp10NV4sqvHBvub1F4uRBSOOID
	YJSkUWTd9vFU1CGsXe5SHBZZ2M0N7hDP2elz6sEBd8chvAqr6Ev+LdzuxSCdSmbJHoryTmrK0L5
	AAT2TrW9vvApaw1kQpNzrUfhq3BNfPaB8GudhU/mGChrMAhegwW7OHSUhkYHs+WKIEj5YpyY3PP
	IpTiwYh0yeReEkwEFeg33DNCo3oHRGiQ8LHnLeamED8GQF8oKnFRhu/PF+s1StOVUGRQfuFU7xm
	TKPZ6WerHSo0uGwIX6u4qm4RXsRvHRkQVPSdV/RbzIMI+xKirchqhaEFnprtQNmN8j3NtZJF/OK
	BkaMSuUUkSi6zhS5Y4PS1ft8UHYE=
X-Received: by 2002:a05:7301:160c:b0:382:c1cf:163b with SMTP id 5a478bee46e88-38571419d38mr27216705eec.32.1795927815999;
        Sat, 28 Nov 2026 20:50:15 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38566dd1e87sm4856399eec.11.2026.11.28.20.50.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 20:50:15 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Christian Hopps <chopps@labn.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH ipsec 0/3] xfrm: iptfs: fix the outer packet size arithmetic
Date: Sat, 28 Nov 2026 21:50:08 -0700
Message-ID: <8cfaaaca-0668-485f-bc87-f9fde6c4b25d@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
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

Three bugs in how IP-TFS sizes its outer packets:

1/3 the inner MTU wraps around when the SA's overhead exceeds the path
    MTU; with ESP offload an unprivileged user can panic the kernel.
2/3 ESP pads the IP-TFS header that the inner MTU leaves out, so full
    outer packets of AES-CBC SAs exceed the MTU and are dropped.
3/3 pkt_size leaves out ESP's padding, trailer and ICV, and is not
    converted again when the SA is migrated.

All three were found by an AI code review agent and reproduced on
ipsec master in KVM guests; each patch says how it was tested. 1/3 was
reported privately to the IPsec maintainers and security@kernel.org on
2026-11-20. A selftest for all three follows once 1/3 is in the
stable trees.

Andrii Tereshchenko

Andrii Tereshchenko (3):
  xfrm: iptfs: don't let the inner MTU wrap around
  xfrm: iptfs: count the IP-TFS header in the ESP padding
  xfrm: iptfs: keep outer packets within pkt_size

 net/xfrm/xfrm_iptfs.c | 50 +++++++++++++++++++++++++++----------------
 1 file changed, 32 insertions(+), 18 deletions(-)


base-commit: 1213df0bc5993e479706c5eba5830243d778f164
-- 
2.53.0

