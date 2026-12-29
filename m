Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798509112;
	b=ILXIaMDSiw+7K7wA9Lv4LZbe7g7LEVfJyG3/yty7DiPjUWe3Et9F6Ezt8Zlr6bcIkgLw
	 90AXGvIuVJa+Gb1EeMkiiNNJp6qP/K6oHx9YMP/duQOrL761xa9VEQtR1XMuap1ZnpV1p
	 WZNLmJ69q3LEctFSMEShJNZlUXh8FfOqA/bvupomwvmhg7gYpdnDyZ+Q6GBCI5EiKiMZN
	 hnDzACs6L3HAYvqmlPYHhxXmOFWOfkOB7ulKGbpVE+CoR+4Ciyn6Ol8YoKTMbem64A4vz
	 rXGEZnk8lqNLgVWDWcJB8WFwW2H0PgF+dQdMu2OLraCbxpYBkMkuCwSibNuvF1K9UtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YSTMHlZAsJ/3x05J8qEmIMw6pDm2fcU5m7bjffstWrQ=;
	b=ro0B6eRhAv8GyTbgkQcRI5gFYu8s8PTxLBMP6kOQqFxPIcFEUThrKTEBVC2rqGM70kCh
	 lImnmOhCobuGxALcYwAD8gnGvd7+ZMS9NG/ENEK1/3y5mBlMjkYc+qM0KvTqj5BDoiGLU
	 FoTccyczMz9oTGPQWqtFdF6tZH7dcecuxQRAtjlB30kn5g2Vv+TcxlTFezP+xDCCQAR7y
	 vK8w+1nvAFS5LPXqVtp/WYLQdQoLNnWvwXfcK9ld02bMs8V5BcklTE5sug788/BPe6sSW
	 /bqE4lDdDuYKPuJbEc1rx6bHYtyU9gfvEdV/GmM9h3cVzAZxD2+cpA4zY7BuodWKpyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BAXV2iHi;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59A41606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 01:51:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59A41606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BAXV2iHi
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso3190500b3a.1
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 17:51:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798509112; x=1799113912; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YSTMHlZAsJ/3x05J8qEmIMw6pDm2fcU5m7bjffstWrQ=;
        b=BAXV2iHiedAzFB9XQ69SsZ8XsGsh/1ZlecLZPYUhOtiuspkpThJaPaxHTHAWaZrC8K
         x8Nf5SxlQqGfEuO7TUz1LICGs480bRpC+hoxczCVSOarIYlqH+jzxMSfu0jP6ocLeK2o
         OyDZrH78QhwWW/2bJcIWcrEM7L/Pd9udp6N9dLehx+K18rzhnUGZM39rkskO+XwRjBIL
         moukVWmOA4BbhGnhcKVlUl9NO0ulcbRTTBm5fphlfLS4ZkStwuXJSr8cJ3KXdExqgg4e
         RTMtHWbwssVpYiFTSS6yyIdZpyTc+B1NJbLRgG2zYVzI0Q6bBdIgjY7k4aBull9rbBa4
         CUoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798509112; x=1799113912;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YSTMHlZAsJ/3x05J8qEmIMw6pDm2fcU5m7bjffstWrQ=;
        b=upI9DJoAJM8RgrJ1P4p5MLRI8GSIcUrPqGEuBUN+3y6YVftFfv/MV61fuoSHAgePPT
         CGzxcIbIXbmiELri6GR7hQ/wJ2nrUQi+1Icf2wfdV2Jxqn7ukizjZ2lBn/CERZyX6l3a
         q5otHqZQPDKgZMZSTrps15PwvOJZ2lyICyexlM2ZCueYAOSKvPAAioFi9QTJJlL/IH0o
         n+8S9tGTG2nlsThx7fSG5BDapL11MrzjHl1+/xBqiSjDfPO2/Ec8IixhecIA7IUZTUpI
         EwiL7q/yq4zVOBA3WdPPV/mJaQY27TUaNmVb9oQXHOV0iDwh0XqSyOxFxYLCSXihRt/n
         P4zg==
