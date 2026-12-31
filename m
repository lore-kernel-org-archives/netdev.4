Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683289;
	b=D9pv6QGf/kwKEyqkwJmJ00OaF8uxQuQD/MQr+KvKIE2fxrmx5e06l1RTj8mOiAI268hz
	 HfooP/Tj3IUubqSSaK9AKDdgNswq/OPNrcmmG73WxxjAkKWxdehn2yfnfg8bS/sbWzDOz
	 7lusXp73gyeX+WlcfCde1XId/wtRDSLsF1t7n1U9sJHsWNais5NZU5jVWo1IENmKObkmF
	 Z3AWxhjkhWXoksYb2QjmydUTnm28pIn8jK6LPox+P2IaEhOeHg532K91I6KNEDr9eX9cP
	 NeGkSFFQEPPOEp4Bfu9BgNuQPnB8bWKj2cuHRT4VnapDAsIr3wbkf4i5qVAYKy9SNgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683289;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=POqYvMMxELCdzXuB0lcFeO1K0E6QodlWzw63F90PqEE=;
	b=WNF8AacxFxRr8ND8fzGCcgg0Aw/svg4uCvslMOeSUMa0HxRujQn31xP5g/KaWBITHXNL
	 bCoZUPW2enXh27RJOd/S7caQLD2caoXcvkqt2UC0drcp8nNJK6lrZkc4Nlkq/JHNUH3TZ
	 lTj7dHv/D6dE1bkxtgcDwZ3Ck7erlfcPmgYIE4IvOIh1AjRQtIGbY2OiAYlMd6S7LeQj9
	 AuWH0DKffHkP53bizvr+6y9lBmBYwo1iin81BQXTzXTb4U2UZkDILnw1yVS0vAAbAeO2j
	 0rKFeK6w+zIXnGP7ToB3OoKG9dOTibUdxoWq5RtiIb0GUPkyPXvV3DOCJeEC8YIflIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fbWbrc18;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D52A0606A696
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 02:14:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D52A0606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fbWbrc18
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=PO
	qYvMMxELCdzXuB0lcFeO1K0E6QodlWzw63F90PqEE=; b=fbWbrc18fdNtA8dWUL
	HDJECFpbD3x0fNr0oy71+nZprnENYmuTpw6WSqNcL/dPvvI1SVuw3v+VgJYKRmmo
	bD/SQXZDbDBxHjKP4MJPh7O3+aWp9xHwXD81E+2BBvyJaHhLehBd2+qxhmYu5rOs
	IN4vIVsvVw38Up6pC9cIxx1J4=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3v3p5ujVr1MLBSQ--.6815S2;
	Thu, 31 Dec 2026 10:14:17 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: netdev@vger.kernel.org
Cc: courmisch@gmail.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org
Subject: [PATCH net] phonet: drop frames queued after PEP disconnect
Date: Thu, 31 Dec 2026 02:14:17 +0000
Message-Id: <20261231021417.1002222-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wD3v3p5ujVr1MLBSQ--.6815S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ur1Uury8Zr1kJr48XF43Wrg_yoW8ZF15pF
	yfGFZrKrWqg34xJrZ3Xrs7Wr4ruws3Ar17Cr4q9w1fAas5Xr4SqFW8Kryjgr47Wr92kayI
	vr1DWan0gryDZrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jFwZ7UUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8hr0A2s1unp4LAAA3V

pipe_do_rcv() changes a pipe socket to TCP_CLOSE_WAIT when it processes a
disconnect request. If userspace owns the socket, later frames can already
be queued on the socket backlog and are delivered after the disconnect when
release_sock() drains it. The BUG_ON assumes no frame can arrive after the
state change, so this valid backlog ordering can panic the kernel.

Drop frames delivered to a disconnected pipe and account for them in the
socket drop counter.

Code inspection identified the assumption that no PEP frame can arrive
once the pipe reaches TCP_CLOSE_WAIT. A QEMU backlog test held the socket,
queued a disconnect followed by PNS_PIPE_DATA, then released the socket.
The baseline hit the BUG_ON; the patched kernel dropped the later frame.
The test used a temporary in-kernel hook not part of this fix. No dedicated
Phonet PEP selftest covers this path.

Fixes: 9641458d3ec4 ("Phonet: Pipe End Point for Phonet Pipes protocol")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested: In QEMU, an in-kernel test queued a PEP disconnect followed by a
PNS_PIPE_DATA frame while the socket was user-owned, then released the
socket. The baseline hit `kernel BUG at net/phonet/pep.c:342`; the patched
kernel completed the same backlog test after dropping the later frame.

Reproduction material: https://gist.github.com/shaos26/28f12c7c00a3ddfb369c1ce21fadbeaf

 net/phonet/pep.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/net/phonet/pep.c b/net/phonet/pep.c
index bd1cdd00edfa5..a2418ee93da58 100644
--- a/net/phonet/pep.c
+++ b/net/phonet/pep.c
@@ -339,7 +339,11 @@ static int pipe_do_rcv(struct sock *sk, struct sk_buff *skb)
 	struct sk_buff_head *queue;
 	int err = 0;
 
-	BUG_ON(sk->sk_state == TCP_CLOSE_WAIT);
+	if (sk->sk_state == TCP_CLOSE_WAIT) {
+		sk_drops_inc(sk);
+		kfree_skb(skb);
+		return NET_RX_DROP;
+	}
 
 	switch (hdr->message_id) {
 	case PNS_PEP_CONNECT_REQ:
-- 
2.34.1

