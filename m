Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463069;
	b=odjgCOOsUFRLThDWGmc2RPL4q6PmMyBRmUhZliF3OXQ7uuXn9ycl65aSj2wKym2risUS
	 2IqcxcDua3kSc7KPmHNcy1Q/tZNSPDbErWUrh/5OTEa8/m8K9hDWGJ3t5TRkTTlM/nf5a
	 vaiVSAbVLlHHml16jd3wg4NeQ0vnfsdws+slJkCytT2ubuDoDiTps4gYJ5zF80tqtyOJU
	 2o1uwOa0ZJDW17TrfD4hmRUuMSYW4PW4VOfUqyqJi3zeySWN6rxJHfG98f41EHAgXQijt
	 xpgGFO46k/b83+IDBtRZWDegDMNhj2dbyuJt1EzsEr1/wArUerkQzea6M48+nrF26Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=R9tciBMCfCjCeBNOU4n4YaomNfu40ZuL4nKnxW6zd7s=;
	b=1ItHiC6Br7OswAiUEctkKYkEbZ57AuoZC7WLYag0AnMu4VknHzbQ8LeKb1YPKTGsObI1
	 bjCoBns82t98MIs7CEil2yNfLxVw0j8JvtUmHZ7yBcvPnB6XDvrOlkxJnmzvfrYzNcWGB
	 n29mYaGYDIhFN3qi7IRpmci9+H0C1q+4gOFoGcQRvmQ3ZZY72DFGOPGiomOYip6odBrlS
	 NzyZyLnIWPfTnhVjenMl0x4+6MNcXeiTFfHjC3354KO78oIijXBQPJ7+D7C9yFtdLUTel
	 9D9ghsdPZqRUwbxflcLd0a2NcIJiEm71b4R7TmzteysBzLiOxKccgVu9S+Tm/uj3kfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=NCs5N95Y;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA363606A321
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 23:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA363606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=NCs5N95Y
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso411822a91.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 15:17:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797463068; x=1798067868; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=R9tciBMCfCjCeBNOU4n4YaomNfu40ZuL4nKnxW6zd7s=;
        b=NCs5N95YDE75IcQuIyh2umDZShcbKSM31gX5P0cqtn1mRoH6jRrL777pN36VavwWZg
         wSNYtCatdw21PG9wmsuS5S0MWt7HX0nvtp3lM/joBcuVrIv7iDsCNtpMdVObUCBarHOb
         FJVHIUMtK7yJgMhChyeqmF3shGMxEMrUpZS5oSdlR41W77ngY6goEMaDh6Fb0YpA7b0m
         if3NkEpsxgFM4ANdhwZ0TgJ+6AcfBl2t++Dwte786YiPrwwHEq+jgn8obmqR6o6ucPMh
         XwGM1hh+MuUEJZzsL0o9o/9PmTNgeUEVLNpLqdB1UXhRsMupSBhulnTEHhskVeV6N+oA
         2zBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797463068; x=1798067868;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R9tciBMCfCjCeBNOU4n4YaomNfu40ZuL4nKnxW6zd7s=;
        b=CwlXQOzzBAU68Y73ltJgPANLzMTarm5Us5e+IwG2gHMwOlql2tIfWUnKKR5iXOnx9a
         /rdeRHMVStjEzUPXVYSP0I3emtDSsWcPJZxobqG8X3bZ1/RiZsw8VJ+6E+OJ3PAW1qPN
         0BRJQWyigPCC24p/f216yT0pQwkeEijh9yfjGpzTfsQ4QTuX/JtfSpuFQbfSplGtCgI3
         ktdaKSFP3+ptub4pHBSX65ckZyduq+TO9ys8/bphPH1ePtdNipOTaXhzBlkpTCA/9TeS
         +N15WPCYuhpmrCaEaQ63FcIIgvoy5YmO9z5sBA+P816ggVfcX4XnB89C7Ov3ZY/6OJFi
         6QnQ==
X-Gm-Message-State: AB4q+uFCyN74qUuDsP1CmglX2Ndty82psyRqAKGXOpID8QtUxoB3yNrC
	xZmIwE+ExTo2rHoKEO5riNR8EQnmu8V9OzTaw6Tx1G0Wnk+TVwrPV0INGb4+uy7viP0=