X-Forwarded-Encrypted: i=1; AL+hErFg2MJzKJ2EjVM0yhS/6yKxj2BsY8vYP5m0mmShiSdA4nGQFwjPaYYMqri/zpNAoVPMROHr6xM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHaqdqc9BTMyCPy7wrbCIM3d+hY6WBNx7ss6T0AwntRoSKlgjeB
	5unQGVmoFILUAoxWSnxx7+YFGc7w4qebPfQWTtf+yEnPgPFMOwznZ26c
X-Gm-Gg: AZFdTZeLTAUi2AvLEHrW+jfQMidGp70daaaUYBb24rKESqE9l/KQttWlo9Fg29gq7eT
	Lkpxt3jQn6gM0eCLoKRGx+6egl3/jPuqKdGBi98I/u325Bn66LckV6/oOPdigSv2EYbpt3Rww39
	+5M0i2WQYjrz1SgqdChtRB/6xuT1P6YIb2DCt0gcXwuVzWVhyuguSqCZnxWpMOv54T+JdX//0H8
	vEl/0pPHf3a/LtsRUctvXAB7o7BQkdPavI21ONWBtXr6NyvXivv7LhPO5uFIL5E+5djpAhpE7cb
	aOazJU+ldq6TP++eeyqWQ1L/Tsna3SNYgbSIPP/sPAF3mDU7jrhiUF2O50t9EX0e3Kqyb3fLOu2
	sHDovL1XQc9ZuCXXTJAk11u1wyk4HbCnQxcygRt86/exf8DQM/h9BeB90bF9d9Nqg7hwPT2ciBW
	s7gFH+odVeJJIMUrREFOZYL4wn8h1qnwnyjEn5F/ECg5c06PkaubIDDSfDB53eDY7izkaFB4aAD
	TSA53fzmthNSPlURm7DTWThwFK1JJQmmYqDzQWbyxorrorGNVHv6mdGpGrYIVDhqnZlnKKfIvxR
	jmTo/eILVCw8LAXIpv+1czP88cFNKfC/CQ8UYBS/I+AUClP4T7bJtdLrT1HTh1RUWg==
X-Received: by 2002:a17:90a:dfc4:b0:39e:6c68:fd91 with SMTP id 98e67ed59e1d1-3bbbb7d49femr10225883a91.38.1798509111722;
        Mon, 28 Dec 2026 17:51:51 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4ed87bsm30327164a91.2.2026.12.28.17.51.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:51:51 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Eric Dumazet <edumazet@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Florian Westphal <fw@strlen.de>,
	Magnus Karlsson <magnus.karlsson@intel.com>,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>
Subject: [PATCH net 0/2] net: fix use-after-free of sockets with IP fragments
Date: Tue, 29 Dec 2026 10:51:43 +0900
Message-ID: <20261229015145.221-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

Both patches fix a use-after-free of a socket. An unprivileged user can trigger
them in a user and network namespace. The first bug also reaches the host from
a container that only has CAP_NET_RAW, if the host sends the packets of the
container through the ct action of openvswitch.

The IP fragment code assumes that skb->truesize is charged to skb->sk, or
that the destructor of the skb does not matter. This is not true for skbs
from AF_XDP, which have their own destructor, and for skbs that went through
netem, which only hold a reference to the socket.

The reproducers are not posted here, I send them to the maintainers
separately.

The bugs were found, and the fixes were written, with the help of an AI
assistant (Claude).

Minjun Choi (2):
  inet: frags: fix use-after-free of sockets in reassembly
  ip: fix use-after-free of sockets when fragmenting a frag_list

 net/ipv4/inet_fragment.c | 15 +++++++++++++++
 net/ipv4/ip_output.c     |  4 ++++
 net/ipv6/ip6_output.c    |  4 ++++
 3 files changed, 23 insertions(+)

-- 
2.43.0

