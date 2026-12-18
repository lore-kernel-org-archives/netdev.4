Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589764;
	b=TNcNxniAkO12kIaBw1BlIdc/eyEoS8okFu2db0/ADy+WHRhf1h+4NEF8cGGW/tM248yj
	 CymH7SmsuMr3yp/kIGUejjCLktmV4dqg8jBoTj94nsx4nzqzqQtONI/kArdzz2yA6Rq7P
	 j2UAOJNRKibw0qFT3tUYqOY0y2/8TTB2+es6111ONxo/l9vFzSJjD+2tRPIDpQTK00EzB
	 TE4ck4WcXOvPFs3YT5w0Q1sOF0WDwcEWvlPTpH5EEkh2TS8iSbZ3sDl/034nm4N0u7WTl
	 mljLpPjkqW/00P08jceMwq/cbvzXgoMvaIhyMPZuTUF67ww7e8fNicvhfK9kJKtUiBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qv+6nl6+pGME71AQBpI/8RfWd4/Qo8ZsqttNN0l+0X0=;
	b=z+xra/Rx1Q4dN+2cENT1SjIFEVgwZ+98TDYpgZr3OHn/mbT80z0owkDaeQZbMsT/YWsF
	 GdZq4RG/or6jO1H6sgMotmSFsRFbupxpjvm/CKOfnrTvJ5VTRm8yHwTq1SwNNRxC4VO/n
	 +46HgHCLXVZnJJ9uPhJI3bzypwBLxagMx9bTDkaF6cPKcmqp2Vo+QulIUQ58dDqW1t687
	 KhM+1zTmfPZAKBm2DLQhubcCEX1bHxonOaA7xUOyJiOYWqMqukVcbRRd5aFxXSCGI/+04
	 px5awP8Cthj4Fr5b843gYn1lB7eq611n4NLO+znAS9RXVBuRU6RiT5d1oHmQNNF3P3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="oalo/xCj";
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B306606A32E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:29:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B306606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oalo/xCj
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ecce6e0e77so59143f8f.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 02:29:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797589762; x=1798194562; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qv+6nl6+pGME71AQBpI/8RfWd4/Qo8ZsqttNN0l+0X0=;
        b=oalo/xCjrxPkzPv1bnk/CmT6P7clUOCDTmj4u7geM5VauQkLLmvhjZcvYTXHR4XuWk
         jngt+UPpGwfFojDH4F2PVx58DaXyOEwo1/sHKG/cj1P6I1IhWwWccLTr/XI6iBs87W6t
         ntiK5eh2zjctN08JupShnAsE+FOJPVSo2FtLZxI7FtXc7oCly+q2ardEBpoCHO0R9G4h
         /zjjqWR/GYJtUfYkFuwvpLAX1vC6aaP8MKE85Ey4n2E5Froo/NqjYMWsEztonzK9fgNB
         UGl9Z9vBcgKtqfK8W0tRvHP/qt7w8lbXpNpQszU0izL0X/c3ckFlXy/bUgDNHF7AmkEf
         1asA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589762; x=1798194562;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qv+6nl6+pGME71AQBpI/8RfWd4/Qo8ZsqttNN0l+0X0=;
        b=U93765lZ2UdNDVnOBUgAtt0kk2Hv6Yy0Xrd6LqB5QTQLnyX1Mr6o2c4pLV+vi8uZRr
         VnsIOYsV+OBkHxC3OrWXPo/4zJeiPiK3ns/u6HGCxkFFa7e+aTmwnURSHuze+ifXFGQx
         38Edw7hk2C2mbwSfA9wH63qJJb5L/eCDDW7tIPj5VZUWWWlekxjCcArKOFrGy91hIort
         +a/y9CVLmMFo2sQiQsDSfz27IKzm4SauM0U03JkIqw7gufg5pM0iKeJdOHNOYRdS3ymP
         35u6ecF79aMSxFqzMKs8D4HZUpDERm5/HMzmD26ELxDLoJpL6/RmNIEHxdRCTvIH3WHm
         ncqg==
X-Forwarded-Encrypted: i=1; AL+hErF8h22wjKgqpPyz9HGFuYMk+m7+q98cmWKUehkiT/AAJOKd0SvwvqvYYa6IKpYBWwOUpCIi8os=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvSRCvqesx/oILtXTLu1yejPCWIIKIXqkfT6/QX2yZsZc30uFy
	2A+ttSKixph9+yXB6zfEWQgmwcZD5OkPDIemPSdO0lGQzOUWazMSV/xc
