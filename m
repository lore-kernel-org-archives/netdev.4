Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877588;
	b=IvPJNQTVH9VGKmSMUlkHV/Og0O5ssCVfQZBrjjjomCnXfzHCf30l/SwG5Iz56yAWB0Q1
	 /vIcqSqfRsE14Sx3onu0xNIHqZmgN8LOF3PGy7jT0roJexTXkl0aGynKVgLYgOnXJnEZT
	 qVin0eK2OmDX3/CL9jb2y9hZdLu5g3OSQWFtKa2cguy7tcrbVvjT1GlfVqGRvqpa7rZA+
	 Lx4xX9PAEv7B8O1/jPWSxzqKtdRIO0RmY2aT27Rs+gExICzJ0tjdkieUeDMdj/7cI/QTl
	 RpwK9hLn5zGqqO1z89joj77UvBxC69BCKam3TxKVDGmT/8tzE86aMdHPf9OtJaGytlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=BuOpj219vLqhosMCGlg5J0HhZ/WsrqU9nTR+xGenrlw=;
	b=VQ+ajAH2ddHcA3aUiyyCb513baPTJRYj36lalySaxHyc3gCKjKw97zZnzEaM4aARDJLP
	 ubSPA45LtZnA5BE5WGgVVC6jAtax5KMUob6G+K4YPVNlESXOa6jBVWLjcsIwDRq7uYUP+
	 DZdsmQhE/zSyXnT/w68i8dj7v8Bzz3k6PnIM6o7VmqnevaEvpsAfG9XEtlZYXepM3slJo
	 dNnXU3quWB/D9gs8sW8LjHfZ3lL2Eo9rZ282aydK3v3yVIlEPCt7dGpSiNjo0k/w6oNAc
	 GnGaxm2VV5IVaCHy1buNcRKiZ9gphhs6QqzBpY7YRHEovAg2yWL9FDWwThLUfRNY/EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YLS+t1Y0;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BE4D606B983
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 18:26:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BE4D606B983
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YLS+t1Y0
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce41378f809so2321487a12.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 10:26:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797877587; x=1798482387; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BuOpj219vLqhosMCGlg5J0HhZ/WsrqU9nTR+xGenrlw=;
        b=YLS+t1Y0rtxuX99FlxqnU9968OIekXpS9vdH91NDbH1k1Sj195mLSMqHL089RQQc+Q
         KF0Uhphi7cmlNBNBPHZlIva1gl9n810zvbZMjmVzwi0gp6HsHRmOMiBD9UFkRyENvxIU
         aUCOoExpILxp74Ix7ERmvo/bmnVLwsIS0yD3/VVbIlIrJxykfNpKKlx9FDHZStjwDflD
         TT2B3zmnuA47XjMHeNZ6qZi3WwitXJ2SWPgXCMvFpMttIzbe6to4gM9kozh/o/J81qc3
         GgLnbs++QjqDLZebaJIzkA4VyFR2hRxzEUO5IRe5XVEf4ag1aBOQO0TgnV6FJDXddJca
         gG9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797877587; x=1798482387;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BuOpj219vLqhosMCGlg5J0HhZ/WsrqU9nTR+xGenrlw=;
        b=IH5dGTdM3sQV+u3R6Ia9erS1OFmW0NPGDcVM4q9hi5AakXwF8SZyGWHydVGYdZFTOp
         ImXn2d+2gaD4umjMfL0QnVp+sbhMybDBbdcCX41Gfbzkn4tt26Vdadx+3yHiVqZf6myX
         BAl/4n9HOf5CBvwhYxcsvIYY7a7JF2qVZtAIk5vKn2KGSYkfif0qP0/XQ6J+0ebCidQr
         z7SNBH+Tprx27xu0Zl0vhDO2RESkH/Vc82rCfKoUGrzZxniCb9KHFWH/iXP1Yy/K9xEs
         gSn21kUHTImgVRLU/NekB0PmzcG9NMwnFoGiQGTuCo8+bKHAQKVIMsEzobiTj94X8SPp
         7pUQ==
X-Gm-Message-State: AB4q+uGXmLwvHsmncjbJqlb3T1n+ayjK7fsO5XT4iaWD48BpSKZa/tR1
	A3jocPVZZeyBJ1loC+Wutw38xvKIATzruYFVo9cxNPNtOUsqV3g/NxPptzgTh7U=
