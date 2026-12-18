Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610141;
	b=zuyjSqPxQcOtWm3z24OBYhRSH641GK8ZxCZ7DbVIQgKr0OlLqMHNw9jQ11hms84eq/q1
	 ahcIpwLrW/zUQ18epUGpngm+sPGz1g3qG8H3P5z9eqKD9Oy+kKA5dunCutk+rxUu3yCHr
	 rNACnnA9UM34eL1zJ36LiZMhX21tT/KSZHPyiNjHlHxLkiqLzaZQzQqUGyJwUOPshgfRo
	 2JYuB3OHWud8RxauZygRpzHLGzBHlivAb/vYlPsBf/lM2vVTDuL+d4fn5/3lTMOLRX0au
	 bIzY40hh12a3KFxmiyflHIAx7KAOO1bAFKxN58gTHLOQl69oL3t26pCVaoJpMh6eqew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=w+WNBCHWMuTw884p3WXle2OW+SQHMum5wb3r/vj/PMQ=;
	b=rBkDuww8dHAxIUh/8epWvkgeZjolIpk69K3xGNOQtAAzMIUqpNXYgndiX5lKiSxyDD70
	 NXRD/20iywNHt9vcFKmWbiHZusOt3fyLCkqFlFHtbC/rtqUAiXFruOlq5aDQnHW1m629s
	 U4ewDrRuKAl+vBXUk6jjx7Ui3MiITB6nDVUnn6gAcvdFJmeUnVwDdmOsdO9MGywjsnJeT
	 9pq+9dMvZsIepPvKgFzc7AZb9bCxJGu61Whr0TMaOwqiLsflaEeaZ8xNAoIjabc7hwD8L
	 z7uo2YE1KIqvmWEqrGzt5gkpiuRsGZZhdED59nk7HX5L64hTJ6iPonye3Eq1HYHTxNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HNUoAeno;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CD88606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 16:09:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CD88606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HNUoAeno
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ec69f21c42so1363427f8f.2
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 08:09:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797610140; x=1798214940; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=w+WNBCHWMuTw884p3WXle2OW+SQHMum5wb3r/vj/PMQ=;
        b=HNUoAenoR2dorSMMB4YgoBxp7q/vI80tCLU4eN54JeQvuoI+pnKw9t/PKFO5LrDFO2
         fw2A1c9t1q/xQ5mWReNygTmzVhfoubmk218X6Eue7MgsYyd1omLiFOIbuJHh+NQ9ioOy
         YYlja0nzz+M5DKL7ASapaXHY8sgOG8zbV/XC3b/qrhAYRba20NMgxjcalP4ztNW2ixDV
         b82K+M1kjMWAIbZ2yXWhC/UfvWe99/lnivwyniBNTUUacVrZeJNCcnR4pXGZERuYbNE6
         AoH/ktrsfy2phGM6ibPb3CXGp5fSqO2wgLHgToVDUGffIPTC2Edo40zhkLvdO00WfFSH
         w9VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797610140; x=1798214940;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w+WNBCHWMuTw884p3WXle2OW+SQHMum5wb3r/vj/PMQ=;
        b=shxpMlnjRm3JO5cRnLOlu3ehuYpBAEqlw83plDGvQkTsXsS4EuZcIjA+yKE3jV5Gns
         5wyuQV2ufhyTp98m2zcz8ylmEXl35JzGuEi0pyzrGuuw/1DKXeQMVS6n3i2YfStQU/0b
         YzW0YHqmkmgzGRKR3qjnKWzZ2y8CW/5zGzId2l6mnsTtA6LDPJIF+EPwmSKPsfwVx5jJ
         Xrey6UspcnJ9vf7jayLJj5p7UYgef2Dg2m5Bkfnir66MmtdNQaWMUcE4garF2ZFhNQ9j
         6+rCIf1dhPJQKGlzhJL+e/Kh/QsNCu3bPzv49CSDs/SIMEsaAzshh4mi5iPqGxWazRJm
         Fb9w==
X-Gm-Message-State: AB4q+uE5LJ6hewlSoswmJJ0eKEJpf8SMUS6bA9tpBCqqnMPf3SrQE6IE
	itS5qleec5v2pIZUPUg5kZjDbbWHeVizk0VtSR7qmtnQXC1kizxu6BvjiOkLEQ==
