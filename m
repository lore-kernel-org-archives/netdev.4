Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620588;
	b=mryExzUBH3NRkIjOytpDmNr1sQZYmdaiZstX7vRZFoguwx+Ni8HFxz8nMR7hwJPQM65d
	 ZAs5TN8wZQZAE1iV2+nvKQ01+IQ/UNlSuQ39I5SmC0o8ypBN1qR4vJfQYgK24eHZ32vXq
	 QWcnE8cDABI/Nn9/NGxeVPdgWJhikY7ZQ33EcUCvbe0wA5UuxDPAUfhMV2F8OZHSmYS9D
	 9Ul9hd4cYxMokdtKUhqc61/DFaWmIxx0FN1a1RdwmnxCbpXdTr1Qq66UhefyHaS4DJuQM
	 3xR1yIJpaCuSFzY8GAsgco1ayxJDwGfEVcDqbHbOWsMXZWhn00hypQs0yoD/3ex2LBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ZkPlAZ416c7eQ1zYJ4gTsgSK3WqKwzwT7qydozmZ4IY=;
	b=Cz3XNulbBwOTeWEWpwNpYwavTKGi1XKiBgVE6+cCWpR/+0JRBnVGYZh0wJyPMHc1HYFQ
	 4m6HqB6oOnnue+6zkPjidgwIDqL031pnfPXn/f9EHEKgRDyNnbRIqL6y9WwyQSKmXGaqH
	 H0QtuwqyBK0qVI1vgc1TgmtMmFMOJr7dPgf+bgth+jHe46CkFtFHrzwBrzOH1nNShn2YL
	 XVSb6xo5Qfaz46weA1D59DwoFY3jVSiQXYYcGJLvZdIUMZGZ/q2FAoSf1EPf/JSy4XxvK
	 SJ3q95J3f7bENSPvMfHuCuGd+cmJNC9+KTL7LHSQIQTp9j5x9Jx5bxwECZ5Y7D4veiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=YnktQ1El;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F6BE606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 19:03:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F6BE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=YnktQ1El
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f05bc71e01so13668215ad.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 11:03:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797620586; x=1798225386; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZkPlAZ416c7eQ1zYJ4gTsgSK3WqKwzwT7qydozmZ4IY=;
        b=YnktQ1ElBtoxmWJplybwURJJ2jYxC09c+C0lYvGhMI57bEFu1twWrpDWk7+ANQ6YyS
         aJMx294/uFgGI7+6A/6gxYVaLAxTsmbftRD0ogJBnR55zXMd89CHQM813mF+wY+AAxwJ
         od8HOEDmyLQjJ6Z1WwuORRSeku8iWf6fB4eEFp7PpjN0xR/U/H+X6XDpDtSNwz0Sihzv
         B2MNMV1S+XXArl3rlSxxGF3lods15hn4TpuzlidsKHqAUdRUXPLIxADbZvuVCZU5+cp2
         yH0rf83ZUIs4nlZCYOlyTLXmTVe/JT8pPbOSXtWRokw+tWxUwlJ8jQrjhrj/8gzVt0QM
         SFCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620586; x=1798225386;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZkPlAZ416c7eQ1zYJ4gTsgSK3WqKwzwT7qydozmZ4IY=;
        b=O6RsCAtUaD1t2lod6dE3StOx+dFb+2+VMz1UrD/XIFhubzdIJZTFaxUrdzX8hUcs3H
         kO4/bUQ2qwZJ8BdoUibg3x6sR9z45XH6DRBscXzdj+9cUe/h2oOyAw9pYM2Z+7KsJVv9
         /yKJIU6/pSpUU4QMBa94UdeQPFa99qLhu3wGc4qs9CcPTcsyEG4YT+dBMJK++521lGAo
         T22zGw3VLGKhDqGUtetIgrM31Ocn1wYEMkRBzdoWTAOGQ8wnyx597lOVdy6FG1xd7R8O
         6y3fKMNv9S/ksLNz3TrBXoxlDYBsnopmyClTPfAVqEhxv4Vu/mBo9PHKHA+MWLtAlnfR
         cWQQ==
X-Gm-Message-State: AB4q+uEpnmuwibIljpk7xEZggHySkvugfc4IJCDvS0Ck4YdlB6hpgC0D
	fJifdB/2aDD8K0joa8QDIKMQ7vvkQ5Cy2XW8/5iG2MH76eKjqao8ruWYiHGxJ+G72Sg=
