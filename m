Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796887847;
	b=CIDPeD2dz02WHxa2UdGM9bNtxkTsUQoHwnYDmV23pVnUmnFaTCS5uFT29wLTsoTWRiiN
	 3dkv5RI0C/kAXZBm/6F5IfioLyMlwH9xanG4IyLEJOfUnwlCXkmMSO2g8NR8hfEzPEcTJ
	 AyaLuALoIZOprAs4aL7T8bh4JUNe9OX/NQFgGivPcCHToAyuFjzI1IHu8ic6ddSMzDvBn
	 Wvi3pNnFCoO0zi/Dmqm+RZ4ULL7hiVuaEjbr7pfahxNwpiyNZoc2tsAzu8tyeS0XIsRr2
	 3789Odbtg7J/YSuBfMII3fA4Zu05/NocVCUxjitAp0aBUYh44bGzGQ50FMCYhArc1Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887847;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7D/GeuTt+ZKr/bkkUr4QpYZSyZT3vwnp6qW684DEZyE=;
	b=q/YbJE5kSJf66LHgpwhM/qLTbUU3UVVng0qxdxWvp7SW+wEH5mTPIblT7ukiVMsxXzeG
	 rHgr5x0L1jL8nepqIJAm8oNTVbU3xMR4W+RLp/BTQtgumQNvLLqUQhWq6eBu9in4iEHGs
	 hn62dMDoTFX4iIfzpWa8Lcr420h2+H8iChH/zFsLtoD/FBIYxt9f1ZnLywPqEy0ZQkhux
	 huKl54Rut87ZJRenVkDG0SCY7NF6OaL6oCEKS/rhknO6ASfettkAW/7FHTYVGzP3keA79
	 QOl78EkqxPt9mu7vB60K/fndqWTSNebsufy0q9OEjKrVxM2O2Zlb6oH5TemcLmSIkpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PorzOQMd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3927606A325
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 07:30:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PorzOQMd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA1C61F00936;
	Thu, 10 Dec 2026 07:30:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796887847;
	bh=7D/GeuTt+ZKr/bkkUr4QpYZSyZT3vwnp6qW684DEZyE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PorzOQMdGf/LXHnpQIvB3bSetfFtirHLc9mMZQJZbXzdcwm/iaeo0mpyemX1Sf55o
	 kDZmV/7D8agqcKkqgFbs8o1QFlHgU/hoTXozAwSvg4zbS5XCYgItYgb/AJbKHUKk1Z
	 /nwYnqdaBIU9CSit+i2B49OFSV2iLAKoCfBxQfQjbjjx+/840YQFOU8kOBBfdxlgRr
	 5ExxEbEeDZI7KVlabLYkyzKl2wclpJY9dA22VsjZpgVVvN3CiFGROqf73aM73jY/KS
	 Z27t74Se83clOsVhkSCh2cl+WWF4kCTghqEkU0cHa0mC8dTQyIgoj6NzIeZJfXpPIc
	 uMTCiHFQU0cAw==
From: Mika Westerberg <westeri@kernel.org>
To: netdev@vger.kernel.org
Cc: Yehezkel Bernat <YehezkelShB@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Sanath S <Sanath.S@amd.com>,
	Basavaraj.Natikar@amd.com,
	Mika Westerberg <westeri@kernel.org>
Subject: [PATCH v4 4/4] net: thunderbolt: Free partially completed skb when the link is torn down
Date: Thu, 10 Dec 2026 09:30:29 +0200
Message-ID: <20261210073029.202930-5-westeri@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210073029.202930-1-westeri@kernel.org>
References: <20261210073029.202930-1-westeri@kernel.org>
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

From: "Mika Westerberg (Intel)" <westeri@kernel.org>

If tbnet_tear_down() is called while there is a packet consisting of
multiple frames the net->skb may not be released in tbnet_poll() and it
will be leaked. Fix this by freeing it after NAPI has been disabled,
both in tbnet_tear_down() and in the tbnet_connected_work() error path.

Fixes: e69b6c02b4c3 ("net: Add support for networking over Thunderbolt cable")
Cc: stable@vger.kernel.org
Signed-off-by: Mika Westerberg (Intel) <westeri@kernel.org>
---
 drivers/net/thunderbolt/main.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/thunderbolt/main.c b/drivers/net/thunderbolt/main.c
index 4493cc008ec9..f971d4dd290c 100644
--- a/drivers/net/thunderbolt/main.c
+++ b/drivers/net/thunderbolt/main.c
@@ -420,6 +420,9 @@ static void tbnet_tear_down(struct tbnet *net, bool send_logout)
 		tbnet_free_buffers(&net->rx_ring);
 		tbnet_free_buffers(&net->tx_ring);
 
+		dev_kfree_skb_any(net->skb);
+		net->skb = NULL;
+
 		tb_xdomain_release_in_hopid(net->xd, net->remote_transmit_path);
 		net->remote_transmit_path = 0;
 	}
@@ -730,6 +733,8 @@ static void tbnet_connected_work(struct work_struct *work)
 	tb_ring_stop(net->tx_ring.ring);
 	tbnet_free_buffers(&net->rx_ring);
 	tbnet_free_buffers(&net->tx_ring);
+	dev_kfree_skb_any(net->skb);
+	net->skb = NULL;
 	tb_xdomain_release_in_hopid(net->xd, net->remote_transmit_path);
 	tbnet_connect_failed(net);
 }
-- 
2.53.0

