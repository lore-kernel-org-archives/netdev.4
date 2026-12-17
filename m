Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533385;
	b=i0tIqCQayLtzWT876kUfuwmaoSsdmUJp12btHEXlW425oRMUUJBcykPwFE5Zn7pp4ks6
	 FpDa7VMdXt2qi3razFvr0HYsWND/B+9NTYbDcxfPAD1IdWzuyNEH5en52YQ6bd++Crd0N
	 /9fNFtktQYPIRBRzoOdPMVuAkH4cJz8x24lf7BCzbIxLQxcdVA75LJmqC5nl8fRkphOh8
	 I0yeo0UtQHqb+YBh0vCq/doIhIs+e9gLoyylrfR5eDjifb9yyFquWTWjwN/Ha2HlY88rL
	 IRVxVRjlFBRddW462ICIuirFT6EXAYhNOi1+gKV9Bx1+SZQx4lWDSj87616CUJ5aACA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=bxjwwB2nWefuQ7ecFNYLj4C9LAPa4dTnBoZcXBK2eLk=;
	b=GiMZXUt4i61UBzxsRNLtT0Ik+hsKDzQp8tliHt/J1BOR+hXlVxC6ro+oaM+iP8zpEKat
	 eS+CvHrD0et9pcYRz2TKOAGid7yoqvV3LTfWo70vv1VwEtPBXZQzZB4JXycCAMqy7lx40
	 vt3g+iBHosjOz6/6/mK6k8GwLpEbXy83HgLM692/nPwfF8w8rG5SoGOqeTYnT8MRt1F8m
	 Bm+ax5tOb1VcMKgkB8EdsRMXXMIMUBluYHM4LjWgTHqRurfJjONLvEkVN6eUNN4NcnEN+
	 43UHHr86Efkb/VyJIlkCmo2jtq4vkJD0M3T7X0nHtQRRdg+8r7kQi2PquIlOp5HiImQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=HXMEcjwZ;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 334C56072613
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:49:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 334C56072613
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=HXMEcjwZ
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8f22638ba4dso169453b3a.2
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:49:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797533383; x=1798138183; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bxjwwB2nWefuQ7ecFNYLj4C9LAPa4dTnBoZcXBK2eLk=;
        b=HXMEcjwZWtReLGh6u34/WL7oe15XMq0+z9AJ+9qpLRciq8t9+4Hg/0EwxK+89n1+h4
         PWcs520yMR5kta2PI2EmDDr/9vOO016NvEuoBL37JzuRq0udima7spRLIEHlEQjkGQlB
         WmTwV8xZQMqcAd6cLyI3d2dHsr+aVe3Iu20OnXNCbN8FmrGRCpCdijpDLmuJ0eMB7wXu
         e9IPhmPp4QX4BnEtXKXOUmHlwKqlIAqe3OCdufuuCkQ2aJ5mzS7rgloWd0crzASN2Bzr
         mNwG2paSYT3Fa4EpIsm2KyneZ1wFbKjmeSpR4374xvCqUqRKvKGdJOGA/yRQXev3Ybj+
         OjCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533383; x=1798138183;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bxjwwB2nWefuQ7ecFNYLj4C9LAPa4dTnBoZcXBK2eLk=;
        b=OQrYj3AaulIPpjG9zUClhNtJRToJPgkBsRymtZ+SvEfY3X3222c7faKi9X47tYTkSi
         Wp0TvwbA5lC1ykF4iRFgFKj7MzQcQS+BQcPf8PQLmUHd4ZxfPP2D3uBo2by8Y90VvDZt
         MWZVRPbJiWNymS8ISVLo7O4xUe5x0Z5eAVfXezcTFOLBfiCA/zg/iT4cV9cVCrFiHts6
         SFosLUlbKs1UFuYHVp/JR36EOrRosNZyuP6XNd2AxWD2ikSD6d0lLnFE8/8KWQioRNFX
         sdbK0WYG0LJRkycaDf6AXDvG4yZW8G1chAak2LdXRPn5QNmFlEZDOUjJVBQ+h+SCV5k5
         owRw==
X-Gm-Message-State: AB4q+uFapxuE9W6zRQ+diAk0m1BK5DljfhmaSf1y5AidLEZhizTpMZBn
	Elr7VKhUUHR2rCWkXZeKwbqjUrgnob0vKuV7jJXrtXCO1hQ1fG0u3fRb1GqIBfScOL0=