X-Gm-Gg: AZFdTZdWizNF8f1kj7xIW0Jo42oN+0iWlaTkOLBVr0taRoAdvgrDpSbkKBAsEKkjgsV
	5Ua4m6Yx4PQ17Z+l+BrNh+TbrzZun9cNJkIVfoXSHsuX9jgJd5TXaqzKmSkjB+n6v3QjYEfag5n
	vTXktCk9OMiqJW7sKFYMS+CkhmxhWHAG/up5R/2ObU/fewppj4zJWMySdFo+nbDbw3HYILIb0qh
	5sTubwUBns1JgjVWP070qj2+um1XYx9bqM/i2iwUZfq2wrt9VL+mKMtah/1tzADIMV8ogqjvv9a
	OAnvUbf4SGIKStmwqBqJzGp2Pn362o+LzJZ8KqwB2Hr6HkXH7ichzu1cMDJP4pm6F6CHLE7Pmq9
	SsQm1dxBnIH1jQ9im+fQwO8847RvnlcF7vHQy5ei5EwFL/4pWJI6Ub+SRLrK1I4nvKCGtqZMbTN
	v/60XfONbhBQC2/imI5eqjwfGJ9dPchBtuLdfcxPLky5Nq04crYqo6+Y4bGB9tboYgAe2F+ghLK
	wlMaaFsrp3rzwu+H97yBj+owGeTB8/GWlAjnPdowrseQ/OVTlInyaO6Go3zhc3HtXOlKPNMscoS
	FDs9Je+QiO9cWAdjSMUuEKohNtqwe/xLodV42ItTXhpZ+b2rNblKuPPNSw==
X-Received: by 2002:a05:6000:455a:b0:4eb:ccc4:7f91 with SMTP id ffacd0b85a97d-4ec1f1aab94mr7567636f8f.40.1797610139548;
        Fri, 18 Dec 2026 08:08:59 -0800 (PST)
Received: from ubuntu.home ([2a02:a03f:a75e:9a00:857c:16e9:3771:5b9f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e6c73sm21885930f8f.53.2026.12.18.08.08.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:08:59 -0800 (PST)
From: Justin Iurman <justin.iurman@gmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	andrea.mayer@uniroma2.it,
	justin.iurman@gmail.com,
	liuhangbin@kylinos.cn
Subject: [PATCH net v3 0/2] ipv6: drop encapsulated packets when no source address is available
Date: Fri, 18 Dec 2026 17:08:48 +0100
Message-Id: <20261218160850.12793-1-justin.iurman@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Both ioam6 and seg6 (encap modes) lwtunnels select the source address of
the outer IPv6 header with ipv6_dev_get_saddr() when no tunnel source is
configured, but ignore its return value. When no usable address is
available (e.g. none configured yet in the L3 domain, or only tentative
ones), the outer source address is left untouched:
 - ioam6: it keeps the source address copied from the inner header,
   which may belong to another node for in-transit traffic;
 - seg6: the outer header has just been pushed, so it holds whatever
   stale bytes were in the skb headroom.

Both patches drop the packet in that case, like other encapsulation
failures.

Found by manual code inspection. Reproduced with a router that has no
usable IPv6 address (no address on its interfaces, loopback down)
forwarding pings into a seg6 or ioam6 encap route with no tunnel source
configured: ioam6 sends the encapsulated packets with the inner source
address as their outer source address, while seg6 leaves it
uninitialized, and in that test the router dropped the packets as
invalid (Ip6InAddrErrors).

v3:
 - patch 2/2, commit log: drop the claim that the skb is left untouched
   for the BPF callers, since bpf_push_seg6_encap() already changes it
   before calling seg6_do_srh_encap() (Sashiko, Andrea)

v2: https://lore.kernel.org/netdev/20261212135354.6310-1-justin.iurman@gmail.com/

v1: https://lore.kernel.org/netdev/20261115000047.14669-1-justin.iurman@gmail.com/

Justin Iurman (2):
  ioam6: drop the packet if no outer source address is available
  seg6: drop the packet if no outer source address is available

 net/ipv6/ioam6_iptunnel.c | 11 +++++++----
 net/ipv6/seg6_iptunnel.c  | 31 ++++++++++++++++++++++---------
 2 files changed, 29 insertions(+), 13 deletions(-)

-- 
2.34.1