X-Gm-Gg: AZFdTZcvuOaFCYIrA6DeUwcNjNE/MHNCTcqNLPZM1kgwRgCT0wif652ZbAnfoXhcrqZ
	+HMxidCFKWtRa03FFNimHf1DmIBfKiLiWXQ1SgCUmCcGrO2D+HFQ/GdD/9VRh6yt4iw5nUCUg3G
	uOfcoJVmliaDWjhrZ6Z1CV6obHVC/sm+GVcOE0h+D7p2KdZnFEdACHqOlsdQXgf+2CkxDr24/7t
	7QF5a0CyXGi17HDbmZ0A6/7D4N1+kdSkpUWKZ13YkuR8kcyFXnRza/ck1evYkk7wFCWVpIdgYwr
	AIczEqfa4emipW+fLvLj5KCePoXGpfKvRa22BR6XptOtj5ATggwTvKD0UDa97EgSIGRAYlJIb8i
	ZIY87G64JnUoeyMGwhXZkipe2MDZ5ElLuG+3gkk9X8/1e0Gu2Od9lHCtGn4m0kmCOu5kd7XbGuz
	sSDo33WRSTAHBT8Pdilb3V0x4KEH66xO6vd8oQwiPLCW6jZv/5qj8NYTyuwqw/QOap3hpN+sMhH
	YRT89Xtk8T++4CG9ZnNpJQrz+AVIAfF/7e0qn3ErJNNzMKmbIvty6C641KtthVntD6xfimapHQb
	ZGPrLzvYU2Q5b0wyeJDXNJeH7iuH0rYTG+AZdvrhlS3jrdmhlXluXeSCrUqRaVJhixbRvZfGUKk
	G06bM/LmpETk2uA==
X-Received: by 2002:a17:90b:3844:b0:3b8:a697:fc69 with SMTP id 98e67ed59e1d1-3b95e426ffamr789429a91.42.1797463068188;
        Wed, 16 Dec 2026 15:17:48 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95ed7sm13057760a91.6.2026.12.16.15.17.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:17:47 -0800 (PST)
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
Subject: [PATCH iwl-net] ice: xsk: fix leak of the Rx buffer array
Date: Wed, 16 Dec 2026 16:17:12 -0700
Message-ID: <20261216231711.8020-2-gsmecher@t0.technology>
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

ice_vsi_cfg_rxq() allocates xdp_buf without freeing the old array. It is
leaked when an AF_XDP socket is bound, as ice_xsk_pool_setup() has just
allocated one, and each time the interface is reconfigured while the socket
is open. kmemleak reports:

  unreferenced object 0xffff88812113c000 (size 16384):
    __kmalloc_noprof+0x625/0x890
    ice_realloc_rx_xdp_bufs+0x4c/0xe0 [ice]
    ice_xsk_pool_setup+0x184/0x710 [ice]
    ice_xdp+0x13f/0xd50 [ice]
    xp_assign_dev+0x8fa/0xde0
    xsk_bind+0x5ca/0x19e0

Free the old array once the new one is allocated. If that fails, the ring
keeps the old one, as it did before the commit below.

Fixes: 93f53db9f9dc ("ice: switch to Page Pool")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
AI assisted (Opus 5.5).

Independent of the AF_XDP zero-copy series, can be applied in any order.

 drivers/net/ethernet/intel/ice/ice_xsk.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_xsk.c b/drivers/net/ethernet/intel/ice/ice_xsk.c
index 0c1ce3e86a45..22d466edf61f 100644
--- a/drivers/net/ethernet/intel/ice/ice_xsk.c
+++ b/drivers/net/ethernet/intel/ice/ice_xsk.c
@@ -173,16 +173,17 @@ ice_xsk_pool_enable(struct ice_vsi *vsi, struct xsk_buff_pool *pool, u16 qid)
 int
 ice_realloc_rx_xdp_bufs(struct ice_rx_ring *rx_ring, bool pool_present)
 {
+	struct xdp_buff **xdp_buf = NULL;
+
 	if (pool_present) {
-		rx_ring->xdp_buf = kzalloc_objs(*rx_ring->xdp_buf,
-						rx_ring->count);
-		if (!rx_ring->xdp_buf)
+		xdp_buf = kzalloc_objs(*xdp_buf, rx_ring->count);
+		if (!xdp_buf)
 			return -ENOMEM;
-	} else {
-		kfree(rx_ring->xdp_buf);
-		rx_ring->xdp_buf = NULL;
 	}
 
+	kfree(rx_ring->xdp_buf);
+	rx_ring->xdp_buf = xdp_buf;
+
 	return 0;
 }
 

base-commit: f998ab28f0c6bbb102422bdec090ed008ddc5103
-- 
2.47.3

