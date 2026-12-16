Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.96.220.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409313;
	b=GKwhrko/JWWG0ziCBrH9xEDAwYCVUHzPxBIZorstrM243my0h2ZjCuOX2xM0YFLiWa1W
	 K+pZ/ImCcUuGrv5UXKf/bM4AtLA9Or0RT/nThjqivhPwcO79JHLKfoVL5OZ0YN8zzTvlM
	 0Jm7tmqtEA6DtDFIC5ALzBKU6yTeg0WsSBXxMUG/Y2ExAwPUv3jcGxJRpqg3clToPkfcM
	 vwji0kfJQ9GaUG1FFPKruZHLuzfhWynIHLpKskbXIDMZkQN26k73LbwMPVuziqi89fwbu
	 Y4OMNZOxct33N+f6x2qoLCBhi/ea5GRZtYGkVwjfgiGrDIx4pj3AYoPqPEYsOwddJAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409313;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy;
	bh=dHWDFEC4AYAsEeovqhd6pWXtVRlyxEWrb5R+YKVRevs=;
	b=YN0UhHhySj1lTAemQDn1bcaa3b80LIWjQwBv37uyEi28Xih2qQGmJp2NeyzVA4Uv8Adu
	 oDyR0vIf/dI7LrxoIqy6YpQqK9dD+rv206uIdWz/QT8nIts4hrwn2HovwVWpo9gE8swsQ
	 gDFnFkv5+ShB3qRHxNjTsZyMS/P4lXO2XuNIX1IUOp3qz08TEx2lb7zGwGGpCvdl+O4W1
	 R5QUKvWXzQmCeIImb/9ehc5aBEzn64Ujwn+rIl7klq5r47LWoDt1zwLl9f17uxNQ8maco
	 HKI5pnEXGNUPWx3wm9go5xsOaC4qhBgTVtpQMZblXcxYH+WjEkIVbtJoN64Ctq3G0bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=secunet.com;
	spf=pass smtp.mailfrom=secunet.com;
	dkim=pass header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=qOUl4j0A;
	arc=none smtp.remote-ip=62.96.220.36
Received: from mx1.secunet.com (mx1.secunet.com [62.96.220.36])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0104F606A31F
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 08:21:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0104F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=secunet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=secunet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=qOUl4j0A
Received: from localhost (localhost [127.0.0.1])
	by mx1.secunet.com (Postfix) with ESMTP id A6E6D20842;
	Wed, 16 Dec 2026 09:21:44 +0100 (CET)
X-Virus-Scanned: by secunet
Received: from mx1.secunet.com ([127.0.0.1])
 by localhost (mx1.secunet.com [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id RyYUXW6IocOt; Wed, 16 Dec 2026 09:21:44 +0100 (CET)
Received: from EXCH-01.secunet.de (rl1.secunet.de [10.32.0.231])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx1.secunet.com (Postfix) with ESMTPS id 2529E201A7;
	Wed, 16 Dec 2026 09:21:44 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx1.secunet.com 2529E201A7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secunet.com;
	s=202301; t=1797409304;
	bh=dHWDFEC4AYAsEeovqhd6pWXtVRlyxEWrb5R+YKVRevs=;
	h=From:To:CC:Subject:Date:From;
	b=qOUl4j0AN19QnGD/NUXV309vXxGIJ5kLrcXTSn+oRvKJdiIVDUNpQA3wXnenH6yzl
	 Uy3edbk8tJb9VJ/6oqZLt0lzMv+jDW6OxinTHYhnvWegSh3cosF5thkRUMHIm3rq6r
	 AQSwMo0Zy4xCe7E5C5WSQ1Y8wD4CxePvMDgb6EHVyoHTHx5JmGaba9ZYyO8MqKr9+9
	 gvM53xjX168hxBeh4BU2b8K+8uaBK3cGIjSIQqqNCvdmf/dGx4CnQbmFJIfwLhm8Qp
	 UcvqCojLJnyM6QefO66HKp1NEZXEivP5Hsd9eSsVI4iTe+03ESDk5ih9BvlfAlkh6w
	 g0AvfOAVYF7PQ==
Received: from gauss4 (10.182.7.102) by EXCH-01.secunet.de (10.32.0.171) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.49; Wed, 16 Dec
 2026 09:21:43 +0100
Received: (nullmailer pid 3558297 invoked by uid 1000);
	Wed, 16 Dec 2026 08:21:42 -0000
From: Steffen Klassert <steffen.klassert@secunet.com>
To: David Miller <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
CC: Herbert Xu <herbert@gondor.apana.org.au>, Steffen Klassert
	<steffen.klassert@secunet.com>, <netdev@vger.kernel.org>,
	<ipsec@lists.linux.dev>
Subject: pull request (net-next): ipsec-next 2026-12-16
Date: Wed, 16 Dec 2026 09:21:22 +0100
Message-ID: <20261216082134.3557581-1-steffen.klassert@secunet.com>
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
Content-Type: text/plain
X-ClientProxiedBy: EXCH-04.secunet.de (10.32.0.184) To EXCH-01.secunet.de
 (10.32.0.171)

1) docs: xfrm: Fix the two aevent sysctl paths
   Fix the sysctl names in the async event documentation, so the
   documented paths match the ones the kernel registers.
   From Karl Mehltretter.

2) xfrm: check state validity under lock in xfrm_state_find()
   Move the state validity check under the lock in the state lookup,
   so an invalid state can't slip into the output cache.
   From Tristan Madani.

3) xfrm: remove three registration spinlocks
   Drop the dedicated registration spinlocks, as the objects they
   guard are already RCU protected and only change rarely.
   From Eric Dumazet.


Please pull or let me know if there are problems.

Thanks!

The following changes since commit 66726ba54a01a2951688a56f5eb4d13d063acbea:

  Merge branch 'net-hinic3-bugfix-for-later-patch-set' (2026-11-18 18:09:28 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/klassert/ipsec-next.git tags/ipsec-next-2026-12-16

for you to fetch changes up to 4d12fa4df5c15cebc587644e84b8f972874e66f1:

  xfrm: remove three registration spinlocks (2026-11-24 08:09:38 +0100)

----------------------------------------------------------------
ipsec-next-2026-12-16

----------------------------------------------------------------
Eric Dumazet (1):
      xfrm: remove three registration spinlocks

Karl Mehltretter (1):
      docs: xfrm: Fix the two aevent sysctl paths

Tristan Madani (1):
      xfrm: check state validity under lock in xfrm_state_find()

 Documentation/networking/xfrm/xfrm_sync.rst |  4 +-
 net/xfrm/xfrm_state.c                       | 65 ++++++++++-------------------
 2 files changed, 24 insertions(+), 45 deletions(-)
