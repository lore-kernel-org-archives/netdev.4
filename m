Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796334632;
	b=sHXrOYCNWFI/LjKOjfdwBvdjZWA8sUK9mIHWOPwH4ma3Y+ayKOONrf75sHZ2+769GTg3
	 ga3zHoBGtlLcuRG8BuqDRo6YLXWLQ7527IVUdpK+R4gtJD8xsp5onoZByjBUt7EgzKJno
	 06VVe26yPTSr7FG9CEhnoJ3rUFe+7AxNkk6tM3CXTRM1bcf1sJfwvrTNGVSjOaLZowckw
	 pTIC3blZLtcwv00frxErDRegyXAjZ2NIoduTQh2C/h4DNl7wbZzudnyj0Pj0Zd/Cw4Cd2
	 ckMeETbr+RKti1ISFTTeoSIiGDsW1smaehMNZ6GGXb1dnaxyKPwJzo27tsFud+ygc7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796334632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xg0Uem4hJv6VNvBi/bHCtvmtl0S7+/GzLGSNEc7ilX0=;
	b=pEk1JKvVE55Mg/lU6dFMRrItYTWGVeluBvSfNf3lbfZXtpru5FgAvb21OZhRv9uU7NOl
	 cundUQg+o/jJTwFWG1cgdzHEA2OPx343enbhdQ1ecbX60RwEEuchuICJPXVOUInaJUJs9
	 nRgWKF1z0OwLsSqLquaO1RdAb6dOMhsAGlIAXaNNlypZJtPLSNaDh43r/EuzKQFJP0PAk
	 G6jcHn2bIHgKg6ry7RREOER3Lsp/LoS4YMOUTQ3ZmuH6eFqm/QLbjSKSErZnYZHVkojRy
	 TEbltyOeBbjrv07XFT0BEtYla1T2AI6oMpNBG8ptcr1BSzg/U8vv0SNvfDsWegcB33g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ZHr5xTiP;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD221606A337
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 21:50:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD221606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ZHr5xTiP
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94961bfe1a0so15773285a.3
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 13:50:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796334631; x=1796939431; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xg0Uem4hJv6VNvBi/bHCtvmtl0S7+/GzLGSNEc7ilX0=;
        b=ZHr5xTiPnceYC5PtaTh7hkqIIeu8DtRT4k8rwvfDg1Ic5+eoLSPqkCOoIfT9EWdtD9
         ihPW8VZs2RBQK0bYBk++WESM7Suw14shQ/fN7yEBK/PIa+U0umkwO7Inqao3v50+Kg8Q
         hDsxTAo1TBWM88Usn2M/JqcKIo6+dOMTJgqjpEO1sIOvzkprBbqP1RCwCeiQbf5l7ykk
         cAgzGZDBayLL6N68Ki75SfRsXUVD35dqabR64ZRrrUDhKOcQW4DFlDal1WnuK9rB0BuQ
         Rqsn947+94/AIOJXAm2qgh/wNvV8Pr4zUU2qdSWZypItnzNli5p5sk+WiXaZIuT7Jlo5
         INmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796334631; x=1796939431;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xg0Uem4hJv6VNvBi/bHCtvmtl0S7+/GzLGSNEc7ilX0=;
        b=P2xTK1pP0jf+5SRIUUW1g/2J/YGryF22mkbafqpcIZjfCzwiP4IBo6yv0X7LtQdIsS
         o6sqOH8yAJhObNfYudC2LN4xpieLVeYyBYQx4sN3cDXk1P+v+kAv6JDa1rVQwUc6PFwl
         U5kpBe+mALqpLl+6hasUXHKBUw/Nb9TV6bjXXZGwyTNeDfe1mEMGE3tJ3kJfYnKRMpeD
         BE3/pf2H15B77T9qw1WeUjXRI7phDXs+qwaLn40A0wZBnuWVFWAtZcG2Wf92XyzgKcwN
         89tMd8VYflVkycKhHB38TFCoP2Feldv6Petm4OuCbL75spRRSzO5c5IPETVYUMNYu+Nx
         Hcag==
X-Forwarded-Encrypted: i=1; AL+hErHMEW+82DJfHrWtH4QB9jX0oKQJHC5fWG8bG32Axsxv9hiWwNTu1E42z/Ymtvz2sBBLP25UMO0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+bXV90/zNYzU8wR1MHYTYTrWT/1uVJ29eo1QXldEj+aeDSgj0P
	Ozz4mJ4s8sWcv3uynxl+DJLouJbuY7vcQDJTb2KEGljSCgL5baMHP97gM8Wb6ewQde0=
