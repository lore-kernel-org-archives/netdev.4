Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709632;
	b=LnYpkY8D6hqHRVowBRTvl/B8o+mHCBHRFQgTXqYafMLV3NZcePV0Y7MmYysFyIJk4CYF
	 jZ/cQTd/e/HVsk+2LXZi+rEOhsmptJkxCz1apX3YVgk9/wO1Dr1HMlzuP7Xxu8sCz0DWk
	 +EqV8w+bQQuLlQXRN6q/dBAWg3U5rrp2HsaKcQWKz1P/ca1pFvxYaKbDm0ENnXPs3Oxn9
	 lE9pOWin3DqsoOKYj5YVOR09Zz3hmy3WDMcjn8gI1g9btm0pnir0ZdXUz8OzDFDl3+OLx
	 xXUUAY5eINI2YY0Napn5yDxbIICo9GiBFdIVq+Y+XBch+O76fTFCBn1d4phnqaF6f6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=td2B7c3+F4tDwklYgRSe990KDcHKncKNo0qNkTBJVUU=;
	b=d+nHkhKaYbHd9WH1GpY3q06+RD1mNdq5UBOEWx2myb1i+G3+H6XELP/mm23jY6qa7r4X
	 q7JGvsy5+4BwFHYpsk+bl+sZZdkF/LxxY7ERnt1h2sDnE7i+kXKZ37gvGIbAytIP/OdfU
	 7yA/jdZd0CATrA9RxFaAgbgTB6tMLefxDyzRVLuhl6JVX2FvsbSZMcWNpJFQykH6t4NSY
	 8NP8nWI4xNG3E8xT/Sp7mUQdk0MltFZ/8jGrEhFjwwZG+8inuj7r+GW2BBront5DMMGI2
	 0veVnVMu4xb5R5f9o8UBSzEbp/4eTxOWfrreUTQj2T/Lk7Hqqpv8ioAt77w5rWkKZ8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=atyvsD9e;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59E7C606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 09:33:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59E7C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=atyvsD9e
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so67320475e9.2
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 01:33:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1798709631; x=1799314431; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=td2B7c3+F4tDwklYgRSe990KDcHKncKNo0qNkTBJVUU=;
        b=atyvsD9eQRntHNfRtPM0rHv4VQqfo18XAeaQ+2ezTVbtheTD2xBQ21d6F3L7cGgo2H
         JI5KRDDXA2SANmuFGT3HsVvHQkf8ZMDlVKpC2EPgApAjMdDFDUpUPvWZQATP51FQMh0T
         um8rscQ5E3fY/c2sePE7Hv94q4p9wNosVf4LoeLLuUHkKKvyLwMr+2gnuV0gxdWVYW8o
         eTfNcX1fQFJGGYhXvChHG4ITpy55eF2Cma8XiajxvJJHIb4Txm/0Ey0VV6ek4x3d0vTS
         uU8yKWOGszKn8Vg+5EDTQwaxzidwOKR2sWL2VLG1vP1SLc5C/WQ0Oo6X49h+TB0zR3QK
         x4Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709631; x=1799314431;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=td2B7c3+F4tDwklYgRSe990KDcHKncKNo0qNkTBJVUU=;
        b=ZQL6vLj2oATbi+gsVBH1UzzaTtsvyqpMFyqTQsY7DzQZzbs18j8DZsqnBmuefOBmyp
         k8m80aLBDIgN5ATjWWOExDiXRsZWKQfbyommnruu5qq0jun9ZIzGMe4/siYiBuaUoHGe
         b3tOZCOnRF6wB+GAHdwmrup9rgSikgGpGuHovD+ksnOd3NXus3Vy9MC5t7KIjDvpAzz/
         5cWLZezwOC+S3KfDTmSkHFl+psCUK+vMQ/f4+M3WdGMQ+ZTT+wcaMJMGPKVKr/hKSK5J
         PDcT4uHdqjQer/cFe7l5E9Kom050NwuMgvXfIJ2gUns8+ofG13e74u3KCqQzoG+dalmh
         CImg==