X-Gm-Gg: AZFdTZesqfc5YD1Rj8v+SNCNQh1hPmR6BA5wLNF4GAjrMVBMETAunUst3nwaqKe9bIv
	mtkWQGgXWKLxzl7ySI4JI/PDmYJzCZ02MXo9c5ckmEWQNIUAHqOjmMEkKCuRGlp2dGip9er2vwO
	iLNbsXne3uCMqCFRp3Bnbcmk+VPhMs6P5VNoU1eq+QLX/Fh3v80iCpHxkYoCOjcZjbaOsgtoT8j
	/lheS1z9iB8dkr59oj/BVvKBkvV1oU/LtwvNiJZHGOBfoke336tWElRW2rZ2ScuaxD0XzokyVUa
	dItk08bJhx5lZc9zn4h6dyro0+cDPFZMWWE9y9sFu1VtVBif7Mze57Y3scu1PMGDSpKvgX5t9Fg
	akKLexneC+yh+dbadowf0pCbwn04k8NqauC4NbVWNi9ng5WlPowBsne0haMxm6JGInwEzDgzzKX
	2tq9XC3ntTdBrk5HAyYt4lFgvOjTg6uD9wWMCRXBz/80GiZbhJuffaCUZUxZxJz7K5cBbWAtAUA
	XQRXDAGH+403Dgwm7UIrYOze8tYRPzGNz8BcOifoZMfv2Kbobsvl7Aahu1Gp7MNJjzH1udZf9il
	TPixwqo98kelxv96o/nz/xTScP6pSKz/4gRva34RSEToicqN88HxhbCwyoUK6fL8ok19RZFTfvn
	HXltn2K5ZOgEI
X-Received: by 2002:a17:90b:4e88:b0:3bb:8531:46d3 with SMTP id 98e67ed59e1d1-3bb8531497fmr3573309a91.41.1797877587362;
        Mon, 21 Dec 2026 10:26:27 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c5242847sm10504433a91.9.2026.12.21.10.26.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:26:26 -0800 (PST)
From: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: netdev@vger.kernel.org
Cc: willemdebruijn.kernel@gmail.com,
	davem@davemloft.net,
	dsahern@kernel.org,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	frattaroli.nicolas@gmail.com,
	JongHyuk Kim <malhyuk97@gmail.com>
Subject: [PATCH net v5 0/2] udp: restore the network header before the encap error handlers
Date: Tue, 22 Dec 2026 03:26:17 +0900
Message-ID: <cover.1797877463.git.malhyuk97@gmail.com>
X-Mailer: git-send-email 2.43.0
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

__udp4_lib_err_encap() and __udp6_lib_err_encap() reset the network
header onto the IPv4/IPv6 header quoted in the ICMP payload so the
encap_err_lookup() callbacks can match the tunnel, and only restore it
after __udp{4,6}_lib_err_encap_no_sk() has run the FOU/GUE error
handler. While the header sits on the quoted packet the inner protocol
err_handlers run with ip_hdr()/ipv6_hdr() pointing at it, out of step
with IPCB(skb)->opt / IP6CB(skb).

On IPv4 this is a stack out-of-bounds write: through
gue_err() -> icmp_err() -> ping_err() -> ip_icmp_error() a clone is
queued on the ping socket error queue, and on recvmsg(MSG_ERRQUEUE)
IP_RETOPTS feeds the ICMP packet's option offsets into
__ip_options_echo() against the quoted header, copying an
attacker-controlled option length into the 40-byte optbuf in
ip_cmsg_recv_offset().

Patch 1 restores the network header before the dispatch on IPv4. Patch 2
does the same on IPv6, where the error-queue consumers are bounded by
skb_tail_pointer(), so the effect is wrong cmsg data, offender address
and ping socket matching rather than memory corruption.

Both share the same origin, so the Fixes tag is e7cc082455cb, which
added __udp{4,6}_lib_err_encap_no_sk() and placed the dispatch ahead of
the network header restore.

v5:
 - Reword the in-code comment in both patches: drop the call-chain
   narration and state only why the network header is restored before
   the dispatch (Nicolas Frattaroli).
v4:
 - Correct the Fixes tag to e7cc082455cb ("udp: Support for error
   handlers of tunnels with arbitrary destination port"); the previous
   a36e185e8c85 only ran the lookup on the quoted headers.
 - Add the IPv6 counterpart as patch 2.
v3: https://lore.kernel.org/netdev/20261215153733.1103405-1-malhyuk97@gmail.com/

JongHyuk Kim(MalHyuk) (2):
  udp: restore the network header before the encap error handlers
  udpv6: restore the network header before the encap error handlers

 net/ipv4/udp.c | 9 ++++++++-
 net/ipv6/udp.c | 9 ++++++++-
 2 files changed, 16 insertions(+), 2 deletions(-)

-- 
2.43.0

