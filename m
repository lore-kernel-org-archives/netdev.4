Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798405520;
	b=Q9b8YTUl5FpXBG5YkfM6T2hib63rnepAsw8MKtQUdbzNfEjW5lvQoLQK112BgCWu4g61
	 QTzKPb9Mow2PTjRJ7mrQ+B5XVBqvRyVwO4St64xdVTBKw++uyW53/ZiVvCpma0JVUAwXJ
	 K9ovr0xNZInnFnImz//NGUja0Yp/girEe6HwFXuMvHc/AG3j3rxJKMZZIMkbBq/kME0Jt
	 sbYgpiO/NNZAE6ylao6jBtaQGw8vTKPKzjtRzwEJAn3GRFbzUb+/gSLOuQO8yunEO5Lgq
	 sCA2A0zsUJzt0+hMbJTMO/uZqHljY2lNCVN2EWLkCYMPGs4Z+1ngsBa3ZwsStG/p6wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798405520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bYuhVYMqonbzLKevn824KfksCjweW0ZEPgiam0ZPAZk=;
	b=n1+d/HImAPB3dpjgFclhkAmXrOeqE4E9Mf4+c0LqvLlG09wA0CK8Or2Z8R0UlF2F/3OD
	 a729vA4a1EQxlq4m9xfaNoLPWY/ChwI0IEASyssc+EgUDtkfTR7/V3UkMihSR8RD55HkT
	 LSRPjNkRRLnToRhXnm74q/GhZiKrc+QDC8wNJtDk/DgsZPm4/DmBbOUIl77BK6aazU4/O
	 vcgR1fvbJqT9qE3TPFPkWlW4gJtChrvmTAKEmeKRAIx0E+BsO1zrNVfxDb1Drlwlj8579
	 zEOFpHds/XxcUq38F3yoOfL0kkFaTCZKvnq3w4d8f2GmKjnHTwywoMZ7TiXIfLFGFDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bjSUnpvK;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 740D2606A31F
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 21:05:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 740D2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bjSUnpvK
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b8f73b7093so43420477b3.1
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 13:05:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798405519; x=1799010319; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bYuhVYMqonbzLKevn824KfksCjweW0ZEPgiam0ZPAZk=;
        b=bjSUnpvK2UkxEFtY5Up8wFXKA+uNLEYIpXdfMNfeBFlWrMQeny1LSjM/3xMyHxb4Qt
         iM3uogOjtmeomScC/pRpeJte7hELAc0C9saTfj35gUC+FNsCl/6i1QmOYmOtF0iwJ+F9
         3WeP0Buee7Hw2QnKz90Tp4YzXKJcuNzS2GPJlYEjRPRD3ThUlOlFzzgt9BSppy9Cge/A
         Iu3++8abuZ8vANCdv7sE0POsSJFXJxwsyzviGYW5Jb0L67NhHFoi3lEGzWVSzbq6ANFM
         Iu3YBjhpre0u9AAg2tj79lir9BJSq++aVuI9MqcY0Rh5RdY2NRO94t8wAvQFS2k954zr
         56xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798405519; x=1799010319;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bYuhVYMqonbzLKevn824KfksCjweW0ZEPgiam0ZPAZk=;
        b=EILlz5/IZAQzGLozhxVyfJgprGtVM+3uBa9jpZqVNBk5U958fFUPvQhYQ7N+oKVbdO
         2veVXMB8aztQxZ3ILG/egRBZYC/n5DPwzDK36oMU0c0zP747THYzWQC8hN8AOtKMOQZN
         QyhA4hdprVJZifs6eeoY2901QawuhAIFVyNeVeOrKvGBijMjTTuXMskhXjs1wvIEbArn
         MRwMk2r21MSFDTS2V/mTXjtJDss4AlPQuWHHpl68ijJxo8OFNyOpA39gWz9pw12U1eqq
         b/Db4crF75vS/6UhkOHxnrFoECvaC8rvUOnfi+RKdictGHLeehiVLPrCpWvxqIpPptdd
         OhrA==
X-Gm-Message-State: AB4q+uHH4wQsjBdC1hcQ4gE735H41d62oFNrnhmkSkH2NXkZSpoJjwlS
	jVzw1qksQL/Xw78Lhx4v5bVrGORcxVJIfK284HHzUI842qZmk68et9kbhtxiQ3VE5nCP7w==
