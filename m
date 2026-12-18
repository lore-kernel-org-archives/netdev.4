Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797622925;
	b=oUGyQSF9BRG6y86T4hkUw7+GoUZIsEa7osBLe5h4VenvjE6oOHBPRgki738Vb8mmyV8A
	 K9qSFp2foKC2XsxqTTTk1HbzzZasWgNN39a4MxF2C3DvYQ8C15TKnrQ1wNw/ndrtVvXEx
	 MmeTYIjpAUffUYNJ7w4MYavlAWeZzBEb8wYsbHSCoZ9MW60FZKl/MxVPk0Qb6zBHkHCnh
	 WOUGShzss3wkJj8XgP/mpEC2vcXhB1jeBUDvtUq5yuuuE0JtguvapVx9yOGZp0/CzHs9u
	 BvPgCVNs1XHA/9b+U9Rr61mMGBi3HWe13bkAMDzU50EGLdFn6QJFSQ8InMly+9uPDog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=33LTJTRjP93wW/wE8edtK6LH7G1plRPheROeruHu9yk=;
	b=aMdmrpoXsuS7kn2sRk/yMtyhGo+OCpMQMe+6p3f3UpoezG5W6IN2kM7yzBYlJfbI2vY3
	 R7s6VrW2kbf5DwEK0oZaBqoZ2ooFnAH3IMpA2QZcuXk0ZP7Cb/pDJzcRqzmqlQ26mYGj5
	 Kybi4AvqzhSFb3EidnCgUzVSWnfDsrEH1wsMtvrJP8aHzm3vc1eW00AtomGiFqFfTf6xH
	 rBRUGjS8ZZqdv8L0piUp8kpky6PyYzqzXpGyT7O483cctOLYIapcbIwI1wXfp7V5oMBgE
	 ug73s2P6B/m+x/pTsxkZ9LLb+hdoi2+y8s7Atf+HNIK5xhANaRV9lfp/KC5z0SRkdAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nRV6TKYA;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05906606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 19:42:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05906606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nRV6TKYA
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-923f5ac8741so23264066d6.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 11:42:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797622924; x=1798227724; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=33LTJTRjP93wW/wE8edtK6LH7G1plRPheROeruHu9yk=;
        b=nRV6TKYACbxZfK1Ap4BUYfdVrMN7+gaeCY+KRSncAj8LxYZ8YZRn154BdcQ6cYL3LS
         yYHoRSgK6mmARWU0+J6KH66DGEQ1CnFjDjtSHxPBw/1vkqKQOGcWnnOGCQfaZBK1gZ+J
         jMmeqn1zEHOQ6f7+idKzW4sFLfi+2g5fZOmbnSSVwkxEyZbvMZwL70aYFVRzRAlqkqZD
         AJMvs1dtET2uHvhUne/R+kWpqfcDBBgVmFXbn9JYOubekSZCgasBfUOBsKBnddJTClmd
         q9+FKPVrt5oGmKWX0KmZM2Wrzox9yKrglt7sCxGpbzeIPtMk50FjWbld/mkD2C2eQCvL
         BL6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797622924; x=1798227724;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=33LTJTRjP93wW/wE8edtK6LH7G1plRPheROeruHu9yk=;
        b=E2x44ItuGhf2YMJrFv8dYt5kXkbGgOV54H7o7AUHyOEx7qhal1WyU6HOz9sH6WuQHk
         ytwlBe9JipEUGbKH7rQWckYSuJEdsF6wS+JwT/c961BSOavWvDeMmKAfhC+e3uKQEnGd
         W5gAmKkm15vQCrQn7iQXO3dA7y5L7aQR4Np/rI4mZaHWySnI2+rgCpYnZyl+5RuXscsE
         QINve9rmPjMnbBw46p4aE8f01O2Dwf//KtNWdpFOC0hby7w1LUHK2lrksePyn7OrFjld
         PO7wdWOS+EsCIHx7H3SJkygIeu6UOvvNWw+jWEPU8lIrHrBU8TBPeA9MfuAzx56NkzZy
         Yfmw==
X-Gm-Message-State: AB4q+uHFD0M5zwv0kfXHdtVzUzI5U1zzVSVQCNPSWXYEGfsT7DvqwSVw
	ERAKLVGZobzNBsTCqKedwMt3xS2JxZ8+TUCynF+2PKk+JQUftn6oCkOEqzL+SHaONx6dQg==
