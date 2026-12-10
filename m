Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796864910;
	b=2OOAfnxSbKdWJxYlglFe90ITZHvKqC5/fNPYW1d6ZPZGmtOozMAdMN71gl3mVrviXhNu
	 FHE5RWGbxa2l/2+/BoYDNmm2BYuvjsZk0AsI+SCoDubYi7MU42zh9GZNpG04HElA8gNsW
	 vACHBEdGlOqI8w3KSaEzMHJlEkfeSsskkplcVorpXAqUyCn+96ungASueTskTfnM+zi2L
	 UsDKBUEX2avshJ310a1B4erZQgipeveUUQV59Dy+tweD2zA3WS5elFUDtTqyCr+kSniU5
	 eXGyEOVJRhGIAMWrgUfPg1O5Dl7wrRnE4ExDn5733ZDEPoAbP9X2U9o5vvBRjq4/Oyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EEldXq3F/ymLmCIy5lzpxd8ZElvZpL6NFNgrQWB1xzU=;
	b=h0Hp+zXjW894zzhOHAEa0FV9nZawo/V57i+0rlFW0u7jIR/VQYM4N1TQ3UceD1AfknrN
	 VTPITHtssqCfKArPiDT2M6rd6XsKG1DBly66r1v+wjMxXZFIVQraL7sX9Wlp9YwWdajUk
	 t64v4w6c0UyKmAJ0/KeyyW0TahV0NrWRd85eKQMMm62Ul+KskEijfiAxdT8bRH/Ek2WSM
	 0vwJUEGr0UVzZP0NMET1LQpYCYl8bYX3qdNQmuWLF9bUoWSwyj21+MzSTVMXP5PcEp/Ek
	 M3mks1lF7+ilm57LMRcFpd74PawuTnkMOEbWW6ij8SOm9bnSX5pwjrLJeMFe9YcJbJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=agK+FEB2;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E84DA606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 01:08:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E84DA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=agK+FEB2
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386ab9ab619so2703168eec.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 17:08:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796864909; x=1797469709; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EEldXq3F/ymLmCIy5lzpxd8ZElvZpL6NFNgrQWB1xzU=;
        b=agK+FEB2xcrGnJfRZXS5b0U09RJPQ2W3DrrruOeNNansaHLuMvhHv9iW3FoznMldL4
         alTU07dx5AAuV/VPbBndvk6r/WusuDi1SvWZ7CejRhqrtWpSeAkWyCid1t3YcDFpVtrt
         7HyRLj43QAjtEikGIuwqGlm7XE9jMq0vE2LFkWS/Pz0sANuvkCaqZUYBTm6e0uxsKunj
         qlesEB2vwOXDw7iO7QqW8sud6FsqvlhCFdVv9sZlohnnCwChCxicKteNVppck2HH1ubs
         pUaCdebAirxExI++5lGJR3dTmjTnMq+HlTv5EDvnkN86moln0IoWsd+bkbBVIsav2Sf/
         EG6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796864909; x=1797469709;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EEldXq3F/ymLmCIy5lzpxd8ZElvZpL6NFNgrQWB1xzU=;
        b=h9Li9ruj+gvfqxUTsSGllq23oKVdRNgx+Nh84WipTilPHa7iratmh3k6kYKbNWJTAy
         VrDbMFdJoPdA7leF1LjxM3kEvlLk/brEQntqCMEjGLigQNzGWeqmTxLCQtJy3p8H9WvO
         rljN/FlSB7o2Adq0hphzp5WZsxkAMjyxGDDK5pfMDlggWtjZR4q7Qbopqul3257lzK1b
         mQyc1JEW8JxE7qMHB8c7D2q83Dt4pPLUuNr3QBHXTUA0aU9682xnE8PtzELV4rTPeF2I
         jXQvFMuZQQF9FsvKqZVjnYaugFIIwtOM11cSB/MohBfpRcmWvtCw9X2UHIMgDakY3MFi
         O4xA==
X-Forwarded-Encrypted: i=1; AL+hErE29PXQjdpCyAJ8ssrDNOYBc+UurtBvZ9xMiBodXehT5F/Qat9jvG2TWgc5U6o0KwKf2UbD7S8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPmVQTU07TE7E7LkKUVp7gFpuR/SWWoqvV3i+X2cj2PYuOpuGd
	bnbwUyZPizAMsnpcXcQKviwsbCwF1qrx+4eOMljeA4iuLqIm1KJHA0EV
X-Gm-Gg: AZFdTZcPQQOUDFaNkqPjWQqr8m25rRmqzCwfbn1LVkL+UHCokN6Oh8WwU505JJmKQw7
	MFk30Z6jZIlcsB0391Nd8cLoXUpZnRBYyNKXc1ZXeHKp3GcG2bf5J5ihrOVmklZwWPOIiCxSTe4
	QcSgE3EVG9EM35LCTSJc6E9lUnhWTFqT2G6unjMN1EUg4+FE1Di5mMgt9YE8QpHAlLLFf0ZEFN7
	RFaXPhSmjJwSzSHFLt5jXzgrEYv5Upd+2nBKnaUe3SegNHBrprxM78zmelV85Jv59/H6jRnDvrN
	Vn8pddn5AwRwBNkVblU5u32ojmq/hQQuBDOCkik2hhfm7qzBIcq/XRdKY9r1XKdyr2pghKTnJDH
	nVKbETshPn8SodDt3XEyPFXuZsbXYFePlv/ZX6che1SXtey4H+wkeHNqRawVNiTVmeGhPioRp8a
	pLQh52Wk7ZB2j39VARwLJLeQJKZQERp52j2WIuDj+5xPUkIsFijFgkxaBg3uppbFJQHBDKnata+
	Pm6GPm+eFQ+u/k/mPpj/vhz6OMhTBPL2NgGaNekhL0ig+9/b9Zvh6sz4m4eCAW9munK8JI8p79K
	EAn+75Rv8jytiZpa9NmG/ie69NXvCNGA9KepYDG3XSSkdZ1pGFiyg2DGlhk+ifjWM/+my4q4QbC
	WaQ==
