Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399826;
	b=EpKE9laMcZigRkc1f6VP8hg7YkziP0DPzWIcA4XwInAeRVg8yxusEbbtlDzbeLSuUEio
	 z9GqKjl2urkE1SL9lI9HhndENKBo3Qna0cM9zXW5ZNKXTUopQlhWGfnEESzA0d7bv2IOI
	 E31po+KWxboxHdJa5AkTY1QdblFWE5C/k5y6NPXjqpiAWnYuAz4xKtL68YTllHk1rNPBP
	 fBXIgt92tEj0tUVd5bKuZ2EzoAwuEBbxfiV16Q57TxL8yCuWdnOJfZgf2WEVTWySJZiMb
	 DrkzmhlPqx8o5SWByAwK4XRicqQd12OtmU3+3eAv5cBIL+AeVsKPpjvzsgvaVnE9w5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=ZX9/67tTs6SF3I9qbrdrhnrIci+/0qvrHP0dIVEkvbs=;
	b=iRARbY/cM0S2ai9QecbcdzxdovOBRuJ9k7yejjbO/PBfhetL4//ChfZE1pFLbtoqOdTG
	 YiVEidl2JsVCXfyceAhyO2dEAPhivxEEpezZfGtwK/IPTYvOARQI8eqMQpTQFllPxLJdX
	 Ze9VRaXtscj+Q2BYOEo0GuAdFW1qpRyewtXrqRy4odOB3VoX/ac7FkTTb8rxEttd8G2kD
	 7XmvMVHxHqGd5rvqP6RiWcTBlVe3QlI+KLzGaak7YeCSHxIAkNT3dTBMM9uEIiZ4FWaeO
	 Sm78drlTpJibQ7LYckOF/Lwovz5ujpAPqX3s/3dDZGnf8DwIjvKZMX2UF4HwqQxGwkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=obYkOqC+;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A83C0606A31F
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 05:43:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A83C0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=obYkOqC+
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b5361fb600so1491595a91.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 21:43:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797399825; x=1798004625; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZX9/67tTs6SF3I9qbrdrhnrIci+/0qvrHP0dIVEkvbs=;
        b=obYkOqC+wBwTzYZPd3lf7SvbAWPU3ttw9zTNoPcHb1nwasCPWMjKWTaVe5obEV973r
         D+OGrjYELj0u8ez303WApmdqwY8+ZK00dXZ4z/mCVDsVCI2eav4ATEHbtHRIyn49pdPm
         pNSIt3Rl+ij9XAmt2Y7lHhzLZooaRisWdaA0C/PPnSnNl2smhggb3sBBmxH4sBFvTKXF
         TbAjnKW7Sb6MCKsiZiUv1oLZ+l65nHZVcTwj7MxKKJTz0V5s4BGM2Bh0yYFgHiEq/2Jd
         caVNZ2r/C6bm39CtvC7h83XVD6z+QddL9vIsyCL38lPQcoU6oNF8hJyMWCYaZM22Uzva
         EJDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797399825; x=1798004625;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZX9/67tTs6SF3I9qbrdrhnrIci+/0qvrHP0dIVEkvbs=;
        b=yZfO4sNA+FtrksJ8bxk+QSvXpWdWyuAx/Lb0O8+Q00tFN3oqsPDjxQqs37X32TgLdc
         OMrprm3OoKbUMJkXstO0nAzEcRGEBQwKHTMJ7eeg/saNGkKYD5CtSHXkN7PuJQhn6l0I
         QDhgwFzKK+jOFctsFunt+MTYC/8jWj+qOMi9rfw1osVZgFGxcnoLf7gHlIojSiQ7IQ87
         eYT0PxwoBZAUijxV974DBxYTj0zcpmVYUF2aumngWImD3+8xwwpF+b6g9XyIWM57wLSq
         qwYF+GT/Fdi5iAJbsr0cBkViAGF3UI6gj0tyqA7C/9LbET+4JM3BxMV1VO380EQDBjpx
         hLIg==
X-Forwarded-Encrypted: i=1; AL+hErHn8ro1eXf53ftG8+vMVhUBKS8r2ga3N7qyIvNbVtcmHItIUQFnxMOmu+wywFfOHUEfPc8N5O0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFr2fCB1Tzd4lYM9xOd+4SPXU3i5dpw5JjN4ORwik9rbvxJJQY8
	lWCEA8DWWKdf3PwntPsD4+uPmr+33Qptp0kDifd/JnUdWXZzK3GkPZyvYWu+Yco0OuN02a9kbWp
	OH9uJxQ==
X-Received: from pjut18.prod.google.com ([2002:a17:90a:d512:b0:3b3:87bf:2187])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:4483:b0:3b8:6fa6:99af
 with SMTP id 98e67ed59e1d1-3b94c97348amr828911a91.45.1797399824710; Tue, 15
 Dec 2026 21:43:44 -0800 (PST)
Date: Wed, 16 Dec 2026 14:43:26 +0900
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216054342.1697307-1-kuniyu@google.com>
Subject: [PATCH v1 bpf 0/3] bpf: tcp: Don't skip parsing 3WHS ACK of Passive TFO.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Martin KaFai Lau <martin.lau@linux.dev>, 
	Amery Hung <ameryhung@gmail.com>, Simon Horman <horms@kernel.org>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Kuniyuki Iwashima <kuni1840@gmail.com>, bpf@vger.kernel.org, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Both bpf_tcp_ops and SOCK_OPS skip parsing skb to TCP_SYN_RECV.

However, this misses 3WHS ACK for Passive TFO sk.

We hit this issue as missing data, which should have been parsed
in ACK.

This series fixes that and adds a test for bpf_tcp_ops.

I specified bpf.git as the target but it can be applied to net.git
cleanly.


Kuniyuki Iwashima (3):
  bpf: tcp: Don't skip bpf_skops_parse_hdr() for 3WHS ACK of Passive
    TFO.
  bpf: tcp: Don't skip bpf_tcp_ops_parse_hdr() for 3WHS ACK of Passive
    TFO.
  selftest: bpf: Parse 3WHS ACK for Passive TFO.

 net/ipv4/tcp_input.c                          | 10 +-
 .../bpf/prog_tests/bpf_tcp_ops_hdr.c          | 92 ++++++++++++++++++-
 2 files changed, 99 insertions(+), 3 deletions(-)

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

