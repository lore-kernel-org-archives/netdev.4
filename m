Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796876892;
	b=4rgpOGteQ1Yzv2poGlGVF6ayLXrarElIDoWvmkXckQIyS7scJK63CqgVJz4VK6WcHKli
	 Vq9c0sS51JdoNoA6m5WtMYBd/H+AWRc/oyiaePSwl4lJX5gJLbDO3UyZ5x1gcoK3AA9Ut
	 Og4pXMGlMkkEua5T7azYiyFYIzHWK4dufiTRwqmn7F0guaAitTBDfHFpPo2LPp0hir5Un
	 e33GpLyqfncMzL1NQ0a9tPSEA1MyCn3mCX1Mbnmf40TIXVhxPFJ/CoRnQo7ACZAKcdqcp
	 liEeBNyoQ8nkGhhcuWR/2dlokiUGYOaxo/3bs/Yc5myzrd92msn5McDcSpiShV19SKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796876892;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gNMYwbsxpNEOHamHYSDK6Sh7KaR+QDAvluFwBxKtyww=;
	b=2EUbKeg6F5YlP9m8VKLAL0KGFuB9fnVpyYh1pE8gKeJOLJEcaSb+snW2CSJlPyj/ChfI
	 WdtKYuUbqtT7gMU9BLuwgrAEYt05bTiK4YlSKNMgm8umauZV+5+ODj9AHx1CwWvA36woq
	 SgCglOKQyHku6eCkxHY5dsv1B9cSx92+BYutUIfuk2S5e4ROceBopJonAS/Hrx7eQrd+c
	 yPBpnjr3yYJqX5rj9C+h2oJunhjJiGZwUL4NhHhtNfFV7WdaVHETCljFKk8mOFwrjS+ww
	 ykKKZRn5ekfX0/AeaUu+xmQRRWG4arK+vKhz7tD/BXMEAb3ya7vB4w0K1Pc3w+4K+2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U3YoI6wa;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3779606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 04:28:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3779606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U3YoI6wa
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso75392a12.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 20:28:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796876891; x=1797481691; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gNMYwbsxpNEOHamHYSDK6Sh7KaR+QDAvluFwBxKtyww=;
        b=U3YoI6waIT7reA7yl28Oak+ODFuSiCeHmL1yzJ0IlLPyTJgvH/lYSisY1lPAIEuVzs
         9Nt6dSYQxNXxEiALz74sJ0ip/Wd9936pFWzCTpKSjIzgQ0niFnc7wwwg9jKAXV3fxS1n
         Hp/tXCRGuq+xs4vGfOXWT5lCwT4D24V2pWFfsO+p5oALwTDax/kBUYlzVMDPZwzJJVOt
         VZRlL6pvQqzmcX6DjHYaeKNcEuYzVe7uOsG/C9f+/jee3X6oZtHOmho78hbd6MpCLkRH
         t6DXt/Fc/eVBcjBYR6DMxO4TVZ9LBpnHLtw8GJwcWU7P4rutiGyIusbg04GggjKWQVmh
         npsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796876891; x=1797481691;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gNMYwbsxpNEOHamHYSDK6Sh7KaR+QDAvluFwBxKtyww=;
        b=K69J53+Ph3YK28WpVUW72v3nRiZ3hLXFXbdznnK/mvHfP5HXiTmAHELWel+x7WfIh6
         xRy4RWUCJBsudbZg5E1ecSxEf7qjUN+oUDNpQl/SYJ+yXBc6d0nLnRuKqAsRuvXr/bk4
         OmKQne3rET9B7eU/Y+0mvdU0hmTflAeuwXOza2HOA8QrN3Um6wpWSClZQ4qBtDgGa67Z
         Pte4lmkV3HjHYGqYPFcZMNPZ/BcBddqhJzENm+S+H2kour+KeDhPNNE6Jw/cnt0v2HFo
         amyjeaf4TNd7hEwsU5O1UP1RYuIR7IAbS8qj0kNyc7k+fk/LcBbcrS7peJLe+1DWxJkn
         MiQA==
X-Gm-Message-State: APuU4Z8QuC7DjlvJl2/tXUS2Ey4/TcL8EXpA97GgU+DQ+q85g4F6qT9D
	pt3tioaIO07VX/kVsdGalSA9uqY6S330BDaf4p14vk5CnyyOhlt3EQHcB99vl8KuVeM=
