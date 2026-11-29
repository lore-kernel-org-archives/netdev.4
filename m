Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795963405;
	b=bLa5ezRURQBECR90XGLBME3Id09Tx+ebw1tmPIt2ASPknWLx+3VMBHU99Jl86knQvMiB
	 3inddYtohWeEasvuOd1XcKtts1LZkfNc+Kf4ajCxpDnrQmQFb5lD/ngogdWtV+oLRCAkB
	 7Otg8iDgrQqiUla/6omF99+mCKDPF/tCYHdulo+zzhg6KCDOAFo29AC8gL68WUp5o+g0H
	 woXG5/n8rRbaoMew9w/jzAbo5grt/yFpS7MV05vlr2YeX98TgG5WwKTB8Oz8KYRA/p9YZ
	 383Z/IRd9W6z4Mxz3yEhucL98QR8lcHMZkIvWDNJojMn9I326J01GxAoIeiOZaGUkEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795963405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=F/lXETsMHWwhL/Se3RBj7YCJPhpcu1kDGvtDS5Jmq2Y=;
	b=eha4bzxuuip7Krkd7DR6HP9j5thYYBWX08b8ggKbYSEI3R2KyZn1KR4sZPx5X31X3JYy
	 f3iV0RYmSCP7O/REIkZ6uY9RmVjb5FiSG2qz4zbEUBXjXLKtjauKOS4vY13dj84IOi4Hc
	 MRDf82ddwz/OeRp2Zh0FbabP1AX8HnY++KFWPee9DarSewnEdE5amuRgkFNN5iNxk61kD
	 MfVne1OXQovija8ZiyEPFDYyp+1df4E7Lro44lCkuayjrHpozrVxjsMq0O0IDhO+FAzef
	 J6FIuIirZ9VGwHpT0G3fCjbJ+t9As3BFlb47Yvp4GfyGsvJL+QlGMh7utB2H5LHWQhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=fFL8ZtKm;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC6B1606A68C
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 14:43:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC6B1606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=fFL8ZtKm
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5126505cb3so1264447466b.0
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 06:43:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795963403; x=1796568203; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F/lXETsMHWwhL/Se3RBj7YCJPhpcu1kDGvtDS5Jmq2Y=;
        b=fFL8ZtKm5i6f4AZ+/dh/ncbF7LIK/MDx9kNsK1W0xbKr/jvctpq/jT8fbek3bzg492
         NRndwsOqLoNr7P/WV2klQMXjMVVP5YPf3p8c7xWdV/aISWDphbfzeCTOR6CUIkPys+Hy
         6Irr1UmBHtmDNoq1HMwWJU9bFJ9VqKjuMAxSDG1t0iqKAdw0wtZl+z/zE1Z9/xCMTimp
         4tV5K8JrrIL6iygO8DWB/lMlCKMZZadeq76qGokqoLbyss+z6bN1oSFCs46KzzpWum2J
         cNiaMddRAwvzXbCshBM+kXop1GeU3zw4pFNzsPF5dLB8Ht96SLWRw3Q8iP1vC4+SglBs
         YnSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795963403; x=1796568203;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F/lXETsMHWwhL/Se3RBj7YCJPhpcu1kDGvtDS5Jmq2Y=;
        b=HvBosaSS6soQPIagxtBpkGBJPAGgf31ORYCSuPlrcCn+odH/LhZ2CA07CcNFlB8H9s
         F9Emx+b+ltJp0+iqQjkrefs3a0QFnfOjFld4BMwI0r/bHvMzCfwfKhHJcOrZerKYcySq
         c9AH3Z61MOdC1ao4wbGWD9sXZAERnB1xfiQ1crAtfZrfC2lzB1oA1DM2nmStc+B3b1BA
         ODcygyNMKLAy05lNa+kcCZuv1iruyweRUq+1tKwpJRpvpVnWnsTvU42X/3ImdffhKufi
         YqKzFAHHo0cWqouotj+p9B1HGosv03vvtJFgLq7X3ceCqy8EJtvNjV9kiVxfoOQOvrfz
         nEvA==
X-Forwarded-Encrypted: i=1; AL+hErGAS6nQGNzWUIqRvoM8TbnFXW2QvgXy7SPu0EDG+hG0K2/S6Ojiohchq9NYc/X5l283U6soM0Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z/T82Z8u3AFRBatdQfRwILHcvdhNKN5da1hmbGutaOil35RDVVR
	K8y8aLuk0Qzv51CwKIBXNAicZXa5cHy14yhNSvAZN2weAeuEXwllJGiPAbrSypJN/w==
