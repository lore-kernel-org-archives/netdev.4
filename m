Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798392181;
	b=sNpA217S9wVt4LTeAML+sRxS5Mq/XBSS3Em3sIBYmq+7Oq08ZhKcxTw4a+YhK0CFpiof
	 8toOLgyzmNqDamawZs0BLGuLIpDux9jQ4RAZ7pMisb0C6UydjENvmRwfUXJnW3Qz3wHrv
	 HhacxfnNVN6gGrtxxTO5nrZ6fuq7bt/rZIQt1TYbTph0iakuXJZan4RdiHsv7Vnj+akEk
	 z+3M136ZXkKaPGgsl//OuaIgC2U5tX/mvxNNg2IzRxhjFBzh8y/VDwCKT6qFZmsXZhpPM
	 AknbOKcOVKMYqmL3hH31b+hNx95wC/ABXxoUNy/Xu/wiZ6R2qDyKTNbjZewlF/BfGiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798392181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gD0k4XXfOfbGhSwQ9nkbgKwql6lNPv16Wo03fYRwPuI=;
	b=tvCHr6bTvayzo9xuhIbyfcAOaOuvts8sLXGZ7urIqKWUjLeaFd2efus/MDIsohdn46q4
	 jNebVTLWuivfbxH4tH3qBw/VK068Iu4wqIWyTWHpdXuxxZdaL5WlnT7pZMcsyFXRp8/67
	 tzAEb+H79cau6D8CLxXQdnSAWCXjOaXwa6j6V5vEG9jpHFQdzjENf4IuLRpcpreH+FwU/
	 KmUuzI1DOMdJbE4XrYi1x3aqV9qoM8T5h9Dlgx1agSvx8Wf402o4HGwmN59DT/3XU10e2
	 hS8xMnyjQJmbuOttO99vu8mHEK2LS3GUpiDtZqDpsN7VefhY43yfRneWNgLoz+9axzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sci5sCH0;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D51A606A321
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 17:23:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D51A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sci5sCH0
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8f29820c39fso923633b3a.0
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 09:23:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798392181; x=1798996981; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gD0k4XXfOfbGhSwQ9nkbgKwql6lNPv16Wo03fYRwPuI=;
        b=sci5sCH08t60W4t1WwDKeXtwk/RH421kZNL0WJrltdf1Q2euNQ5Vua0O2QKrwhVAC/
         pPE47QWrp0i+fM6UzfKnboW/zlSjd7daUdXMJcJ7MKaN+cjXdOJQKwqHjtLimo2E5JON
         0V4lNRcWbJQIR+lfxnZ9ee9PqjyrgI2BmCCG7d4MALobzUrCPeJpuUVY1XQt84uHqvRw
         LVNTT/FCKiM+GEeZGL7J4Sgd0Zj9yxnP2GbTLaxtkyQUF4Ah2k7GoncG604UxlfJ8S5l
         SwDZU4yPwPJUflrhWvhKQ+/h1Wbe7HEk1KZyxz2Yn37enjQHyM5sGlD/1ntLzsA2cB1G
         eAXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798392181; x=1798996981;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gD0k4XXfOfbGhSwQ9nkbgKwql6lNPv16Wo03fYRwPuI=;
        b=pBRRtqi3BE8dj27WvVvNLbLOJ+pSv/rPU4mrs758AORf8Yg/wDNAK+1P3Sou/HSePr
         TgWaeHSGT+LJ8DeGZKYqmvPp6zfzU2ZPEFFnLmAkQnd5rRHLFINP94B5l9ZJPKoEYwcx
         aPyQYtqcszscFaL/zLB57ybQXDDcn7p3BwMeeXAfh3TtHvOPuw6KBkxd3gIM9EPAQ2f+
         0bHmwWIlckmpQP5V4uZ1A0fh+LNCS3qVAyuWw/PAEwkz+XsGu9X6glNHcVzxRWf3IwOk
         ounJcetjQIQcM30ApCK4ENcr5KJOR0DCoN3oDE5+GQ8vKWFdUyz/mnw2E9ZiyUWY3ovo
         +gHQ==
X-Forwarded-Encrypted: i=1; AL+hErGt/KCKu/b3NpTwMDjdSYpP/PRT5l1h/nJjQF3XsdhYqVClp8TRWNPdhYCEIApRl/W0LBbPylU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHddbqhRAXnemS/mVD7xFBo5im9XpU6EsK7uUNYZy5rsxCyP+4D
	sLobRLlGQiQwSUa0ZfagMNczHP0G409OQOHNMV3fZqixUXMcYW/TGlno
