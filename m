Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796235203;
	b=I5bJd62Xi3THzFpIAsQpLGq/edOp4Bm2H5bgi2gAYbWDMjRaPUYg6fPaxSdCWakzYBj7
	 XMzq4VdQQOzF53ke8OPXvp3NBh7JIJHRHXLPHvoDXnUIPYuu6aXnhciBtox7RYFyyP6LZ
	 oaZ8o8eORHfx7GClyQ9TPP2t+cQbI9n/VB+1bz6x1MxZBDx6yexvel1M1P5Fx9EH0tFra
	 /J7cGywCWli3Sjgv43UKApJPewEsdytLawazgxhnInktd5W3VxCapD1tGvt2KSZiWwrMK
	 3Wf+Ui3p5a9lqhBboNqYp7dQG8mgRNUnYBxPSrlP6UJq+2wM5PQ9wizI17I/ezOJZMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SdNnC8b+MTsE9XALRXJHoZf4GB2XvTY16Z6JHWKDvlg=;
	b=4NwBziaRj/xKbS6R5F5oqZzU2kgsswhk0Kb1hqLyf7432GOOL8tAkCwbTvwID2DNYK2I
	 hM6c9m+fxfe+YhL/ACZy2038OtKHO69NwipnkFr12iYvF4EeobunydjrZC6I3SMO9N/qC
	 cFyOXagbuKQltYr3aBdLeJ560fhspumWj8/yCU6qICIy5/cTVBcbO56MJtwRnGD5U3dmw
	 0Kn0zyeZKZcVscjvyTvMtgnT8TKyulhJQDZtkieQ17MKSQyxJgSGIJBpv2K1NhP1qLsuD
	 1qTqa/roW/GO9+YTcyYo/80b2RAuaFDRc6tUbhyalDG1J0cabh9AdScdM6KqwhGMNiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="hXl/fnK1";
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A643606A69B
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 18:13:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A643606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hXl/fnK1
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-5365f9a04c5so130701441cf.1
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 10:13:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796235202; x=1796840002; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SdNnC8b+MTsE9XALRXJHoZf4GB2XvTY16Z6JHWKDvlg=;
        b=hXl/fnK1ahaVPXXCElpxmn31FuDl2gSdUVVY9oYMuqSCxVZBPmtSI1uvCRA2xqTPJR
         fdyi036cusv8UVyKdivA6oQsJTQi0DGIAJhhDNNmV7OwWrSdAlaWy9H1YTcmhxnJXAFh
         fayl4oJPraw9kvAS54o+kEtDihP6mgOxcDi/8vTPDAjLFiPsYyctxAgH8jKOcx5sWGq6
         GTDznNleoUZuGX0hXL7+oAbqpn3jrUpn3Ez8xow8jkY+1eLwIt+I6d/5dvUgzcuUak7T
         PagXJk93J7zIHuDB02APyuurtl4UNKwYRjkpYz65/DuzVN106HRZ/MQVW1xPfN8HxJbt
         ZQvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235202; x=1796840002;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SdNnC8b+MTsE9XALRXJHoZf4GB2XvTY16Z6JHWKDvlg=;
        b=FpA/CfWAVf2pKfKmocnhd1Plrhgm76art83kcWKCzzP/qfmrDgPLPhcY1OtM9K5t9G
         9g/lUDXcxGdTCn81sR1Dxws+/2Wj57gVHx67npLkt9JmEHBguymw4djzjmIN8LE7f56W
         vzSMacbQ8OQ28HavW3usS+o4MiJgTQ5wuojI4JpOl+pnbAvCpLQ/6DE+3DQ0WW17r7rN
         ck+2tR+kFb6eU6gmXFmOwGVrLv13rkYvDQI/YUre1gvEqTRRlj6GrIn4uwhQBeBZkARA
         h+GZZ3nvR7KGJT+PAlAPi43AQRqdy2sc6SsigyjMQ9RKxyXKQNRGz6QfTrb6UJGSVDRD
         9EoA==
