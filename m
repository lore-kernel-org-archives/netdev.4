Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935659;
	b=NX8MKLDb5Gn0qztBLmofzqPU83cvTA9z1S/YFhevUh3FcyV938su8bN+n53rBUx2wL1H
	 6v9HXFW+/nxCpz7lAZvVbAnAPEFq+MeaRD2E8Wicq7SyTkHaZsAsSLl9bC6hj4iBNlcGS
	 k0H+kFBKqOG/ZGKkHZjvTJVbOssISDtILsQykOUqbNziqZ76uc+jz2S6FxgK6q2ZxEOCM
	 EXl4kGkNQsdc/D1jdhzOKJnwoTWolbDfTHZDQJoMZmDZXZK6rFzdWb/Yw+dq+nuVAVUgw
	 Huf1as7MHUSMI6gks85YM4TPzrd+MLNwxiTiowdhTtRVBi3bmuUygaXJpgz7R1/Y4yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=HyEuRC0TSKF4SpOTZRmlqx7BwAJmkfBPiSd5eH1ChSw=;
	b=FZs91IlF+FKgNGzhhRd/k034eesnwQ3ZG4wcZYZOEDCOqC3vBbRo7XqXHcqHn7+D0Pji
	 dmcwoFM3ts0xjz/hb8L4Wp2hf+3RWCEkCeJisgE2mO9K2C/h/ag3qiaA82Eqaob6gxSr3
	 8x3MLhqfDriXXS71OZ67LmxoDmMHENa/Qhe3RFKfxD93TkaGGE2k/aA9jYr2VEt4U+FBg
	 5Yy8grqyQJHSxecnfe2GN5vAPOXKNFPEh7UtMA+yOAGgqg17257skQ+OKDpQgCoUQoWBw
	 jZjHrZ9Yk0Qn5AeueTObInGDCQnfCOrZ01hSejIfAhOjXIp+Rv6wJo2PKaDmk3SAB/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RjuKfN9l;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88EA8606A329
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 20:47:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88EA8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RjuKfN9l
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f04fab527eso1292625ad.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 12:47:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796935658; x=1797540458; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HyEuRC0TSKF4SpOTZRmlqx7BwAJmkfBPiSd5eH1ChSw=;
        b=RjuKfN9lgaZZUuh/nG4qp3rGSKYq1oXbdIO08Z9h531SnNj0EpQbZ4jhGITmNfzHHI
         DN76ZU4wSNIyR38pb1LPWBpipobax2pIUK2to+nkKTUTErPWq+JkHmAdhHgSWrxwO5ka
         /TM4cZ+sVink+jeDo7MNHtVRfrUEYvswCqLwcm5c+evVGRR2k9ufiKZYvnlad0SR9U1+
         FwX+Sasmbp49nkTiD5tPTWw9VeLxc162WQydhQ7vbR5rhczdSZWEZRglGdI7Eek3Zw6R
         cUPmzWJ9rgKMxS03QgOVZIOwI/OK7vTtI2dw7TfYRPHPJb8cAOy15C6Dgr7rTf8iPDHR
         X0vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796935658; x=1797540458;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HyEuRC0TSKF4SpOTZRmlqx7BwAJmkfBPiSd5eH1ChSw=;
        b=YY9cnRKVTy/h0I0/HijqAwF+EOx4YyyEu84zAyo06Dyz2pvrQDegMWhPBhZyyq7kCa
         R0gksj5a7nKRXfplyTGtOQhYqEHiQKgzR9mntwKXxVvSt2cwjB4F/X1QwAVxiqx3cSSM
         AAjwAasqTgSu8IqihA7eT5YqL7SQGwMep3IKkR3W6/h3WYX2GqAuZiTrgTErAJ+lxZ54
         Va6CPvnRQ9U+mX19/K3GW2QX9+k3hU3QRRI4t9SUC3pXue6IpePEgrpAuNGyZ9sb+Oe7
         xkPFHdCPVb23CU4rM8MCIk+Z1hXtFWdkPN/0bfTApKv23moll1cvDukPqEemN2965jxV
         xWaA==
