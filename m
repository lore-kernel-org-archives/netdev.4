Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797891959;
	b=X9awPuinyP3QjjGYiXKhn/aICSWK0KSqiiiCrf40n57GMnq00iNfueg8c8AOwmIycoVi
	 ftgZKY2g7POspCRu1IVnguDpTO4ZX8wV7JCyvSajckq7hL46VhkGcEWzQz+6PDNfZyvln
	 wQksPKfTgQ7TNF+IOkuOm0aLnvWWy5oNGKnvJys1lhIy17mcosC//GU/YmYWFGbMZ1NUY
	 2lJdXWvilwkXehNvKk1857NDY5Q9RuL3BOgwOfUY+pAI2J8Ku5r0b+PuPcYFGrAr2387q
	 8XBwNIEn288Cn04aonqqXPLvLAN1H8ERI7eD33rb1lTGjtrFQHBz4nK+pCMmc4giUIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=K4Id01+l1ANl4NorSDlKYaiE+9Bc+VtlGu0rmQUqgQM=;
	b=fI4neaXaWAF+j+8aNDQs/J/B4YyXgaukT1QpNCIL7vVnxf25qbX6+Wea7UQ5zjX1WiJS
	 ah5tYgYpcFStzEStVApS7yZnSg+3zXnfHXwik9LahuwAvmV4b0aMwdqLFhZ54mQAlZuYy
	 x+ifr1otI4jk1c0hGpY2X/Y2rELrF+01Y2bMRH7hsZJKaTngPBFdQ7/W8SbjYT0lu/7OR
	 1OwiscHva6UyH+xbONvrgAEAtCaWaZHjwKmfc6B38M6cTooOwXDaOrMcvHZGakWEPQNpN
	 Mw4B2HKydIyMvMjDhkaeai5qbu2COcOIzPoXfGBk1gwNM8nRmpUPGdaSZWkyh7pCYfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iZnp2TJU;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED149606A338
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 22:25:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED149606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iZnp2TJU
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38ab327ff1bso124107eec.0
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 14:25:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797891958; x=1798496758; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K4Id01+l1ANl4NorSDlKYaiE+9Bc+VtlGu0rmQUqgQM=;
        b=iZnp2TJUxzJGGd4lenwh+g4l/UMLW3siHpV0m3NvnJCQXCsar57tAthf10uBx3Bg7M
         hI0rSLgQf8GZPFoNS9DfOvK81gzDA2/VfsY6d68ukrsrwIiGqP/Yv/5p7Gdx1tFJ8b/H
         yAicaDuUFtIhuFXJhUN1Ad3vt5pYLFzPN6+bKLy22EeMLpn7g+Uy+fjXE7Udzs427tW5
         c/bWUkULjlYRtEzMxnjRm5+zYDE7bVE3C20CVvoLiu3Q5YJYccjqHo042oykj+sBpnZy
         ZoMdbBsg4jM+VqTjRGfOrET4Zx5iLnRVmc8rQqjetwGxNYtNU1v9qTRdGV2jiyv+MLAq
         m7lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797891958; x=1798496758;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K4Id01+l1ANl4NorSDlKYaiE+9Bc+VtlGu0rmQUqgQM=;
        b=Lu73mNkQoGMZ1VzOuKQY+vCgQBwILUbqoJXiSetHSZCBjXmuh1YgzIpMglSmLCXTSs
         EadkzlBT7+d/hXUKskLKdMWkuCu4WpTwFs31Rm9HiYq/6lCBTNsNyxRUCZH0wr7/pXYU
         0sDQxvscvvJylHaYz1mQze72YBCj6dntQjgIorT+w0gfU18muSnPwHdoi1SI1srKuD08
         A7ku92Sffuc+5aNdcIdLGoTvfYRMkbYf36ALpnO21MxurEQtW/g43jJd6dJivjhIBClV
         0xL49X3XwmqUfBhoInC8mH+7zwsAGs6BTPBl3BAczFUQvbWwQXTWkp1eaAwhbuZk8uqh
         U2ZA==
X-Gm-Message-State: AB4q+uFHSDVDBsEbpInl7XEu27LLKwGtxZlrrywnSu7bljK4++y0cryJ
	jxkYIiKdT/xn5ocfEtaJhYrzcRD6nkbh+5Uzdm3EHrHzyM5deHmb52ciXsvqiWpb
X-Gm-Gg: AZFdTZfAhvUU65+hBNyBIKPOfI4poTjzJAZbUV/MPoPzJOm4LaOoDU5NJlo1sH0XQ9O
	5PN5Lfb60BQ0zkko9ZHIuFbrxO5aEqPo2pHnKzTPfVXqy2VZvHvKQYLZE7IdJMRoUM6V8ayolKM
	cEEtN6p3FA/Fi3ggKhcZLtbGgAHjGj5FlZo2te2B0/JrZRBnsvoGAri/vndZLQUQswk3cG0JEGT
	VA7jvjwc5F6LeV+0Rnn1Aw5h3+hGRcFpGD+d3xi1siVrudsA8jga3xMSvDOzZ3yMr7jybYP3GWS
	d8Po2KH0Aw2qciLATwuD7jnLWntFItHZnPCvVZI8Y0vli0at0EZ5MsgKWSwTZczvbMtgJhC//0S
	2VNiB+6AF4V7jGEjy7L/U01IHXsurdez2QxdsQJufm4IkeeHG7tvpR2xmsgSG7HYMEIymRhajIq
	a5lS7DxqwegDU6yxEc2m5p2mzCD2BCSN5AtAp+oV1RSS3hQJRKNx0McYXrB/vj+XQ0NEFjw2rKD
	aV0zCRPgW88+vwPNV6d28jufgV6MKR3br8xkVyetLCxBcR8ZHUgDlXTQRcf+I5W6J7sl2NXdGtg
	SxtWFJxhGOgzX6lrLnrFdFXCL+i1U7HDJSecJegER0An5IlIEwWlvN0MHrCFIFcN2+TSfczb6ZS
	+qt9UrJQgsseNiPISyHjYQifDyIiK9WsndlaBzF1kmw6hbZ1HSoJp4RETe2uBGIzXLw==
