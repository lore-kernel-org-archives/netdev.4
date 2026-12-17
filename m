Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489070;
	b=pXZeZNXjlSxKhAH9Is+98Cz6aEneL68k2OGxLOPM+ScXJbDGnPlCADdYTWGm/A3VwSi6
	 zBE1fUEiOeSdAtjA9oAP0v7ZtH1/tBgwPcWoUuptm9SWsgX3owZr3O7kCjxkMerwzOZof
	 VY2pftMrw8GXgpicdx24S31jOrpaNAf4+0DwxxYBFwxp+FxtG0K8Ahf3e+t4IFkOSObLG
	 4AIZuQ1qP4dpZg4vGilKW4mRUKT/Myn+ZYx2yHvD7EkBsAOiqV2ckBwhfOKQr0p/S4qjm
	 mwDqu+2aYa8QyOynGMv+zqODXkxYy8BpDuWuD/xCHA3qIx9PYmvk99O8hhU+FvWgrPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489070;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=EZ6qLJu8pc7T76BS8I9P3F7nkdKaIgzzhmR4vixujR8=;
	b=Xlz4APhLhJtBUiTpEHxmseQ2wwlSrklPfkupU3NUVU+Q60njWTU3J8JlhGy8/wc8wkkH
	 3YWPMrO0/XrEyltmlk+zLipKqK2FFhNuMtmzDmizhZ1XP+skykPsPTtjVNZymTMP/Lwyb
	 ZtQ4NeUuYFJCncKw0B8CAzPvUvCmg0/R9+9WKFdrYj7/plwuRQVcpkoH+7y8O5d3R626D
	 qvOXNpJb3FlrmED7n2ZyIR/kYbxWkohzJcj/80gUfO16lXiHv9cO0mWGs9PL8zuzTsvqi
	 lhLX4RN62lwBPAsLpsY73jrj6XtzVvRh3+W4W0L/qpKod+aGWZBunfoOdKn+zfYMc5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--starchang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=K6WyBF48;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FDAD606A327
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 06:31:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FDAD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--starchang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=K6WyBF48
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-864316c3591so344334a34.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 22:31:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797489069; x=1798093869; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EZ6qLJu8pc7T76BS8I9P3F7nkdKaIgzzhmR4vixujR8=;
        b=K6WyBF48pNSSEi4/cB4XICAN3acxBtWJLFSlqH8Ye03r2s+Uv26fKvbDMMXhJo9D3z
         n3+9rVWHpAVWXtGUce3pzoWHmCK2IADaX65kzOCoFgyunuOAkCyBFQ4XUWhbOFYDauk4
         ToPGFms8ceS1x74AZYCrQhVinw2J7jSqHe5nmnahdLkUExVYIvjGDQkW2MCrwdMjh6Fo
         UErN2lOdNK7m7vwJ0sudQLYXy8jARF5Py4RL08RmdJgQ4ta6lCrTzWw3ZzO//7tKng8h
         Kjx01GbG1M9W16/ZJ4uDZIp0NSZe+yjrofN4kJo01XRZ2t956Y2pipnirmqsdfzcs9sW
         LWUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489069; x=1798093869;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EZ6qLJu8pc7T76BS8I9P3F7nkdKaIgzzhmR4vixujR8=;
        b=Pbqc7jOWAaEdobjKYoZZ+R9Fqwb3tHxEm4LBsvYYASm3HjRKn9Cz1CjuXWPoedzfgL
         24hReXLPFfsDsczOsfRJqi6HCUC4HVVg4C0PEuOYo+Sffq6PHKXsADdnT1tEqAPwKMWD
         ZGh5WhNvCC61brHOGX7EH4rirVP6RStfOoqTCRGARhElKv7uyLYS+YgkOjtWKtUGa0au
         8ND6XlzsEBg5BanBBo1saNYDCDRpPTy53bXf+WRtDJM4GXCQu64usM78EIks3aAScTNd
         HOuhE5jT8RlUBBZlhC+h2nY0OU0BOj91E7eIsS91SH+gmFVwK4dbUEotJBohhS0/aTyd
         5LDQ==
X-Gm-Message-State: AB4q+uEFe+63WswSIm6cDsyquDrrbKm5BtCKgM3xSqrEwWqi/8On4Egh
	EPnpWRio6SB1WXNd+U593cAjoeG7/kkbofAxmJ6+tLcGwq1r+YV+R3YtOV0T4KRtEPTCsB0gvxU
	ZyICL/fVGH42bBsj4TOBdfFbV+V7rcSP7fFtemY129koFN4H5yIdi0xTjmy47fG9xhy0Sz4NLpy
	NNGrNkPRo40eBiaXH4k7O2ARS2UE27Lg+0KJlEZCzWIFoufZeEnDC3
