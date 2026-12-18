Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797625804;
	b=DU6bMssb0y+2WVStYnkz/vOXmEjMC9xvW6tXknJClQFREMOBPjcIGSybjRk0Dzq41+ME
	 sdrj3q5pk08sbhXWuwQ7Es/oMSW2Hm6tLOsZPTPZTU2TqzkG/QXbi3XKjzFIEqS51RT32
	 cAqqRC0Cnia9Bs6V3EV6Mltb6zJ3RaRPhsowZ4Ou7ZFX2BPHsiB2s/AGqb22XRmbTdI1/
	 rhoHNglb9AbimPkTyIdf4RBhE3VoTR5mR6cet+evf6Xh/dLd7ycB5va/K70nO+T6mwbVm
	 gFS/+WhR1OFYQgZjtJDZvic/IfNAP8pC9mTy2T3J1ufH9OTV+cgkoc81tPj3K80xwpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797625804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OXIG02yP6Ww+J21xlfyoj/KKjSYvV8Tmu/LP3UCdoxk=;
	b=gZ/jKm70uus6PD2Svgefh7S7RWvb1Phn5aSH6l74/M2jeSENgUy6RvIsqSHY9ghavjGF
	 t3LJ2dt1xkHD+/OSX7LXB+6Uth02qi2gzoxExMJWU2fgCztHvTkJQh4f6wUfpuBVNPWuH
	 HUzji6f5PitryHyvf3qt/n0Ov3W2x8HC7x7U/2SVhnkk/AwXYKmB3Esxkd4G24ophEl8n
	 LhnFm5UJ7d/Q5Qc4l3bzu00zBhh/wNw7bdIaYBtSrhl+kN/Fom7nZqWLID927k5eB7lL4
	 mui93e/is/tpTnBqbbf1TiVP0fQCY/q1HcY1VpLeMkoDWVZ9X604aCawmIY9zGc44Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b="OE/+6kYH";
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1743606A332
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 20:30:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1743606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=OE/+6kYH
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f533bc59c2so16030035ad.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 12:30:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797625803; x=1798230603; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OXIG02yP6Ww+J21xlfyoj/KKjSYvV8Tmu/LP3UCdoxk=;
        b=OE/+6kYHxMXv+dPK/Vp2m0vxJ7tXxPTejTg/O0Y5H8w3gWP2WygrWsn+lLTD+mBp6A
         CUOEs7TXSZ4PnIZdIenDAUWU4aIQffk/xidhPtnotGP/7WW9xOj8HBhZDufxbjk2ukMc
         660+Lj1w7QQq2fdlGfvnrXv5lr6qB3ZHG4KN5NPluWsYNBQLp9ICty/R6U4rNVI9hLeA
         syL8mPllK0jR9prOkLHeHQOC6eYNk3FbCRCSIh8z2hH7aZk6dVuUEqWKjFTuSleUGuPr
         WxdJhmHw5TzSAxZk/PKFL8/Cw59EtlKpg0buS+cDU2ZlXIUXYIKNvxlkk/4LcnsXauOX
         cTOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625803; x=1798230603;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OXIG02yP6Ww+J21xlfyoj/KKjSYvV8Tmu/LP3UCdoxk=;
        b=yWyvWEOittHeGXVaQKjGOj8RwuSYw/wKAk3daASe1XddFvikZcNZGSQKA/uGNDUu+e
         huQ/1zxP7bsr7tvQaor6j7LWdYi3aZ/Mt4LliXsBuHnlHAzn1pRRf9xL/eiX8fRs7sbF
         kqdPm+SBacxWKalH06TzUCuNK6zwR5N4thbSv6cGuROnCnUbw/Z/GTlc0f9GtuyDLQdJ
         Pq2NDHKujoASWJexFt9BEN/cwpAoWruONF2bXHc6BWbsybPMwbmKB/MXmaS35DeY2pj2
         OiinGdNOWLyzHpbMABRqG0ar5LqMV/N7PWX+q5xWx25m+2Bn+au5m38UhMEPRLLSKfeR
         XSLg==
X-Gm-Message-State: AB4q+uEDjB8ULu96MRx7U2S+ENdS43enlF0yNZnM24cRC5Vic19/0eV+
	7D7SHq2OWkMoNF4CTEaJUXsDP3hMUUGnDkAlDYO2sfIBw0GInyWUG6O7vYYIkAWSEaEoxMIrvAa
	F09rmz7+Wvg==
X-Gm-Gg: AZFdTZeLg8dYkiC26JujMH7ltIJaXSKl2fiBxHa8SPKg4T47jSwFAyp/fnnvIf76EQQ
	DzifUk73u+KXcSr+vHoaORARPKq3+2KEt2dZ/GqOkrHrsoqGwpzlJo8Vyo4vx2teE8Iuzze48Ui
	5/W93iDyxrIVQEUgnF6dTKCPnckyObKsn41Mfxs6tVQEpp9wbQcG83aexpixZ5ByuSZrKyFrBJX
	VJR69rcshSdabQityUiC/fB+p1RJlETX5mmlUw7FtWdaCqR64AqBHWmpgxhF6b6m2CN4eyp95aK
	H9TIWwESyq0uVqyg1wRU3nUCBBswjxiJR/3XrzbGl5vme55bXAf8Y6m9XS8SZbIvE8ZqRgnGMAK
	bvPIhL7Z1mvET3R+X42RgdS9FL33PGBKSKGBoIsLGWfOzC0ftJwBqLJ3WU5RR8fvXHOdpUBNoHn
	auEH/XU9Mi8rKMl0FPCk8JR4dBZKA3Bv7vgF3NzKTMDxRel6DMl54VRFukTa6s0lJHLs/oaWr4m
	tGmx0n0rQdZvhiMPC1MxAYrJkYjt4MUd6pKjllxKCdVOv7eDiq3SEeM+KWo+aAKSfTBjd6fd/2o
	OU2f/Im3/AUMtQU4tgsnPf/3ycM/1Q7atTV885OMT8RuWNIB8ydF+RLhBl5BtabKIErsh93tN9C
	+Z4NrFYui6FeVCA==
X-Received: by 2002:a17:903:4685:b0:2f5:33eb:ac24 with SMTP id d9443c01a7336-2f56b44eb49mr30747295ad.2.1797625803028;
        Fri, 18 Dec 2026 12:30:03 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f56332eeedsm28897025ad.22.2026.12.18.12.30.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:30:02 -0800 (PST)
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
Subject: [PATCH net v3 2/9] i40e: free the frame copy when XSK zero-copy XDP_TX fails
Date: Fri, 18 Dec 2026 13:29:56 -0700
Message-ID: <20261218202953.3275-13-gsmecher@t0.technology>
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