X-Gm-Gg: AZFdTZdW3/xNY5VLpFzb/N/aAA/9+7s4rES40gprbS4AgsjXtxyFgsicDF6g2Zcdd6K
	GnthYxWrwua6xIrhQt6dn1n/drONfbkwPRvoAQHioR4/QM4KdAHWi7m9GcLTMxpVJoKxq8OvyYH
	3K096Z5qxEJv/RZ0bIisx+TA8Cjh+hSKS8fXO3bApPc3DuWe4sZ/r+TYxws3X5Qnw/maKxNrvpc
	xEnjg/+i4tIuEg3g+tUyv0NchTjpBQ1EINsobjmjBZkfeePmaTp65fNaHOwAjvH5ZObAndgaOOE
	UokaR/5UaYPTx3g9KW5JfA9kKYRPx0EJKwp4As5KP7V+cJXxeL5o0VxIIExZgF4/W05TcX42BS1
	d/TtGHT3mUaxueZn2SpjKEyictvbKfZRerTXIqdzgq3WUTF6HNWTnuewqvRn0jsahvWzrNP8RbS
	rfupBF5vOpqr2F73VGp+ubU95fRamvyjstMoxDb01dSKFpyXLgdP/ymkaA7dkLudaOcMKUUgiGo
	3RXyrNzsGwhFqzk0JUVaCq58VHk1BpOSmLWy1aC5BxAb+CefIBXNOmV+YoqezNJ/BuaaGWsXD3q
	DmbSmuWbL/0NirSqYmFyw2MTDaWZ8hSqNmGiEZMd9+BdK50Seu1HvZYfbEmjsgBSzlk7KHOgdmy
	irK0=
X-Received: by 2002:a05:620a:440c:b0:948:e2fb:c00a with SMTP id af79cd13be357-94a82792788mr3527585a.28.1796334630563;
        Thu, 03 Dec 2026 13:50:30 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:c810:be07:df67:ac94])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05b5644sm4909236d6.42.2026.12.03.13.50.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 13:50:30 -0800 (PST)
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
Subject: [PATCH net v2] rxrpc: Fix max_data reduction on an oversized ICMPv6 PTB
Date: Thu,  3 Dec 2026 16:50:29 -0500
Message-ID: <20261203215029.26096-1-bugs@stellman-greene.com>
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

rxrpc_adjust_mtu() computes max_data with max_t(int, mtu - peer->hdrsize,
500), so an oversized MTU in an ICMPv6 PTB makes mtu - peer->hdrsize
negative and reduces max_data to 500. Comparing as unsigned exposes a
second wrap: when the ICMP gives no MTU and if_mtu is below 100,
mtu -= 100 wraps and the 500-byte floor is skipped. Compare as unsigned
and check the estimate before subtracting 100.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), this changelog with
OpenAI GPT-6 (Codex) and Claude Opus 5.5, and both were reviewed by me.

Fixes: eeaedc5449d9 ("rxrpc: Implement path-MTU probing using padded PING ACKs (RFC8899)")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v1: https://lore.kernel.org/netdev/20261202181319.74045-1-bugs@stellman-greene.com/
v2: Also guard the MTU estimate when the ICMP gives no MTU, as
Sashiko's review of v1 pointed out.

Tested on net 90ae4042bd9f in arm64 QEMU with KASAN: an oversized PTB
changed max_data from 1440 to 500 on base and left it at 1440 on v2;
with a test-only if_mtu=80 hook, a zero-MTU PTB left it at 1440 on v1
and reduced it to 500 on v2.
A reproducer is available on request.

 net/rxrpc/peer_event.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/net/rxrpc/peer_event.c b/net/rxrpc/peer_event.c
index 9d02448ac062..3b1ee4f6aa5a 100644
--- a/net/rxrpc/peer_event.c
+++ b/net/rxrpc/peer_event.c
@@ -116,13 +116,17 @@ static void rxrpc_adjust_mtu(struct rxrpc_peer *peer, unsigned int mtu)
 			if (mtu < 1500)
 				mtu = 1500;
 		} else {
-			mtu -= 100;
-			if (mtu < peer->hdrsize)
+			if (mtu < peer->hdrsize + 100)
 				mtu = peer->hdrsize + 4;
+			else
+				mtu -= 100;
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