X-Gm-Gg: AZFdTZfh5AwI9+4k2QG+YmaoQ6PKYu/NZqbmJsx3ALfBcQBbBMAhs9AKThd+LHQwZgk
	pHm4OuU6T6aJ6ITHYLjSj3Lk44VvPXblk2s6Xylz555KiL0g7ncrYnJMV+oRy10qK5KXsnh0+e1
	9oTWRxMahD+oozyCq3oPUnhAM69Ochdur2cPxm259J6fwnyOnNhh/+LJ/CHLJm85+S4GM2T8v5H
	cs5JhDNyUIW3oW0NqzTG92W2NQbHaqcqfinsilDugOck/cikunwIH7eiQOSmu8awycypUiD5cVA
	WQmdLWMtKsbArO7u82DPQkj0S5S6G2XE7sr7TseIO8EGKtQE4PV/Nfk4TljBz3/RDQNwQRAcLEN
	vD2jdplBVDVu+IwuWoEfZr/Sg7ifWN3G2yHFU5au/2cr9LUioIeXNTVWpBUP2XTRRA/sgV6Kc/a
	3lJV7Y/xXvRmJf177M7oMvSC7DotzhCG1sQniISWMAlUZfKl5ANFlrp1Fxnsk1snPwWrZp8rt/a
	53bakwkgdkXN3ZuTGbSQcPUQVKKiKpdGYfWpQKkzh4jtyUUXkFx+MZfQECBSnr1JnR18LDktKjL
	6NM/yFCRJ4Itskw8KR33ZD6rVFSScxbES1xODfnxRwdnRuMCDOz/C79BO+JaAUnxNwAi4i2Ca/E
	=
X-Received: by 2002:a05:690c:7107:b0:8b9:49c6:d325 with SMTP id 00721157ae682-8b949c6e9b1mr20042127b3.63.1798405519495;
        Sun, 27 Dec 2026 13:05:19 -0800 (PST)
Received: from VPN-156-211.vpn.usf.edu ([2607:fe50:0:f802::4046])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2d3fd4asm113343817b3.5.2026.12.27.13.05.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 13:05:19 -0800 (PST)
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
To: netdev@vger.kernel.org
Cc: edumazet@kernel.org,
	ncardwell@google.com,
	kuniyu@google.com,
	davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	hkchu@google.com,
	Juan Agustin Niccolini <juanagusnicco@gmail.com>
Subject: [PATCH net 2/2] tcp: fastopen: do not queue SYN data that has a frag_list
Date: Sun, 27 Dec 2026 16:04:58 -0500
Message-ID: <20261227210458.69889-3-juanagusnicco@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261227210458.69889-1-juanagusnicco@gmail.com>
References: <20261227210458.69889-1-juanagusnicco@gmail.com>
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

tcp_fastopen_add_skb() queues the data of a SYN or SYN-ACK without
checking tcp_mem, no matter how much memory the skb holds.

The peer can send tiny IP fragments that each make the kernel use about
1 KB of memory to store 8 bytes of data. A SYN with 30 KB of data can
then hold more than 3 MB, and they can repeat it on every connection
they open. This is a problem on servers that have TCP Fast Open enabled.

Fix this by not queueing the data of skbs that have a frag_list. The
peer sends it again after the handshake because it is not acknowledged.

Fixes: 168a8f58059a ("tcp: TCP Fast Open Server - main code path")
Cc: stable@vger.kernel.org
Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
---
I tested the patch on net c7e9456f54e0, in a VM with 4 GB of RAM and nginx
with Fast Open enabled. The attack took TCP memory to 3797 MB without the
patch and to 448 MB with it, with tcp_mem[2] at 383 MB. The data of a Linux
client whose SYN was fragmented on the way still arrived, and KASAN
reported nothing.

This patch applies to all supported stable branches and I tested that
it stops the attack on each of them.

 net/ipv4/tcp_fastopen.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/tcp_fastopen.c b/net/ipv4/tcp_fastopen.c
index 3677d9f79de8..835de3d2ead3 100644
--- a/net/ipv4/tcp_fastopen.c
+++ b/net/ipv4/tcp_fastopen.c
@@ -252,7 +252,7 @@ static void tcp_fastopen_cookie_gen(struct sock *sk,
 }
 
 /* If an incoming SYN or SYNACK frame contains a payload and/or FIN,
- * queue this additional data / FIN.
+ * queue this additional data / FIN, unless the skb has a frag_list.
  */
 void tcp_fastopen_add_skb(struct sock *sk, struct sk_buff *skb)
 {
@@ -261,6 +261,10 @@ void tcp_fastopen_add_skb(struct sock *sk, struct sk_buff *skb)
 	if (TCP_SKB_CB(skb)->end_seq == tp->rcv_nxt)
 		return;
 
+	/* A frag_list can hold much more memory than data */
+	if (skb_has_frag_list(skb))
+		return;
+
 	skb = skb_clone(skb, GFP_ATOMIC);
 	if (!skb)
 		return;
-- 
2.53.0

