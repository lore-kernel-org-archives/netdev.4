Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533031;
	b=0PbQyiZbZfI7n4KLaRD11BeDbt6HxjIgDTRCfRqrhseXHGpBlD0RuI3sqt+4/tX+3+GM
	 65rDHOSbxRiIOtp0KRf0k8oPPBspKn0fwz16CdLDQ79ukmbkUZpKCYNiDG1WUhURkwU7N
	 /5huM+HwtSoUiw+l7F/3FJVyVlW7eGFT4kxZa+jXISxhj+m6JYXPEriliuMJxEBhDlC41
	 mWSB4IdW6JnH3iNOwhrWCBj0TUo7PjO7lMVr5mzpKln9Bfk5bi78Z7JfJVd0och2qQAhS
	 wA042L4EAbR5c5yqve+0idfy0Kt5E+/3BS3jyv9fnbbQWXmJWxeEWS+mCodvdiK2eZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=88B0uQIlSYHc4J15jHgqREL7CLDDbY9E1/G1tOFbauE=;
	b=nTmdiNL2RTPUQDjo8Jv/rCNDaAV7M40WgDGH96UTYUd6KS3vQOqOMk8vZlNr+Fq8iobe
	 Q3EkypsXRT9zGL7MkFkI10U8hpx4mtMJD5tPuYwhGD8Qa39hFuit7ROVo++14kt2QBQN+
	 aPG3Ws7vS2H99dROp3JgO69nB86mSVnDr22y1s0YZU6afHnAreducm/lSTAxndwrQKQ1g
	 AnMi2OpvXz59++PxoiDTppAg4bGmL2fJLfxSm6ehvvi3Gfr4m0ipBWSPCL/wwzL7tqDzx
	 R443nyVtebR+w5TSlbSBmA8m1BCq4rCX8AcjfIue9dW7Mvt6P2Hfu1fRNmhuOOAZhHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=DuTNPwoZ;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C0B060A2618
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:43:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C0B060A2618
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=DuTNPwoZ
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f04e3bf46dso7521985ad.2
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:43:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797533030; x=1798137830; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=88B0uQIlSYHc4J15jHgqREL7CLDDbY9E1/G1tOFbauE=;
        b=DuTNPwoZxbIos2vCBhh3W4LYV1Acc29Zffj2fPWnwsTDddwMVIkLuPLm1gQDk7ecDR
         ANamc1uiFbMcKcMEY9D9qz6ca5vS3B+cjhinSMFsAEqQ784N0QmIbIuB5mtvW2Q6ys8B
         9bT1NH4WaLru/67r1J3wNS4EuxyHeW5rgTKtUIU4TmhtlCRTx7GdmVKhIqlwhJvethzV
         LrcdpIJp56FPIADgIomVwvGe+cqfePD3RQdRyJqAWTt8scaUUS8ZFIK+IePxYPctepTe
         oIsUOwsr1YHBdA+vVg10Wk+KIcmuIdlAePaCqFy34vzQLVs+CSuY0KzoQbjut1PAqcGR
         Bflw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533030; x=1798137830;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=88B0uQIlSYHc4J15jHgqREL7CLDDbY9E1/G1tOFbauE=;
        b=bc+K6Fnq9jIT81v/3u52K5thorJJL7rMnz1KQdBrRdXl0wSgh7GhAwyyt1aoL2BayV
         fl9pAgnk+otZl3nbzt1ylb6ljrr8CUguYGDYToQhrA2oZHH+6n3dEPlpiCbipWPOXcj0
         JEjgEqSgPWVHgHwOIVrLS05xGrAZpBcewExphtR9/JHPHdrYyYRSa1r2xa4WKWY55H9G
         ztc5xBask/z5P9sehwhDgT/SWExqXaEZHhcwWzoD7PiZX5Q+FdiLI+Xr08CNwsfcPy2X
         RfZlzI507167EGvX/d5Gi0PGaURtCV594qkjVgtoBRk8SOrnfLeAFbRljdv6XnAArULC
         BbXw==
