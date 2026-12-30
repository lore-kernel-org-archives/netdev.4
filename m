Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798598449;
	b=OC111yd8gzzmMa5+KtmZutrByuCsH+3nkjJX4VFL2lmthNNbGzKVsDKlu9mWWcaH7myO
	 8vx8UsxXpDTjnGQaDpBA4uKFXgxNxm3b5IA/ippKRwHPWlcb2jfx7QHb6u6SXWVXDyNWH
	 zg/h/cNdB+6HRIBJ5xzhyTz5hiOYCeKmYKmydk6tRjUMdJKHdnZancl+rK+v3XuC/qFYW
	 jaTexNlfHiiWKpmWk+wGSEYyOzfocxfV5C80FXw91EfSeQhMJ7Q1sAPE5RfZfRFn7hXZE
	 j2KYoCC8usvawYtfaC7iARhyn825fsYPUQ003evAmxxvFBboOS5YeHPBaPyzwodSWtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798598449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jdFi2ZHUbCtVlcDhBXkY8j4MJsApiKJZb3mcfhDVWsI=;
	b=zp+mA0tmMrp4HpZZi/n8D/fq9IGuuMB3n+IC0jRtXxSWRyf/jAGV012VtqlbbHfrUxrL
	 oCIAD/6mIPvSjoK29zijWVOSRPY0UCV8KcXR0OQxbcBkxzfWAIFH4OPyo3ISPFOAKMl/t
	 oKNBcVv4yZqvWVzjr7+4EWmJ+W/v0jAMQzUzwQQXeHfZnuoaCrAI1FJn4CaZAdq9eeIdL
	 t5Uf5C4+taUzWvjB+dWSsoOe/SIpUbgKOhO7KVe8bEfP3UwWqhBmi7cS2CV26lz0ejzAR
	 8qGREMydxYr7YqdhQtIeNaGOtlgKMFVeY3VTdDV6N+kc01cfyB5JCkSTK7JvIYlL9Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gYByHke7;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C2B5606A686
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 02:40:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C2B5606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gYByHke7
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38a456f1491so1824598eec.1
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 18:40:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798598448; x=1799203248; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jdFi2ZHUbCtVlcDhBXkY8j4MJsApiKJZb3mcfhDVWsI=;
        b=gYByHke7mFWBsngeHfsRhroSGeMEUuIOQLG3O57Qxi97bw+EGrfMrrPGWhisKuHvDG
         oqkUpj5j+3yN64PlzHF9UQQlZFFYjKb9yOoZ6YNBIcJxy+bAyPSyqNYirkM5356yiVC0
         ezGxqy0TBPLLX54Ei2KDWeBjscxoV+eSrLHchrAImMkQawBZzHABN3zgo1CQ82hHjq/O
         5pTknp9gB82M9kadV3II3AD4b+THzWKrBn8cJuAq3c66De345XaC2gaCEDF7SZpXxAC/
         uCzH8/rNGrORjYi591wHBrz7+G50NiX1Wuy3o/ta58uhc+oEF5B16RaLaeBVxuCocaIv
         ci+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798598448; x=1799203248;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jdFi2ZHUbCtVlcDhBXkY8j4MJsApiKJZb3mcfhDVWsI=;
        b=uc9+KK+YNA07ZPVX1YvUPxCkVgYKjWX78GibeWbKFttfRZXJNi89SNeBVxthbIqXLs
         G7Ghq5N+TCLVcR6yZ4a1ouzKYPXQdQZFSbGOu+y+PLYT+siRiaJJwZi52l6BJuXNDgU5
         kuPR01xgb4gqNiQuBRQu4qJWLOIO+ZLsyuWLD8udT0IVI4HY+9Qo33Vm3eN8xZ03hQ8S
         9iBZrNZDU6Uzk3TS2HIMT9kH3z3IwmNGCMQzRle5196oF/j5YSNkcHCRljaCNpsnOWPL
         TR5c74LCW0Ft+oFslxjpCvbBAPg/Zd58Il4PJ0tsMBPDVPQD4//s6CVLkXt9AFBirlzt
         uEKA==