X-Gm-Message-State: AB4q+uHcUJ4qKUA79+hxi540DiCyX9NvvJXPaQHupcNT2PCTubBehJST
	CsxOmYH4EtrBQ+rr0Wf/3mMkf2mPGjETuhbHewHHDkQmaSc2VVq2DPOQaydjiQ==
X-Gm-Gg: AZFdTZe6aWNvAuzwh3U1kT7sTOu8F/Ce+kUXHKeOGNWtETQOZY1XoILPzrWgfOx5jQ+
	OemX6NzD+Lqq0vZaE1rJ3c5IVfxflHZJg0VMhH1sOzRg1WzN45qQIlIi6ZWU0alKv+uEvgD8U31
	KyqWpQ6nM4gn/BEa7AtA62Rfp5CHiquipLgQ+4decAm//LoHw4hTuswBRMat7WnCBnbtGDz72lW
	yZprIvTTPWwj7EUsTAV5vu8GbFpIIrlHVi7/fV3g7wvzHrq4RJRb+gPy/I3iDvO5CTTL8DZ3ApE
	BACpqnUQw+DfVU/nAVZ0/BGJeOEtxbQ3G1tiLu9RelAnJelXGjWh152jrxZW3j1HUZtLRI3OmxZ
	RtWm6nH/fXf6lzF8Lo9jCzOQwK54IprYZjqvRxxAWz6aubgVlbP8LUVHWxu2w4IhJ3PSB7nIs4H
	uhZHoHSoXWTQSf86bkBaL7oBLLU2PUqicS5LEAE3oAwKLl6XdBF3Fl8NIRyw/7pf3pocd7bItgF
	xFpgA4/8HXF9BGWFyiyGfW6IZ/imaj7x2fKViKagEIX2xWPOA/5iTykqy/YFFD+ZzCdcFXDm1qu
	9ozf5wtlxpu5r0usruRenWRg3uypznYVBFkNLiDimW9gmQavOeCEOm/Y
X-Received: by 2002:a17:903:983:b0:2ea:de20:51cd with SMTP id d9443c01a7336-2f47b7e1cefmr5382605ad.9.1796935657738;
        Thu, 10 Dec 2026 12:47:37 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9b670fsm965255ad.70.2026.12.10.12.47.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:47:37 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org
Subject: [PATCH net-next] docs: net: fix claim about ndo_features_check
Date: Fri, 11 Dec 2026 04:47:16 +0800
Message-ID: <20261210204719.1097647-1-mmyangfl@gmail.com>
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

ndo_features_check is not called for every skb that reaches
ndo_start_xmit. Direct transmitters such as pktgen and netpoll call
ndo_start_xmit without passing through validate_xmit_skb(), and skbs
produced by software GSO segmentation are not checked again.

The statement "called for each skb" read as if ndo_start_xmit is
guaranteed to receive a checked skb. Fix the statement.

Fixes: f7d7d7e2a53c ("docs: net: refresh netdev feature guidance")
Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 Documentation/networking/netdev-features.rst | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/Documentation/networking/netdev-features.rst b/Documentation/networking/netdev-features.rst
index f9e1f3921f53..46491fae1375 100644
--- a/Documentation/networking/netdev-features.rst
+++ b/Documentation/networking/netdev-features.rst
@@ -83,11 +83,17 @@ bit in ``ethtool_ops::op_needs_rtnl``. The ethtool core then keeps
 rtnl_lock held across those SET callbacks so the contract above still
 holds.
 
-ndo_features_check is called for each skb before that skb is passed to
-ndo_start_xmit. Driver may perform any non-trivial checks (e.g. exact
+ndo_features_check is called in the core transmit path before the skb is
+passed to ndo_start_xmit. Driver may perform any non-trivial checks (e.g. exact
 header geometry / length) and withdraw features like HW_CSUM or TSO,
 requesting the networking stack to fall back to the software implementation.
 
+ndo_start_xmit must enforce hardware limits itself: direct transmitters
+such as pktgen and netpoll bypass ndo_features_check, and skbs produced
+by software GSO segmentation are not checked again. Driver must handle any
+skb that reaches ndo_start_xmit, either by falling back to software
+processing or by dropping it safely.
+
 Part III: Implementation hints
 ==============================
 
-- 
2.53.0

