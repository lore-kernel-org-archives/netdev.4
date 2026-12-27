Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798379070;
	b=cMPZJpBYDIOVxF040UMue2nENJXNXd4RnAci3WOgqoFeI8b0KtSjZX/wtwvp7xuo45Ju
	 nBAkvg+shITP+MdcOeATC9+vp9ZsHYngGdga8TCwlJEixwWS1eQRidOt4ldAI17f3IAEC
	 hpZ3iy/N/NnPOkoNGkILyea/32bLGHUyf+tfydAPkQVpoC1QGQafX9SrxLaM0lJ37OVpZ
	 pAyINsNYEGrqoe7wsd8BRxq9v7R9sl6ugagEPzVcCjQxmqxikrhD63A6H68Y5VTpe9XP0
	 bZur5wJ/IQ0R0aT1cKDTPpKPryP29wVWmOqpQmiLblX28JYmR9v40HyzCCMAVOHnudA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798379070;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FlqCZxZE0J1r7t/2kOVI6HIdPbPcQz7vjxIVVwuNnl8=;
	b=IBzQiUwUyis5kfmw2yDCfSD3WWNoOa8SySwwJ+x0/d65dQRuRdKjmFROzibn+hDTIZew
	 WMO7oqKGLcHa9BOE7EutcnVNTop3zzkGU+Y+U2Gp0ge+t8YMkl1OKmJ1DkDzmYT/1W3DP
	 4AqRLa+qf2BSHykwBYKoaJR6l1vlv0l491fFd8bM5xuqRGzuZuet66IiDF4Zf+J0zYJHB
	 w2mM5HCyAxwmGOiFxBbsn4dUgJE6A6DT/J9DFU2g3mOc2fB4+4IOsmuYVfoAKLnXtQSpv
	 nFD998+mrgDxO2DbJrAZCdyKwJR1JqaWm4IO97ALcnPwoZ183kj5xcp0zHN4ck+nP4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rMXSs/HQ";
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44FD5606A31A
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 13:44:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44FD5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rMXSs/HQ
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f59c999af7so32286775ad.2
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 05:44:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798379069; x=1798983869; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FlqCZxZE0J1r7t/2kOVI6HIdPbPcQz7vjxIVVwuNnl8=;
        b=rMXSs/HQdBYIlbQvNBNU/rVVcjJLctfkHvqRkWjv+VVumVJW5pp2kWWFWluv1f6U55
         5Wwe8d36G4MTIf5BGVthNYkjesebFNEIDnH994+WupQ4ihKBJ8gIOFfd/KDSXLAvxZkJ
         ItMpX5HHO23nR7wqrtITuUerpt36J9GVDxVYolzD57xalmL3cKRiqc+N3jGtjwYoy8zb
         35K4Tw3AsfH22rSw4Q3UGQ7X1bU6mi8kokkeiZv8nbyrjX5CS6ZgJ5shYwNG9tSzCA0q
         zQvBjVRTyMpwJnxTnd7lUCozHM6DaZALK+9lQ0JylsVpzqRlFFAvz9UaSzFgAOZLqWyR
         AXgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798379069; x=1798983869;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FlqCZxZE0J1r7t/2kOVI6HIdPbPcQz7vjxIVVwuNnl8=;
        b=CM6NLi6kZUhhVK+rrne0Z6LiSLapQ0ZgY/DtlRmVoy3fQrjBSjKY+atanuQVq6+T1Z
         3Rew5gSPDt/9mz4CZIDLDCKF9fGpUrlP7Vv9XuKewFr+lbqGmf/5A8f2Scy+zAXwCISW
         68FVi0BpfJ4z2CaGeI1GW8gsTRQYHKTGGLs+7PQkAylNQ3qonaieC2JD8c4TQChNFHGW
         hBY0w9gwRvemT1M+GGfXOJOFML4zaAlOZiuIajlmGTdK4iO3uJetY01YXMBiSdgbC6zx
         NyVjd+z1gS88QMxEjSdWEC556KTCNLGCjEHs5vFvWJqi4iPy/S9siJOeL+xTbs0Ur2mp
         OMnw==