X-Gm-Gg: AZFdTZfpiWF0MBCT0pXBCpjZyp89AI02Hsq/r6jIheY+vsL2qH+Na6ChCVNwLhS85Uf
	GnUnwRevzO8cRLi+0VCaLCG1pJ0EepEnRfCdFBXqGudMTB9sQwJjtBbGXZaz+bWkFafLns96qPv
	OfvaWyChP1sfSxBUvY2hJeAMKhSOZRUsy3AbZ1tlIy6cq5P0fTCEXxrxYNplpRJaWj+DtsvszmM
	yafKNA9fa7CtUQBsoObTvLQfd80MTOC7Jx+LPxrg+710Mkipr3i96GMVd7dRJt6mruhlDn/osoE
	0JiHi3YFIGWbzGQPQ3fV9u+GeN/ZY1PmrTWDmvppD4VLsUJ9hVOKInD3F572zUvxWjdPy3wBkNH
	2lWB3QgBCmPd745Y5T4vF6twlG1JOSXnLtpMfgjWaaDlDykaQbHXrCBi0zINyqvNQJZRV3ouqX/
	3ZQxYmWm94DOR3ZrXMboZCDBt1HhzmKWR29+nsNCzXNA95eXfrzlGakVv96vcI1ReqZDM23rRbS
	7ShhhV05+g/83VozxkmjMhMmDLK0JX1eJgM9pLndX7sBrM6d/9QHvX99oF6YXR8x/WFGFvGbbNK
	Ojje51N+fSGRk1oV9KzxLElhSX1W8AafH+W9CHcAEzZb8vAj97UiOeiSWO7HSPjXEehnYquDOHQ
	e4gYH5TR4Is1dex4HAVO+zpNwHcV2NJesEFoLn6V+Yh3FChIMt6DK8Nv9AqpKgg==
X-Received: by 2002:a05:6000:310a:b0:4d3:f708:1af9 with SMTP id ffacd0b85a97d-4ec184043bdmr8297108f8f.0.1797589761811;
        Fri, 18 Dec 2026 02:29:21 -0800 (PST)
Received: from thomas-precision3591.paris.inria.fr (wifi-pro-83-006.paris.inria.fr. [128.93.83.6])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c6a1sm18857925f8f.23.2026.12.18.02.29.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:29:21 -0800 (PST)
From: Thomas Fourier <fourier.thomas@gmail.com>
To: 
Cc: Thomas Fourier <fourier.thomas@gmail.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Michal Kubiak <michal.kubiak@intel.com>,
	intel-wired-lan@lists.osuosl.org (moderated list:INTEL ETHERNET ICE DRIVER),
	netdev@vger.kernel.org (open list:NETWORKING DRIVERS),
	bpf@vger.kernel.org (open list:XDP (eXpress Data Path):Keyword:(?:\b|_)xdp(?:\b|_))
Subject: [PATCH net] ice: unmap the fragments of redirected XDP frames
Date: Fri, 18 Dec 2026 11:29:16 +0100
Message-ID: <20261218102918.88855-1-fourier.thomas@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The fragments of the frames sent by ice_xdp_xmit() are mapped with
dma_map_single() and marked ICE_TX_BUF_FRAG, but ice_clean_xdp_tx_buf()
only unmaps the ICE_TX_BUF_XDP_XMIT buffers, i.e. the head. Possible DMA
mapping leak in ice_clean_xdp_tx_buf().

Add the ICE_TX_BUF_FRAG case when unmapping.

Fixes: 93f53db9f9dc ("ice: switch to Page Pool")
Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
---
 drivers/net/ethernet/intel/ice/ice_txrx_lib.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/intel/ice/ice_txrx_lib.c b/drivers/net/ethernet/intel/ice/ice_txrx_lib.c
index e695a664e53d..9f8fe10399e6 100644
--- a/drivers/net/ethernet/intel/ice/ice_txrx_lib.c
+++ b/drivers/net/ethernet/intel/ice/ice_txrx_lib.c
@@ -280,6 +280,10 @@ ice_clean_xdp_tx_buf(struct device *dev, struct ice_tx_buf *tx_buf,
 				 dma_unmap_len(tx_buf, len), DMA_TO_DEVICE);
 		xdp_return_frame_bulk(tx_buf->xdpf, bq);
 		break;
+	case ICE_TX_BUF_FRAG:
+		dma_unmap_single(dev, dma_unmap_addr(tx_buf, dma),
+				 dma_unmap_len(tx_buf, len), DMA_TO_DEVICE);
+		break;
 	}
 
 	dma_unmap_len_set(tx_buf, len, 0);
-- 
2.53.0