X-Forwarded-Encrypted: i=1; AL+hErEZ5cGW2srLxkirUB6t/zCkF+t/uzP/I8N0xGhxRjITrfdvuoiWlBfGFwNvA48V7rTxLw1KcoQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8SZNXqjjX/K6rpi3mVZOALEFE3RMWvp2fTKP67jXZcBZW+m0Id
	WR0F3ByjjbL/Kn7l0q75gR/KtQZN9YT2E+pPaPEe0u1kZZuiXwkdPJiy027P6HTSDr8=
X-Gm-Gg: AZFdTZf+B5bTf8+nI5eSErG3gkEw2RBvwNKf7DlRATFQhzAhnKaznsGQ5nRJ7pWStbu
	EsyBpDDAAtf5Vvq2Gx0y0S3/cxD4EUR/9XKyi9sPCbYCl3jyZ9ZupccQIN7uJQVX/p7NXJU4DOE
	kP8Uz3Y/H18Eyi52K385Np9vKF7phPNbOr+zrresLBo3XI8jtA7IoUGYnfXthtMmbxZT02Fl797
	ha0nrxN228R2DGXH52wvvyU0zw4vw4s0eYG6otKhBh9pkNg7UhnGe0Xsi+HBZIHMougcoq7LGoH
	od8zVq3aw04gnj4wKuxd0fCiPz5skErHwoBLudXVo1zOV6jAsBIJWP3iUqNgQZHRTfqhEARudks
	C1cbpWJJ3L2LijlrNfyd6SIA/ZApQPgC8Cz6Ct1SYLTx/YPj63Mu5hSDLN7NitnHed2DT4QI7pj
	7EgFxiw2Tv3aI4ycNwTP50EySdEzYq2+wGxWXDbtUFN8QJ80vFfnngwTNNcdueGNkZX2dH0EB+4
	s9eaZ6+NgL7GNXPTgkJun5jFiEwtPEgrL2j19PKAeBdljGoQyGiwjta+1/gH2RG2WLdgOV5/kE1
	4yc/sX9seJNUi/TlvxXctTAIfVSoQbW2k6GdM8HLL6kiBEiB+UE1PImGcTFRLkiM/ZMCwZknL18
	a
X-Received: by 2002:ac8:5d90:0:b0:55d:32ed:38bb with SMTP id d75a77b69052e-55d76a5af68mr789633601cf.42.1796235202457;
        Wed, 02 Dec 2026 10:13:22 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:9fd:9761:5b78:f32c])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55dc7a6700csm168145611cf.7.2026.12.02.10.13.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 10:13:22 -0800 (PST)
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
Subject: [PATCH net] rxrpc: Do not return client slots for service calls
Date: Wed,  2 Dec 2026 13:13:21 -0500
Message-ID: <20261202181321.74079-1-bugs@stellman-greene.com>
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

rxrpc_put_call_slot() calls up() on the client call limiter for every
released call, but only client calls take a slot, in
rxrpc_new_client_call(). Closing a socket on which a userspace service
has precharged calls with RXRPC_CHARGE_ACCEPT releases those service
calls and raises the limiter's count above 1000.

Skip the limiter release for service calls. Service calls no longer
change the limiter count.

Fixes: b7a7d6740803 ("rxrpc: Impose a maximum number of client calls")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on mainline 19cc08c1a6a6 in arm64 QEMU with KASAN, with
test-only logging of the limiter count: 1000 to 1003 before the fix,
1000 after.

Found with Quality Playbook
(https://github.com/andrewstellman/quality-playbook) running Claude
Opus 5.5; the fix was drafted with OpenAI GPT-6 (Codex).

A reproducer is available on request.

 net/rxrpc/call_object.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/rxrpc/call_object.c b/net/rxrpc/call_object.c
index 817ed9acb91e..11d4e37dbb21 100644
--- a/net/rxrpc/call_object.c
+++ b/net/rxrpc/call_object.c
@@ -281,6 +281,8 @@ static void rxrpc_put_call_slot(struct rxrpc_call *call)
 {
 	struct semaphore *limiter = &rxrpc_call_limiter;
 
+	if (test_bit(RXRPC_CALL_IS_SERVICE, &call->flags))
+		return;
 	if (test_bit(RXRPC_CALL_KERNEL, &call->flags))
 		limiter = &rxrpc_kernel_call_limiter;
 	up(limiter);
-- 
2.53.0

