Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697806;
	b=dWVLU0fGT2lyAnThqdmAl4n9g03jcyavSTGD6d0lw+7N1kowiIadN4691daO1X8FHR+w
	 n0RZvvevWK3f/ktyVCaBU/2FQDLlsPtKJvGu9JdMAuu89KJhDd1MPzdYt2igBjxx1JOlv
	 A4l21NfoNnLmGbSlsjZJUyKmdIFx3rN+s8WhS4Sj7v/s/ypr41ZYioC8jInsHT18T/CtU
	 8kZi2UY2jmCI8rcWcZMGeRdfN+QDlToAoMJ8n2KcfGyVEfNiObLnLG6jKcs13+5mBWKnL
	 I3/5iP6ofzci1UsnfTyPOQDLTtintH4elvmlELFhKQkHqEBXRMn/aNF5rlgujJrDWGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ziF46zQYiBj2opNui5A7/4qyvEHOKljDXBcM3W6DYcw=;
	b=Lzf4CnXu/GlRkPp5w59QJ3obI1Qlpe3kX9RbEMWqo3/YRjiKuzbnd5mNJRaI7hZfr0/F
	 F8SHjYstSYmsvfsXiJ9e4/qpaD0jF7/CbF8WT1Iv5zXEJGv8uc9XvQhvyZ0PrRpXRPCMx
	 hYoeb5LIJatzFIALGu8Ceif0BbezYm/tVul2K7dWCe52m4C/VKRIONF256heTxmbPV8ia
	 9sAMp2e8PfsP7odRi+FB38ynE0+Y0VctBJII+e4ER6d+eiP/oFMcoUStdPLBftdwgNLtz
	 Mu4gKlopJvbayzjzlKzZREswchY8q6T8RwXjGnz5ibZcYyX2WZT2sFzzIjP2nYNuIOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aq4+guDL;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3426B606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 02:43:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3426B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aq4+guDL
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1aefd1bf74aso375979c88.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 18:43:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796697805; x=1797302605; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ziF46zQYiBj2opNui5A7/4qyvEHOKljDXBcM3W6DYcw=;
        b=aq4+guDLJcbLTd9oM0LCbthega3fdU12PckRmcaP5nTNcX1RWDil9rKdJRcz4LMJvL
         I9kJG/7AJjzOTvBeUVBo9L7eCIuRhzWjTWTKYHQuPFddRdLwVY+yjp6w1t9AdUU6wL2y
         WhRh1bNKQqVh1Pj/tc75LPyZFfsqDv3Ef6jHhdhJBCT6NYdqV8h9i9rerScN3gvLTRta
         pDMTwNSI9be84wWftfkwO7am5oFnxYbampIybsoEWWLMxNg9Yx7y37hdB5y4b+2lva6p
         BfH1aB5WrYLo2IRRoTzuPI5LVbcImjTp9dS7b+O9Tid/WrBZST8YoW48b3viG4btib6c
         BEWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796697805; x=1797302605;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ziF46zQYiBj2opNui5A7/4qyvEHOKljDXBcM3W6DYcw=;
        b=vJaS+dku/Eg6gMx/inNP9yIaHEnpRfhSI++aD3Yrpk0Ms8cAWl9RaOy27IKIqnA5Zg
         ygMAu+qGferiiJB7z7xC+ZKTJsts29YsQ2aLI4veBtnjMk2GjV1lcB2/0l3JZIn+lLca
         7ITjWeh0l8TxLNCSJjvFbUFGTp8Mp1jyncatZmI5jgyB6yrEYEE/hcTrTvywosrA/sJz
         oIKqQyFMhhdiYvwAgcFwlHjvgog5gqH0YwozJp4wTlxZ1qQ6EVCNt9Vh7HpkrzFUuCMF
         cn8dbc8qUTDrhI0t3E8XGns3p1D35uFqis1FjyAEybqLByY1+tL78IQi1GY2gvHJqJLw
         rjRg==
X-Forwarded-Encrypted: i=1; AL+hErFc2DBICsFWBwweZT+rJdYMxN39g19NVis/dl+DLedcE2kfD8j53RiqyCIIUXp6uqv9V5jXGm0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8DRr3BONHPVilNEIw3qxb5mC9TBcabmh2MFj4IPWz//+yBYeCa
	WGO0W7CJzS4vrRr4pdte/zdAjqxQSf6CITe6sgaPD7P1KG48WsrwusMe
X-Gm-Gg: AZFdTZfIvSdrt74BF3NK3uPtwWr9fer1wIGnuM5vh7EHcrPfzg1z208KGHx0Yirfz8y
	5FIOXFU8fg05CKdm0K5EQdOLHDJrSzTPLd/vLvGmfn0ZPK27QB/JPUwWX4m1/LX4FtkfdwHGEZT
	/015mnNwYNOG/9NWfMW0mQXoib2EvCpkkswGd6UhyoKI3ymI+0ebQwU8cHFU7p+rfT0qZ6vpPPn
	9FD/YG4ufOeLMG+T3ILwk1ejnpkq0uBTyyRdvH2El5ZCg5D3KrP/Gi0EHFpX18608JzwLRRC8RD
	P+0ap2LUJCLPM9uy/C2XAko8FTSRW3qK0A5pMrzRg0A7+RrwSBcFWtTDNHI9wdMBBo6qKXS1Mpy
	XTTfb1mrSPbJwe2Y+NycVsW/Py7VxL7OccD/PUkXaBKbexVaX1c4yuPZs8gjI5MxBw5rMAURRiL
	GxWKULN1oAQxXdqXbs/izpbUUonx43qUH6X1owYRBsx2jk0ThHxHlhzI9WwZdRqf2EGvcVVYU9w
	mp5q6DIvP4mEF53c3CpJdFfBusojDCDdYtxapyZy29e0+4ceBKBwy05GNbpCgSdWfUxtl2+hutF
	WqXoroIRmDmjyiRJt0fbs2FgF8uRas5IDcz6qmCeFBCdXAW2y/D9tssxOu926Xw=