X-Forwarded-Encrypted: i=1; AL+hErFjcSomZBBgaRYGBzSiJnXgJLJh5JPJ0iK8QX7b7enFgc1yX3+pl7VEYopYPHu/XEY6ODDSIr4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjOcAQfl5FfBZRG2cKdK1p+8boo1wqAt0PRd5G+EhLAi1RAw+6
	ZhOh1ZX+pnD4m9v54vezPCRa1BXQiKxNo/dugX85CBh0ELHkq1uONRAb/+X04w==
X-Gm-Gg: AZFdTZfzACGJqRNwGmnj/WQIo1Hn1R2Vz2ZkD1QlqlfxQdvj7O71SA0c7zPpRoHEjHP
	p1sGuPmrZ5++2AaJi9CNGx062iEfUHCWaQ9gtYgQ2TX+zNX4bZKLeSSQMeDcei3SgwuVvjcDlRr
	yhQuzYCjnZLShrnhEUHSi8Y6LX49RiQdEYItRGwvqgz45P7WolmfP1ob8o3pMLfZvQgqGrRB/qa
	MeFTAnbIIzHN5DRULcUQaTeykglnooA+R1ZAk9M4jwES6peHyqf0d7gRe/xcHPU7Rb+y0T2FPxF
	RDHrNyhq/TBYNWP+IL84NVTyehe5sAErs7yXP1xz01S2JavT0UN5A/WR9ipECZp4T5UuehpGzYT
	JDtAqPrC+eNmfskZ9LWosDw312B9huB40daFZzJo9hJvVdpkWWBg/r30y5SXi2G64LgWIo1qrD+
	LQiZvHX2EMxtEzcsZ8+lH7AECqQIqZ18NtkasOfoEE9UDPYpU6g+8cnOB/gA/IumY37+z3QKIJG
	QY+Znr0mwQS+sh0EvohkUso3/gOivzaBoG4NyKYs5LwHtAgYncatgBBoZW75NBMg6ZXLB7zW7Fg
	qKCIM8brHT8jWXzqQPcn5+wbnB5VK+jQE9CV5sLNwk5f/A==
X-Received: by 2002:a17:90b:4d84:b0:3bb:c3bb:ce02 with SMTP id 98e67ed59e1d1-3bbc3bbd4famr13473157a91.8.1798379069559;
        Sun, 27 Dec 2026 05:44:29 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb75416c47sm37954747a91.13.2026.12.27.05.44.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 05:44:29 -0800 (PST)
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
Subject: [PATCH net 2/3] nfc: nci: purge rx_hcp_frags on reassembly allocation failure
Date: Sun, 27 Dec 2026 20:44:17 +0700
Message-Id: <20261227134418.612271-2-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261227134418.612271-1-congnt264@gmail.com>
References: <20261227134418.612271-1-congnt264@gmail.com>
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

In nci_hci_data_received_cb(), when the final HCP fragment arrives it is
appended to ndev->hci_dev->rx_hcp_frags before nfc_alloc_recv_skb()
allocates the reassembled message buffer. If nfc_alloc_recv_skb() fails,
the function returns without purging rx_hcp_frags, leaking the queued
fragments and leaving them to be prepended to the next HCP message.

Purge ndev->hci_dev->rx_hcp_frags before returning on allocation failure.

Fixes: 11f54f228643 ("NFC: nci: Add HCI over NCI protocol support")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 net/nfc/nci/hci.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/nfc/nci/hci.c b/net/nfc/nci/hci.c
index 98fcb4b91910..57fac07c6d9a 100644
--- a/net/nfc/nci/hci.c
+++ b/net/nfc/nci/hci.c
@@ -464,6 +464,7 @@ void nci_hci_data_received_cb(void *context,
 		hcp_skb = nfc_alloc_recv_skb(NCI_HCI_HCP_PACKET_HEADER_LEN +
 					     msg_len, GFP_KERNEL);
 		if (!hcp_skb) {
+			skb_queue_purge(&ndev->hci_dev->rx_hcp_frags);
 			nci_req_complete(ndev, -ENOMEM);
 			return;
 		}
-- 
2.25.1