X-Gm-Gg: AZFdTZe8EdK4LEfddWMZRFwfLpdrQfmZYkz2cOkyQqXyrY5ljG5N0R3O5DTimaR1I+N
	SlEpzk/L6e1o88QgNTsvYUFVjqgoW7OxA5riS+I/b9QZLzC9mivCG1VyOfupjlU5h+/pZ3lYfIW
	cfOS7tGVGxal0uxN0aY2s0+QAACI0fM63lyTdMkdwnmHJ3BCP348vzXRYdwg0tabM2o0Bteq+mq
	ny5rfY/2C8I3AlhMlRDXrfBunw5kogQ9xu3R7zoRwKXburQS+szxn75NHDyh1e9DQiEBYSoYMyj
	HhXs6p6W3/bu17+VsV9g0TOQsVCjzlV82lFirARNz0pwMN5+9YVM+FIXjGbosvtIwASRN9TDiIc
	UDP/nFvu4IwQWE68rmkmIuIy29cbzhyqz7OoJHHj6bbrXfnpRSS9GV3vXrSGE6BM827QFq0sSrg
	0ryWvqz6eR0G8FVBI+IUTCuVuj9lLpr5Nw3QgMJj2qZTZ4CJBaxERbQ7KRdSP11s6bIDVP3BeKG
	t2VG4e5YuQwIJtDTu4NBvoBhyiiohLl79NrRQEDX6LYHkbhNtE/k1yqP1t2q6EmpzST7JNrbh6A
	IkbqWknC38hmoxKfdGixewQDufEMaR+aA5QFcMe+u+E6IVgDlA7tEmFECvpl32cg1/xHdw2mQtS
	QCxzzri/OeXjuev70cJF6xN1/Xw==
X-Received: by 2002:a05:6214:19ee:b0:921:db6f:6983 with SMTP id 6a1803df08f44-924534e401fmr126631266d6.38.1797622923688;
        Fri, 18 Dec 2026 11:42:03 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d3d17sm78248626d6.11.2026.12.18.11.42.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:42:03 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>,
	Matt Johnston <matt@codeconstruct.com.au>
Cc: netdev@vger.kernel.org
Subject: [PATCH net] net: mctp: unshare shared skbs in packet type handler
Date: Fri, 18 Dec 2026 22:41:59 +0300
Message-ID: <20261218194159.45-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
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

mctp_pkttype_receive() walks the skb and passes it to mctp_dst_input(),
which pulls the MCTP header and may queue the skb to an AF_MCTP socket.
When another packet type handler is registered for the same frame, for
example an AF_PACKET socket bound to the device for ETH_P_MCTP,
__netif_receive_skb_core() calls the MCTP handler with a shared skb.

mctp_dst_input() then queues that skb and __sock_queue_rcv_skb() sets
skb->dev = NULL. When control returns to __netif_receive_skb_core(), the
skb->dev != orig_dev branch dereferences skb->dev->ptype_specific and
crashes:

  Oops: general protection fault, probably for non-canonical address
  KASAN: null-ptr-deref in range [0x00000000000000d0-0x00000000000000d7]
  RIP: __netif_receive_skb_core
  Call Trace:
   netif_receive_skb
   tun_get_user

Even without an AF_MCTP receiver, the MCTP handler's skb_pull() mutates
the shared skb, so the packet socket receives the frame without its MCTP
header (3 bytes instead of 7 in the reproducer).

Call skb_share_check() at the entry of mctp_pkttype_receive() so the
handler only mutates and queues its own clone.

Discovered by an AI code review agent inspecting mctp_pkttype_receive().
Reproduced the Oops with an AF_PACKET raw socket bound to ETH_P_MCTP on
a TUN device alongside an AF_MCTP receiver. With the fix, AF_MCTP
receives the message and AF_PACKET receives the full 7-byte MCTP frame.

Fixes: 889b7da23abf ("mctp: Add initial routing framework")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 net/mctp/route.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/mctp/route.c b/net/mctp/route.c
index 96fd75ea791b..743481d8890b 100644
--- a/net/mctp/route.c
+++ b/net/mctp/route.c
@@ -1344,6 +1344,10 @@ static int mctp_pkttype_receive(struct sk_buff *skb, struct net_device *dev,
 	int rc;
 	u8 ver;
 
+	skb = skb_share_check(skb, GFP_ATOMIC);
+	if (!skb)
+		return NET_RX_DROP;
+
 	rcu_read_lock();
 	mdev = __mctp_dev_get(dev);
 	rcu_read_unlock();
-- 
2.43.0

