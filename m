Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625806;
	b=sZb9Nnsv8DTg0wjYjAZ6gEueYW14AWsmhQOmjqcvrhU+lQZ7o0AxcvJwSVm2nbrafwHf
	 Yg4M9EBfaWGAO/k8UPz1OLHSB5ZVZL7rm8I6ckr6wV629+tPF6h59ZX+PHbkDPI4cVVS8
	 KXfytFMkg3QBwRTAvxWgz8gs+sjgg/R9xJ6m8iZlqcwsfvnc2twCeVvZp0UnwMuP6h+kB
	 EajZ2fTELH/fQgKDjVlpy5OFsXkUOc3n9lu/q7TChnOOLsXFhkvxyDFAcPpeHMz8d7icU
	 M4FI5Aw6JOeXeisuCSjEE9wOT3RsY5BoL6Apo6jefXD68KI5nGwQaR7WsShhZQCoT9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=949AGbJDuxR7zUv3Szr3D9QdaWl/kH0Pw6GDH5jxng4=;
	b=jk2dqTuSCsyKUZyHRjoDTCJB+V1tAhAjH+jmUv2j8SSJZLNO1jxXGQdiM8GQNlDazwg+
	 8CVHPq3PgXABZFLTtvq//ffzH3bJlcIvQGsIbmk4xK4fpAz3MRVLlehineX4ZjZYQPoIg
	 jcjXzqBIRVP6nrnChpZgX2JW8wIXLRe/PYEq9xeNEwY8rgEiC0wsiB6t9sG2TLR9/kwyT
	 6GeTGvkMYeCLtX8Z5cKR93/5s5nsFxAd7YwG3m78u49tNhoiHQyUphv9hCW9N13LAdZV8
	 FlZz12EgF1NOv+SXNb9GNfHsgQxnbIwYxeul1aVleqiRV5P6NkUfZaIqw2X0utpPrDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=D3x+8wWl;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FB66606A331
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 20:30:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FB66606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=D3x+8wWl
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f020d0169eso13298785ad.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 12:30:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797625805; x=1798230605; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=949AGbJDuxR7zUv3Szr3D9QdaWl/kH0Pw6GDH5jxng4=;
        b=D3x+8wWl3hr9l3HxRNf0n9PQFYSFIxOQfnVtWwSDXY7pbEJPa/TLmA8NQDIgeH3PJT
         mg2SpwbWKjzQ2DrIjgNPKhoAj/9xSdoenP1y1e0IfiDdRsRkvSKuqN3SMa0iDdVYthR+
         xty2el1vtdcfEvuBua/GIPDDY5UtR2bfyWrZLltOIAV1+ZcYlQmzJaq8qNSYnarkbnK8
         xdngiMvag2z/DOcSpdcZzARNfP2La/JRnSRYpHd0ojMNboAF7BxS83DS1DuVHKopx97i
         qqveO246OSl5D5klD+q0uy0QVokQwp4E7MdoFmOtx2fzmaFisw0i56CI/rejmmS2YLCs
         3giA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625805; x=1798230605;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=949AGbJDuxR7zUv3Szr3D9QdaWl/kH0Pw6GDH5jxng4=;
        b=o0pIrlrFG4TVoLjdDDCxa2Pi0w/gRgol7YYewSFlQcwET1o87Kt89JXT4SnYvLQ/mS
         OdZyxscIHJ7RMsLukyicSU4ISQBUJgnBKDHqljsWMkViEzIPZCH/Ieg/OOQB/T+tbAeH
         yy8BAH6jm4YHrWh7+8c4mygpWjuawfKYEVwxElgNQZJ/JAwgIrbUy/rBPP2nAkqWJBoR
         0nc8Fd9z5uS7CUMQxTOMss9DWip4FK6tK+z5sjlw5AYh5tTw7QfI29kTS+THYdP9J397
         JkNuRfbatZz+lgcHwgQIa6rUfeHNzcPSRq/dat0RFojPb0MlD7SyryvqEBfONCLcWP+X
         5wLQ==