X-Received: by 2002:a05:7300:c8a:b0:38a:4653:4fd6 with SMTP id 5a478bee46e88-38ad48808d7mr2261803eec.15.1797891957593;
        Mon, 21 Dec 2026 14:25:57 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:54e1:5940:431c:d33])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm29120516eec.13.2026.12.21.14.25.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 14:25:57 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Petr Machata <petrm@nvidia.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	magomedov.murat@gmail.com
Subject: [RFC PATCH net-next 1/2] vxlan: use the device VNI for an FDB entry added with a source VNI
Date: Mon, 21 Dec 2026 14:25:53 -0800
Message-ID: <20261221222554.1077961-2-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261221222554.1077961-1-dave.seddon.ca@gmail.com>
References: <20261221222554.1077961-1-dave.seddon.ca@gmail.com>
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

On a VXLAN device without "external", vxlan_find_mac_rcu() looks up
an FDB entry by MAC address and device VNI. vxlan_fdb_alloc() stores
the source VNI from the request. If the two VNIs differ, the add
succeeds but the lookup misses the entry.

I found this while testing bridge commands with nlcapgen. I reproduced
it with bridge 7.2.0 on unmodified net-next at 73726e7bf8e6.

  # ip link add vx0 type vxlan id 100 dstport 4789 nolearning
  # mac=02:00:00:00:0b:01
  # bridge fdb add $mac dev vx0 self dst 192.0.2.1 src_vni 300
  # bridge fdb get $mac dev vx0 self
  Error: Fdb entry not found.
  # bridge fdb add $mac dev vx0 self dst 192.0.2.2
  # bridge fdb show dev vx0 | grep "$mac"
  02:00:00:00:0b:01 dst 192.0.2.2 self permanent
  02:00:00:00:0b:01 dst 192.0.2.1 self permanent
  # bridge fdb del $mac dev vx0 self
  # bridge fdb show dev vx0 | grep "$mac"
  02:00:00:00:0b:01 dst 192.0.2.1 self permanent

Transmit uses the same lookup. With the first entry in place, I sent
three pings to an address behind that MAC. The device dropped all
three. With a default all-zero entry to 192.0.2.2 as well, the three
frames went to 192.0.2.2 and not to 192.0.2.1.

Commit 3ad7a4b141eb ("vxlan: support fdb and learning in
COLLECT_METADATA mode") added NDA_SRC_VNI to distinguish entries for
the same MAC on different VNIs. For FDB adds, bridge(8) says src_vni
is used only in external mode.

Before commit 1f763fa808e9 ("vxlan: Convert FDB table to rhashtable"),
lookup without "external" used the MAC alone. On the parent of that
commit, get found the entry, the second add failed with EEXIST and
the delete left no entry. I reproduced the problem at that commit.

Use the device VNI in vxlan_fdb_parse() on devices without "external".
This gives insertion and lookup the same key and keeps accepting
requests that worked before the conversion. Keep the length check for
NDA_SRC_VNI. Leave external mode and the remote VNI unchanged.

A flush by source VNI compares the stored value directly. Even before
the conversion, a flush with src_vni 300 removed the first entry.
With this change, src_vni 100 removes it and src_vni 300 leaves it
in place. An unfiltered flush still removes it.

I also tested a dynamic entry with an all-zero MAC and src_vni 300.
Bringing the device down removed the entry both before the rhashtable
conversion and on unpatched net-next. With this change the entry stays in
the FDB because vxlan_fdb_is_default_entry() now matches it.

Switchdev notifications now carry the device VNI. This can affect
the VNI check in mlxsw and which entries are replayed to the driver.
I did not test switchdev hardware.

I ran the commands above and the pings in QEMU with KASAN and
lockdep. With this change, get finds the entry, the second add fails
with EEXIST, the delete leaves no entry and the three pings are
answered through 192.0.2.1. The new selftest failed without this
change and passed with it. An earlier run on net at 3a45af2378af, with
two cabled ConnectX-4 Lx ports (mlx5) carrying the VXLAN packets, gave
the same results.

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
 drivers/net/vxlan/vxlan_core.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/net/vxlan/vxlan_core.c b/drivers/net/vxlan/vxlan_core.c
index 33a5fabfe7bf..cbabc1c8e4d0 100644
--- a/drivers/net/vxlan/vxlan_core.c
+++ b/drivers/net/vxlan/vxlan_core.c
@@ -1215,10 +1215,13 @@ static int vxlan_fdb_parse(struct nlattr *tb[], struct vxlan_dev *vxlan,
 			NL_SET_ERR_MSG(extack, "Invalid src vni");
 			return -EINVAL;
 		}
+	}
+
+	/* Without collect metadata the FDB is keyed on the device's VNI */
+	if (tb[NDA_SRC_VNI] && (cfg->flags & VXLAN_F_COLLECT_METADATA))
 		*src_vni = cpu_to_be32(nla_get_u32(tb[NDA_SRC_VNI]));
-	} else {
+	else
 		*src_vni = cfg->vni;
-	}
 
 	if (tb[NDA_IFINDEX]) {
 		struct net_device *tdev;
-- 
2.56.0

