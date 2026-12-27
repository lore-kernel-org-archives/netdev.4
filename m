Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798379067;
	b=aFKMfxKsus4KxWJLLE1sufDSsV0XN6Bktj9JpeHKg2RVxbmO+umu4PSQi6AuNHQznLMy
	 tGzb99q7CTgftlUvWX8nzsEEI7u/8kODWqyd6rphAUXKY2+3G0TiPSzL7X/1nGIcv0RHO
	 arNq/ujyWzOINaOVddSCZZqp0LM3diuqBkADYLTOHkk+lvpUUaDAjh8NLnH3eHYqdHVmG
	 ayYR9L6hefmzVAuQlRRXycDfUt5trVCfQ2ekW0QdeW20ihDycH6bIL/B3cVub+zFZVx9j
	 1f+0Qm8Z4APpe0vHDnCxcqaBD9VrgcggqhVTv7JUuJY1r9247yeysFXsCjxyZ6lJ2rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798379067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QzibHNZqdIOBGfL6hgMwTDS1Nmw2cAtOeHcavNTzpc8=;
	b=rqmMH4GJoFjJwIdUpEN2WFkGLJk8hhHVlE2rCQkkmZQ18sFU1RgJ0PjN7c3qWyRRzsYm
	 4eux7mRMewdwONCPUj4MHBvw8eWAJRORk1KLA1icL3YGY4KmEVE4cFW5QdVeF0k9TQV9w
	 MvVlqmYzg7Dx6QQnFHujDuZXQPwLkLAQHMox27lt5EZarQ3HZDkhrIHLrAWnikw62Zl5k
	 NBa0vdGAwvGBXSWikhAc7lOutThCfAp2xSzQjxakupt6qpvVMHPWZmxZEPfTwqSoitoFl
	 sAQ7pBpqOviPvFtfv2pxTlBekhsXNCmkQ97az+aZ5dQGD4xEUCGw6WnGldX+1vDl/sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xmb/L/gC";
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F2E9606A320
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 13:44:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F2E9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xmb/L/gC
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3bc1dd0b316so1028180a91.1
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 05:44:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798379066; x=1798983866; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QzibHNZqdIOBGfL6hgMwTDS1Nmw2cAtOeHcavNTzpc8=;
        b=xmb/L/gCsFPz6YJZERz098DccRjfukYFNqNmm0isEekPpecXlK+rnR3HA1ULMNwGgP
         C5N0/QiNq1E4DCu/GwEoFnYfZBHou9h1kEgKLRDGtlT0W6KfZGAahxY0X0eEkPD2rXyi
         TBKm+kL8eH1LmfsylPziHoNv0RDZMXc3H5dGVGGwsbufmVYTLALvrrbB5T0bt8R1H5Uc
         K7PCOZ62Tl05QBFiLMqoRYE/DXhVadrU69FWR6JjoQIOUB+3P0B+Uo3aIG34lWklaW0g
         j7XJeFPP7vUSQuX7F71rLmc519inF5nHOdk6z3nRvBMHQJVQrib973EK1OXwEQ/4yWIO
         bdkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798379066; x=1798983866;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QzibHNZqdIOBGfL6hgMwTDS1Nmw2cAtOeHcavNTzpc8=;
        b=uUsjD9D51g1rC+J0fBvM57GusjQVl1ik7J8Eq7lENeyjQMOE84Tr35pzCvUnmSOyUQ
         4tTFxHlYXb4wjeAYdD+slkKYuNu6eRi35VJKQPtGEJ3qRr+1jDW4tL42LKPIQIsUYpVT
         9ugrYBxG50uCkc7tqmT6bI664XgdQoqMg/sIrPf/JJ6um64PaoM8L9y368cGkTk9NDYu
         eJLyfY3ugWFyfPAasHfEdRMAlldElIE1/VEfKICd5S1qugujzf4QhPG57TVmLXu4lGL/
         SlxpvQ0JqYTmu/AlyGz/+jgLR+VOLRKrIqxtId7nW21vbX3PtOA19Wwd/p5GpFK8h7iU
         aE3w==
X-Forwarded-Encrypted: i=1; AL+hErGrQorM7jcViE6Bn39zRKmYIK/6PkX/+4YfAq9sCIlH38Djro11IPEpUx5xFjTmHRNzIv9LMSw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/WpVMZ2oXEfDtE7KUJK+Zemf8AxYVAd9pAQtUAuyA32JRw4Gj
	c8U9LPA1zIoS9DmeYl2IHFBMSeFq2MLI8edjBYH4m/VniozZFpTYIRbS
