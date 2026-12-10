Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796887834;
	b=X4UJUIsHr7s61EEJXlz9DC+SpSdfGL9g2+JZfofaJ4xVCCJUebHFTG0435K9ZkH3p0LQ
	 c/OXm//8VWqRiVQgxDsFglPIaXn/5X4pbfx5Yq9XxmzU2aXDjb5KNpEcNARa0XCm4rgaX
	 PUOSQlBIS0IxmuIw9mWdeCF/u0yxTHq1160TY+j7V9Hr11efGA3SQJzdnOItfyVOLj1D8
	 /WoL4Pwbhcrg/yiIQylG1b7yXDFrtHT6MyJvZhvqn0hJ6gnWjO7U8xB+M2ERw1nnKReGh
	 A5HnIpt6GxzpGl97bZpxEfKxha7VVfiib4vbKRnwtW7FV28+bMzBM+ctJOWAZ45E8dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887834;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LuCfDCdHE1SfEY2G9DpMDZ8itPFDiEWOmDMOvPxB7GE=;
	b=dyeUmb1E9mcszTro0Xfm564fh4xV2ycBqtujbZG05J8x3qdPBaCmN0yKy//+vc44q0lf
	 lEbaDhgq2EA8/gcTTrQ5RTgADELIohRN10EHaxROSWg3uAe/ylQ4+whbx6KYSqycriC5T
	 2g0a14LAR4oAOA9FZYIOpKuFr11Dd1XSRpTSDixQ5C5XDLHNiHIiOEDHG5UCCTfOcKuMN
	 WQU5lVOSDHT9vH+8tq8L557ZMlrAz1sq1MGIrxLqZsLXucLmcAiSEVyFsJC8TPwkZ2GYF
	 6L1Boim6KS+4unS2p9qB1QsMbjae+uucrQjEO7VCB4xHe/dcVFA6n47uyvwkGPmFOqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kB3kIPTs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AABBB606A329
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 07:30:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kB3kIPTs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90A751F0092B;
	Thu, 10 Dec 2026 07:30:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796887834;
	bh=LuCfDCdHE1SfEY2G9DpMDZ8itPFDiEWOmDMOvPxB7GE=;
	h=From:To:Cc:Subject:Date;
	b=kB3kIPTsFdjKcih2QPtMSBY6aMEX8kzeOKYzdSRcWiQVF+qOIgH+a1FBZJ0vNCqMl
	 9VT968XhDYEFnmG9ZrEQAsqgL23jLh1F4/Y2ZxvIEUxd2NvnXs6NfcQ9RmHRencevl
	 gwEXhr77x0VMyaL3Y7pgPwwz6fPZI/niONf61wKPfGAKoul2KRus95ZcG+Os9NCWaL
	 J4GxnzjLZHou9iRI+7IkCKqDhZrNRoBhsw4AcnEzoqo93CboR5slngTRr63kFWqllv
	 60i1E1Dc0fhPKx5CRbzRowVrOOpbGo7v4O8Y6nXaJr5Pf9dN/ZVXQP3kOGdTVgEv8y
	 AJnjER5up/PAQ==
From: Mika Westerberg <westeri@kernel.org>
To: netdev@vger.kernel.org
Cc: Yehezkel Bernat <YehezkelShB@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Sanath S <Sanath.S@amd.com>,
	Basavaraj.Natikar@amd.com,
	Mika Westerberg <westeri@kernel.org>
Subject: [PATCH v4 0/4] net: thunderbolt: Various fixes
Date: Thu, 10 Dec 2026 09:30:25 +0200
Message-ID: <20261210073029.202930-1-westeri@kernel.org>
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

Hi all,

This series fixes various issues. Tree of them was pointed out by
Sashiko during code review, one was found during development of those
fixes.

The previous versions of the series can be found:

  v3: https://lore.kernel.org/netdev/20261130113657.3440005-1-mika.westerberg@linux.intel.com/
  v2: https://lore.kernel.org/netdev/20261116142613.876208-1-mika.westerberg@linux.intel.com/
  v1: https://lore.kernel.org/netdev/20261103125621.1111198-1-mika.westerberg@linux.intel.com/

Changes from v3:

  - Now the login requests are only accepted when the works are enabled.
  - Added the local_bh_disable()/enable() over napi_schedule().

Changes from v2:

  - Release partially completed skb also on the error path.
  - New patch fixing race condition between tbnet_tear_down() and
    tbnet_connected_work().

Changes from v1:

  - Prevent unintended refilling the Rx ring if poll triggers during
    tear down.
  - Keep polling if we fail to allocate new Rx descriptors to avoid
    permanent stop.
  - New patch that releases partially completed skb.

Mika Westerberg (Intel) (4):
  net: thunderbolt: Fix race condition when the link is torn down
  net: thunderbolt: Stop queueing Rx buffers if allocation fails
  net: thunderbolt: Prevent Tx descriptor leak in tbnet_start_xmit()
  net: thunderbolt: Free partially completed skb when the link is torn down

 drivers/net/thunderbolt/main.c | 148 ++++++++++++++++++++++++---------
 1 file changed, 107 insertions(+), 41 deletions(-)

-- 
2.53.0