X-Gm-Gg: AZFdTZesY/OrtrKoiuUZwU7kVXq1wNaxGSNFf8GeT3f7o2SQk+xDA9+i357rWv1Ij0O
	SX/rrIGRBWLUS+uKs8qLl6I6A+kh1wr2+NCpOUGJrsy/EvBN8F+ncFqYMXabzFhOJGQgJyEIwHZ
	ZPZK4B2UqrHmpLXQS4tO/C8R7yOinyeQIME2SHqzTNLohOqVyERPl8tfh7FAUUL1FSLW3ptDZPO
	/q8R8TSPSVRKl7H6Ou9l1kaSIxj5XX+0dPHd8fE8hnzObfIoAVBakganaXAPz2hoLYfzt+wei2G
	DAT8UAO/qWpapYa1Eencl5i/fbBPC7aA+LdtOfXWAmpeTBTEWoJS2ywQtadEKMo/4edOropZ5fU
	m82cVWhSL3Ep5/b4o+4SrvzGUSJn6/0t7phwCpplsuzEbl3iqOLYViEIBRWM4qthXDG50XI4iHB
	KHMKVImK1z7o6Xk/3BOb+2iikN5s+5n+JKqfkEQ8tx+zergo7OWYp8KdX6XoS7Vv/5OPqXas215
	qayft7I95BkoXAjYzQzzGqy4K9az9s1jckdBuvEN4OWBHA+07CZxs/gIFq3XqCBap9s/FFe/FwG
	yoC6Rjx54ur55HWS4SbMHi4o6hFdacRPgPDbCLeF5cuqHoc/nHrNL06ZyGEVul+kwbU/oQ/4Rrm
	pyAaKU9dq5HE=
X-Received: by 2002:a05:6a00:2ea3:b0:8bd:281a:5cb0 with SMTP id d2e1a72fcca58-8f20f861ad3mr2366323b3a.6.1797533383515;
        Thu, 17 Dec 2026 10:49:43 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1b5ac1sm8805644b3a.42.2026.12.17.10.49.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:49:42 -0800 (PST)
From: Graeme Smecher <gsmecher@t0.technology>
To: intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Michal Kubiak <michal.kubiak@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>
Subject: [PATCH iwl-net] ice: set the Rx buffer length of AF_XDP rings
Date: Thu, 17 Dec 2026 11:49:38 -0700
Message-ID: <20261217184937.29985-2-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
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

Since the commit below, rx_buf_len is not set for a ring with an XSK pool,
and the NIC uses the value left by the page pool: 3712 bytes instead of
3456 for 4K chunks. Multi-buffer packets then use the tailroom reserved
for the shared info. Before commit 4c75f44bd87d ("xsk: Keep the shared
info of zero-copy buffers in kernel memory"), xsk_buff_add_frag()
overwrites packet data there.

With smaller chunks or with UMEM headroom, the NIC can also write past the
end of the chunk.

Tested on E810 by receiving 60 to 9014 byte frames, without and with 256
bytes of UMEM headroom.

Fixes: 3a4f419f7509 ("ice: drop page splitting and recycling")
Cc: stable@vger.kernel.org
Reported-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
AI assisted (Opus 5.5).

Independent of my other AF_XDP fixes, can be applied in any order.

 drivers/net/ethernet/intel/ice/ice_base.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/intel/ice/ice_base.c b/drivers/net/ethernet/intel/ice/ice_base.c
index 3c44e112acf9..d4cf021e0fa2 100644
--- a/drivers/net/ethernet/intel/ice/ice_base.c
+++ b/drivers/net/ethernet/intel/ice/ice_base.c
@@ -673,6 +673,9 @@ static int ice_vsi_cfg_rxq(struct ice_rx_ring *ring)
 		if (ring->xsk_pool) {
 			u32 frag_size =
 				xsk_pool_get_rx_frag_step(ring->xsk_pool);
+
+			ring->rx_buf_len =
+				xsk_pool_get_rx_frame_size(ring->xsk_pool);
 			err = __xdp_rxq_info_reg(&ring->xdp_rxq, ring->netdev,
 						 ring->q_index,
 						 ring->q_vector->napi.napi_id,

base-commit: 484e57d2728ce26614e362891e2567e84245eab3
-- 
2.47.3