X-Gm-Gg: AZFdTZeHdP1aHZvaCCHPv3spstthpOUIb47GTpVpOc2xTBIxOmSsgXqJ2yy2wp1ebuE
	I/oSLXxPEgSPw6s84JUsZNuW8YVzhNx37Bxwk7B3RLD8x6+f/y1rkwsXj0hiPy0C+Arf5TZErwB
	0YzLVhh1p30Fi3QeRvbPEcnj4H/m3r4LnF5qB/f4XcYwwn/xARSek1NTgiNxzQfK02AWzGpkaEz
	s9Ws5aVDGSd4jt7uvlvjchuW84NJXFlKB6n5BdHvz9B5+kYK9BUn75mYTWFkqDP5uhzdSK2uUlv
	t1VQdaBGjW1O6br0Jqht0x/eUb3yinOtdbdph2Khc5rdoEaIYwqUqjqkxUnaz8X8ZKqVTB+WYZK
	vfNzOgVtW7BJ6y5TV95nEB11ItKYRPty362ST+tFprW3Xkk65BzX/3lYQthf0raM09HK/m9/fkP
	riTn5PG2ZTEHk4MzYKzuw9l2AOhK4rPQw86zXkr9sjeVnLGuSe4gOb/YDOe9UWUcozba0eSC1yl
	lXWCLQGsrsreq6P6pF0iNCN1cRXX8is7oChIU+lxYB/PofaWjtBUmyembwMIXP/Y88zE6hv7JDD
	NbiQok29xv2RRTfPnEvwpg0H98sWUmTo0fu0dp5+0maMs4qKj8z/gbIjyh76Vuspp5CxZPojGdg
	Fmq4BTAhYSj/3Y0dHZhR5YCeUaHg=
X-Received: by 2002:a05:6a21:60c3:b0:40a:4b4e:e078 with SMTP id adf61e73a8af0-41c5aff8e77mr5461538637.23.1796876890871;
        Wed, 09 Dec 2026 20:28:10 -0800 (PST)
Received: from wr5220g5.labs.lenovo.com (n11212048147.netvigator.com. [112.120.48.147])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17473f884sm2573848a12.20.2026.12.09.20.28.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:28:10 -0800 (PST)
From: Yuqi Xu <xuyuqiabc@gmail.com>
To: netdev@vger.kernel.org
Cc: Samuel Mendoza-Jonas <sam@mendozajonas.com>,
	Paul Fertser <fercerpav@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	xuyq21@lenovo.com,
	lvsr1@lenovo.com,
	stable@vger.kernel.org
Subject: [PATCH net 1/1] net/ncsi: hold the command skb across the response timer
Date: Thu, 10 Dec 2026 12:28:03 +0800
Message-ID: <20261210042803.3044594-1-xuyuqiabc@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210042756.3044177-1-xuyuqiabc@gmail.com>
References: <20261210042756.3044177-1-xuyuqiabc@gmail.com>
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

ncsi_xmit_cmd() arms the one second response timer before it hands the
command skb to dev_queue_xmit():

	nr->enabled = true;
	mod_timer(&nr->timer, jiffies + 1 * HZ);

	skb_get(nr->cmd);
	ret = dev_queue_xmit(nr->cmd);

If the timer expires in between, ncsi_request_timeout() calls
ncsi_free_request(), which sets nr->cmd to NULL and drops the reference
it holds. skb_get() keeps the object alive but does not protect the
nr->cmd field, so the second read can return NULL and __dev_queue_xmit()
dereferences it while reading skb->dev.

The window is small, but not zero. Anything that delays the sending
context for a second, for example a printk() blocked on a serial
console, makes the timer expire in the middle of it. This was observed
in the field on an NCSI shared port, where the crash was a NULL
dereference of skb->dev in __dev_queue_xmit().

Take the local reference before arming the timer and pass that reference
down. Once the request is owned by the timer it is not used again, so
the single reference is enough.

Fixes: 6389eaa7fa9c ("net/ncsi: NCSI command packet handler")
Cc: stable@vger.kernel.org
Signed-off-by: Yuqi Xu <xuyuqiabc@gmail.com>
---
 net/ncsi/ncsi-cmd.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/net/ncsi/ncsi-cmd.c b/net/ncsi/ncsi-cmd.c
index b3ff37a18..09a957987 100644
--- a/net/ncsi/ncsi-cmd.c
+++ b/net/ncsi/ncsi-cmd.c
@@ -321,6 +321,7 @@ int ncsi_xmit_cmd(struct ncsi_cmd_arg *nca)
 {
 	struct ncsi_cmd_handler *nch = NULL;
 	struct ncsi_request *nr;
+	struct sk_buff *skb;
 	unsigned char type;
 	struct ethhdr *eh;
 	int i, ret;
@@ -389,6 +390,12 @@ int ncsi_xmit_cmd(struct ncsi_cmd_arg *nca)
 	else
 		eth_broadcast_addr(eh->h_source);
 
+	/* Take a reference before the timer is armed: the timeout handler
+	 * frees the request and clears nr->cmd, so it cannot be re-read.
+	 */
+	skb = nr->cmd;
+	skb_get(skb);
+
 	/* Start the timer for the request that might not have
 	 * corresponding response. Given NCSI is an internal
 	 * connection a 1 second delay should be sufficient.
@@ -397,8 +404,7 @@ int ncsi_xmit_cmd(struct ncsi_cmd_arg *nca)
 	mod_timer(&nr->timer, jiffies + 1 * HZ);
 
 	/* Send NCSI packet */
-	skb_get(nr->cmd);
-	ret = dev_queue_xmit(nr->cmd);
+	ret = dev_queue_xmit(skb);
 	if (ret < 0) {
 		ncsi_free_request(nr);
 		return ret;
-- 
2.43.0

