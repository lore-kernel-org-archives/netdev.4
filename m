Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796417052;
	b=n/NyOfs7f/RypF8em1ElCQqjoQ2HrF9bCuacl2s+LILFGCVpufVG7lP1yT54hBme0D80
	 H3VS/zPdAOOVbEDMiuZe+gcc9ZGvcciU6cC7AyUVezjF/MWuTlLxQjDFQ4IPa6xYcX8Yj
	 XXrEKTKFTasL7PQ/CBn35aPK8MsQ5+EU9lv9ORCQni0dKr819c+Hx/PUCxBFK0XZ9c/XP
	 V3aNbqg1mIUCp6F8C1U0wXxuZIfiwZGk/wCQ8ESglErK6n3masXeaEr3uTs4qydXd9O00
	 ZntH/PQ4kE48taFoKTu6y/UPIIjec1v6np7RywsFh0QtRlpfu0zADuOgDWPx1AvdTLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796417052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1nHvncONeo3rHd30Yga2WFzz0P9+1lXsPxXCu+wHu3M=;
	b=sIIAhphjrHeIbMJUEgohJX6TeIoBH4OhaxOgGrJeiPn+3XL2AIrgBrDNhFIiewf9R/8D
	 kthJ51owRJyT8jnMenrBfKKDDgp2U1tnInPkVFqNMX74+66CZxwuBojYzssFBV79Vc2WA
	 63X4w7NJVI8eIrOyKGZP4rcSe07UnpCiNgC9Fdo7ln7FbWScDsRPz7TKIk+SvRLiU3iwZ
	 hTgkG+IrBN2xqvgz2Ezz3zhRDKk7Wt2wk1ewUzREaWCKjeDA2gl89EZzW2R+Tw3Y29Utp
	 mr8L7x8HWV0/S5BD7lWPotYDbvM0zjAIjG5OLO4eCMg9XKtDANeoZNCt3pTL38TFQLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ErH8c+nr;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69F43606A33B
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 20:44:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69F43606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ErH8c+nr
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-48dee593f18so1389741f8f.3
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 12:44:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796417051; x=1797021851; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1nHvncONeo3rHd30Yga2WFzz0P9+1lXsPxXCu+wHu3M=;
        b=ErH8c+nrhUrXJyTDDqOOdxZcZhNeHZzyuW+UhE71PRsaGK53+1hlUZ6sMlMmeuYkos
         dmVEnWjlR0dzpwtjaEIzCCDy9p39VO8SbpK/03TmmjpwcwThT9SfFyMBNi7SZ4UykqiA
         q7a2Z3GyGXDKUOxRcmk0LNu1PJ5/qV+5PWfwlAUKa1UhDwtOXkn0Q/8H3qFP7i/4YgT5
         gAuNAU8dLxFv/HBOYvX04VyTQxCFSeNN6Zbx3yT+lqKirbijwUKvKjOVOSlKIPDGrwxV
         dajINZU/Sv4B4vN9EEo8I6JpeuDiKY0gdfms75hMBayvijHfGqa1VASlJEFAnZYZm9w1
         I+hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796417051; x=1797021851;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1nHvncONeo3rHd30Yga2WFzz0P9+1lXsPxXCu+wHu3M=;
        b=nkvrFQFNm8TFW8dyLrtON+rzRZUywId1gJfhQ+gTTFjc1pDltV64stNVaIWdYfrebO
         530u9a/xXGURk/08mhi+9G5XgZZBnjDh4REhzu1JDpj4roFMOyvfREgoQIrIL3gJ3Nyk
         mXE5BxCnrZTKnZbgCj5r3p/R9hWHG0zS/p2zudah8KysrdhPz/9y/pGWJdiiH5wTfYrR
         I8W8cVfLQc1iV6xZMU3eMhRhMDGl2dP7ZP1YHMBc8obDDL0USVYKscQC/gr8Q0+ewsTH
         Ph1FlsBGmYB+CafzP8BEjLq6is6T6JKI2OuvAMw39pTrqZrnvGKe3X3xJ642oEeHyWR6
         c9nQ==
X-Gm-Message-State: AB4q+uFtdYhCNkE4HqvY0rG4+q5gxEDx9N1gNaJXSLE/aPhrN1OY2+b5
	bc6J5+IPhgr8MYIjMG4O+vT4CSMg+13YuZ4+QHAVQlhquCjuZIMo7Nf1
