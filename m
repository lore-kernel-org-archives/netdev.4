Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625807;
	b=rhXWb126a9GsNtE4fRU7CMRG0wOmlZqo1ldi6e2/cd1omJrdut8EoMHrUj7oUcdyaCq5
	 xQWpqUmccDsXTIjcyBWUZGh5mk+jFamxJX+WaXJz8CKmfmTQ+CbDch3ByWWnPO6RBTM1P
	 eWgVYFMOvOQy1D1A5FSBMCLOGKuXRFPDRXDNOqCKfVoCpvWvPFlEI80NOBNwIvMZBBKq8
	 rY5o7dH/nb/RLaWPYkEK5dRHXPjDp3gTPKZrj7CDgA46N9DXaBCsK5CPPhwkWhUo0Sgmu
	 h4Vm13tyD643AMYJhnIIomLTPyCRRrat4WzEcMcz2T00aXeDh90TxXTIHm+TFwsPPPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Wyj4HHoG04jp2kI6SYk8abQJ6tgsWdChlWyLv8b0MJo=;
	b=UrlcW4em+YjOfJSfKEHjAfuLOfmS67x3roKGaTBeprpQTpmYQ/r2RHzg9ty668UE4E0T
	 NdTjND7/M+aQ1O95Xe9u9RDdn6vmuaAxV7wDZHgTDfSrq3yWWkdsk0qsJ9xFEfqVfTNje
	 iL15y9H3wBsMb6/+h90SzJoQe0sDTjZxvWKoLACsw8kEfIlwyKEWUR/d0WwbfrahjY/9q
	 5zB7S6TZC0/at8gS8lPjHbou0d7ChsI34KIYqnvQA1BlTfez+kkC4ThqI042hdhYAIae7
	 yBvUkavvCD6ZRJtCrJkZ4Wfknt90oVMehU2w1BjrGe0KM5hfisKmK5YvqJeBlVwIYRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=EG6fm93s;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4942E606A689
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 20:30:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4942E606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=EG6fm93s
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f47a869962so10137205ad.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 12:30:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797625807; x=1798230607; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wyj4HHoG04jp2kI6SYk8abQJ6tgsWdChlWyLv8b0MJo=;
        b=EG6fm93shPcQxpo3NPk/zIIlw2tDlX4FSbbJoHUPSB9A80XITHRmPgbq19lHI63iUv
         0kzAhgTgAVe+4JpuGA/XWdhb0ZdwnQIyckHLN/ySDXb/4FEJlAxhu477eVVpwDY10+aT
         6k4YOlbI1vkPUtg88s8Owoii9JXdEx3RRXLiC5MNQRk/Zogpsdby9Aeb/S5ZYvHt61qj
         4sfp36rMvl8eWv6Ov4sBWSsIiRMo9oTR2EAmA9/Nrprn+9tSxCCSHbLv0dcgfA0AFFbZ
         c3Gv3MQPZcKlVWxiGklI7jl/njtlC8t+sTbzG56fdoOZw1ufCma2i/Wl8Druxm8m41B9
         ooiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625807; x=1798230607;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wyj4HHoG04jp2kI6SYk8abQJ6tgsWdChlWyLv8b0MJo=;
        b=WGoEKAo23f5ANucFyoEpKHDdCJBFxMA90++70nRH9RUvVX8P6SNLvn9/qAqlT9fI9f
         3D5uO518zZfsrvsmMqkJ4/Jh7KFa37u5kTP+3+j06gusVsXSAg7Q0HP05VHxt+AMZVSR
         i7x6P3hqxSvjbBuP3iqE7gutxxbiLyFQSnyjeRFqb9h6fDoP8PdIGNgTwb8+/9dX/3t2
         kBVH9fClotFn6osPBjZP1GQZ3G5lYcK9I8u2JZmCMnl0FclMgvQu1IsBMfDbyOv0pIDy
         8dXlUVK760VFxqhwZehBi8rhrYwJbIq1k/DYW+M6B+FnJyOdBcpELkjZhtZNJe7L1lWT
         6UcA==
X-Gm-Message-State: AB4q+uE4kEloPiKoOzDXjVhO1sd9iZT6De5JxSoVhSewK3RCsdi+jqjw
	QBhKWQ7J2Dltcnvm2yE0LJrWZW1q+gGQh4ZB5vngL+MB+mjfzPdD4IPfDv6VMkd77IIdIYsoiWl
	MYVGgL+B27A==
