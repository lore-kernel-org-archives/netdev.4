Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796007758;
	b=Lpg7y3nsKFPGOdRmrlfznNmsW0SSGtZh13tS1VQe3tip+BA3xULuU9LQXXOuQsxEBsax
	 pNn0j5Hxz8H6np52XP1FcO/UdjtQg/3KAnhY6lsw22UztmIobmUsRyrE3kBiziTw47FDT
	 ibxtp7p8UtWe2INYC+vJzaaZldkM786su4YpC/9ZDokVPpPBas7mEm/kGKRm17CxlQgBh
	 DymG0FwSOfoefG5MIE2J/e5kM5bL6k46xrp6grbSjMMX43qrOxXXyI5mguE4SWYzOmv8E
	 i+8oYfz1pCtIRUXmWTysYMA64z9OZ2ulel2XUwaInPxvidIFAB6MLDQP/NNeCt15VRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796007758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lmTYxVUpdM0F7IMZPjQNzy345ZNBkCRzFg5O82Jho8c=;
	b=vw2hD9judd6dTC2nqnPlem6CZlHIILzUJVPUlIlf0HJmNOSSYFqTKhNCtUjXvIwWNZTr
	 P6jAQpIv2izmh9jniReVZbg/mt47cjsa9QFvaSlpPb6s+yRZ4gD9uiqTWn1ydyTvEDjJP
	 bevW+ZfGFpxV/oR/dAZLJT4HhFk5SmEDrOWkZK9uk6YfK01AulwYgiLWGY7lOEntUUJzW
	 xY/dI7Get7LT7Wn4a75gmS051u7WQ9BktCKnH//4Cj4TXdTDniTvtKH/QnSk0P8Vfxd/6
	 Uge0D+xwViI+I6xrTcWOaOvdLXvsYd1l8LR5bs+vHNz9g2xW2Hk+F66kqdp4txiRxfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nebusec.ai;
	spf=pass smtp.mailfrom=nebusec.ai;
	dkim=pass header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b=ajThfVkZ;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B59BE606A332
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 03:02:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B59BE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b=ajThfVkZ
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-15dd124bbe7so16234509c88.1
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 19:02:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nebusec.ai; s=google; t=1796007757; x=1796612557; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lmTYxVUpdM0F7IMZPjQNzy345ZNBkCRzFg5O82Jho8c=;
        b=ajThfVkZH1n7KG3ol9hcenSHvqMrqi+XMhxMDxOtB41UYg9O5937Gk8QkyIFAKPNNO
         m//J8ZrAvKUIZ+FSNO36ZF/R0R21VjeZXh9me0lKnFAX32vbrrooCbj92oLm/G5778C9
         b3Fo3PjzYlIlxCdR4MRY6bsxR4b15UPrEWsOvPQLGdD8YXSFytoP56nhVc73tpxiU8c/
         NOkMfGUUlf/beV4AGlmzg9YtHFXc/tLybVwsL1Rc8X/60KhGK8mTqUArpiGTlNIC3+p/
         oGxrjtHVikAnPcrPP6ql9e7UDQxr1CvyjPBFJVVkbKfkPjCbOzAKBHcOC5Hq3/2DptEH
         A49Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796007757; x=1796612557;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lmTYxVUpdM0F7IMZPjQNzy345ZNBkCRzFg5O82Jho8c=;
        b=cOeqgrgLXdjwBWRilMB17kLer5t4nrRZONX56vtYK1+H1GF7lGNciZBxvEeA7C0Dw2
         2X9xqEEFyWCheHRHls4rqPZneBH2AuJ0zhnup95eylFSEAwqdVBTcgZM9OPdRh35tvBW
         Jz8hO9ekRP7SsCqrG5AkHCgwG5r4NgzWJCsw32zQKBVJMf+qaIrekABuIZbZrgrX8zj7
         yaB6hZfy7EZE2DCdJurrtoy7jbG970zhEZkqeHhGm6FfWs3CgWbwNBPzLwCZf+ux0PCQ
         pJljq7ppGolqjGCTsGDPh0CbTgJufvDBT6KZcuY4Oyb5P0LeVUrJ46AQuY35u9UF+88A
         t/Pg==
X-Gm-Message-State: APuU4Z9tyi2l1WsE6vGVX/V3MgKIN9mERpE3yGU+mQUPps0JLTP2GjeS
	NJ9cd62lOvQHn/PNWQwAsgbe0z6BATBkZJz4iHIO/Q2px4hKrlJ4X5Ts7D00xkPAHavOo0WJwy+
	ed286YA==
