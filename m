Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797755885;
	b=ZwrwPKtGXkWOLxuyBjGZ5Xq1S0Uyq1nyEGFPFisNko5ESZjn0MSC9Zc35A/ZFa3a9WTJ
	 snyPBWBHcHBSmiwOiSQBHrwLEue87tG0kP10oPwGG7LlH3ss3+veKqnbRyQZAt6U2UHSq
	 vS5pPCArabo+UJoYUjyRnZIsJ0hKqCnTvHzSwfY5CMmjq3+Fr0Tgw852jDHAxqUJ6xOs5
	 SgFypvDwFmjQun2xdFknfZzRsRsiVdaJLPHNIYdJeBHJSJouZKCvC+ktEG9CZhSdRSWMD
	 yIm4gohV8w1Q9J1DcCFyldko6RqvsT7JoICzZbXQBiuNVR2o7RHU3VVXCDfz1Idc7sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=QLO0pAlgtKhwlyPNQlfl7Ouz/a0fUIpQ00IZVTFpQjg=;
	b=YCaoE5cAjzryx1tmTQK/Zxa3elKOkALiFlfUBjSuZH2dlfpSTnhhCEJvBOa6ngiwch3t
	 VDSJ1I9n1IPsyJzD3QYAz2Cu7UdmAfnaAox2cJ1WvV7FKDyCI6eTdBMkHk2TVWJTyoq5t
	 0ix8ltHYiPqiTSS/5xKwIHj7ZN7A6cmn1HsPZ/CzJa+DYdhXRRSZObdRSow6e4KE5pBR0
	 OMgUhg8JZxQR0ea9v1/VKBMZwk1xB8F4rsB3d0V+RbDUGs3nSgg8gk0Pckwo8cWF44+d7
	 ln2MVCU3bCU/GDGNL6CbJHbP6VplxVP+Ng2Z2P2evO1A2NxsSB0aZyjaRb0jFoXxkoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=NNYN7zHH;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11616606A335
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 08:38:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11616606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=NNYN7zHH
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f5298ef30cso29612865ad.1
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:38:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755884; x=1798360684; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QLO0pAlgtKhwlyPNQlfl7Ouz/a0fUIpQ00IZVTFpQjg=;
        b=NNYN7zHHydFSELkoSVIy1SvtbGL79ArXfV76qxxiA2txAYsAutudNXu0yQ9h08zSn0
         XCPVyccT3ebF2r3AQToJu3GHZW+gI8plUDr9V0ZBV3i6uhuvRD1AIpHDoJ8ge0ZYNV4j
         toxxtni9C81ipu0nDLUTyyGcybPK2esUq9IvOEpL7slZ4oBd7QryAMEdPPIRHWDg+E3q
         BsLIcahRqeI06ovV9/W3HRPk/Mp0tzyia9yA1MdjIPb0xkzmdjvrxNNABGFVegJHuNEd
         k/YrnWFL0Kbtg0B1bGOGfXCeTLOZh07mwOBI+qVtpsSzgYccpIEGpCx8iCcbrd+69Sa3
         xT4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755884; x=1798360684;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QLO0pAlgtKhwlyPNQlfl7Ouz/a0fUIpQ00IZVTFpQjg=;
        b=VpOwFEk9W9qvpbbFUgmVK9OR066CCanvamwghAqqzMVpfkhFpwPzqdsAD19Mo/FFG9
         SReuqMguTt1ojuMizu0tAb7qpklpjgMd0BVWgz3Z8ZdZrt6axFTUeRrO06cHX+Ja4bBB
         JxbRfsGgOMjWpbQAfufSfxK8xZhTKkSaTZlHJmH4DPc9yg4yXQ9Xbhs0iu3Tj94Nn5PV
         l/dJ4BtYUOvK6AMuLELFcKZ/lp1o435PEMEX9g7YL40lAChhB6+aW5KTTSh2lvlp7DW6
         DQIETKf2JTRkIkLXtQfjMV/wZQx/+D0T/yPqY/fKg28+dirRf/xFl9JC9+3x2OvQGFG2
         xbmQ==