X-Gm-Gg: AZFdTZfnJ2ZGm/sTYXirKWlpy5yxpxHoxYVDOjZgI8YJRhyLQPn7w8kXTPvhD2IYPk9
	TH+sqJ4wT91zeLdjzb55QInp0jveRNwKiAcLVtqxg4jv28Ste+lGWaluOYsrY9fsm+qwndnkKXA
	HRjBh9NSxpq6daxwQfFFEfSoVL1QDiJAetsCLQEg3HCrZTgREmDDDgeqsirJnlkeWk51pM18IFY
	1nh0amAUw0fImWBJ1wI0twqoFmX9XI3E3fuNuWJH4TKFcFcUylbuICrXQ4GhMYqNVUhgthixRy5
	WKFgHbAzMz2ObbhDCf8BzcgCyE4124r+8if9fyTQdHdyJbTLTxl5q2JajQr8IQLnQ73DSBoF4Wg
	3pOs5Zll+ED3TCUjBxq0vOtaq5qMBcCNLJxXspSjAXdcSqw5QBINFMLSBXemPjDRtq/Grazw04b
	s9dHy+wW3W0dZywwAewH3vmmPVyXdvZeDLFKv6PNdNfflg7LHFAymB4vL7sFvbvioXmySrcFRcm
	N6OKu7lfNkfzHfDg0vrL9Q9Uh8VHBBcM8em52IKJftR9d9oER3F+DHW5L6t+gks5u5KprKPMYZF
	yYCzv7LXkAnSvsnNZ8y7bL9oW+qoVK541Uz0vE/01UYTFn102CL9
X-Received: by 2002:a17:90b:39a7:b0:3ab:413:49b6 with SMTP id 98e67ed59e1d1-3bbbb7c8e04mr15040040a91.41.1798392180511;
        Sun, 27 Dec 2026 09:23:00 -0800 (PST)
Received: from cc-lxf.w453y.xyz ([59.164.88.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb971ad0c3sm16252027a91.1.2026.12.27.09.22.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:23:00 -0800 (PST)
From: Abdul Wasey <w453y.me@gmail.com>
To: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	netdev@vger.kernel.org,
	linux-sctp@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	"Mohit P. Tahiliani" <tahiliani@nitk.edu.in>
Subject: [PATCH net 0/2] sctp: fix restart on a closed socket in SHUTDOWN-RECEIVED
Date: Sun, 27 Dec 2026 17:22:51 +0000
Message-ID: <20261227172253.4105668-1-w453y.me@gmail.com>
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

If a peer restarts an association in SHUTDOWN-RECEIVED state, and the
socket has been closed, the association goes back to ESTABLISHED: the
peer is connected to a socket that nobody can use. This was fixed for
SHUTDOWN-PENDING in 2014, and for SHUTDOWN-SENT in 2020 [1].

I found it from this message, seen once in a long test sending SCTP
traffic between netns:

  IPv4: Attempt to release TCP socket in state 8 000000006c59a49a

It can be reproduced with clients using a few source ports over a link
with some loss, 6 times in 50 seconds here, or with only one connection
in the new test.

Tested with virtme-ng, KASAN and lockdep enabled: the new test fails
without the first patch, and passes with it. sctp_ifwdtsn.sh,
sctp_vrf.sh and the functional tests of lksctp-tools pass as before.

[1] https://lore.kernel.org/netdev/20200520151531.787414-1-jere.leppanen@nokia.com/

Abdul Wasey (2):
  sctp: start shutdown on restart in SHUTDOWN-RECEIVED if closed
  selftests: net: sctp: test a peer restart in SHUTDOWN-RECEIVED state

 net/sctp/sm_statefuns.c                     |  13 +-
 tools/testing/selftests/net/.gitignore      |   1 +
 tools/testing/selftests/net/Makefile        |   2 +
 tools/testing/selftests/net/sctp_restart.c  | 177 ++++++++++++++++++++
 tools/testing/selftests/net/sctp_restart.sh |  71 ++++++++
 5 files changed, 259 insertions(+), 5 deletions(-)
 create mode 100644 tools/testing/selftests/net/sctp_restart.c
 create mode 100755 tools/testing/selftests/net/sctp_restart.sh

-- 
2.53.0