X-Gm-Gg: AZFdTZeKc/cKw+If49lB9V6DcVZCHZ2CFAgy7xKM7jY+oJN3xFdAX3BtX0V05BvL9Kf
	9qL9SsjnabQEjXH60LQtErgUiG1iWyD+FXR9l/hw+VQPRJdc8DLIcHPIm/nprBvcER6JZ3Td7i1
	GdBSBfP0vdHX4FiujkrYr4vcvlTdv3uq1NZ6sj+/p/g1FymV3xScKD0hQZRPvuUNuflqJ2y7lqo
	OkiLKMgMwXegcZiWb2LQnWY0GWvUWXjMYoACon/1BWKbkhNz63KzReMnnl0kKTZYH5VzkPA2zgU
	amaLUETehzEmNfYNrr70ZmKJIhXnCctvLO+WPdzxhmlULNsGAzMW6UVnBYRdKV2Th1B5PTVrC+Z
	HLJcnBlpGaSBTcyQaU/D4G4tMkrop30oJIRjMBQvNc6St7OOgR61i0Sox6vlll0YP7e0HsS2TKM
	nPhKB2HGm9UkUwvEO6aHfg/kgHhSqk/cMpDrQcOu6QkyxkcSKahs4O2yeRubyeWGnQfOlt5DmmM
	qUf4EPkBfw0FQIA3r/mOUr623xPJba7orLxmBaeT0eAUCQ4bjM8+BqBk61XL+3EX60VO1V+z2fn
	y/PB6xKksdT7S9IxMZIshDBWaheVBXiJXE6EtDUOK1Z2I2VSQbzosQ30SD+HDxtYkG6WKGqa7EE
	Jsr7c+So+yQZDcQ==
X-Received: by 2002:a17:903:38c3:b0:2ef:a639:8b2e with SMTP id d9443c01a7336-2f54901dd6fmr55171795ad.33.1797625806600;
        Fri, 18 Dec 2026 12:30:06 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f56332eeedsm28897025ad.22.2026.12.18.12.30.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:30:06 -0800 (PST)
From: Graeme Smecher <gsmecher@t0.technology>
To: netdev@vger.kernel.org
Cc: bpf@vger.kernel.org,
	Daniel Borkmann <daniel@iogearbox.net>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Magnus Karlsson <magnus.karlsson@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	intel-wired-lan@lists.osuosl.org,
	Joshua Washington <joshwash@google.com>,
	Harshitha Ramamurthy <hramamurthy@google.com>,
	Gerhard Engleder <gerhard@engleder-embedded.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Dima Ruinskiy <dima.ruinskiy@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Jeroen de Borst <jeroendb@google.com>,
	Kurt Kanzenbach <kurt@linutronix.de>,
	Praveen Kaligineedi <pkaligineedi@google.com>,
	Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
	MD Danish Anwar <danishanwar@ti.com>,
	Roger Quadros <rogerq@kernel.org>,
	Meghana Malladi <m-malladi@ti.com>,
	David Carlier <devnexen@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ankit Garg <nktgrg@google.com>,
	Jordan Rhee <jordanrhee@google.com>,
	Philippe Schenker <philippe.schenker@impulsing.ch>
Subject: [PATCH net v3 5/9] igb: free the frame copy when XSK zero-copy XDP_TX fails
Date: Fri, 18 Dec 2026 13:29:59 -0700
Message-ID: <20261218202953.3275-16-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218202953.3275-11-gsmecher@t0.technology>
References: <20261218202953.3275-11-gsmecher@t0.technology>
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

xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new page
and releases the original. If there is no Tx ring, or
igb_xmit_xdp_ring() fails, the copy is leaked. Free it.

Compile-tested only.

Fixes: 2c6196013f84 ("igb: Add AF_XDP zero-copy Rx support")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/igb/igb_main.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
index 131df3e09ba14..b6ccb8b9d88da 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -2955,6 +2955,7 @@ static int igb_xdp(struct net_device *dev, struct netdev_bpf *xdp)
 
 int igb_xdp_xmit_back(struct igb_adapter *adapter, struct xdp_buff *xdp)
 {
+	bool zc = xdp->rxq->mem.type == MEM_TYPE_XSK_BUFF_POOL;
 	struct xdp_frame *xdpf = xdp_convert_buff_to_frame(xdp);
 	int cpu = smp_processor_id();
 	struct igb_ring *tx_ring;
@@ -2969,8 +2970,10 @@ int igb_xdp_xmit_back(struct igb_adapter *adapter, struct xdp_buff *xdp)
 	 */
 	tx_ring = igb_xdp_is_enabled(adapter) ?
 		igb_xdp_tx_queue_mapping(adapter) : NULL;
-	if (unlikely(!tx_ring))
-		return IGB_XDP_CONSUMED;
+	if (unlikely(!tx_ring)) {
+		ret = IGB_XDP_CONSUMED;
+		goto out;
+	}
 
 	nq = txring_txq(tx_ring);
 	__netif_tx_lock(nq, cpu);
@@ -2979,6 +2982,11 @@ int igb_xdp_xmit_back(struct igb_adapter *adapter, struct xdp_buff *xdp)
 	ret = igb_xmit_xdp_ring(adapter, tx_ring, xdpf);
 	__netif_tx_unlock(nq);
 
+out:
+	/* With zero-copy, xdpf is a copy: free it */
+	if (unlikely(ret == IGB_XDP_CONSUMED) && zc)
+		xdp_return_frame(xdpf);
+
 	return ret;
 }
 
-- 
2.47.3

