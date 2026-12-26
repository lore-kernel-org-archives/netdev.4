Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798281198;
	b=DM+l2og0//1OGMWO55YqGbBgN5OzZrbLzqiHb3XxYdvMn7oB6fnVy7PWOmXebNqdBNqu
	 6LgDysJMPv2Upw5bGmrSBKGzx3ca6yc/liXW1RyNfZXxzHM1a8xQF33PImDeKx5I+OIBk
	 g8Kx3X4LvOWOy5nnC9n502/0G5V1Frr/Bm1llSSUJsR0mP/24bccg/F0CE22Qq06zSVTP
	 3VvdRh1fUt6v9p6a7Lb9gt13puGu/PhD9cOIrZqa+f8zKbsDUocUaPpjpwdTmlgr/d0Mg
	 t/QjdkagVSkdS4YXcLY0UrjCFE0Ex45dKPDpGLh2PQ1tylNnfCimHmO6+DImg2fpdDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798281198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zOZaKJNtzpAKRcvH30im9o5kpRZTsfm1tUzWzQDnB2k=;
	b=zhZJPgWjSPBwRRTwGAi1+gl27lOh/AIwgaNd6TrcesYY2aRsTi5Y5iyNnsAtIbKdOgkt
	 VYKYWSXYyHy4lxX46r7z6oUjj3NWo+amsXzPRcYnFf4TL4LuDSzxrzrsGiliMJHqcIT/5
	 h/53D3GvtqMgSZ8l83bwDEj+VOFK589okEGlJJ7qthpMQmXWitppPCmlXyCIQzJtjjNuN
	 aCTfP3pSEbuf9gA24oGwQC/6mqyl2E9BcYeSK5Az7caz43oIvZcyeOQjzDllrffTqlid1
	 YFuqey+RyBVsppog6Cr2OHj2d3zHVpLH3Vmt2NBK7TBysRoWZDUc0nAj13tHjxBizOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZUbWjhNu;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BF26606A31F
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 10:33:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BF26606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZUbWjhNu
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38d1f92f073so1384780eec.1
        for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 02:33:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798281197; x=1798885997; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zOZaKJNtzpAKRcvH30im9o5kpRZTsfm1tUzWzQDnB2k=;
        b=ZUbWjhNuK/eUPNVmPjuJE2eut6ejMOo0hGoc1DpmfjMWtmGr3tmcmq4Yr0vrDcBqDQ
         v9nr0blTknWebQPLkm0bop/S/lXVIEKGgdNuS19HpPMKr1ptuM4F79CFqDJIo4cVQGsx
         SlJIX2k68JjC0CeUi/faI5CVjRpJuKZ7VhwZq6ZhNbAg1Jum7IajBXPwCJyZu/8x5L1H
         Nqa4uBlNnNxPPbWjpJS9VzNRnBNajXXXHj6LdGuexEeTJmwqy9pHz+udztiSxBVTp1zr
         vl70MP9CGIHkfrRYD5JoIw6zpX1VGXx56Y+Y/kqQusdUnCCZs4WQ1hoBacTb/T9ax2st
         2+Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798281197; x=1798885997;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zOZaKJNtzpAKRcvH30im9o5kpRZTsfm1tUzWzQDnB2k=;
        b=RYidx3+AnKyIYtGViCm//yjgZI2QDYWLuvFpTb7DUgijK79YKeBc1E0sOj92pdzI57
         GdZ7gFc9nzasROXuGZpS+tOryodeILOnjy/YSfFWpgZ1des9RizuQiOsUuHQMWakwGJG
         jveIhn+pFEtUovUfIbkgFq3Umabh8wrtuuIluXPH6o4hSEyKM2P+XeOezBBgL9Qpr2tR
         k83hSTwPGVLxmstf+muMx1RtNuuUFo0cwkbKjaEosRNB7ESqzWUWE8O/guiuOoWGnn6T
         YpgWJB00OKk2O9AqphDd4Hlp1IFFztLqhS+6NWPZqvAmR5GfQtEB+4db0qcAtsclMkd0
         U/Tw==
