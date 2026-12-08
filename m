Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.38.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712629;
	b=Umm0TSUkcVfaIBqcRLiJGN4Bm967/t/bmhhaNASriFP0+R7MHAmVCPeSYLtpjpMpO8de
	 BK3iLrIjhf6LSfa6ePg8Wg6l99CbT3Vn6EbzI49cCj0X2D/ReqqureWNVsmO9F2fBlK8C
	 2S5Gm0mcWG6c0MDc2vzJysKjfcMuN+Gk+49ZK6wgehpeWU0fgVygpcsnfxkbwbDld5n2X
	 Iby1FdTnSbVG6paTaUu8I9MYz719nVxCtZwN1q05bmZn6XzN03APH9W5ceIYs/HL0oZ5i
	 Wf4clUcWeHy7AgBAmYI9B40l/LkYh3pfpEO2DZWLyCChs15nGWR1/V9GTzqMglubXcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712629;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=gxODX1iIiWaLrq14bZFTuhpBBG1Xo9mMra+0o3wlj5Q=;
	b=HOXWc3snDZTDxBGuvLUNFDXsc3T1DjcijHqb9lVF+y1EGnr0rkZ32KQtihLivAesRk7t
	 C2ilCZDz3JIEvNzH3642PzRjLWG2MhOqgZIHfKumYrRYwO2mHmZ++vqjYEL3BramEIW8m
	 l1E6IVltGqwlsPY8QfalDXIZlATREIkHSIhra1JxAPxLLQUc1OjQVObkBtsM1tlIhjX/h
	 yCWXXB1acpk2aw1D578CRvG6AtCAAsygUWBrNx8YwThUZ74I5IJpcE63KSIZHJG2l8zp0
	 eREaxjZ7ZFm2t7wweEzz1Z3Y/QlePRwxdFxZOYitURqqb1zbSL6Yplvs1tsbfWWkV9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=simonwunderlich.de;
	spf=pass smtp.mailfrom=simonwunderlich.de;
	dkim=pass header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=2kBxwxVe;
	arc=none smtp.remote-ip=23.88.38.48
Received: from mail.simonwunderlich.de (mail.simonwunderlich.de [23.88.38.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 0F78D606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 06:50:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F78D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=simonwunderlich.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=simonwunderlich.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=2kBxwxVe
Received: from kero.packetmixer.de (p200300fa270D42809A8A1462DC104A4C.dip0.t-ipconnect.de [IPv6:2003:fa:270d:4280:9a8a:1462:dc10:4a4c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.simonwunderlich.de (Postfix) with UTF8SMTPSA id 8EFEFFA039;
	Tue, 08 Dec 2026 07:50:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=simonwunderlich.de;
	s=09092022; t=1796712619;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=gxODX1iIiWaLrq14bZFTuhpBBG1Xo9mMra+0o3wlj5Q=;
	b=2kBxwxVe1hFMb02BLOyvsSBNtVGgWYwg84MF9SG2+zOZ3GloTfHyDOQpoOFeHVBMR8K52v
	aRr65+TcthndYTLuuIzb9aJ5FZqn7b5pqD2SxwVyKIHJZIUTeVK83ZjqWEpxnwfF0bHcol
	mfORTt2SKQV/nYQFI0uNrTNSm47yWdChitMfmyFOVWhBGiFAR1p6LVz6tauKxTKGL8e60U
	Yx4+uyorG2wx7FaPXvhYGxDq+vvSOZGfuNDIyvjtey1X3SBjMA8Z76eR4xrZ5AOXUvA7S4
	Y9RQypUhOf0oUoGIKnaMaroHK2fW8PjMZiMmRFBvkeB59lKp75R2fTJrFoLwdw==
From: Simon Wunderlich <sw@simonwunderlich.de>
To: netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	b.a.t.m.a.n@lists.open-mesh.org,
	Simon Wunderlich <sw@simonwunderlich.de>
Subject: [PATCH net 0/1] pull request: batman-adv 2026-12-08
Date: Tue,  8 Dec 2026 07:50:16 +0100
Message-ID: <20261208065017.2848256-1-sw@simonwunderlich.de>
X-Mailer: git-send-email 2.47.3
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

Dear net maintainers,

here are is a small bugfix for batman-adv which we would like to have integrated into net.

Please pull or let me know of any problem!

Thank you,
      Simon

The following changes since commit a137095419b4be0b204a11af4f1cea872ea262e9:

  batman-adv: tt: limit local table to single TVLV response size (2026-10-30 10:11:27 +0100)

are available in the Git repository at:

  https://git.open-mesh.org/batadv.git tags/batadv-net-pullrequest-20261208

for you to fetch changes up to 29430956eb5720ab86a57cd1b6118eaa795bfdd5:

  batman-adv: clear skbuff timestamp on send (2026-11-02 21:07:02 +0100)

----------------------------------------------------------------
Here is a batman-adv bugfix:

 - clear skbuff timestamp on send, by Sven Eckelmann

----------------------------------------------------------------
Sven Eckelmann (1):
      batman-adv: clear skbuff timestamp on send

 net/batman-adv/send.c | 1 +
 1 file changed, 1 insertion(+)
