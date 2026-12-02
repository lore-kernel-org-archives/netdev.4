Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796235201;
	b=YMhcyr3dOZM/RzC+dCwxyujMjtl2ai9FEtuq6SELPSOgDrdw/HnUdcciCH2UClh95ZfY
	 38B7klKr5mQtV92GgYuRRvGwFxtMrUmGeARqhE79lynK/NNI5dy60NSbvJh4YPA+GPEL4
	 8MVbgafnc3Qokq7hxd08UJ0ve9LeO0KDszSImTqfplvk4Eefxq0rMUGxVcUMAy+9WfERN
	 fgbysdQZ3CtsvLJoKoEUEB/dM/fpfUQg0BKbY56fwDEN4jYkNxafeYULXIIKrLTLxMKRZ
	 tCY6WqalqTjbzM1u724wxxYPKtWXw6u/UgCVJlHeFMpVbEiFKCMa4xtpdAKMa3BBMfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Zh11rN7xYNsGazS99A+0v5++JghdwdvB6RRDp2NPvNY=;
	b=NJrCOoSWvo4s2YfM/MD6mSZHVed34H899rYX2UBCT0ot39dcolQUfC0qgX3Fa9hScm06
	 jjwxOHb9+szBUh1F6OrFF6enctTNoOtSqEtB+u268xuwA1qau6POjStStrZCE8O/KxTha
	 3gwtI0vF5/vg39cN8s0ZwlSE3fiuAEB19zwe+NNiqI/aohL9lCpdHzUBQ15PplgCywd9i
	 5PqKro1ZVD/CRZing/Nbc490WbmTFm7nkguFz2D8HNks9movFq4H2WjV7SaC1HI5kwjGl
	 +w6CbFOeGPMVi4eGC14yZ/hcmq28XY1qMzb2OLlhmmfnkgtk2LeXhasGkDIo/+BidJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="mH/kXZkc";
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03A86606A322
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 18:13:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03A86606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mH/kXZkc
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-949680e6d82so1379151385a.2
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 10:13:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796235200; x=1796840000; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zh11rN7xYNsGazS99A+0v5++JghdwdvB6RRDp2NPvNY=;
        b=mH/kXZkcoNrF2LcBI4pqCYsbUR/BwwgiG6kPRIimxKVe6KBk4BYRCKQVqt8Udh8hIp
         0evbMSMW/A0yemSvZhmV81frqab3vzcUqRJHOJ7kvO94oeYraLjENv/2uQoXh22Q5t1R
         XWuwtjMve3xztWeWHc0zfylelkUFG5w7Zb3MzxedgUknUPS9kDpaFBtArlJxqTM1C4jf
         GwcxKBvVbDi8GuM9Y/MiwQfQzBvlNkXc5+Mi5S5t5vXmfLx5nzaircWQhBLf8HnKuo8i
         iAWPJEXNqUJa8qI3zQWCCrcxxGrSPrh3GJmiNli4FOcnkL8carR39BfYJ9x5NwAT6aQl
         q8gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235200; x=1796840000;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zh11rN7xYNsGazS99A+0v5++JghdwdvB6RRDp2NPvNY=;
        b=NmEUiJdqJRsDW12XZrgYESD9SS78r38TD8HiP+mQYbQ4hzCV0uDg4q3xduWSHfhdoY
         UjToHfCvkyA3zAHxYrWefHf1+FvCSNLwqjagHdveiCOBYPuvcb+VIJZy1TOMLf5Vz6EH
         T/SX2i6v6IDXAOQkyS4/+I6+Id9pWEJmmjvLp0ZGufbMThXWsRUdLVeDjGCUx+TWCa0z
         sjDQWVp/wBqi6E02WLwCtvgklL7YbOgh1/Z7Ogw7018ZVbhZdS49k76/LEiJAAJUURcJ
         XS1BaBaS4Jq4axQ5lgBREi2o1x3aBmtqLebP7/h07XwDiWH44+dJnewrBh1dBWJqIuNW
         gnhg==
X-Forwarded-Encrypted: i=1; AL+hErEErHlYtIqdt31OfljY3QNgh34l791E7bDcKg8DJ9CWOXbhLFk8V4e3daHqlGnZIqi3uPHRDtc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9LmX/imL7ah5lS3i8+OgyQLIOU5Sbho58NerSnRQEhvBTDAX79
	llE2zZF9vaYBOKzzoBBGZ3jE7tKMRwJF3DSF8VsFqo8RHYHKY/N/QX7LS7bgBhfsjwE=
