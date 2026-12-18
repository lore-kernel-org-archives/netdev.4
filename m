Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625802;
	b=W9ASDQtdMuLcE0/uu74YzVjQ3NKgjs2JhEYQ7AJnP91pvm2+N+v0EyRYZnuNhwlSiVd7
	 V4CbauLDtScd6p60/bdinZ/2G0RKjnbfbgK0cAw2YeyvRYWSErldL1T0sA78iplEeR88Q
	 hB1lTOH6BkNqLbAFy0edGih8RXF1qq/8VKH1QktLftvzImqQKaeZVlHlPhxvwNbtPkBfb
	 9L0yL7Xqpp9ZqRYxjFdjkG/Zusnwm7BIyULEB1fKdSqrpKmeoO2fU+GoksDPtdMc40p5l
	 gqPiYaAjtvqpBs9NC3FS9XRnVg/Hai3tNNeDsJiZ/DoIJhtkSWJrvI5ILMAt2BzaG3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nocrqVhmBJW4oU2KhVTW+9noHKuJ6QWe80pbstlo/Hc=;
	b=Wh2aCuVOrrZp0NISGL2gCdCNstmFfqRwurN069r9c4H/Nds/ORuDQBmzaNgwDmTR4RZv
	 vp45VibFIZRPBus1JyA4GQJSgB7B6tlT6hyXed9XAcftgupNVKFXV7cteJdfw0dmzcKif
	 lLp752/S6daUoj/y6LmM2jTuxDMOVo4bIOvVI/ROQbq3cXY7YFmoRfVuEtYkW2hZEXbGx
	 CYWxlqpQW4PMH+iKmlAC6A2cLymKR5KhPpHa2U+t1mNVkqycc991BszO137HUGoq73NwC
	 C9mhoYSWJT0fgXlxr22lQ/0I8nwGK/MxB8UGYVymHWQ8cY5oK/PtdIUE2NmLKrVcdqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=XLEFo2ig;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29C42606A33D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 20:30:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29C42606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=XLEFo2ig
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f0634667aaso5771445ad.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 12:30:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797625801; x=1798230601; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nocrqVhmBJW4oU2KhVTW+9noHKuJ6QWe80pbstlo/Hc=;
        b=XLEFo2igWG1hRIQxaDYcbgt9fFUTos9JIZ2dVlqgsdvvOPsTH79pYxPHKeu3W4Kklc
         Lyp0KhEc0RIj7ayh9jAnzi9C1wPu8RDw04n+7uW5S9xqpLNlzQf/NDe9KEKzfVblm2AC
         wjkJPYx9rGWBlQfA1+c/7qN6tvFG2ZXS6DB/7JAdUzHrJoO2IkNLVFydeiXBb4XYwOum
         Id5rWwxEuXzPI41KSdtv8WFLMCoGk3UIPRXRDHNgf9rbqLtNllqmW8t7kPiMwrx9EDFL
         mglzLFZ8kN70VWCPUJ0BBjmtLDibzVYadONRgi6FaaSo7KN8oyLCG4/K0JxhpGRZgo4H
         4+Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625801; x=1798230601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nocrqVhmBJW4oU2KhVTW+9noHKuJ6QWe80pbstlo/Hc=;
        b=Izd5XGhgf1/uDyE/YIgchU3O/2yi/bjRZDR6QvBL1kNSjlR3Vqy8whfX4SBTldbsRc
         5hyg7NekF6KXUrcqZthuQC2rCHjcBdwpS8vmimmI+DTnsgOsXVFH3o/u5C3KJiqz4+dr
         1SqJFzsxz1xOtlcavYmqlmBmkagdyTGtyD4LAAIOXcj/6YQU2QUjzLKrmwIoyZbq9Dtg
         wwaKNKXQeJRTZh+OYw6lhreOFD1fqB+hTNOyE9f29njoLxNk0dXmD7M3mb4+HjdLiagP
         6WaiQ9Dl/6YNpIj338hViCt8LDvwDoyjwvkFz7y7qi97MD0ToA6kxFmwnGHfzZenCi1u
         aFzA==
X-Gm-Message-State: AB4q+uG8whPtZurABE+kn+4C8LkCIUvqHHm+p1J7c67Pi3dIFkiyZpxX
	s3qUtubwA0jAVLOZX+ZgD1xX8li+KVkR8iWzso6qQ09f9hLmL/swb33/ndai/loph2MZ3pLiKL+
	IsziEKkIwDA==
X-Gm-Gg: AZFdTZd4SquxiG2C49nRaNBg9kIQM7gP78FUnuTST86xYnkalUy7qXDwslxKyyPlgOs
	RssIC3PYxRnLgNPDPLCdgatLIoMBMTnr85qoXeJIGJPaVo8afhuoyCO+2Xr4zYztRavcLx2zK2K
	1HuFbYIeWvQ1tDdPb6HnNj2mZCgbKQhlpnV/L3CJRE1nfaQe32uAQkLiF+NPJNLueLcPaMlXO9G
	4oK8eKvZW6YxkinnOTQJdpaMUOdadkv1utMsOwld8Z4s3jehmGTnnO6W1wYQ1BxygnXsD9znazy
	i5n1q+KABTq5He7xS/Bb+91urWVn//nw8YvZK5hp1PCEMcuCTZhPBx8G4HjFKK6MzVQBT3lrtl1
	hQP6MVV4sg9Mx5oDPZtnDgWRQS2PFt/mo2N2b/bNQ7/gP8lPyi85IP/bNKJ645+J+684bmepRvN
	bg6G4TIxQyyqD9e91tU4tkQVnZLYfxV8pQHN62sB/2dbo0bummDNNqYU78QHpKbE446LOdxIrA8
	7DWz7sDI2IlU8USpA2M+FzDy2XRYmcBqcrzi0GYFZtqKun+X0h1bReDnSDE/QyBuPwoCyLIG7py
	0F4ida1oex5MwkD5ZC9aaRSgfedb75gS7JNd/e7nLGGfEgDOyAX7ykA0V2QRvzOABlKoOl+jPKr
	tPsejNH8P5YDZtg==
X-Received: by 2002:a17:903:354b:b0:2f0:d40a:cc21 with SMTP id d9443c01a7336-2f5808abfefmr6662225ad.22.1797625801513;
        Fri, 18 Dec 2026 12:30:01 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f56332eeedsm28897025ad.22.2026.12.18.12.30.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:30:01 -0800 (PST)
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
Subject: [PATCH net v3 1/9] i40e: fix double free when mapping an XDP frame fails
Date: Fri, 18 Dec 2026 13:29:55 -0700
Message-ID: <20261218202953.3275-12-gsmecher@t0.technology>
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

If DMA mapping fails, i40e_xmit_xdp_ring() leaves tx_head->xdpf set, but
the caller frees the frame. It is freed again when the ring is cleaned,
or when AF_XDP Tx reuses the slot. Clear the pointer.

Compile-tested only.

Fixes: fe63ec97e394 ("i40e: add xdp frags support to ndo_xdp_xmit")
Cc: stable@vger.kernel.org
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/i40e/i40e_txrx.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_txrx.c b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
index 7f68adb5109b0..ce56fb32bcb9e 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_txrx.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
@@ -3858,6 +3858,8 @@ static int i40e_xmit_xdp_ring(struct xdp_frame *xdpf,
 		index--;
 	}
 
+	tx_head->xdpf = NULL;
+
 	return I40E_XDP_CONSUMED;
 }
 
-- 
2.47.3