X-Received: by 2002:a05:7300:f80f:b0:387:4034:c9b6 with SMTP id 5a478bee46e88-389bc3795fbmr4201658eec.28.1796864908922;
        Wed, 09 Dec 2026 17:08:28 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef23c2fsm13693822eec.7.2026.12.09.17.08.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 17:08:28 -0800 (PST)
From: Koral Ilgun <koralilgun@gmail.com>
To: Jiri Pirko <jiri@resnulli.us>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Ioana Ciornei <ioana.ciornei@nxp.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Daniel Machon <daniel.machon@microchip.com>,
	UNGLinuxDriver@microchip.com,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	bridge@lists.linux.dev,
	netdev@vger.kernel.org,
	Koral Ilgun <koral.ilgun@adtran.com>
Subject: [PATCH net v4 2/4] net: mscc: ocelot: fix the error check of the bridged LAG join
Date: Wed,  9 Dec 2026 17:08:13 -0800
Message-ID: <20261210010815.1596371-3-koralilgun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210010815.1596371-1-koralilgun@gmail.com>
References: <20261210010815.1596371-1-koralilgun@gmail.com>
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

From: Koral Ilgun <koral.ilgun@adtran.com>

ocelot_netdevice_changeupper() returns a notifier value, but
ocelot_netdevice_lag_changeupper() tests that value as an errno and
converts it with notifier_from_errno() a second time.

When an offloaded LAG of ocelot ports joins or leaves a bridge, the
first lower port returns NOTIFY_OK, the test is true and the loop ends.
So only the first port of the LAG runs ocelot_netdevice_bridge_join()
or ocelot_netdevice_bridge_leave(). The returned value also has
NOTIFY_STOP_MASK set, so the notifiers after ocelot do not see the
CHANGEUPPER event of the LAG.

When the join fails, the second conversion turns the error into a value
that notifier_to_errno() reads as 0. For -EBUSY from
switchdev_bridge_port_offload() when all hwdoms of the bridge are busy,
the value is 0xfffffff0, and __netdev_upper_dev_link() keeps the LAG in
the bridge without the offload. With the bridge patch of this series
that counts an offload only after its hwdom is set, a later leave of a
port from that LAG then hits WARN_ON(!p->offload_count) in
nbp_switchdev_del().

The early end of the loop also unbalances the offload count, with no
error needed. When a LAG of two or more ocelot ports joins a bridge,
only the first port offloads the LAG, so the bridge counts one offload.
Each port that later leaves the LAG unoffloads the LAG from
ocelot_netdevice_pre_lag_leave(). The first leave brings the offload
count of the LAG to 0 while the other port stays in it, and the second
leave hits WARN_ON(!p->offload_count) in nbp_switchdev_del().

Convert the result with notifier_to_errno() before the test, and return
the notifier value unchanged on an error. An error on a later port still
returns without an undo for the ports that already joined, as before the
commit in the Fixes tag. br_add_if() then frees the bridge port of the
LAG with the offload of the first port, and the first port keeps its
bridge state in ocelot. The -EBUSY of a full hwdom table can come only
from the first port, because the later ports find the offload count of
the LAG already set.

The Sashiko AI review of v3 of this series found the double conversion
of the error. Claude Code found the end of the loop on success and its
effect on the offload count in a read of the source. All effects above
come from a read of the source; no ocelot hardware was available, so
the patch is only compile-tested.

This patch was prepared with Claude Code (Anthropic). It wrote the
code change and this changelog under my direction; a separate model
instance reviewed the patch. I reviewed the result.

Fixes: 41e66fa28fef ("net: mscc: ocelot: use a switch-case statement in ocelot_netdevice_event")
Signed-off-by: Koral Ilgun <koral.ilgun@adtran.com>
---
 drivers/net/ethernet/mscc/ocelot_net.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/mscc/ocelot_net.c b/drivers/net/ethernet/mscc/ocelot_net.c
index 4d45e136f08f..bf4175469831 100644
--- a/drivers/net/ethernet/mscc/ocelot_net.c
+++ b/drivers/net/ethernet/mscc/ocelot_net.c
@@ -1563,8 +1563,8 @@ ocelot_netdevice_lag_changeupper(struct net_device *dev,
 			return NOTIFY_OK;
 
 		err = ocelot_netdevice_changeupper(lower, dev, info);
-		if (err)
-			return notifier_from_errno(err);
+		if (notifier_to_errno(err))
+			return err;
 	}
 
 	return NOTIFY_DONE;
-- 
2.43.0

