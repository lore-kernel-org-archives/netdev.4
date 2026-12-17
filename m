Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533023;
	b=rwiG5io3TbQXoJAXiEcFFPyuykipBTw7CIRiMpFIdtTGrQL1VwPzV+9sUJ9RalrvcFkK
	 4bl2kDworxwnq37fu/kFfqYBJq+2oZTYbc0QcshF3yeW4wH+gqW4tve0VzhGt2wfgyU05
	 N01SIOWsC7hYF5KDPKLFLQu7DjV2bgP0uFPGyGFdxuCUDqpGBbZv2LHXukLW47exeeBrx
	 DHaJRcl0JEPXRC0hEPWtrOBYp3msuoQMVdhSDagOCZFZ/r3bUCuLbWoT+Vmnmj87lEKo4
	 nKGe11GFLzjma9ijQjVokqKSZGN0qbt2j2aNUEsj4v8NA2VoSusG5rCqk5Tf/eC4f3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=04NH2deC4eyveeXVnJMbFPuQ7OzjmHhiNE0RPFTSjm4=;
	b=2yx4yG2sp5w+8tCbMVb2PAfTibgGyQ8g5gUYNrOJnqKoc/rP9LT9BVYq2aOS0ejc9eMX
	 VHNW0KDC33Ez9fnaWC9S9dh22gBuFZm5gWvCStpllYN1zSzV/A1DhVU0x0DtRir+KYWzA
	 uFfQRmgV38wSeI7wDTarIAmCw1ZM+iutR5KL6NKxztmaLZS6+dxzU8cxuJIbj5PS31Fa5
	 EFv08/QMpvmIeHY6OqGUOIP+XWs8Hsf7Y1Gr+v4zzdig5Ni217MHxh/VFTgIHnzn20cGK
	 NXBU6xoYLW/vRIX7TXOVFAP52qEyCit/FiCI0RAMmnRYtMafLpn+t+6/AsW1FKyQdHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=dwBSMglx;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9565606A333
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:43:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9565606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=dwBSMglx
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f4f5bf835dso8812845ad.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:43:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797533022; x=1798137822; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=04NH2deC4eyveeXVnJMbFPuQ7OzjmHhiNE0RPFTSjm4=;
        b=dwBSMglxJVOBXkw9h69I61e+54JpFO287YfZO+AC/EyPFrAt2UrGqB6FCVuHZ3kJRr
         eyPjzyENjtMv4JA5hjZAZ38MBi/jj8Qu1tcKj6P/KbH8pX/GO4i2mAa3GMB5mfc9vWD3
         fYEZi1OaC2sul/PC4P/9UCCIt4sJG/jmNmpEsBPFpLyMowq9iHFBQQHUv5UIDfe/83AR
         lvS/UBdVF0pfJHzvfidsowYc8MeIMC/J2CYGLSLLiZDviwJNPjWDSk+Qviq5spyI5ggb
         M4RXniH2UhyX8XKLzTxyzj4L0W3/sntBVCS0fAaMy6i5+UqGfz/bdzbPjO+N0HgmC6zQ
         nxWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533022; x=1798137822;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=04NH2deC4eyveeXVnJMbFPuQ7OzjmHhiNE0RPFTSjm4=;
        b=WgBknptrcZyy7HeQhb569x4EsuzwZkD6ynPO9oVr4JMJ1aY1h19pphcy3g4Bmm3OoH
         iNiQOl+uxqRnotbwRwrI+COOMPIUo+vmCHMV8Lhp8hg0LRnAJ5+/6rK9E1n/erzwrYWB
         nuI71OKM9mKcnD3yaxPQdhrtX562p4BVHCDcf4ruUWwWgWlHVrfKKjEok64cKwnGt5tc
         jZVePYnObtG/MMql7E2c4//JPFrAMiEVwhVe912x2Gxh7crx5QHBIH8k9GxdS2jT0e7H
         FLHFJmDWe9M5FQyctRT4JTl45JAVlMPMIyJnTqorLWq7zNRl86/JpRIXEPHiMjz/aHD5
         QWWQ==
X-Gm-Message-State: AB4q+uGXZCoTsxDk3SZAwUvbyHe1Ygh4c6SzFsp2JgiPC7PvcbQyLeuv
	W0/U7XkyknaoMg1W0aX2eOmAz06FsdjhOA3kRjBhVamNJ3wEcvFboPmabTvBzqdtklsqivmY3np
	/H1bSmKNkEA==
X-Gm-Gg: AZFdTZdKcpvQq5I3161J0HTc5Ufvb9gIpRedSZCrCdcjgOLdIErBwzg+jaWEcfGJgKe
	XKn9olc6pL4kM48k5Z7bdAEhz+GA7Ql623VTAXJKX1pPZ3YyfCrKxz3Yd6B4H80M0IOI1biMGnv
	tCLycK1CORK0Ry46ncy2hAZUJ8+K1l0hK9f7Z/YzPxiAZPPpLmZCg00HagveKUGL9GJljGEjtiu
	J48OTT44hEmAOhE3v9K0iVXyii7BB0z9vOTdc2Bw61XTx87FpX/WbZhq9rRmfQ1FoEi4jRHgaer
	R8vwyFdJB80GDcFjL5C5yZcYJPPSRD/28WQIAAbBcTjiP4htLPldpaU0Io0cApZ3gOI0pn7eT86
	XJV6ts0cZ5tXq1h+y+P5nau30B9oqSNlJFGpmAiZP5HXm+9P4qk/HGohiaEUbaHst7tRQfrN6PV
	ngRixVLpjXwYsz75U8/QXFLnkyxZH917QVEdqUEHIPep4/w2h93XpRVSyua6fut48+NZ2zcXkPg
	us/B+om1r/bIgOiHaA4jRK9G8htO3DaX+pi8G1USxEqPtu7tcPUXQxKQA3Z5ctWwo3FgfAu0S+k
	x1mF0YKjbwoBp4gGbDAszK5bO+WxnHcBhHMyUau1tiYEs8yUsDnBgbUFGG92k3mgBvu5wLAkPQC
	VJwiiC1Fs2bX8
X-Received: by 2002:a17:90b:1fd0:b0:3b9:732a:576f with SMTP id 98e67ed59e1d1-3b97465778fmr1694685a91.17.1797533022107;
        Thu, 17 Dec 2026 10:43:42 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc45csm17817580a91.13.2026.12.17.10.43.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:43:41 -0800 (PST)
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
Subject: [PATCH net v2 2/9] i40e: free the frame copy when XSK zero-copy XDP_TX fails
Date: Thu, 17 Dec 2026 11:43:19 -0700
Message-ID: <20261217184316.28888-13-gsmecher@t0.technology>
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
and releases the original. If i40e_xmit_xdp_ring() then fails, because
the ring is full or DMA mapping fails, the copy is leaked. Free it.

Compile-tested only.

Fixes: 0a714186d3c0 ("i40e: add AF_XDP zero-copy Rx support")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/i40e/i40e_txrx.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_txrx.c b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
index ce56fb32bcb9..2a51fd482033 100644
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