X-Received: by 2002:a05:7023:e62:10b0:1ab:90a8:87a2 with SMTP id a92af1059eb24-1b5f3822d89mr1195122c88.11.1796697805213;
        Mon, 07 Dec 2026 18:43:25 -0800 (PST)
Received: from jmaxwell-thinkpadp1gen4i.redhat.corp ([210.185.90.163])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm46712033c88.0.2026.12.07.18.43.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:43:24 -0800 (PST)
From: Jon Maxwell <jmaxwell37@gmail.com>
To: haiyangz@microsoft.com
Cc: wei.liu@kernel.org,
	decui@microsoft.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	dipayanroy@linux.microsoft.com,
	ernis@linux.microsoft.com,
	longli@microsoft.com,
	gargaditya@linux.microsoft.com,
	hamzamahfooz@linux.microsoft.com,
	linux-hyperv@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stephen@networkplumber.org,
	jmaxwell37@gmail.com
Subject: [PATCH net-next v2] net: mana: Clamp the recorded RX queue in mana_select_queue()
Date: Tue,  8 Dec 2026 13:42:38 +1100
Message-ID: <20261208024238.1413089-1-jmaxwell37@gmail.com>
X-Mailer: git-send-email 2.56.1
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

mana_select_queue() falls back to the RX queue recorded in the skb when
the socket-cached TX queue is unusable:

	txq = sk_tx_queue_get(skb->sk);

	if (txq < 0 || skb->ooo_okay || txq >= ndev->real_num_tx_queues) {
		if (skb_rx_queue_recorded(skb))
			txq = skb_get_rx_queue(skb);
		else
			txq = mana_get_tx_queue(ndev, skb, txq);
	}

	return txq;

The bounds check only decides whether the socket-cached value has to be
recomputed; it does not validate the value that is returned.  The
recorded RX queue belongs to whichever device the skb was received on,
so when a packet is forwarded from an interface with more queues than
the MANA port has, an out of range index is returned and
netdev_core_pick_tx() complains:

  enPX selects TX queue 43, but real number of TX queues is 32
  enPX selects TX queue 42, but real number of TX queues is 32
  enPX selects TX queue 33, but real number of TX queues is 32

netdev_cap_txqueue() then forces every one of those packets onto TX
queue 0, so besides the log spam all affected flows collapse onto a
single queue.

This is easy to hit when traffic is forwarded out of a MANA port.
Other devices may size their queues differently and end up with more
TX queues than the MANA port has, so the index recorded on receive is
out of range by the time it reaches the MANA transmit path.

Wrap the queue into range, the same thing the generic path does in
skb_tx_hash() and that mlx5e_txq_to_ch_ix() does for mlx5e.

Clamp after the whole block rather than only in the recorded-queue arm,
in case mana_get_tx_queue() returns a txq greater than num_txq.

Fixes: ca9c54d2d6a5 ("net: mana: Add a driver for Microsoft Azure Network Adapter (MANA)")
Signed-off-by: Jon Maxwell <jmaxwell37@gmail.com>
---
v2:
- Make comment accurate for current kernel revision
- Snapshot real_num_tx_queues into a local, so the bounds check
  and the wrap can't see different values if ethtool changes the
  queue count underneath us
- Wrap after the whole block rather than in the recorded-queue
  arm, so the mana_get_tx_queue() path is covered too
---
 drivers/net/ethernet/microsoft/mana/mana_en.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/microsoft/mana/mana_en.c b/drivers/net/ethernet/microsoft/mana/mana_en.c
index 95bf153c3e1a..937a2d356a66 100644
--- a/drivers/net/ethernet/microsoft/mana/mana_en.c
+++ b/drivers/net/ethernet/microsoft/mana/mana_en.c
@@ -684,20 +684,29 @@ static int mana_get_tx_queue(struct net_device *ndev, struct sk_buff *skb,
 static u16 mana_select_queue(struct net_device *ndev, struct sk_buff *skb,
 			     struct net_device *sb_dev)
 {
+	int num_txq = READ_ONCE(ndev->real_num_tx_queues);
 	int txq;
 
-	if (ndev->real_num_tx_queues == 1)
+	if (num_txq == 1)
 		return 0;
 
 	txq = sk_tx_queue_get(skb->sk);
 
-	if (txq < 0 || skb->ooo_okay || txq >= ndev->real_num_tx_queues) {
+	if (txq < 0 || skb->ooo_okay || txq >= num_txq) {
 		if (skb_rx_queue_recorded(skb))
 			txq = skb_get_rx_queue(skb);
 		else
 			txq = mana_get_tx_queue(ndev, skb, txq);
 	}
 
+	/* The queue was recorded by another device, which may
+	 * have many more queues than this port, so wrap it
+	 * into range like skb_tx_hash() does. Also take ethtool
+	 * txq changes into account.
+	 */
+	if (unlikely(txq >= num_txq))
+		txq %= num_txq;
+
 	return txq;
 }
 
-- 
2.56.1