X-Gm-Gg: AZFdTZekgzEOnSfdUym207gfw9UekRhsrBuUEm8rIfT6w112TXzxXBA7Xh6nDN8w049
	jywAo+HOzGtsRmNjXEjBG5PWz9L69oV4o+4BQtMNClOh6tHsOOsTSTLgupbfuwp0d0uwhwghQRL
	7GgBA2dPyrR11v5Z5+4vG1N6Ctmq0iq7dothuGywzAhaMO653XrMwyCMtPoBhtXGxe9AzKzU7/l
	rPSIoq96c9t+ITfKblAcl5xd1w2mwS67YBXHHypiXJC3C9j3rAYaYhiCJQz1UOPDBWmoI9OcUPN
	7tQgBQkw0Or/0EijmCDP229bdzB7NWc+tBO9ZAOqHN8dIhpiEbDTNK01yfX6XBw7wUEC/WQEev3
	078YZc4Z4AACHrOq+QmY8MfHcaZn1sqRfVyK0I7ohzGMrKRCMp1W2XzGHVNSr/lYov09fz82/Z3
	QMyZc3XqQ840Wy2aWtL3beMKF5NXeDLVIkO53KUtK1zUyna59WJWVTX1vFBWZ/n1Tle0IXXAtOS
	wqol3IOD01vEL1hQGX9xYNeDKzfVTfldTCRt5V5mjm5uN9m7w4dHKGuNJY9Q6RSdYC738+mJ+h9
	XxbDl2Ctug8YCvk/78WQkjdqagkSWCcqwozF8A==
X-Received: by 2002:a05:701b:2719:b0:1b5:a525:aee5 with SMTP id a92af1059eb24-1b5a525b322mr5071276c88.36.1796007756575;
        Sun, 29 Nov 2026 19:02:36 -0800 (PST)
Received: from enjou-Legion-Y7000P-2019 ([155.94.157.51])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556847fdasm82393776c88.13.2026.11.29.19.02.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:02:36 -0800 (PST)
From: Ren Wei <weir@nebusec.ai>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	celston@katalix.com,
	jchapman@katalix.com,
	willemdebruijn.kernel@gmail.com,
	joe@dama.to,
	kuniyu@google.com,
	leitao@debian.org,
	jiayuan.chen@linux.dev,
	lirongqing@baidu.com,
	n0ps1edzz@gmail.com,
	vega@nebusec.ai,
	caoruide123@gmail.com,
	weir@nebusec.ai
Subject: [PATCH net 1/3] l2tp: revalidate IPv6 flowlabel after ancillary data
Date: Mon, 30 Nov 2026 11:02:20 +0800
Message-ID: <01d770713a6fd42467f0d955a556149632bb9c4e.1795693858.git.caoruide123@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1795693858.git.caoruide123@gmail.com>
References: <cover.1795693858.git.caoruide123@gmail.com>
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

From: Ruide Cao <caoruide123@gmail.com>

l2tp_ip6_sendmsg() looks up the flowlabel named by
sockaddr_l2tpip6.l2tp_flowinfo before parsing ancillary data. An
IPV6_FLOWINFO cmsg can then replace fl6.flowlabel, but the ownership
lookup after ip6_datagram_send_ctl() is skipped when a flowlabel
reference is already held. A socket can therefore name a label it owns
in the sockaddr, override it with another socket's exclusive label in
the cmsg, and transmit the exclusive label, while fl6_merge_options()
still uses the options of the stale label.

Release the old reference when the final label differs from the one
already held, and look up the final label before transmission.

Fixes: a32e0eec7042 ("l2tp: introduce L2TPv3 IP encapsulation support for IPv6")
Cc: stable@vger.kernel.org
Reported-by: Vega <vega@nebusec.ai>
Signed-off-by: Ruide Cao <caoruide123@gmail.com>
Signed-off-by: Ren Wei <weir@nebusec.ai>
---
 net/l2tp/l2tp_ip6.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/net/l2tp/l2tp_ip6.c b/net/l2tp/l2tp_ip6.c
index bdaae1b64d25..be1fd51581bc 100644
--- a/net/l2tp/l2tp_ip6.c
+++ b/net/l2tp/l2tp_ip6.c
@@ -600,6 +600,11 @@ static int l2tp_ip6_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 			fl6_sock_release(flowlabel);
 			return err;
 		}
+		if (flowlabel &&
+		    flowlabel->label != (fl6.flowlabel & IPV6_FLOWLABEL_MASK)) {
+			fl6_sock_release(flowlabel);
+			flowlabel = NULL;
+		}
 		if ((fl6.flowlabel & IPV6_FLOWLABEL_MASK) && !flowlabel) {
 			flowlabel = fl6_sock_lookup(sk, fl6.flowlabel);
 			if (IS_ERR(flowlabel))
-- 
2.47.3

