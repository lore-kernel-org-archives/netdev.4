Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625811;
	b=VHl8xlpycz1f1dH/t/+RcvwBhXk0hAh+pg3VBbw3pwJmzIsJkfTdItViN2fK6HDFFjVh
	 3KE8j6w5/ioXXi7mT7NWvZ/9xhxvp2Hv+aDt5YO6WhibxwT+cQtUKzYnbJQXoLhBokNIS
	 3xo0kv+VuEu3vByVmTXFtax6Vh7UgADYFKgWjc1mZzTJoIW34/zliykS16xfjh7nM+OUE
	 lbDSPv/jv249wDtuanxPvts+uh4VjHIFkB9dR/aMp1Jx4WBsDaQc+RZNcjBydTdjMhr1r
	 udoaOnO50y1kbs2kPu8Nc+eySfuGy0jME3PRbMXrvj4Dl04a4jVGzzjYXyy4RBzTRdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SxkJ+/Iz6XM3KxB7kTwwJUL+h2ixxOrwyrj9bRR7mQk=;
	b=mAOlI6jwRYAxxyT8AMcSZGOqk8WLnCJnhiSHy/ghMGjWijhNQytKOTyhK7ai5oufZVDT
	 MKILMDL7M1kr1lJ0+nfAS1uGtSYP4eeaZS2QYNlabvCL29KlO96HtZCcNsutMpkqXaoe7
	 WzXD1m97Gqr72L1K+LWA/uNHodHjU85L/VQQ2ogb3C4W1/j18PDmQH2QJj+T0jsu94TeM
	 aZNRi1pX92IqhO2Hyg1Wbr1LWGapMQ1AQIngNrU9SEiFtNGKvIqpjD0OneU6TfoyHmiEL
	 WGo8IgONe8F+3ZekTrYS3RKYNkufQGZkeO3sGPKNiq1t52jscQG7Bs6mMRWiMvC0WLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=dDA+ZMjs;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A236606A6AB
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 20:30:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A236606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=dDA+ZMjs
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f066274caeso13697015ad.2
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 12:30:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797625810; x=1798230610; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SxkJ+/Iz6XM3KxB7kTwwJUL+h2ixxOrwyrj9bRR7mQk=;
        b=dDA+ZMjsK8pSOQlnkyiRAEpftalvUcHqRArqBhV2i6XGFxVhFiWsXYXNzJX1BjfFYI
         ZpLwUC09JmtCIcc/+d1ZtjqCNMeq86PEQ29f7HQP6Hq1J4FAY83C9lweJB3K00FM0o3n
         edMplxbGIDFt2dL6BZd0eE+ginj9MKB6e9J1tGeqW841QlJ2bMewL7tQShK2D0q3jMuX
         guo/vbuerB3exjEuxS2ibgIHN6eM/6mQ/lO1wvAcm3zzR4F78NhCq3O/voR/lwDg5nCx
         efvtmPulEw+/txRJ/QMwklOhkKbH9Q8iRGk+uuvB1jrbB7IEHPGTMO9CHJokR4hyeNHq
         ylxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625810; x=1798230610;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SxkJ+/Iz6XM3KxB7kTwwJUL+h2ixxOrwyrj9bRR7mQk=;
        b=h+gSzaiThxsvgbBRrtbGWLZg9ibsxzeR4KI19JNHLT4gX/CirClONC0B76qV1hP0lE
         qkc2bzBdVRT3z1U88rNCpveEkzvESU1NIgrMj8iUhKROl18h+0HaczXtgxxngaPB3ioi
         /KJfI3XzB/rEQg+5NjPyQWet/aRImSRSfeXeIieHVPgjjzCnlt7In07mUCxeiP1b93se
         wSIgpOrzDCt10bMweLILGAPJI5uBJJ5Jw1D0qhfkBijaeAnsk8KvXT6crOW7XfqDzvUU
         uwBTuHPIhhmLaNGSIDdkECkaCHjaNLmbZ7tIc4fqg3sdSQwqN7bjMqyNzztaTUHIDZnL
         0C2g==
X-Gm-Message-State: AB4q+uEEUa/x8IaHDuXGZLzyKV0tTvO+HEp2mgUsUrokusaYoUaU9a5y
	MyrudA7pPZgQe3U1jEPBxsgBlw55FHXHl2fjjcUDLfC6tNoZPa0PnM5xwZXqxBW7QTK6lHIbMj1
	iQPiZyEMW1A==
X-Gm-Gg: AZFdTZerL0n/As4U4t36vqMfmds2g1I0dKH8H2aKixj099Du8fnQ3ZRgTqCu1lux+e2
	ix0mDJSyiooLtgp4IyMAYIiKHCcbV3+HgEQM7IiKyxWcWr/XYctzA8uAgQEpXx9LBdMv5YaTmkj
	JjR/4qc3TI5rX8u9ujW7Ie61OpwKoWP+s65q/nMmDUjWZsvgIonLfBqtTgtStWsdCe2gvA4g9fP
	t+an+LT5pRchfe5osmzsObpSdeEwUECjc4v/XwKwmfsV4bmkOXKfw7BrqvZLm53jbVDyWKBHqMk
	WFwuT1gWWp+EWAqdjCT6FLr2ByV0yiAZ5cgmsXDghbqOnRPYsKm9HXvkEMJtHMoUVH8qKFT2Zvm
	whPoqDzD57r+qW+OGhsO4xsAvnocAiuTMLSZxEjtv1B2iAvPLQYnhtKFJJ+iMMUDP3tShsHQm+5
	Bz/Kd1LaGJFrntsvgkKq/Lqivl+WYmJlmsFJG5vJvCEMbjk4IC3MppCWFkXi3XF6CAvQv+mDbxI
	To2zBJ+ilKXgAMpKlWobNcJppsfUs7asoidwr999annW8DlqpDRGX7qeBOa6AweVzMq1HYrZ6gU
	IJcSRf8tmEciMkFELFYYFdDDB/0jNdSkNSihU6o/a8a15INrEaxWdxKgWGdWIkt9o2VuAUa6YsU
	WZNPhHvBRUaP7PO3HXDzxYJkJhtOoG1REAf0=
X-Received: by 2002:a17:902:f64b:b0:2f1:ac49:7e28 with SMTP id d9443c01a7336-2f548ed3edemr61285885ad.43.1797625810320;
        Fri, 18 Dec 2026 12:30:10 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f56332eeedsm28897025ad.22.2026.12.18.12.30.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:30:09 -0800 (PST)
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
Subject: [PATCH net v3 8/9] net: ti: icssg: free the frame copy when XSK zero-copy XDP_TX fails
Date: Fri, 18 Dec 2026 13:30:02 -0700
Message-ID: <20261218202953.3275-19-gsmecher@t0.technology>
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
index 4a7d1a6f470b1..989e85ab6a1fe 100644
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