X-Gm-Message-State: AB4q+uFDApbtmhkfjLfiSDWyaubVwDkqicCzg/2e3RMzjthHw8Grjo2f
	1ipqmD9c7Gb3GCIErqH5ckkZikoOqQW83OoLjjLa/agFezDPCG628hSu69YFYsDXyWkY7epX7Z3
	U4AMxWc8+Fg==
X-Gm-Gg: AZFdTZePvUsnexQBsjSLjehhizg8glXnL/hqos3OPea/RWpImFoIZ57pzNeC95OoYd3
	6lD1s5LwalklVwY9Kh+ma4u6zvr3eLXJlpszCCFVNs+8sxal8Gx5vkmgCM74qpeWAKxU9EGPvPC
	91EcbW5w/tspSIPEVLQLPn/aO8O7Qd+7BRek6mKNp1hmZnBQwbNi48uBcbDf6e5E9ABHF5Yfrea
	YIGb+3LREra+vGZK9efigQSa3taAzfeI2JTThHXq1Nt0ZaHNBbsuBdbU6D713P484yD4B6MJ6nb
	Kz7Jp/ccUAg1OUmVXmXwarLPOLRbvCP3f5JjVCYWf+tT+j6DDwRq5gmelRneS8q5BMLBrZbkC6l
	oNK8YqGe9PEuc0SDpYM04TIw06G3kGl7qfIIB1h825bTWJ6S7OkJ3nigGqoCj86iOqAR3fiLmCy
	1HPQ3+MwnvQAZIeLaSDWpY6cXnPs2AtSumeIZ+mdwZPYYmblISgV0k5v0vbo5b+pL9wAsi4rTtN
	vguNohsxpKIPjm+c2sMbp0derqiFEd3gwS88hdtPKNqMXeFe2fz3BLSwOwmPEo2662Qn9+HVe5Q
	AuwtXABdRsz3uEV+3CatQbSgiGrrgbjmKdQms/CcHFNb13xVJp1HguRGMkjApyLCwIAQken6gYr
	6JuecrTSPmLJXWaBRd1iOyl6zUpe5+2pI
X-Received: by 2002:a17:90b:5246:b0:3b9:5393:1fa3 with SMTP id 98e67ed59e1d1-3b96fe68ab8mr2372292a91.6.1797533029676;
        Thu, 17 Dec 2026 10:43:49 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc45csm17817580a91.13.2026.12.17.10.43.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:43:49 -0800 (PST)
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
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net v2 8/9] net: ti: icssg: free the frame copy when XSK zero-copy XDP_TX fails
Date: Thu, 17 Dec 2026 11:43:25 -0700
Message-ID: <20261217184316.28888-19-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217184316.28888-11-gsmecher@t0.technology>
References: <20261217184316.28888-11-gsmecher@t0.technology>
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

On zero-copy XDP_TX, xdp_convert_buff_to_frame() copies the XSK buff into
a new page and releases the buff. The copy is leaked if the frame can't be
queued. Free it.

Compile-tested only.

Fixes: 7a64bb388df3 ("net: ti: icssg-prueth: Add AF_XDP zero copy for RX")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/ti/icssg/icssg_common.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/ti/icssg/icssg_common.c b/drivers/net/ethernet/ti/icssg/icssg_common.c
index 4a7d1a6f470b..989e85ab6a1f 100644
--- a/drivers/net/ethernet/ti/icssg/icssg_common.c
+++ b/drivers/net/ethernet/ti/icssg/icssg_common.c
@@ -833,6 +833,9 @@ static u32 emac_run_xdp(struct prueth_emac *emac, struct xdp_buff *xdp, u32 *len
 		__netif_tx_unlock(netif_txq);
 		if (result == ICSSG_XDP_CONSUMED) {
 			ndev->stats.tx_dropped++;
+			/* With zero-copy, xdpf is a copy: free it */
+			if (xdpf->mem_type == MEM_TYPE_PAGE_ORDER0)
+				xdp_return_frame(xdpf);
 			goto drop;
 		}
 
-- 
2.47.3