X-Gm-Gg: AZFdTZfFk2gOKDrZoxTXx8niktwVLJgpXqKeyccN9FD2GNiiqDPZo1lQcw4qfU4jeRk
	Ws9DWnHMnVH1GjK6ffG+zU5ExeqBkr+Vc3DOzsHHOfeC7EM2HvX0G/rAf2X68xzkHwZ+ZyUUgAT
	VXkhE6hlYsjtVMakw4ivw5Za4eM27QBvS0vj3F3kwfPFWuof0b9cmlgZUcAYT3hFd1RTTSDb6GJ
	FfsQQUMXh3OyF2SQGhwm6haz2z1zwmWYl0guebfFJznR2i8L0wLFF9KLxCK+lEwmzXOdsPdEeG0
	LrWEGoQbDyvRTZ2TYppefyepV5Rp+gtwhARgbjgBOeS0ehwtGMtdEj2vQAYsQ/NfvHwzCdNUzuM
	1Q1QgdmYX6CDKMi4VeV5smfNrDZTXg69/i1HKMHv+dBWonpGlj64tlUHnjQaFqfEOBicSHRMp90
	SlLFGqRRPfjj4jqlw65eAeV4aLPLrXefEDm9QLYYqvqrbvdIjotWjU5CnSNc5YJhfByh5ZSp3pm
	KU4+29TqsLVaL85sstBgQcUFEM05n3uBk6XrV28HfKUleO9r7rdTxy4m5euJm07DpZLuc5oxvoo
	TL/Cq5xvevow6a8D8f2y8VtKfQcrXxqw9f/QtkZoJUZlNA==
X-Received: by 2002:a17:90b:268a:b0:3a4:ca46:840f with SMTP id 98e67ed59e1d1-3bbbb0e8a06mr12826593a91.8.1798379065616;
        Sun, 27 Dec 2026 05:44:25 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb75416c47sm37954747a91.13.2026.12.27.05.44.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 05:44:25 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: David Heidelberg <david@ixit.cz>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	oe-linux-nfc@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 1/3] nfc: nci: cancel msg_rx_work and purge queues on HCI teardown
Date: Sun, 27 Dec 2026 20:44:16 +0700
Message-Id: <20261227134418.612271-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

nci_hci_data_received_cb() queues incoming HCP fragments on rx_hcp_frags,
queues non-response HCP messages on msg_rx_queue, and schedules
hdev->msg_rx_work on system_wq.

Neither nci_unregister_device() nor nci_hci_deallocate() cancels
msg_rx_work or purges msg_rx_queue and rx_hcp_frags. If msg_rx_work is
still pending or running after destroy_workqueue(ndev->rx_wq) returns, it
can access ndev->tx_wq, devm-managed conn_info, ndev->hci_dev, and ndev
after they are torn down or freed, causing a use-after-free, and any
remaining queued skbs are leaked.

Cancel msg_rx_work and purge msg_rx_queue and rx_hcp_frags after
destroy_workqueue(ndev->rx_wq) in nci_unregister_device() and before
kfree(ndev->hci_dev) in nci_hci_deallocate().

Fixes: 11f54f228643 ("NFC: nci: Add HCI over NCI protocol support")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 net/nfc/nci/core.c | 5 +++++
 net/nfc/nci/hci.c  | 6 ++++++
 2 files changed, 11 insertions(+)

diff --git a/net/nfc/nci/core.c b/net/nfc/nci/core.c
index 73e3a96470ac..baebfb5b5c55 100644
--- a/net/nfc/nci/core.c
+++ b/net/nfc/nci/core.c
@@ -1331,6 +1331,11 @@ void nci_unregister_device(struct nci_dev *ndev)
 
 	destroy_workqueue(ndev->cmd_wq);
 	destroy_workqueue(ndev->rx_wq);
+	if (ndev->hci_dev) {
+		cancel_work_sync(&ndev->hci_dev->msg_rx_work);
+		skb_queue_purge(&ndev->hci_dev->msg_rx_queue);
+		skb_queue_purge(&ndev->hci_dev->rx_hcp_frags);
+	}
 	destroy_workqueue(ndev->tx_wq);
 
 	list_for_each_entry_safe(conn_info, n, &ndev->conn_info_list, list) {
diff --git a/net/nfc/nci/hci.c b/net/nfc/nci/hci.c
index c03e8a0bd3bd..98fcb4b91910 100644
--- a/net/nfc/nci/hci.c
+++ b/net/nfc/nci/hci.c
@@ -801,5 +801,11 @@ struct nci_hci_dev *nci_hci_allocate(struct nci_dev *ndev)
 
 void nci_hci_deallocate(struct nci_dev *ndev)
 {
+	if (!ndev->hci_dev)
+		return;
+
+	cancel_work_sync(&ndev->hci_dev->msg_rx_work);
+	skb_queue_purge(&ndev->hci_dev->msg_rx_queue);
+	skb_queue_purge(&ndev->hci_dev->rx_hcp_frags);
 	kfree(ndev->hci_dev);
 }
-- 
2.25.1