X-Forwarded-Encrypted: i=1; AL+hErHQ00gdH1IfYZi1IXIA93N+vjylVHHAtVmpbvOh2ntUXWBRrMDjz0T17WSlrE+6Y26TGbsb5vo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCBQXU9OwB6ulmmXr5hfj9eMNS4UaEakqTnuOZ20vge+ZP5w/2
	GrtNC6eoILEtblqeaVtvj3UGgzP9/7ZOdqOWlsA37pruWjlimDPEV1DM
X-Gm-Gg: AZFdTZcDzvYq3zoxHbb2AnXD439A9zw2/UwejuebyjVD1h4KBc2icqkC0eBba2+8H22
	G3UwrGh4Qo7HihOQZpAG/ssH9qpv6Mklx9ZhLql0REvatZDdYtkFHveIljrwX6uvaLTv0J8OMqE
	GkwxFIrv3eU7YmDVP720LpekwhOxP1ODW8fwGCPWPBWii9SokrH6urruwy4qrabu3nLVSp6eoar
	ubD0q6Ec2fRAIkbPUUaUIx80wnq2V+C4PiYdVby/8MRnb6Y4zEegQd0aONJF7GTEgggphLm7qqj
	/YmXrzQYx9iVgX7vtxOhBfUZ0QsPSQ0f7EUfBSmnuP780a3EWKD8eeXSd2dmiGIHuCYHlFISieE
	pwFF4ybQ5fSJDuYDOTDcZyJJs9//aY2HaDu4z26U9qioXDM177KBeaEyPR5e3qG84ZVzAHOW98j
	3Yvx6VKt9aZcPDmZ3BdJ5yDYIjlzmcsxNggOrVakDjHQvH2PHFAuzjWlh2HjhwENsapEQIu+Q+A
	XuCPnDUIkR0IIAlTucvoiA7U9Nrdr+AxTlSexGq6uXBoYsCZ/iI3CQyqZfP0BgcCHEEmxC0KOvn
	qT60iea44kIWVc2mq9I46VuuRvojD1jaPJEZOLOR6UqHX2aZmackJZAzVCi6sjKolELUjed8DYa
	UdLm8LQNsuTW/kyFUFoG1tPM=
X-Received: by 2002:a05:7300:f409:b0:38b:7ca7:3a33 with SMTP id 5a478bee46e88-38b7ca7480emr14047833eec.14.1798281196602;
        Sat, 26 Dec 2026 02:33:16 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm16635255eec.9.2026.12.26.02.33.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 02:33:16 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: David Howells <dhowells@redhat.com>,
	Marc Dionne <marc.dionne@auristor.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>
Cc: linux-afs@lists.infradead.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	co+c09f7e87f6209a56@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net RESEND] rxrpc: rxgk: Initialize challenge control message
Date: Sat, 26 Dec 2026 02:23:05 -0800
Message-ID: <20261226102304.261699-2-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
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

rxgk_challenge_to_recvmsg() copies the complete rxgk_challenge structure
into an RXRPC_CHALLENGED control message.  The pad member of the embedded
rxrpc_challenge is not assigned, so the copy can disclose one byte of
kernel stack memory to userspace.

Initialize the whole structure before filling its meaningful fields so
that the reserved byte is always zero.

Cc: stable@vger.kernel.org
Fixes: 9d1d2b59341f ("rxrpc: rxgk: Implement the yfs-rxgk security class (GSSAPI)")
Reported-by: <co+c09f7e87f6209a56@bugs.sh>
Assisted-by: LLM
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
---
Resending rebased onto latest net/main with Simon's Reviewed-by collected
(no code changes). Originally posted in Sep 2026 and currently sitting in
awaiting-upstream:
https://lore.kernel.org/r/20260918145705.1511737-3-bestswngs@gmail.com

 net/rxrpc/rxgk.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/rxrpc/rxgk.c b/net/rxrpc/rxgk.c
index 77a67ace1d24..799772b0d847 100644
--- a/net/rxrpc/rxgk.c
+++ b/net/rxrpc/rxgk.c
@@ -756,7 +756,7 @@ static int rxgk_challenge_to_recvmsg(struct rxrpc_connection *conn,
 				     struct sk_buff *challenge,
 				     struct msghdr *msg)
 {
-	struct rxgk_challenge chall;
+	struct rxgk_challenge chall = {};
 
 	chall.base.service_id		= conn->service_id;
 	chall.base.security_index	= conn->security_ix;

base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3
-- 
2.56.1

