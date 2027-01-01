Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798845742;
	b=zlABcf59yaO8u1uiW2RyemH947xEzu2H7DZRA1yNU5WIIiMXqOVxk1IS+Op/WZriIAlh
	 PFgMirRJnbR6SOnt2MF1XihW9clS5frXS4MtFF3IViyVrDo709sm+qnxj1qeN40+3ie4v
	 ReT673dYkdrMBF44p7r5gNK8AXycX/v4ILvM6bZegzyL5IuxsY91MqLPrvVAcmpCLp0ll
	 N1xfTxBVAHF65ZD36HtwG6dwrgmqSGxCNx/eC6GX3v2MsvwuzeAPCoL78sOG4g01muMPw
	 WHj/jro3u5ubig5Khfsh9s3GJi8I7+GsVFni+FTDVx1bssowPFI5qYxD0/BtsLaW28A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798845742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vahGil8YdjdX8F7jKu7+2BNv6unY2IuIagY7i7iEXqA=;
	b=zVmSglb9Ef40zmHyIueOHkfATyL6EL0qjUy1Rb1p+K9XVVx6HaM3pQ43OUTBPo5Anen2
	 Adtt1ykc7yeqqXYDwnCbqKoo+OYXODFmygcBoP6/Ug/cc4D4j9CT5qsawMMd5rw3QxgXD
	 a0yeYqib8uXhoXIwmhmAWSZBDayekRTkO7nYKCsu0yMyZn2qVXvRlEbL7v3rAoGWHK1ly
	 rcxtEpp70uqAdU2g4ikIa6lKpVX1b254n1jiG8D20SY/63YLrCNQzf4j4i/5p0jivncQ8
	 ila2V2HZfzqh2IkzT4tYdvWl0HcN+0OfkJOe9HAc659IyHxkQgvld+6yhTAyLs77cQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dLfIcvXq;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 190B5606A683
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 23:22:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 190B5606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dLfIcvXq
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b8fcc245baso80683007b3.0
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 15:22:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798845741; x=1799450541; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vahGil8YdjdX8F7jKu7+2BNv6unY2IuIagY7i7iEXqA=;
        b=dLfIcvXqovIT+WQGZPjOMTNs9viASi90k0t6HFlJmd99mCK2aXcUNnDZk491XpeR9r
         ZPdiLXPvphKaImciCTH056HXBETlIyOetWm8rDt+hNufxmdvWm2Y2P1w7Yu4xjkZr3Sy
         Y8a8c9EoYng7/cx4rO1DaPrSu5lc3ZchLDNTr2ccI7WsPtHDJzAygy8jLrxv15Eh844R
         I5E5O/adGXLvQ2gmkRaVC+t1BXcRelBpvishnN3Qv12KYlmH6TAfwZqxbuCEFetwtprz
         WtKiq/M93xd7X/0YdrvGwj7Q0Fx3xZQ1foLTyQ8saQ5fNQ4tM/epwOX3+y9vqYje2qI2
         X2Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798845741; x=1799450541;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vahGil8YdjdX8F7jKu7+2BNv6unY2IuIagY7i7iEXqA=;
        b=VlIs6XA1AUBdUU2JTd4/QDs6HN1IiNm7QYcLkrRCJDlO2lkAk0y0pljgriO/zBBZrQ
         6XBmil1VxeikuuG3Rqfrd6a4GaHqURr7CJms6Vr/FeSb9Iz4HJ66XQSE3k/mIOyLCcmz
         6dudN+wUsXCX3tuazMQ/1YULolwIYTYVPhrAyKvLD0SLO4bMlSzcb+0XJDfVN4T5kuMa
         yo+lMkuCy//HRlxfc7+fgOXACrR6izjWThAlc61LpG9t2APoPwA85cVPV1YIcvOrR/UJ
         Zd/gWLF7Hlv61YB1Vr+hpp6HUakrKw4/SbW9X2u7GmdZK691FC34kfjId/zmPiq8DvJf
         E+hQ==
X-Forwarded-Encrypted: i=1; AL+hErEkTu3/WXV0nS0lVuUFKJMKz9lQOWZWOTrBFkuDqlWcryJZp00VX8VMzgn4HxvjiS07QP/srRQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3V5WHwkI0o+Sgp5AyOv3HyPio7nnJyZ4dEOwoDLK4aVIPwg1X
	YIuHbD3nAdl+JKo0Hp0sIbzwsj3Dr+TZR2tyy8UnA1F2jUMVw7PeEhxs