X-Gm-Gg: AZFdTZdUiSKlTRG2XZa/SD5lFEjvke5+zfvQhvg2zJarmrEngueBNrabdrSAc6Q3P8q
	rIlCfy821gOekTNyHJ2/xBatDJpiENK81kW3oETiE88ONy5z3AP0N5BBN6x5rBCVsAo7msr++GH
	bnEwICTw2q7QfCB8TnJQrtiXDIAZGUspETcspMoocP762VJMtFa2uw8hBUvw+kmKn5DVDCoY4gR
	Jw6y+yE8CVrGjUQE39XE3hYiyuHhkQDRFH0LzJM2+Z764t4Fz6JhHbLFeYrzGEt17sZmQF1rhtV
	6M7X/A8zXLSfxop1YA/nD4nMCjgq8FWT45OydHz6bYJpEjPIZyA99T2GpjEv8sA4PkyUweG1ui5
	iHjMhvayg9Z10JUAFJ+/L2BA6svDwOTyPzJd90v0RLV+c8uWGKWyCxkDmhvCGAfjAYt0VqyyoOF
	dbJZv0wVgHraPHKKavbhXZDKxsEEHI9yRSBdNeYjJcShAGC2Pz0i0Dx/B6eDIe1Fqyt+lKRXXkm
	02N8+0fyOXrecZPiY/EKag3U72deMO62yjOu2GKpRneAcX5OWYII+yi0PFIyBp/lMID+wA9sgFj
	BBCbM0ob8OQMqSLp9DEomZiUYlm2aGO0aU8pRvJcrtCnOZo75AM271ALqORgrNCcsEeOCQJUCz4
	B1OWVTIBioKDvYQ==
X-Received: by 2002:a17:902:e5d0:b0:2ed:eb27:6c5f with SMTP id d9443c01a7336-2f548ed47a7mr68599055ad.45.1797620586416;
        Fri, 18 Dec 2026 11:03:06 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a58521sm100723675ad.36.2026.12.18.11.03.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:03:06 -0800 (PST)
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
Subject: [PATCH iwl-net v2] ice: set the Rx buffer length of AF_XDP rings
Date: Fri, 18 Dec 2026 12:02:51 -0700
Message-ID: <20261218190250.53230-2-gsmecher@t0.technology>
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
for the shared info, where xsk_buff_add_frag() can overwrite packet data.

With smaller chunks or with UMEM headroom, the NIC can also write past the
end of the chunk.

With 64K pages, chunks can be larger than what the NIC supports. Limit the
length, as for the page pool.

Tested on E810 by receiving 60 to 9014 byte frames, without and with 256
bytes of UMEM headroom.

Fixes: 3a4f419f7509 ("ice: drop page splitting and recycling")
Cc: stable@vger.kernel.org
Reported-by: Alexei Starovoitov <ast@kernel.org>
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
AI assisted (Opus 5.5).

Independent of my other AF_XDP fixes, can be applied in any order.

v2:
- Limit the length to what the NIC supports, for 64K pages.
- Don't cite 4c75f44bd87d, which isn't in net.
- Kept Aleksandr's Reviewed-by; the only code change is the limit.

v1: https://lore.kernel.org/r/20261217184937.29985-2-gsmecher@t0.technology

 drivers/net/ethernet/intel/ice/ice_base.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/intel/ice/ice_base.c b/drivers/net/ethernet/intel/ice/ice_base.c
index 3c44e112acf96..9a359dcadf7be 100644
--- a/drivers/net/ethernet/intel/ice/ice_base.c
+++ b/drivers/net/ethernet/intel/ice/ice_base.c
@@ -673,6 +673,10 @@ static int ice_vsi_cfg_rxq(struct ice_rx_ring *ring)
 		if (ring->xsk_pool) {
 			u32 frag_size =
 				xsk_pool_get_rx_frag_step(ring->xsk_pool);
+
+			ring->rx_buf_len =
+				min(xsk_pool_get_rx_frame_size(ring->xsk_pool),
+				    LIBIE_MAX_RX_BUF_LEN);
 			err = __xdp_rxq_info_reg(&ring->xdp_rxq, ring->netdev,
 						 ring->q_index,
 						 ring->q_vector->napi.napi_id,

base-commit: 484e57d2728ce26614e362891e2567e84245eab3
-- 
2.47.3