X-Gm-Gg: AZFdTZf9Nqu/Ce+DPGj5ZOBMLqnfVEWFP7mNbTyBnzWcZw6sRf8+idYRSTTyao9dpR2
	1dwGqgci5KGdfVnJceGu9s3nOYbU+ePfhuCUak7jn7N6jV+NE21Ro9v9xWM0ft00wIZZeR54MTs
	MNwORFfDvNqfHBwCIBhkmF5nxCFhLTzd7O2wzn/+GeYUqrflQq2jiIYJ+76DJHW9Nb7T1e2q+YP
	AGtHrT7vVYFjnrZQH3g6C4QOeCbNuLz5viTZAkLrnJf80+FB12IkUZ/HPzYnKoU++BjvW1gz6CZ
	JYL3kU7Oapg5bl2XncQj6xce0hBkvTMKP88SMgZJsVymah3V90GzDL54lm3MsWxDCv9wUCnSFgn
	VwmTXg6tQb/9QKOl8BulP6lvMGpm+zgSeJUHkjCKoSDa9F8m0Z9Gk95kvUsmK3fG50sXpmSgce9
	jFbTojRs01c9z97lrdFW38HG+kg4us5qn0yOwuU5rJSL56YQa2q8NCIgdHbHStC9BDQJTANd/tH
	evulQ1CFPcBMH97lWck7/t+keWXhP2k2gP3KmWcZ9OPASYnpPGQNbQL05FsfZaI7p6MnCpkzmi9
	nWxywv5fNeVNdbgZinw998zH5bR69lt2j57RQHjlVlkj
X-Received: by 2002:a05:6000:4510:b0:48b:118e:7454 with SMTP id ffacd0b85a97d-4d1ea4b34e5mr4004167f8f.31.1796417050770;
        Fri, 04 Dec 2026 12:44:10 -0800 (PST)
Received: from turbo.teknoraver.net ([195.182.211.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm7851524f8f.41.2026.12.04.12.44.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:44:10 -0800 (PST)
From: Matteo Croce <technoboy85@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Mohsin Bashir <mohsin.bashr@gmail.com>,
	"Nemo D'ACREMONT" <nemo.dacremont@dacremont.xyz>
Cc: netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v5 2/6] e1000e: disable NAPI when bringing the interface down
Date: Fri,  4 Dec 2026 21:43:56 +0100
Message-ID: <20261204204400.87468-3-technoboy85@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204204400.87468-1-technoboy85@gmail.com>
References: <20261204204400.87468-1-technoboy85@gmail.com>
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

e1000e_down() only synchronizes with a running NAPI poll, leaving NAPI
enabled, and NAPI is only disabled in e1000e_close().

A page_pool tied to a NAPI instance can only be destroyed when the NAPI
is disabled, as there must be no concurrent users of the pool's direct
recycling cache. This is needed to allocate the Rx buffers from a
page_pool which is created and destroyed when the interface is brought
up and down, e.g. on MTU changes.

Disable NAPI in e1000e_down() and enable it in e1000e_up(), as most
drivers do. e1000e_close() no longer needs to disable it, as when the
device is present it calls e1000e_down(), and when it is not present it
was already brought down when it was detached.

Signed-off-by: Matteo Croce <technoboy85@gmail.com>
---
 drivers/net/ethernet/intel/e1000e/netdev.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
index 996bd6f5fa83..4badd502f3ce 100644
--- a/drivers/net/ethernet/intel/e1000e/netdev.c
+++ b/drivers/net/ethernet/intel/e1000e/netdev.c
@@ -4257,6 +4257,8 @@ void e1000e_up(struct e1000_adapter *adapter)
 
 	clear_bit(__E1000_DOWN, &adapter->state);
 
+	napi_enable(&adapter->napi);
+
 	if (adapter->msix_entries)
 		e1000_configure_msix(adapter);
 	e1000_irq_enable(adapter);
@@ -4329,7 +4331,7 @@ void e1000e_down(struct e1000_adapter *adapter, bool reset)
 
 	e1000_irq_disable(adapter);
 
-	napi_synchronize(&adapter->napi);
+	napi_disable(&adapter->napi);
 
 	timer_delete_sync(&adapter->watchdog_timer);
 	timer_delete_sync(&adapter->phy_info_timer);
@@ -4774,6 +4776,9 @@ int e1000e_close(struct net_device *netdev)
 
 	pm_runtime_get_sync(&pdev->dev);
 
+	/* A device which is not present was already brought down, and its
+	 * NAPI disabled, when it was detached.
+	 */
 	if (netif_device_present(netdev)) {
 		e1000e_down(adapter, true);
 		e1000_free_irq(adapter);
@@ -4784,7 +4789,6 @@ int e1000e_close(struct net_device *netdev)
 
 	netif_queue_set_napi(netdev, 0, NETDEV_QUEUE_TYPE_RX, NULL);
 	netif_queue_set_napi(netdev, 0, NETDEV_QUEUE_TYPE_TX, NULL);
-	napi_disable(&adapter->napi);
 
 	e1000e_free_tx_resources(adapter->tx_ring);
 	e1000e_free_rx_resources(adapter->rx_ring);
-- 
2.56.1