X-Gm-Gg: AZFdTZc5Z2MXOhiIOTbPoj3GCcFtpJvVenWlFXHmtOF8TFJLIvAsUW+r0yqPGkOh1q2
	cIBva0xEcaPT/ZCmXD7atrc2ZjKTGvewNBBFBDZEbqeiakXMYaSG/BhvDFHFwWqGQWb/q1Syvcm
	Uy8bzPPVqVGmJtng7ejYsMUNuADNIbyQvMEyXw6c7G3Lc3Y+p2xyGpnhzsSOPsXTKd6MjVglwxQ
	EyxMcQ9xpDErz95iS+jgXSqDQU6Jgn7iTrYwCt7c23BD+O81IbWoU8y3HRtKQRiTqkan4OnhP6e
	pd2W/TR/hIu/lKyIXXTJqwDjWQouuIs0bVj0P86gqqpYdYYsyaQ3edw0FFjDJJD4JBNXpMXwA3a
	wZO0NWdZ7nTH72ZP+G+hwdoaJtYE5QK1BkBlgFdoqTCiOsTQMVEQl1QsJXYRHeOzyHQiLLE15W2
	rEQxoH4GGyWaCUP4hZ4tLNzoORPpAdEb0JNF+emn6uD3/LOta0Xqx5XK1kKinEJNv8VD3jVjZqn
	0lpYqEBcjz+cZ6sfYZXldaNwFgo4g29lqS1KNOC1xYvO3M3v+4b3WSrsMbwsjDnnRiwTMeEqlX9
	S/rg5kJ/7G++6k2y5ImVSjVHjkOwd8nVN663wv+MJ1IpDTWwbjODL1tw9JhPr97Y/xyXFQ==
X-Received: by 2002:a05:690c:800e:20b0:8b5:6873:52c2 with SMTP id 00721157ae682-8b918e413efmr71476397b3.0.1798845741012;
        Fri, 01 Jan 2027 15:22:21 -0800 (PST)
Received: from VPN-156-211.vpn.usf.edu ([2607:fe50:0:f802::4046])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ef25dbsm178656447b3.34.2027.01.01.15.22.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 15:22:19 -0800 (PST)
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
To: edumazet@kernel.org,
	ncardwell@google.com,
	davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com
Cc: kuniyu@google.com,
	horms@kernel.org,
	chia-yu.chang@nokia-bell-labs.com,
	netdev@vger.kernel.org,
	Juan Agustin Niccolini <juanagusnicco@gmail.com>
Subject: [PATCH net] tcp: use negotiated timestamps in tcp_check_req()
Date: Fri,  1 Jan 2027 18:22:12 -0500
Message-ID: <20270101232212.25874-1-juanagusnicco@gmail.com>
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

TCP can queue a child without waking up the listener. If
net.ipv4.tcp_timestamps is turned off during a handshake that negotiated
timestamps, tcp_check_req() ignores the timestamp of the last packet,
because tcp_parse_options() checks the sysctl when estab is 0. The child
goes by what was negotiated, so it still checks the timestamp and drops
the packet if it is too old. These children stay in the accept queue.
Once it is full, new SYNs are dropped and nothing wakes up the listener.

Fix this by making tcp_check_req() go by what was negotiated too. The
packet is then answered with an ACK, before the child is created.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org # 6.18+: c84d3ccd714f: tcp: record the TSval of ACKs sent by a request socket
Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
---
This is a sibling bug of "tcp: challenge ACK for SYN in SYN-RECEIVED",
which is already in mainline:
https://lore.kernel.org/all/20261226005547.52121-1-juanagusnicco@gmail.com/

I tested the patch on net 5622dfedaf51. I turned tcp_timestamps off during
backlog + 1 handshakes, then ended each one with an old timestamp and
1 byte of data. Without the patch, accept() and epoll servers, nginx and
sshd stop accepting connections. With it, they keep working. Handshakes
that end with a good timestamp, or with none, work the same with and
without the patch.

With estab set to 1, tcp_parse_options() also skips the MSS, window scale
and SACK permitted options. tcp_check_req() doesn't use them.

6.18 and 7.3 need c84d3ccd714f first. Without it, the TSecr check can
delay a client that sends a keepalive before its first request. In 6.1,
6.6 and 6.12 git am needs -3.

I found the bug during an LLM-based audit.

 net/ipv4/tcp_minisocks.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/tcp_minisocks.c b/net/ipv4/tcp_minisocks.c
index f2d0836ddb6c..a6d962305222 100644
--- a/net/ipv4/tcp_minisocks.c
+++ b/net/ipv4/tcp_minisocks.c
@@ -708,7 +708,8 @@ struct sock *tcp_check_req(struct sock *sk, struct sk_buff *skb,
 	tmp_opt.saw_tstamp = 0;
 	tmp_opt.accecn = 0;
 	if (th->doff > (sizeof(struct tcphdr)>>2)) {
-		tcp_parse_options(sock_net(sk), skb, &tmp_opt, 0, NULL);
+		tmp_opt.tstamp_ok = inet_rsk(req)->tstamp_ok;
+		tcp_parse_options(sock_net(sk), skb, &tmp_opt, 1, NULL);
 
 		if (tmp_opt.saw_tstamp) {
 			tmp_opt.ts_recent = req->ts_recent;
-- 
2.53.0