X-Forwarded-Encrypted: i=1; AL+hErFDPquukGyAF0SFrI9pIieWj2HwkjmVEe0LY910zX6nSduMBg6O4hrPYnnegjI4UyNUquxNcHQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHp+HN0rnPfjNKZ2QKqSLKJwkYDmRhD8DbsOnE0H3n5mBuiPcz7
	H7/WgACg6MMp2zJqva6lsrf1BwaE7nx+qe11avq3+Hc8qkDUIt6giXf4YHd7pfU1sMw=
X-Gm-Gg: AZFdTZeu7PoCdyMk11xPtIVc3F9yLGOUFgO2y9jNWqkB/p96Bn/nA8bFE0uCHmPa/lO
	QXE7G/YnD8K8gV4OXMTJOD7Sc5AaRCMuah25dIclOU0Vr4+zgTix1/bjkOdORSlAgVUpKJq73Lq
	BLQ+y9wsW5MKr3H/GGCvCAeDO9eo4LZg7YrzJ8lHj9uCQE5ZCP7tR1Hl9ynqbLYhXFi454s/ck8
	B3gZ2xtkPvVhwhGOznp+EBtT9daG3zdFqMEF0iaKoZhnuKSnK42qhdmc6lIOYiYuhtwdebP2Ss8
	HT+MCAc5uiHYFUPVRsiB3zZb5ohmS50OqOieLDGXktUUp7PS/XdeRqnuHouW3vDsbiizt/BrNiW
	jcWJ3wfAPXEUv6ZZYxnUf7GkJNNBY0Nh8zgQpUGgyf89rvkuTITdW6EvLSNOee+/Hf6Gw1R/5Yn
	sXANS0KxODI/cJC2mwwmiTGVA+TX7K7BjJeVsCZjazrIyXeIlsyHOS01kLGqiMPp0hzjyVhSK6d
	RlB5pJ3QhLBaAVi6JfH45+xoM42LxeLnDyFyF80tc0JV5EerOPlAkoyMNRgUVomkUI7blPnOIyj
	Ej9bm0cuGOpFy+QpTov2ke/xpCRQRpGPjaaqQ/Qk
X-Received: by 2002:a05:600c:3f0d:b0:4bd:c97a:7e96 with SMTP id 5b1f17b1804b1-4bdcf8ba039mr397975175e9.30.1798709630670;
        Thu, 31 Dec 2026 01:33:50 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf61d5esm941859455e9.0.2026.12.31.01.33.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:33:50 -0800 (PST)
Date: Thu, 31 Dec 2026 12:33:47 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Faizal Rahim <faizal.abdul.rahim@linux.intel.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Dima Ruinskiy <dima.ruinskiy@intel.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Chwee-Lin Choong <chwee.lin.choong@intel.com>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	Simon Horman <horms@kernel.org>, intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org
Subject: [PATCH net] igc: fix double free in igc_xmit_frame_ring()
Message-ID: <azYhe4Qu2S9IWgFA@stanley.mountain>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

The skb_padto() function frees the skb on error.  The out_drop path
frees it a second time.  Set first->skb to NULL and return directly
instead.

Fixes: 17643482e9ff ("igc: add preemptible queue support in taprio")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 drivers/net/ethernet/intel/igc/igc_main.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/igc/igc_main.c b/drivers/net/ethernet/intel/igc/igc_main.c
index a3b153bbb08..69037b325d1 100644
--- a/drivers/net/ethernet/intel/igc/igc_main.c
+++ b/drivers/net/ethernet/intel/igc/igc_main.c
@@ -1693,8 +1693,10 @@ static netdev_tx_t igc_xmit_frame_ring(struct sk_buff *skb,
 	 * padding bytes in mCRC calculation
 	 */
 	if (tx_ring->preemptible && skb->len < ETH_ZLEN) {
-		if (skb_padto(skb, ETH_ZLEN))
-			goto out_drop;
+		if (skb_padto(skb, ETH_ZLEN)) {
+			first->skb = NULL;
+			return NETDEV_TX_OK;
+		}
 		skb_put(skb, ETH_ZLEN - skb->len);
 	}
 
-- 
2.55.0