X-Gm-Message-State: AB4q+uGxsMz6z4xpDz13UpO1hMuPI66JN1qlKc+kneneU4CiQGZ1EfMw
	XIBkk8iL3KjNoV0fGPYXWravZ9PmxmXvpsufHd9oUs/GRk3DPUUvehzNWznPZw==
X-Gm-Gg: AZFdTZfw1wnWfs7sqI1VeJO9FyQt0Y6HVv0yfBV+irB2N/XwsPvIUQI3P8UJ88GDmDs
	Bj2728W21nn1fXkv5IFdz2Khl6xvuA0lKm8ak/C2TUKoARTHJHTosL1PRtxTD2t+Id4A054iP3q
	8iN5S2ric/EVKr1c9qQPSMK5sqZ7wMSJqoAG8neeMbHIk6JeBDXJx84EiQcL/HhQL7lM1Z5BE4O
	PuzDE3Glw2nkxT1+17gcbdtPTbrMqN4oMbgrVLN3DHw7ldneAxEG/GqEAIwo0F+l0piFxHW/kzX
	I38+aWsrQymxu9jPjpL5JdJEN8Bki1Pqs1qYPubVWXHuuNYju08nWNfYY8oHiQo6GlnHpUjSJSB
	ZX1+XEbFJzFeNdJijScO7FG0jJtMLU5NqodzzulUkkCRfq2DUUVV3WhcDs/Toe8zlK/ZSKsnipU
	YqjOg6XFzJybd1f9z+MMBLFl6Zp5cBUNDlhf3DI8KM9Ar28hXFPbSHoEo/vOOWBllvdbMukhjoY
	luXQ/eS4HOXbDfLtpoWUMJMomzeowyjemOMJetPGN4m561Dw/iRPU/WmlyTs8GB8Jy2/qOFqQOa
	VwCB67iMJS6yj6mUKH9zWCHVewdbPXUcs6kCFvdz47rS4lKHX/2EcR+1PP354zgixTSIpJDGx8P
	5ElE6h23NjyYk8B8bjh/2QFSIXeCwHy7G6OlQXI1y/46hfZJBGL9xAJuSNO7GkffJnt3uVuOCA8
	mqi2ZbRbPKH6UsL7awCT0WfK7sUuuRmcSLR0zUqrgagHrf4Ea0ShUZLw5t2e+9gz/FLIfWYo56x
	vzZMVRKhg==
X-Received: by 2002:a05:7300:546:b0:389:c26b:7cd2 with SMTP id 5a478bee46e88-38b27827efemr37078935eec.28.1798598448085;
        Tue, 29 Dec 2026 18:40:48 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm76313170eec.16.2026.12.29.18.40.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 18:40:47 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Vivien Didelot <vivien.didelot@gmail.com>,
	Tobias Waldekranz <tobias@waldekranz.com>
Cc: netdev@vger.kernel.org
Subject: [PATCH net v2 2/3] net: dsa: mv88e6xxx: only flood user ports to their own CPU port
Date: Tue, 29 Dec 2026 18:40:41 -0800
Message-ID: <20261230024042.78631-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230024042.78631-1-rosenp@gmail.com>
References: <20261230024042.78631-1-rosenp@gmail.com>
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

The port based VLAN map of a bridged user port includes every local
CPU port, and so does its cross-chip Port VLAN Table (PVT) entry on the
other switches of the tree. With several CPU ports whose conduits are up,
a broadcast, multicast or unknown unicast frame received on a bridged
port is then flooded to all of them. DSA attaches its receive handler to
every conduit and finds the user port from the tag alone, so the same
frame is delivered to the user netdev once per conduit.

The driver has long included every CPU port in the map. That did no harm
while DSA only set up the conduit of a single CPU port, as nothing
received the second copy. The commit in the Fixes tag made DSA set up
the conduits of all CPU ports, and so made the duplicates visible.

Only include the CPU port that the user port is assigned to, both in the
map and in the PVT. The ports of a LAG on other switches share one PVT
entry, so allow the CPU ports of all of them there. Duplicates remain
possible if these differ, and on chips without a PVT in a tree with
several switches.