X-Gm-Message-State: AB4q+uHjR75U5JI0Ma9A0Mhv4ObjetknZYvsYI1Mo+GQGtRtDy1CmsxI
	F76SauxGqWAJz0Qwc2atyVL/llqgj56Bgn4osBBfbUXvmNUk3qunFRlxVijTN+7K6YtEXAEYPzE
	WoRLMq2uzBA==
X-Gm-Gg: AZFdTZfRLkG/qIr1SMWVk8nBMlB4L47Hk2juoP/l+m5/bYlaH2rOgslBjMfsz7VPih9
	k84A7sEhrLyCdlH+weMEruTAVpYSXNVHv2I01MR6jZwHMxQFTH/oQSV/3IJw6Lihi00ZQqg7uwU
	6xhytykebh93I81/F6WpKGzP7ipquZJWG0sQ4me+Sl0AtUdrcr60tRYyFV6ibzKRlhQ6hjhnHEA
	hmMh9noubvsb7TSBDgy2T5sN9o7tEGA0vhqwc48AGWwvNNEy5z40WyAoj5EnW/JtR7Ms32pp8fL
	pYMbK3++w2+FNP1SkiRpzoA3Ddn9rDoOOYqs1HXaRqbZadxEPCfE9lOhV22uLzTHEzCxmvuZQ5/
	EnL2SOYsh5WvjcZ62COnBqVlWQ9mQooQXxcnZBal/4wc12NDKlzKpHkJXrLMIsRR03OTq0OyqHl
	kxagcxHOObbvAvZ+OB21KmzTC+fknWcAiVrPuGJ2xXcScqpE5vUmWPUd2jUt4sg1gYubewNMlnb
	VVJQGJJXvXuLlHUHh2MhI+jQsRFmgogKUPMzX4owvt8M6ExbhUADVRFeHKTx5wgD19qGwKMtp6f
	R1RsbfgLFCMcIOQfQz+0ynSlHZe0N76naWjd+wxe68nZzNme/9fIL431wlvLbk/zMo6SSbZ8rwh
	QPe24aWOW9YJBjg==
X-Received: by 2002:a17:903:2ac4:b0:2ef:d157:e128 with SMTP id d9443c01a7336-2f549264a35mr61477685ad.52.1797625805408;
        Fri, 18 Dec 2026 12:30:05 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f56332eeedsm28897025ad.22.2026.12.18.12.30.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:30:05 -0800 (PST)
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
Subject: [PATCH net v3 4/9] ixgbe: free the frame copy when XSK zero-copy XDP_TX fails
Date: Fri, 18 Dec 2026 13:29:58 -0700
Message-ID: <20261218202953.3275-15-gsmecher@t0.technology>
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
and releases the original. If ixgbe_xmit_xdp_ring() then fails, the copy
is leaked. Free it.

Tested on 82599 (X520) by overrunning the Tx ring through a loopback
plug: each failed XDP_TX leaked a page before, and none do now.

Fixes: d0bcacd0a130 ("ixgbe: add AF_XDP zero-copy Rx support")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
index 0d56466956c1f..37ca74862331d 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
@@ -131,8 +131,10 @@ static int ixgbe_run_xdp_zc(struct ixgbe_adapter *adapter,
 		result = ixgbe_xmit_xdp_ring(ring, xdpf);
 		if (static_branch_unlikely(&ixgbe_xdp_locking_key))
 			spin_unlock(&ring->tx_lock);
-		if (result == IXGBE_XDP_CONSUMED)
+		if (result == IXGBE_XDP_CONSUMED) {
+			xdp_return_frame(xdpf);
 			goto out_failure;
+		}
 		break;
 	case XDP_DROP:
 		result = IXGBE_XDP_CONSUMED;
-- 
2.47.3

