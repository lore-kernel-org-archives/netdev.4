Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878388;
	b=1VGNWNLOcZHE02/ryfSYaLuNVRToXB/h4+gMUHEWC5eNEWBWTZA+IOfkbiJhURGCk0Wa
	 qtFdqyGxlqHo24AVYZ2YypaT78M4vq+DqT7dIKMraLkdGEwBdnw03/pP9Hd3dsz8E/YDL
	 zB+dJoYxwu4uqwk+0fBOmwg2vxMtV3bQ8Ad2umYCRMqc/jHG9/TPp1uOsVlrwX1Htg0Wg
	 v6IrkM9kVjnpMADkWMsc8rtAhhCHeOCdqAyoLYynhejQEMyAlVNNzJRRBtQtLKpVPbOW1
	 B7+StZGsoIIQgG1hGxlLNgRgIeXglD6wyLY2zm9l+g7pVkUDdpqkvTspGEzwZ3BZuYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OXIG02yP6Ww+J21xlfyoj/KKjSYvV8Tmu/LP3UCdoxk=;
	b=Id+UTD9KNOXE/8n8CXyBgIaly/Uxko+2e3h1XFCt8Qo34XoHcQlIkxYiiNF4RWH5cIPJ
	 4nfwbj6x55MUg3fLI28k2gs2Re/8gIezx3vbtczSI17PGUVWdfIxW/MgbWhWMPN/une5/
	 v8uCjuHY5DVRB1KhFx8ycUoMWhBhOPcO5wq/wKrXKXV1KdsTP/QheVPMaCwAOCqF3tG5k
	 IpxfGMoig1BFU6rThM8TfQZbfAlhRzl4tGs0TuGHZlLAAec/c2OHexHGq9DhYNu+4hSlI
	 +wK9e2+AKC5VUfyDXqXSKx+W8yfFxrZMTw6oJPDhIxP8lViK93Icjo+RQmqZNLWr+sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b="NYPd0ay/";
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF4126081BA0
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 18:39:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF4126081BA0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=NYPd0ay/
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b9c5e97dbfso1214210a91.0
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 10:39:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797878387; x=1798483187; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OXIG02yP6Ww+J21xlfyoj/KKjSYvV8Tmu/LP3UCdoxk=;
        b=NYPd0ay/lwoksCs5e2L58pwGaXv9OVq4PHP6lBXC67diClbc2sQhjx2IbDWU0F7WqB
         kDoqQKBPI3w/9snxrQ7ZwZg+7QviRNtSeP39JQVsvKaMbZhjI9hHDuXJP9TekHWhUMt9
         sXan8z4tu5syV3+MeUAETvq/4TBhA2yyf2Iq3e2SuT2wExYazwR35XJ9mfXwWHtZnoqA
         tAMt3IkTLx59NtskXNYBv6ZuUAlwgP2vP8LEKEbHf28mOTl9xH9dsMtgpKFoinjlaDv5
         cO80M5r/at4NPbEyJwK3+4DS66Osyvd1oce5ldqu7ySgo4SK/dRGaOtqZuF36A7cRN+v
         22iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797878387; x=1798483187;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OXIG02yP6Ww+J21xlfyoj/KKjSYvV8Tmu/LP3UCdoxk=;
        b=LQ+ifFRFhOiULguKzWQWpUJAlPb1xlUwvuM4ybPfxHsjaaPPLfIAJsJvFiRCi1Caw5
         vlN+JWGxOoKBBph8HBEceH8bkTw/IkOGo6JkrYWv7vh3/hDGv3a6BRz/eyTZBKPLrvGu
         ikp/eeS4kJ9QwKYPulp6APgAnq/hEp+Ue/J8kctwBfECU9CuK9u932Mv34nu3jhUeyoP
         4/4M7Px46pOzXA98ENHKPiW42LnauO/aJ3MW4LOu4/dB3qNRlRkbAFNkDYs0Q9CdZM35
         pztN+OmlVYaIXOHCtC1dqsJeLJeTTc0Q+3BD8tc3n6xdZng3LGiqgdMR+UA3Cwqqk4q0
         wf5g==