X-Gm-Gg: AZFdTZeY6G5H0owMlX2Wxymzw4FX5vbH4Y7Yza3C0bG3nxn0vRLXvpdiBlgtWtytUUN
	9sZdhkYeCScFK72LWX3IXUhrjXStqnId/ZmXZz/hIXx6v3VNAPiApBbzf5e6w6x5PtVXZ7cmdfQ
	5odChsYDwbQLrTGHHFpHBbuDFMzTBmNCFMbVeBBup7ddhv8TLruAreU2WUoTBsexqil0QaKjEQ4
	xkf0Qte21LvJNX3Cm+5UdnxG51sfBxF5LFc0YZ2HhL+Pi2mbwSLtAUHt4vAjb+Un/xrKOLBPesE
	/akRp8+PB1RhanAnrqHeLEE5wZYkFg7eBT3S03WoS0eDNMCcC1aRQOLao2NqzLp4nUhhqY2NlqW
	/+aVXTKS02rN9tqBPTTWb1mYp4uIzxBSwUdJYJZnYEQIOXdTGTZQHCvCf5kTTXFpxcEhTEOMKPo
	4sakugh1i3oVuWCYKQkcx+WYl2XHzs3qVNLRhGzZoxJvlG3bVqWqqotEAyc4dSdRza51no3jO1/
	g6bcMzg0R1GwneIbzvt67DNEIafOS2ytt3hOsu2zcCJcD+SrpnwdMAnQVa5UMHYsJpYEjSbV9GX
	02xxq+BXiqO6PNJxGt8S994FOztn91iBLG27wJcjN18T3hppFmt0xfGpAm/Gsmt1J0kBh1Cf7n0
	wFqYoRbDH8wzg2f7yqE+9M9ZLW0FHPPxO2lfPOuGt0bTv1I8BywoUIe/ax3ma+F9H+ueCzPxMR3
	b4IlyYnQIeXZJ1EvsO8jUYyLycrF9kXm6wwaw0tAFzzKS/M6aGQ+tm+07mrhrvmilfVArqxnis4
	yLbwMfZZmiPBvnGlafODEu/2vyC+5Qo5x70U+LmK4KYvOaNOiKZHoZVZfs4OkIsrrU7xZ6VvdOq
	fsulxn+Gum/l
X-Received: by 2002:a17:907:b053:20b0:c46:7645:86c with SMTP id a640c23a62f3a-c513acaf9dbmr1773838866b.47.1795963403232;
        Sun, 29 Nov 2026 06:43:23 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8db37sm1057883266b.35.2026.11.29.06.43.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 06:43:22 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Qingfang Deng <qingfang.deng@linux.dev>,
	Guillaume Nault <gnault@redhat.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Haoli Zhang <26031212468@stu.xidian.edu.cn>,
	linux-ppp@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next 2/3] pppoe: transmit without the PPP channel lock
Date: Sun, 29 Nov 2026 15:43:18 +0100
Message-ID: <20261129144319.1489366-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129144319.1489366-1-julius@bairaktaris.de>
References: <20261129144319.1489366-1-julius@bairaktaris.de>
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

pppoe_xmit() reads the session's device, session ID and peer address,
which are set before the channel is registered and stay valid until
pppox_unbind_sock() has unregistered it, and hands the frame to
dev_queue_xmit(). It never refuses a frame. Set lockless_xmit, so that
ppp_generic calls it from several CPUs at once without the channel lock.

pppoe_release() and pppoe_unbind_sock_work() clear pppoe_dev before
they unbind the socket, while frames may still be sent, so annotate
those stores and load the pointer once with READ_ONCE().

With one iperf3 TCP stream per CPU over PPPoE on a veth in a 4-CPU KVM
guest with lock_stat, ppp->wlock was contended in 805475 of 3245131 and
in 530957 of 2517080 acquisitions before this series (two boots, three
10 s runs each). With it, a kprobe on ppp_push() counted no call while
pppoe_xmit() sent 2684816 and 2316508 frames, and lock_stat lists no
acquisition of ppp->wlock or of the channel's downl.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/ppp/pppoe.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ppp/pppoe.c b/drivers/net/ppp/pppoe.c
index de6edc31790f..f14ed72eb9d5 100644
--- a/drivers/net/ppp/pppoe.c
+++ b/drivers/net/ppp/pppoe.c
@@ -400,7 +400,7 @@ static void pppoe_unbind_sock_work(struct work_struct *work)
 	lock_sock(sk);
 	if (po->pppoe_dev) {
 		dev_put(po->pppoe_dev);
-		po->pppoe_dev = NULL;
+		WRITE_ONCE(po->pppoe_dev, NULL);
 	}
 	pppox_unbind_sock(sk);
 	release_sock(sk);
@@ -523,7 +523,7 @@ static int pppoe_release(struct socket *sock)
 
 	if (po->pppoe_dev) {
 		dev_put(po->pppoe_dev);
-		po->pppoe_dev = NULL;
+		WRITE_ONCE(po->pppoe_dev, NULL);
 	}
 
 	pppox_unbind_sock(sk);
@@ -639,6 +639,7 @@ static int pppoe_connect(struct socket *sock, struct sockaddr_unsized *uservaddr
 		po->chan.ops = &pppoe_chan_ops;
 		po->chan.direct_xmit = true;
 		po->chan.xmit_offload = true;
+		po->chan.lockless_xmit = true;
 
 		error = ppp_register_net_channel(dev_net(dev), &po->chan);
 		if (error) {
@@ -814,7 +815,7 @@ static int pppoe_xmit(struct ppp_channel *chan, struct sk_buff *skb)
 {
 	struct sock *sk = chan->private;
 	struct pppox_sock *po = pppox_sk(sk);
-	struct net_device *dev = po->pppoe_dev;
+	struct net_device *dev = READ_ONCE(po->pppoe_dev);
 	struct pppoe_hdr *ph;
 	int data_len = skb->len;
 
-- 
2.53.0