X-Gm-Gg: AZFdTZeoQUrvz3WHgwd4s81Lm0upvh1s7fbs38HcC2ASKbaknIgXx6gxUqWv/+paZA8
	Pq1AluexljwA69DgQ6zkd1uy16PiUEIz4ihGNmt3G2GZsbHxtzFqXbGJ3ZQv3jJgQp5qcSO1AHf
	RHOih/BNGZWCX2ty6LUEYTbfzUi1OIdAeU96/l6Yf+9RoJ18xOeTBhLK+WhVPOKoyig3Ww3zKOR
	udbZcFA/8gRSNXw5oRSeJmORvcBnn4inn8+d5jU18GgMOv+QFxkpVoe5pPSws1hzh6Osb/OO5KJ
	1Q03wWzTFSLnr5aqNMdp9Vebdav0M1n+ZPVurzIsra1CHvXzgUDezOB/m5zSsk0pKbR+cIq8Nz7
	FigsN8kPMuq0pjPD5ZX0Z64DzRQe/+5cPjZU0e1bjQVaAEki1gcyvbxQ7EhFZbcBBIXjmTjsKbI
	ZQ7AtV1+ClRyRi5hc67ASB7pMNlrmn3bfZla3bbD/SHBts3UoZgt+o+P6Y+DlEs/iTj7BW0stSo
	HoieAFNelhuyKdVX/pI7Y6N+hzqOKyJRP664VkbZvb0u1CDRlx4RY6exTnhD2q2OK+TG47DxKAO
	npNNaj8uwTei08MIxssuIQS4njtbX1TLyn72XUkNbPRyBTvL/K/6elRTDyWlh/ocO6xY2z73kSC
	x
X-Received: by 2002:a05:620a:46a9:b0:949:730b:53e9 with SMTP id af79cd13be357-949ba98d292mr7465304685a.31.1796235199981;
        Wed, 02 Dec 2026 10:13:19 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:9fd:9761:5b78:f32c])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb40efc4sm3143577185a.36.2026.12.02.10.13.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 10:13:19 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: David Howells <dhowells@redhat.com>,
	Marc Dionne <marc.dionne@auristor.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	linux-afs@lists.infradead.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] rxrpc: Fix max_data reduction on an oversized ICMPv6 PTB
Date: Wed,  2 Dec 2026 13:13:19 -0500
Message-ID: <20261202181319.74045-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

From: Andrew Stellman <astellman@stellman-greene.com>

rxrpc_adjust_mtu() computes max_t(int, mtu - peer->hdrsize, 500) on
unsigned values, so a difference of 2^31 or more turns negative and is
floored to 500. An ICMPv6 Packet Too Big with MTU 0xfffffff0 cut a
peer's max_data from 1440 to 500. Compare the payload size as unsigned
and keep the 500 floor for MTUs at or below the header size. Oversized
PTBs no longer reduce max_data.

Fixes: eeaedc5449d9 ("rxrpc: Implement path-MTU probing using padded PING ACKs (RFC8899)")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on mainline 693c2e04e3f1 in arm64 QEMU with KASAN: an ICMPv6 PTB
with MTU 0xfffffff0 cut max_data from 1440 to 500 before the patch and
left it at 1440 after.

Found with Quality Playbook
(https://github.com/andrewstellman/quality-playbook) running Claude
Opus 5.5; the fix was drafted with OpenAI GPT-6 (Codex).

A reproducer is available on request.

 net/rxrpc/peer_event.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/rxrpc/peer_event.c b/net/rxrpc/peer_event.c
index 9d02448ac062..5e9cd4adc478 100644
--- a/net/rxrpc/peer_event.c
+++ b/net/rxrpc/peer_event.c
@@ -122,7 +122,10 @@ static void rxrpc_adjust_mtu(struct rxrpc_peer *peer, unsigned int mtu)
 		}
 	}
 
-	max_data = max_t(int, mtu - peer->hdrsize, 500);
+	if (mtu <= peer->hdrsize)
+		max_data = 500;
+	else
+		max_data = max(mtu - peer->hdrsize, 500U);
 	if (max_data < peer->max_data) {
 		if (peer->pmtud_good > max_data)
 			peer->pmtud_good = max_data;
-- 
2.53.0

