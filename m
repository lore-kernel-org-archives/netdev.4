Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878392;
	b=ztjk++Nkrb6m18CCsaTtHygP2SfkAif3GNrurrSyv3QlGUgNepKppEKQWxb3BzJXfYN6
	 pIxjakjre/3as+micSvhoZVFIIw/orhSUyKe5/OsOFbRAJRRiVio41XMO+wWSLy33fTdW
	 sB+ifBw5yCPFhRjdQpzz4EpOk3mg839TYvKDlTxmmxUm1WM7QQ+XswC324gjisfCQtKgm
	 SmzmKshdySeWsC/PMeN+m3eTvrNut3+Qm0FYHyNZGEXBvx7QkUt3zd8PB55cTWmOj4pmi
	 fPHsXuw/zIy+AeCDCMThVRxMuUnfDk/KKTfkMjNJfbi0seA2y7zQsvea/a4a6pSLL/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Wyj4HHoG04jp2kI6SYk8abQJ6tgsWdChlWyLv8b0MJo=;
	b=kqQRpBzVS2ycLNICl3t26QbKoqB1y1brWd5fUW3Cg4mzPucOBAafOGQdYYVTvDX0qBoq
	 YhfKYQOzQDTvg1yRMtOnafGUZ3Q2aYTpoqsGhI5y0r27HA8TeaquknZiscoP0nYzVgc8P
	 WxFsvEe0FrE9hV3imyu8IJgCorI3BXaJLFeBjSP6WZWunMu89E/MlJnBuCTgMbrvZ4etu
	 zfZ+eAgbVbrBaC0StmHThSCVAAs+KIqb5Jo5QttNOvxfHu0Bspfn4374Hr4if7b3Hg+Nq
	 PfNIlkAT4tLozh5SnTs7+Nr3YRBMecxaLE5uP1TcmW8UOEnnxouDHfG222hxFaP8rqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=OtaintvZ;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56FEE60839CA
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 18:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56FEE60839CA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=OtaintvZ
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8f23caebb97so12905b3a.3
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 10:39:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797878392; x=1798483192; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wyj4HHoG04jp2kI6SYk8abQJ6tgsWdChlWyLv8b0MJo=;
        b=OtaintvZKNpER7JgEfckdJ/BfUNT5gUrJGlXgU2ajdylDDWmLoYlmBajxyfQxHF//k
         Pt95AYJCBpYZe9jLyWoCHyKdeL4RE9owBl34NGdBlnRBrDtfxAnWcWfHE3NfqlKy4NB6
         3GZbEGQ3p3SdxNFQ1wQTvNsvZFpqCIpivBCgbeYVA0h/KksRrcr0AyWzQzKPSbkIEUv6
         HvxcwehFDNNRd82e1Ogaz52yCd2yErXX0gduM0ffQ1Vuvdxw4JmxOpmB+vv9s3MQSuJR
         SN/L5z/+Gll3SvRV/esBjvFbe5YnBxCmO1+Pe/mVlrlKPZwYBAStQTkBhs+I+TLtMpxE
         u7vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797878392; x=1798483192;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wyj4HHoG04jp2kI6SYk8abQJ6tgsWdChlWyLv8b0MJo=;
        b=SFxGCtT0Q+kPC/SaLEWobqYizXLbVVFpaKnrK6vgz+C/oGO/Ravc+P6hbCoMtG3t3N
         USlTDI0HN0MRN0mszqPJivBgglf4Q91a45lDYXwD0FB+Z2QiRuMJoFPLH4nmWuqpoyom
         Gd2o941EqGoG9YyWQs+qd7tKYmeQkP3FtdX8DCvvOr5+Zdj88paK1lm7jLa8WPaURk46
         /9SB3/74Tc14oRZJ2JL6MJf478FxpmoIxnCPcZDGRcktd8wCEX2c/AkKBrbIngYk4f2U
         PeEC0C2FU9CcI55tzUYjWTwjwwHA/lbo2jgma8/YgUsgXZmcGNmljhQi7CDg/hUlkPJh
         DwAA==
X-Gm-Message-State: AB4q+uGaX5WW+v4AeDMPoWBzaU4S/Aocl7dhwNq7RMmzb+5DrBHRnhGf
	aoS9mSwRo6INxxmsTUzOaY8s57lwU0084f1tEzbNkj83BDuw1LGKuhfa0kiJouHQt+qcWcfFzlA
	oJemCO4t/Qg==
X-Gm-Gg: AZFdTZdi6f1GxJVeGNWsPapMc7Hikq2b7xFwnyEHjjImnvWYCtmsUjBBNEWD3Ru0R6+
	IUrYpzvdgQ/QbGg6M8uIWxNbwQ3KXy7CDwDs2AoTobnH3KnDtIlvJsJjBtgUDupmDEZViII563k
	Wao4sQlU447aReFfOYCWpUgwTYZKi+5fKOjubvcdxc6viCvvStWwK6UFvS8gCJwC9znKm/RrDZ3
	s3/B32RdLPY9MSe9MwhHmhRVBSvA2bOLwGyyBtP1rjlJs1VBs9TgIfIxj4Pn9xKPmARpWvRqTQp
	wO6ywdq8wwpWujz5JkoDlc200XGi8EY0op576Es70/Pvg5UYd5QGoVTmnNkyVyETZO5i3gHA5Yn
	yCPSNzeu3NY7MQQlEFO2tqsetJ3rsm39H/hBu820q19hN8AN5N6DPIxNsFqcyyyz2ZIpbdMXG7u
	96PRuq7O53Q1NE6cZX27QXcn/4/DSmSX4qPrG+C7TdCjVumn8rfnEcHAJO0Vdr3Kg5EHSpUCY5v
	3HXRBGDYPqcR7hFiFLfgfeY+YjXS8c1DHDjhJ2E4hs4njpnayr/qI18jKvkm82mk6OCLvvzpIxg
	6rrCIuSEnbqerhQkaHbHBJwRb2dGNUELDHGM8vVx6SO1/619k3gAjl42sosjJx/nwFx8gnYE838
	O3vNTHYDr31goShWIG9YjFmB5IWg6sswb53ZB
X-Received: by 2002:a05:6a00:348d:b0:8f2:3c99:cc7a with SMTP id d2e1a72fcca58-8f2460c9eadmr6725385b3a.12.1797878391777;
        Mon, 21 Dec 2026 10:39:51 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm6314713b3a.37.2026.12.21.10.39.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:39:51 -0800 (PST)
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
Subject: [PATCH net v4 5/9] igb: free the frame copy when XSK zero-copy XDP_TX fails
Date: Mon, 21 Dec 2026 11:39:33 -0700
Message-ID: <20261221183927.15351-16-gsmecher@t0.technology>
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