X-Gm-Message-State: AB4q+uG9FSZVX2UcWUBZbN9AEN9XM5cAJ52NJxDar6y+XE4oioRwsQIP
	ex5UFhICXyMe+7jNKe8PT9ufC5UaLsuB2J1GVIQR/WH8rPqF0gUBek9JmnIs3ntfONL93xDYRKC
	cI7Yb6SU=
X-Gm-Gg: AZFdTZdBkqZFOyVVAMx7sHoj7dND5gsBisxp86Vf5AFwkM2OAkoy9FQ47ufivukMuYG
	y0zqEmhcPlywfMlKM0ZRTwUuK8mBCWrdBf7uptwXXygoR7iaib7/QY7LyOCW/ElBepMbHz9Cmii
	hxWu8tk4RWX+7jr1jUCVm57Y7c7nY4wxO3My0RQhl4JRWbbdyS1tAS7RScstlmTqG/pql1/gxlj
	WMFUUV1pfmaLowi7I33pKNSDGyC5bNVzt4WGOU/2Ai4zGi8k41WNCDhftVgZuFVtcg1hVaGXt96
	y60HjDxCFehu61m0j9+St/XckTrDt3DAMBzfUgHzgpxwA9TiolKBO9igxMsKE8dC+bMswDmZEf5
	eXbhbtmdpqwO6d7G2FSctzmVGJeD5K2SaO2WdTEdoa75KGEFLpIvaAw+CrTZPgINuk8ohkKlPnW
	6aXpInZXMJWliKoFrN4nCsgAwMNdV74M1ZCEUUXu7HFSSYOVpFgCiGdcgEBdJVbFRFKrtfQN7ko
	psQhvKRuk0WFn05hYjTVcPw89GPKT8wxf6//EO4g6YjhrFmnnallvmZvoiiW0t0vFV7sCSLPYTC
	y0NB8fN9SOrToztNs0CaxZEsp4OdSprz+XoXzwuAKSg01b64XvfjncAa5BXRTxRj68nTm0xKieR
	PoPDkvx2a+ceKpvZW7d/ndnRwYWIsU/kdcuQ=
X-Received: by 2002:a17:90b:3806:b0:3b3:c04e:4b61 with SMTP id 98e67ed59e1d1-3b9b692517cmr5843889a91.47.1797878387079;
        Mon, 21 Dec 2026 10:39:47 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm6314713b3a.37.2026.12.21.10.39.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:39:46 -0800 (PST)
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
	Philippe Schenker <philippe.schenker@impulsing.ch>,
	Sergey Temerkhanov <sergey.temerkhanov@intel.com>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Subject: [PATCH net v4 2/9] i40e: free the frame copy when XSK zero-copy XDP_TX fails
Date: Mon, 21 Dec 2026 11:39:30 -0700
Message-ID: <20261221183927.15351-13-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221183927.15351-11-gsmecher@t0.technology>
References: <20261221183927.15351-11-gsmecher@t0.technology>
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
and releases the original. If i40e_xmit_xdp_ring() then fails, because
the ring is full or DMA mapping fails, the copy is leaked. Free it.

Compile-tested only.

Fixes: 0a714186d3c0 ("i40e: add AF_XDP zero-copy Rx support")
Cc: stable@vger.kernel.org
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/i40e/i40e_txrx.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_txrx.c b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
index ce56fb32bcb9e..2a51fd4820334 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_txrx.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
@@ -2246,12 +2246,20 @@ static int i40e_xmit_xdp_ring(struct xdp_frame *xdpf,
 
 int i40e_xmit_xdp_tx_ring(struct xdp_buff *xdp, struct i40e_ring *xdp_ring)
 {
+	bool zc = xdp->rxq->mem.type == MEM_TYPE_XSK_BUFF_POOL;
 	struct xdp_frame *xdpf = xdp_convert_buff_to_frame(xdp);
+	int ret;
 
 	if (unlikely(!xdpf))
 		return I40E_XDP_CONSUMED;
 
-	return i40e_xmit_xdp_ring(xdpf, xdp_ring);
+	ret = i40e_xmit_xdp_ring(xdpf, xdp_ring);
+
+	/* With zero-copy, xdpf is a copy: free it */
+	if (unlikely(ret == I40E_XDP_CONSUMED) && zc)
+		xdp_return_frame(xdpf);
+
+	return ret;
 }
 
 /**
-- 
2.47.3

