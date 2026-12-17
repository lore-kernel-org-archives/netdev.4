Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533028;
	b=m0m31dDNN4htPNYKBzhTOVLtDGCMO5W7mDE8LhOlUNuhaeG1gw26bnXr2zVcC6oGIZwE
	 Ignqx+ANy2BBI3gpEwzDrajWieeximpWHlazzr4LNiP/5lJqwm8PjIMnvMoExJN68Gb7P
	 27kG79D0Yp/T5K4LJFNpU9WzazJQtOnyBEMQoKtZ/BcgVspALikRExvOuEuw0TKo+XrXD
	 EUavKaDFEnVrQfMkS6fXFl1GT144O9r/Azz9fAyYBpvLiG25DHwo63rWe3foOcrsIlO2f
	 Pxhh61T+RjnXnG5KSYWD8Fupp9D0BBWNJNc/Y5KEG6DjwqckJ2oesyFHKykG7Msi2ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h75IfgdFsdqP9AIktjUOiQPUGk+TkG58xf0yFOO3+fA=;
	b=S72CXVDQmY5DsjGiS2WUJNHKRPSkJnQ8Q/Hmr8Uo0mD2Olw7X4HdfP/jlSXI12iX8RKS
	 IKj1m2vivZBUT12aE7QWHkoj3CNi50jZiABEmOvk0v2pDWsio+bmMXKECuUMhhjsEDjWw
	 NHZRex4C5qqQIQxKuG6nxZ9k3S098exMmVaokOo9cp1EETMVg5qEpSbk4iP0xlCwqRPJ/
	 GtEeZsbu9jJnRQqBV678+tzID4UjlqnAzq3LaiNEAmKp9+k38IpxCB8YzdC7KaQYYIiY1
	 qqB8K86q46xzeaHdpqPNGgrio0DsQ4E6HtsUsDr/0wRX3NIQ3XHKzxVmMeiBeAE3Yrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=etUy6UOw;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9851606A687
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:43:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9851606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=etUy6UOw
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b8b7bc139fso504224a91.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:43:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797533027; x=1798137827; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h75IfgdFsdqP9AIktjUOiQPUGk+TkG58xf0yFOO3+fA=;
        b=etUy6UOw03k59f78kpzU/2RqTE3Lhyi8E6de90YOT+9vFyFY2rx7NhQNhJ1M8UoTHI
         zwryLiR3clepQfZQwEeN1reDwbgJj8qR9LzHbvbyLnTTCOCc45LY2/n8kPQQv7qONlfe
         bgDoSk9m3NHq8qr9pai976qoiNxFU1jr/IXUU7WdhwbIlNe1swlSuaPTE5QDkFBe9yCj
         mrPRZTxyCJ5xihlwky12oQUOxuyq6fYS8Iw5zH9gSsgC0oSo+UOeumm55+KsnNmjp8p8
         uuLFElWRoS8MKPcjOUTP+onV4ieoPzOYjYw64Hlk0jkEQ6UuITQIFr0bNm7KQ971hbHp
         fODw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533027; x=1798137827;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h75IfgdFsdqP9AIktjUOiQPUGk+TkG58xf0yFOO3+fA=;
        b=XIUuZJWADgnqZcYJEcTSNqDfN2EFK8bAniB99s8KDdMNuJlPzorGAF2Eje25Kwv+wB
         w1Hlorp4kah8jpG0rs0zKB17n1tQLC6DycqGj1KFnR2O/5pOTEAu9O7muPCfgiH/O4K1
         icFgSH7jlDe7F0O1SsEO/m/Am42qx8X501VXnHD0Gk+cE3zbPgyK4oMmlZ7qWrm7vCIq
         Sr9AquV44iFbSCD9Lq+hqwlnuwiCnHb0PTK9R3qrILPfsgoiRr/dJC9PEauQz7R59WUk
         sqhUUFzmeD5LNhBT66bKT0WYm9hX3/bdY0J2Q+YHUkhln6FUyftbLImCcOh6IVZaBOEk
         +3yw==
X-Gm-Message-State: AB4q+uGnAxAimSjj8Ix9drEELafM31C15mtiHvoczWtGNtvBfWp/g5k0
	iKA1pwWEhZnPeFHmhU+OE6rjm1brvtYb10250MHFSWkZhL8SHUnOrl5rF/ZzSzLiKkjKpVzVyof
	/+koqBB4=
X-Gm-Gg: AZFdTZeRaniMERv73XBG0y/t/X8za4T99c2GUAHi8HOM4nSa2/JN7hes1Xzwl/XtvKp
	DzYhDiXoQ3VweWjK9H73pTWfpBa6F3CJ0KYJ24v44auxNxLGHsNKoTgsuSlH8RWitzXe/l4F/UR
	pSTVp9hNcUnXyT50Tx6gEZyEOi3z5dYKN+gEfyUAmqdCLzyRjWPklX2VSJyRGCk8p/OnAj4VQ4b
	Ce+JQhQtt4h0n9LT5o3MfYRp1I5x5J0lII3iJVH6F/ocCiqi/yy5ida3QWDKzHP3AWqIZjGbnB8
	wnF0cEPKmkTSaS8lK6/lRg9xl1l+A+5GaeWhow3y9OW/iEWBu4iIM12QkMmgoJjTzeyYX9xVHAD
	L5dRHnrmNy5zKmr9YeH+XRrnvlZk8UZwOo6V8v/CJlwrBcZ2M5aOWlXHtXW/jr4yoJGm7xxQQOt
	TOESXl5HjFh8jedtaxyeznU1Vrd0R3hSr60fuhfuJCDkBecvAAYiUuOSjiXxoevGHl0ZDH9jQ/a
	Zc7qVtEhpe3W7P+ahgtZjii+WR4cmH62grcQHtu3g2X8pAp/sV5+NEkPtYPrROfrareBH+NmQgi
	iljMbWaxwMDKwuXFMZTvyKw5DWn11fe6trzay+eTunNMVDtPeAguKl0nLKfSfuAgHkPQcU8dSNQ
	Q5Otual+w2Ao=
X-Received: by 2002:a17:90b:2552:b0:3b4:c9f8:abce with SMTP id 98e67ed59e1d1-3b97025f495mr2102060a91.35.1797533027247;
        Thu, 17 Dec 2026 10:43:47 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc45csm17817580a91.13.2026.12.17.10.43.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:43:46 -0800 (PST)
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
Subject: [PATCH net v2 6/9] gve: free the frame copy when XSK zero-copy XDP_TX fails
Date: Thu, 17 Dec 2026 11:43:23 -0700
Message-ID: <20261217184316.28888-17-gsmecher@t0.technology>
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

xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new page
and releases the original. If gve_xdp_xmit_one_dqo() then fails, the
copy is leaked. Free it.

Compile-tested only.

Fixes: c1fffc5d66a7 ("gve: implement DQO RX datapath and control path for AF_XDP zero-copy")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/google/gve/gve_rx_dqo.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
index b4dbfb1ba39b..d40aa660325e 100644
--- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
+++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
@@ -669,6 +669,10 @@ static int gve_xdp_tx_dqo(struct gve_priv *priv, struct gve_rx_ring *rx,
 	err = gve_xdp_xmit_one_dqo(priv, tx, xdpf);
 	spin_unlock(&tx->dqo_tx.xdp_lock);
 
+	/* With zero-copy, xdpf is a copy: free it */
+	if (unlikely(err) && xdpf->mem_type == MEM_TYPE_PAGE_ORDER0)
+		xdp_return_frame(xdpf);
+
 	return err;
 }
 
-- 
2.47.3