X-Received: from jabgm26.prod.google.com ([2002:a05:6638:2b9a:b0:61f:f104:408])
 (user=starchang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1514:b0:4f8:716d:793e with SMTP id 5614622812f47-582737de77bmr475766b6e.46.1797489068886;
 Wed, 16 Dec 2026 22:31:08 -0800 (PST)
Date: Thu, 17 Dec 2026 06:31:03 +0000
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217063105.1117356-1-starchang@google.com>
Subject: [PATCH net-next v9 0/2] arp: Do not learn neighbours from ARP in L2
 multicast/broadcast frames
From: Star Chang <starchang@google.com>
To: netdev@vger.kernel.org
Cc: "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, David Ahern <dsahern@kernel.org>, 
	Ido Schimmel <idosch@nvidia.com>, Andrew Lunn <andrew+netdev@lunn.ch>, Julian Anastasov <ja@ssi.bg>, 
	Donald Hunter <donald.hunter@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
	Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

drop_unicast_in_l2_multicast does not cover ARP, so on Wi-Fi any station
that knows the group key can poison the ARP cache of other stations with
group-addressed ARP ("Hole-196"). v7 extended drop_unicast_in_l2_multicast
to ARP; Willem and Paolo pointed out that this changes the semantics of
an existing knob.

Since v8, a separate, default-off per-device sysctl,
arp_no_learn_l2_multicast, is added instead, so the behaviour of
existing systems does not change. Patch 1 adds the knob, patch 2 adds a
selftest.

v9:
 - Consume, instead of dropping with
   SKB_DROP_REASON_UNICAST_IN_L2_MULTICAST, the ARP packets that would
   have changed an entry. In v7, Paolo asked for a specific drop reason
   only if it did not add much complexity, and to consume the skb
   otherwise. v8 tried, but requests for local and proxied addresses
   never reached the check, and it ignored locktime and
   NUD_PERMANENT/NUD_NOARP (Sashiko). Reporting it correctly would mean
   duplicating the neigh_update() override logic, so consume the skb as
   Paolo and Willem suggested
 - Add the new entry to the ipv4-devconf enum of the rt-link netlink
   spec (Sashiko)
 - Document the scope (group-addressed frames only) and the side
   effects: broadcast replies are not learned, and broadcast requests
   neither add nor update an entry for their sender
 - selftest: clear conf/{all,default} arp_no_learn_l2_multicast,
   drop_gratuitous_arp, arp_ignore and arp_filter in both namespaces so
   the results do not depend on the host (Sashiko), run the knob=0 case
   first as a positive control, check that a broadcast request does not
   create an entry, and drop the sleep for locktime, which gratuitous
   ARP overrides anyway. Tested with both iputils and Thomas Habets'
   arping
v8: https://lore.kernel.org/netdev/20261211021618.3608436-1-starchang@google.com/
v7: https://lore.kernel.org/netdev/20261123144535.155300-1-starchang@google.com/
v6: https://lore.kernel.org/netdev/20261123063608.3665186-1-starchang@google.com/
v5: https://lore.kernel.org/netdev/20261030031136.607720-1-starchang@google.com/
v4: https://lore.kernel.org/netdev/20261027015619.1745984-1-starchang@google.com/
v3: https://lore.kernel.org/netdev/20261026150539.1357037-1-starchang@google.com/

Star Chang (2):
  arp: Add arp_no_learn_l2_multicast sysctl
  selftests: net: Add arp_no_learn_l2_multicast test

 Documentation/netlink/specs/rt-link.yaml      |   2 +
 Documentation/networking/ip-sysctl.rst        |  28 +++
 include/linux/inetdevice.h                    |   2 +
 include/uapi/linux/ip.h                       |   1 +
 net/ipv4/arp.c                                |  40 +++-
 net/ipv4/devinet.c                            |   4 +
 tools/testing/selftests/net/Makefile          |   1 +
 .../net/arp_no_learn_l2_multicast.sh          | 185 ++++++++++++++++++
 8 files changed, 253 insertions(+), 10 deletions(-)
 create mode 100755 tools/testing/selftests/net/arp_no_learn_l2_multicast.sh


base-commit: e88a6476165f448f65b13e6a849fe1ff71779c40
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

