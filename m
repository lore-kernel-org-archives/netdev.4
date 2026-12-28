Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798489539;
	b=R5g40ZQK8jzGUjclV67Xxff+/OflIAGlWszRtgcWVaCxAJvz3G3VUUWCYPXyjQ9KVfJe
	 5RBJp2spIxWrGgffl/lCfxI5qIE4jMQqw9k8ZcEpPC5JpBvOdUqFs5pZzplnJv6VCwWa1
	 rHrNm/lrMSOWv8EWIGmVcJBZDBRvcZ44Ll0UTIm+85WGMwnrf0T9YovXSz13m2TaBVHQF
	 TveYUwE/L5Lx22I0mBJj/mRFTlchN4RrzG3LSucU7kVfD61P7xXnUQAMSZxCWFQQlqVOB
	 HuYSc8aXVIXeqT2/3mdKkNhYT1xYL9k1A4FxtlbUSgou+fZfMyG2BYAXrWjBSz+LfOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798489539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dbGjdcuU8EqpsHOkKZbwMiTpQWtDN6QrPkTxZNXCgkM=;
	b=40iFyto+w6HOwsMWRZPWSFMagirH9uBsHXdjTE1thAfuOstOjf0vGbm3E9xmNheBTydv
	 L3cI6PbIEVveI680yxP1baU4PrKY/JchFCtQNh8G93cGgrWT/iMIfk0vnKWrDhV+qVwIX
	 7J3a+4rj54CLimgdcdtsWlJNXas44oxInzhFjHyXNdmVPro2fLHxzrv6+Tyb+G4CT9s2t
	 apNALnQ44jv6MxeuQkgaHmKesIE2fjHfXeGVlyq08fwKxOq+B4nakuXnpnvJo1/BoXFLj
	 qngCY/JGwfyN+rKBMceIDPpyotoAUTDsTQQHKf3nf4R0dLilZQjDyM1N/Ic07bN9j9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uDX4BRQD;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB25E606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 20:25:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB25E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uDX4BRQD
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so37174665e9.1
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 12:25:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798489537; x=1799094337; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dbGjdcuU8EqpsHOkKZbwMiTpQWtDN6QrPkTxZNXCgkM=;
        b=uDX4BRQDZzfC5E7A/fij6ouLJvdsjj+G1l+JGgwneJlfXl6Cn/3piLUsytrRowdjxN
         AycYqPfkkrmdGxxkvj4iaalDHk1MiHKxL2QdtYXJh7beWOrr3bIbtiwF3sgilW1/e1RI
         PxbMPDek7IkJSZzzux2c0QSvKdv06aYtbGB/adHOkEPIJjvfr8dzDVZiPdXa2MR0t4GQ
         xk/GhM+tPIqx1mY+xz8rIBh0NwIC8Cgy6Eo6+Z4g/O165KKotAlzN6T2/G19vdpuy6BG
         kLh56unADJmpz6GoqLergB53xPMsiDIXQtiW7cyk6VE7gMRMvJyCNWw0Pz9m2VC0QEvH
         rdmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798489537; x=1799094337;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dbGjdcuU8EqpsHOkKZbwMiTpQWtDN6QrPkTxZNXCgkM=;
        b=KNKPm1t1rXZ7l6wej5AGeBdYxz+D10c2GnKsLM6uI1QzkCaQjEOcSg3jyqxf/2TDV2
         00IpIOSzn1eLixZz3ERAIQHcm167DerA87go3J3KJn/gRgs8ZDaXvRKTXo+V+tz3sLq6
         4k6tNdDbjV8q5Zdh/O4PExQoV+MvlDNJcugUdCN4arxs0rrphk8MmQEkk1F1kXbDrs5b
         FQcLh8sWTT6xyUEyj3pgrkAWkwUbrte3zskLXJ4tGCC4yY9/lYQYL372myxEP0Z/VYpp
         16f1wWCy5EUiu9TrOrrspfxljWl7npEWBE5P/MFEPdN07zkSKjuTXH2hemfWsJhPLIg8
         PKqw==