X-Forwarded-Encrypted: i=1; AL+hErET7eZ1Ymkub1aCS22EFZXdAZy21ExMziiWVKXWV2Om5+l2BQDwmIrnv2092qkHigVq0HiU0UQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFi3TETCH5ym8IbYMt4cKQ/nT4bcSxDYCTPZNby+vomts/pO3Fv
	IIfzCQHZfpE73pvRKsjFrfgvw5gRc6n4jsWlTE8lbZ5hJz2iBZIP20v9qnmYwGfOS5A=
X-Gm-Gg: AZFdTZcK9lwUznZMi4SL/o8b1PgxfbPqjX2YNPi7ZUP62WHPbYHbljMtFDpJ1e4SdMB
	7GDcHGoVARleMa8i8ALc1GPVH+z9jeiA4TLTr5oJDmwbWZyqQ01RA1hRuAZYDdocZ1HPVDoU2R+
	f0VfXy0bbWuX7idQUEsCZFzH8MG9RphktUCxmEYFaazqWno4ldvnXGRGyn/WrcX3qF9JqaCsk1u
	1o74DxmIRH94X2LvWpUfG7pQoD2ICslQ7Ei3ZC3itMRJlVPkO+2tfp/ah6Q2jutjOS0kEQ3qKXA
	qDwemof7x7f3Jl3bYRluuFNE40KCDplwrOlket8qWCQvj5ELH6ja7X7NMwoLIdBKdOGVyZoefjS
	y1EDZaRvrJ8cPNWG3cOGi9+X5nzKsiWisZkPGB36abMlXaEDHqRJV4qnWuETfIqy0gB/LtwafYU
	rOl9sNDGX/wM5+0BoAF1U0yP91Vk0639XWU2zR9Px8fqWznZ2LoKKICaHsLknxCMouBMbhXC6N2
	RuSBM6ajzBJ1FvNDKEMw/rqLsBGnZHhCH91/+YFfH5mwS17J2ulbxrvNB8Z47NI+rjOHWtxkWfA
	d05zmtOs4RT2zsZbjGKNsCBp5oj7M9jNN2MUue7FFLD8tdtTWjDFu/CXn5GS1Hu3hd3EomCM28o
	O78lGagdHWIpMTYeizPHrWsa4qmG1t+a9bO8=
X-Received: by 2002:a17:903:13cf:b0:2f0:6a92:721d with SMTP id d9443c01a7336-2f58cff8a3dmr31212585ad.36.1797755884601;
        Sun, 20 Dec 2026 00:38:04 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15718625ad.33.2026.12.20.00.38.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:04 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: "William A. Kennington III" <william@wkennington.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v3 02/11] net: ftgmac100: Honor gfp argument in ftgmac100_alloc_rx_buf()
Date: Sun, 20 Dec 2026 08:37:53 +0000
Message-ID: <20261220083800.1-3-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261220083800.1-1-william@wkennington.com>
References: <20261220083800.1-1-william@wkennington.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ftgmac100_alloc_rx_buf() takes a gfp_t parameter so callers in process
context (ftgmac100_alloc_rx_buffers() during open and reset) can pass
GFP_KERNEL while NAPI RX replenishment passes GFP_ATOMIC. However, it
calls netdev_alloc_skb_ip_align(), which hardcodes GFP_ATOMIC and
ignores gfp.

Use __netdev_alloc_skb_ip_align() so process-context callers can
reclaim memory instead of failing under memory pressure.

Fixes: 7b49cd1c9eca ("ftgmac100: Directly receive into sk_buffs")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 3bda9eac81530..b1e850abab660 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -440,7 +440,7 @@ static int ftgmac100_alloc_rx_buf(struct ftgmac100 *priv, unsigned int entry,
 	dma_addr_t map;
 	int err = 0;
 
-	skb = netdev_alloc_skb_ip_align(netdev, RX_BUF_SIZE);
+	skb = __netdev_alloc_skb_ip_align(netdev, RX_BUF_SIZE, gfp);
 	if (unlikely(!skb)) {
 		if (net_ratelimit())
 			netdev_warn(netdev, "failed to allocate rx skb\n");
-- 
2.98.0.rc2.307.g244b56dba8-goog