Do not test the bridge membership of CPU ports either. A CPU port is
briefly a member of a bridge if its conduit is added to a bridged LAG,
which would put it back into the map. If the bridge join then fails, the
map is recomputed before the membership is cleared, so it would stay
there.

Nothing changes with a single CPU port.

Found while adding support for a second conduit on the Linksys
WRT3200ACM (88E6352, CPU ports 5 and 6), and reproduced there on 6.18.
All user ports use the conduit of port 5. 50 broadcast and 50 multicast
frames are sent to a bridged port, and counted with tcpdump on its
netdev, before and after limiting the map to the CPU port of the user
port:

  conduit of port 6    before       after
  down                 50 + 50      50 + 50
  up                   100 + 100    50 + 50

Fixes: 0cfec588ec21 ("net: dsa: use ports list to setup multiple master devices")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/dsa/mv88e6xxx/chip.c | 50 +++++++++++++++++++++++++++-----
 1 file changed, 43 insertions(+), 7 deletions(-)

diff --git a/drivers/net/dsa/mv88e6xxx/chip.c b/drivers/net/dsa/mv88e6xxx/chip.c
index 0b0d6d570bc5..85b721d2ad86 100644
--- a/drivers/net/dsa/mv88e6xxx/chip.c
+++ b/drivers/net/dsa/mv88e6xxx/chip.c
@@ -1521,6 +1521,31 @@ static int mv88e6xxx_set_mac_eee(struct dsa_switch *ds, int port,
 	return 0;
 }
 
+/* Whether flooded frames from a bridged user port, which may be on another
+ * switch, should egress a local CPU port. Every conduit delivers them to the
+ * same user netdev, so only the CPU port that the user port is assigned to
+ * should get them.
+ */
+static bool mv88e6xxx_port_uses_cpu_port(struct dsa_switch *ds,
+					 struct dsa_port *dp,
+					 struct dsa_port *cpu_dp)
+{
+	struct dsa_port *lag_dp;
+
+	/* All ports of a LAG on other switches share a single PVT entry, so
+	 * it must allow the CPU port of each of them.
+	 */
+	if (dp->ds != ds && dp->lag) {
+		dsa_lag_foreach_port(lag_dp, ds->dst, dp->lag)
+			if (lag_dp->ds != ds && lag_dp->cpu_dp == cpu_dp)
+				return true;
+
+		return false;
+	}
+
+	return dp->cpu_dp == cpu_dp;
+}
+
 /* Mask of the local ports allowed to receive frames from a given fabric port */
 static u16 mv88e6xxx_port_vlan(struct mv88e6xxx_chip *chip, int dev, int port)
 {
@@ -1575,14 +1600,25 @@ static u16 mv88e6xxx_port_vlan(struct mv88e6xxx_chip *chip, int dev, int port)
 		return BIT(dsa_switch_upstream_port(ds));
 
 	/* Frames from bridged user ports can egress any local DSA
-	 * links and CPU ports, as well as any local member of their
-	 * bridge group.
+	 * links, any local member of their bridge group, and the CPU
+	 * port they are assigned to, if it is local. Frames from a
+	 * virtual bridge can egress any local CPU port.
+	 *
+	 * A CPU port can be a member of a bridge group too, while its
+	 * conduit joins a LAG, so do not test that for CPU ports.
 	 */
-	dsa_switch_for_each_port(other_dp, ds)
-		if (other_dp->type == DSA_PORT_TYPE_CPU ||
-		    other_dp->type == DSA_PORT_TYPE_DSA ||
-		    dsa_port_bridge_same(dp, other_dp))
-			pvlan |= BIT(other_dp->index);
+	dsa_switch_for_each_port(other_dp, ds) {
+		if (dsa_port_is_cpu(other_dp)) {
+			if (dev <= dst->last_switch &&
+			    !mv88e6xxx_port_uses_cpu_port(ds, dp, other_dp))
+				continue;
+		} else if (!dsa_port_is_dsa(other_dp) &&
+			   !dsa_port_bridge_same(dp, other_dp)) {
+			continue;
+		}
+
+		pvlan |= BIT(other_dp->index);
+	}
 
 	return pvlan;
 }
-- 
2.98.0