X-Forwarded-Encrypted: i=1; AL+hErFufnkSc77hRNRWLtryptn7w3331waABV2UJzFBlTR0+BX6PrxutVfiuqekGKtbKEvuursp2ss=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPTG+3HFy1/1qzTlXtGOFRSfRPgJnuoS/dGQoNg+ZK9EpPtuOc
	9eOOKDVreyK+NWef6qVggEZveuYu+ho/wSJDsODFTmA6y7snP4LHVrbR
X-Gm-Gg: AZFdTZfka1CIa6YLGOKcpCHPscFh13uVzK4X67Gf2NtlkZ/EgAhd/SNVdSIopXIj/IF
	tWohYS/epRVtC3Nwn4qmByeRBl1RPj9bdK+VCXr4bcUoZ3NM6iuYqNBncDwcPUXdVQapaoDRwXz
	ihafdIMDSJM1AdXCAXx8E387+zhMw3jAxHAaewKO5U3bWpgMSOtPivbGAxSQ2X+XqzAUcj3O8KL
	9kpAADlEP/bhFgriuveNsqMPS3GRJGV3LEbHbHGVhBd/Tk96uXQ+onK10ZAEDUgJM6n++mP/usp
	Mfsa4EggyJh8WlLeg4Q5qfrhu6V5SCuV3LSsmbXz9AQyhEUHKAzHrx9am+bR0M00hH6u9VapNgg
	z2mnweHOr5puNsu3X0xbW5FozBjfQ2NrZgA8XuM6DuXl3SJRJ3DUCt+OgKXY41OGMC8tEZX/mtu
	3YaqRVqYbztTmNS5xaY9MzBMgvzsKJzPTee47r6dzHwRHbSCUapF3AXvI7J2hdS+u273qFSp2UW
	X1nl0u3jwKh4mAR+jEXHnc+agpG5MDhta8rGMzpKoSvSM9at0lA6sBgW4bynofm9BAbEeUpeMzd
	gM0CZbzNLP1HXaOMNv8RnCuco9qr7KJnhUgPX+grPpd8TR/6
X-Received: by 2002:a05:600c:3acf:b0:4bd:8956:753a with SMTP id 5b1f17b1804b1-4bdcf8b091emr340594255e9.24.1798489537143;
        Mon, 28 Dec 2026 12:25:37 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101cc59sm690848745e9.4.2026.12.28.12.25.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 12:25:36 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Jason Wang <jasowangio@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Cezar Bulinaru <cbulinaru@gmail.com>,
	netdev@vger.kernel.org
Subject: [PATCH net] tap: complete the zerocopy buffer when the device is gone
Date: Mon, 28 Dec 2026 23:23:58 +0300
Message-ID: <20261228202512.412685-1-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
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

If the tap device has been deleted, tap_get_user() frees the skb and
returns success before the ubuf is attached to it. The ubuf is never
completed, and vhost_net_flush() later waits for it forever.

Complete it before returning.

Found by Sashiko. Tested in QEMU with
vhost_net.experimental_zcopytx=1 on a deleted macvtap:
VHOST_NET_SET_BACKEND hung before and returns after the change.

Fixes: 4f61f133f354 ("net: tap: NULL pointer derefence in dev_parse_header_protocol when skb->dev is null")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
 drivers/net/tap.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/tap.c b/drivers/net/tap.c
index 96ba743f8..8bb399ed9 100644
--- a/drivers/net/tap.c
+++ b/drivers/net/tap.c
@@ -700,6 +700,8 @@ static ssize_t tap_get_user(struct tap_queue *q, void *msg_control,
 	if (!tap) {
 		kfree_skb(skb);
 		rcu_read_unlock();
+		if (msg_control)
+			net_zcopy_complete(NULL, msg_control, false);
 		return total_len;
 	}
 	skb->dev = tap->dev;
-- 
2.43.0

