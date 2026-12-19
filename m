Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679852;
	b=1vzP1YJCpG8y4ILjFHkSOUXzZ2EECuN+Qlcd2Qu0O2WyJPYxrLkY2rD8urNAhX66xkwG
	 FkhawTW4+PjP44mgByFGpoJrXuhOWQq90GQANiVjAdzGhZGaii+wGWEIJZwoK7KoRjL4p
	 YVSuMRR595EDtBE4XKaj5p28tPQqZT8FQ9xVjlOFiPr0d52mHoEDM9v0aXHRL09RWzVt/
	 6yGr4FwdlvLflV8cm3vbRXjhEKpqMl/c2Jpl/tYO0tNGVm1srynkKCPBuoIpXNFjvnLjN
	 A98of0cCebX3zzJv9DoyLQO9kioeGslwg6tLzdKQuQtwSZ1hA231WBs3bbadBhkJPlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AO8Jwu/nIVcZkiOfs0BAmPlZCnfGNg3EpCeHUUnhBx4=;
	b=uRG/RwfWMiqoPctSLvIXxYz3GxrSjmrepnXncV4+3Kz1NveFaxSy6vHJDfwIZHxhdbbM
	 b5P/QmLuEzlx/sn84gFqXX/TXvU60ffQAT245EquBOdVc7TVvCY41dka4cRP+qQeRacO4
	 +vsCdJ/x57ebYaCmCMZ1eSWLK0NmEGv+2eE8CaFY8/OZRTFth4HtGNfYeeDzl3E1pQPAy
	 dlmU6g2DfA9vmvsAiev3ze9zb6oQb61J3j3NbqeBsEnaAfLzyicrkCyNmZ7nepbM5ryHU
	 2CkHoy/a74JK3A+DrW2yaR+0dou7oTnKhwHWH96yHCIamcAZpY2j9j2V2smT5gDDdCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=RwnVIiJ0;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF01E606A337
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 11:30:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF01E606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=RwnVIiJ0
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6c8208ceb8dso3868040a12.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 03:30:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797679850; x=1798284650; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AO8Jwu/nIVcZkiOfs0BAmPlZCnfGNg3EpCeHUUnhBx4=;
        b=RwnVIiJ0jcqbUy5h+tfS0vGZySGPiu98zPGYNF4QjogzbS6S8Yxhy4RML+6hW2nRg1
         NH9BCKH7Eb3GJM/zySHtlTByoeS0D5pjZ+4BaB5yq8xL2kcEYbyE2qF6TevsOJYHeoVF
         uJ2hFytj1MWiJ8kLzFmGY86vsPQJ5akfwSW7Fxx3PTKbKyHYiyqkGnCT+4FLi2lASrH8
         g0y/IvN+I6+p5ErPTPcK8IdwKuEHD1NuaSyTPbW+UaltNe8XkQlYf1J6NdssadExdlL8
         GZN2e4nmvQu7tC3SH47aFNXmxBlJi9lk974GUhmv9wWYEz4ZeO9qAGar93/ztBqHqBYL
         s3zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679850; x=1798284650;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AO8Jwu/nIVcZkiOfs0BAmPlZCnfGNg3EpCeHUUnhBx4=;
        b=BUIiao3cMOHrhyK/1En0varGZ4A4ysnxA91OiGA5br+InXIECouXXJ0wzbB8GoTxCQ
         67y/v6xyBLhTiOaR7RUrmR3p5EoxkFIkyQNZOVo3HxXZ08ZvZLmB1n4xYSr4u3EhS94y
         5OANdpf4Qh5AqR98qD+hqG7m/2bkT5LSFFp91LfBqjSHP6QOxDlAKiKjOm6UMA3wbNTV
         7ybmzAd0k4fNy6ShjceZ0bM0Qhl2TVmP6RyTKW0sPkRSIQYsUBPocTfxqz4QWKXiPQBV
         eUwpxTY3uP8V5ky/rHoVLB2ma5NVQsTQs5L7/jJF7ZdASwr91NWe+vsFt9ZHDS/X8KSa
         O9sg==
X-Forwarded-Encrypted: i=1; AL+hErEfiSeU7t6kLem7fhHCqpUpX7A2FlOJXFFkoOq0UN0MLeZoGeWLOo0he7wkpMMf4x56c/2gbSQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE18s0dIXtMafhUs2wZ8/xk9hU5rEermkLkoTafcFQXlB+M9AE6
	tRvUalLyqzmytVPP/CjS/NZM2XuHRioUt811Vp7jjg58PETFl+xY2oYMLFufLcx+Cw==
X-Gm-Gg: AZFdTZccNH0rVgas+whlktLEd9jZiO2+68hPY2vtbvOotoe6AxHTNrJGRblxC/xD7Tt
	/Gv56F1NqwN+r2vM3j6t4Th1bEiZTs11xhY3kOyqnHgnFojhRbYCU2qe6P/fZQWhMrTCi/H13ak
	VOU9NDqksnYFIkDvvzwA/I4TJKCfso3A6qSrDLjeXuSpBEXNr5WK7L9s+x5sTxO4fnPSN/FweWT
	mFyoyUrjxO+fx0PYmZKT2PcE2EXMhuPRTIWlYhKIYgfpREUGmfId3gKJTfGRZT5BrhUjNZNi2rU
	h8jPll7iJ7LaKqzSAwdIZX1mQ6JtN1fjs9Qyn0p9ZbVaIPtelY27XOnYoIizTlVurYndeub8nXr
	eMLUVrBe1NiTq73fpxrpVO10FV0tiyNWl0ffRMlG6jwhXu0MI6UDjzVSlewZMbE2HGYanHwXvYY
	wpufgQ/khZyMtjigDZUQJCFyUYsc51pGNKqhO79kpbYdmlgcpvQJLDhDV/FmQ6uBLVKH6S1oBcW
	b33nD6fSGYjSiKgMvlxzYIlh6MRxDgn1zVKqGtwSpnH9P9tki0GCmoYdMsVxQVhYnltm1Rm/MvJ
	4W31QwKaMVd7NHei/4+PBanKhd276hhgw5LpfkKG2miJzU8RX1huiGu95RrcsOxbfR2pT+KbRlr
	/Ff0h1utFZTqhbME0Sdf+XAFd9awcMPXApbrnSy1Ip8FHg6wt83kLBQIgYXMEmk8+V5iWD31GlP
	o11CciJhlXPnjak2szfrquiBLRiw19jYnQFf3sWoegOAxCd8POqXdl9g9Wc1/fU4V/HEMmVWqTY
	ff7UKFgVOnse+gpEvCS9rFEkAeYnrnsDQzm4YuvX4OkUxvIDc/DekOWLnvXkEb4ZVkMnOIOoxVP
	7WwpA5tZKv69nah3dqHLYhW+DKw2Gryc0w==
X-Received: by 2002:a17:907:94c5:b0:c55:7046:e095 with SMTP id a640c23a62f3a-c599c20de4emr75372566b.2.1797679850388;
        Sat, 19 Dec 2026 03:30:50 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374fdsm34057666b.62.2026.12.19.03.30.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:30:49 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Felix Fietkau <nbd@nbd.name>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Shuah Khan <shuah@kernel.org>,
	coreteam@netfilter.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH nf v3 4/4] selftests: netfilter: nft_flowtable.sh: cover the bridge pvid kept on a port
Date: Sat, 19 Dec 2026 12:30:41 +0100
Message-ID: <20261219113041.2591059-5-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219113041.2591059-1-julius@bairaktaris.de>
References: <20261219113041.2591059-1-julius@bairaktaris.de>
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

Add a case with the address on the vlan filtering bridge br0 itself,
whose PVID is VLAN 10, and veth0 an untagged member of VLAN 10. ns1
sends its frames tagged with VID 10 and receives the replies untagged.

With VLAN 10 the PVID of veth0 as well, the flow is offloaded. With PVID
20 on veth0, an untagged frame from veth0 belongs to VLAN 20, so the
flow must not be offloaded and both forward counters see the whole file.
Once br0 has VLAN 20 untagged as well and ns1 sends untagged, such a
frame reaches br0 untagged and the flow is offloaded again. The forward
path looks ns1 up in VLAN 10, which its untagged frames do not teach the
bridge, so the case flushes the learnt entries and adds a static one.

All cases run for IPv4 and IPv6.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 .../selftests/net/netfilter/nft_flowtable.sh  | 72 +++++++++++++++++++
 1 file changed, 72 insertions(+)

diff --git a/tools/testing/selftests/net/netfilter/nft_flowtable.sh b/tools/testing/selftests/net/netfilter/nft_flowtable.sh
index 5b3d0c92a5727..a99683f87a00b 100755
--- a/tools/testing/selftests/net/netfilter/nft_flowtable.sh
+++ b/tools/testing/selftests/net/netfilter/nft_flowtable.sh
@@ -972,12 +972,84 @@ ip -net "$nsr1" addr add dead:1::1/64 dev veth0 nodad
 ip -net "$nsr1" link set up dev veth0
 }
 
+# Another test:
+# the address is on the vlan filtering bridge br0 itself, whose pvid is
+# VLAN 10, and veth0 sends VLAN 10 untagged.  ns1 sends frames tagged with
+# VID 10 and gets them back untagged.
+test_bridge_self_pvid() {
+local mac
+
+if ! bridge -V >/dev/null 2>&1 ||
+   ! ip -net "$nsr1" link add name br0 type bridge vlan_filtering 1 \
+     vlan_default_pvid 0 2>/dev/null; then
+	echo "SKIP: could not add vlan filtering bridge"
+	[ "$ret" -eq 0 ] && ret=$ksft_skip
+	return
+fi
+ip -net "$ns1" link add name br0 type bridge \
+	vlan_filtering 1 vlan_default_pvid 0
+ip -net "$nsr1" addr flush dev veth0 scope global
+ip -net "$nsr1" link set veth0 master br0
+ip -net "$nsr1" link set up dev br0
+bridge -n "$nsr1" vlan add vid 10 dev br0 pvid untagged self
+ip -net "$nsr1" addr add 10.0.1.1/24 dev br0
+ip -net "$nsr1" addr add dead:1::1/64 dev br0 nodad
+ip netns exec "$nsr1" sysctl net.ipv4.conf.br0.forwarding=1 > /dev/null
+
+ip -net "$ns1" addr flush dev eth0 scope global
+ip -net "$ns1" link set eth0 master br0
+ip -net "$ns1" link set up dev br0
+bridge -n "$ns1" vlan add vid 10 dev eth0 pvid
+bridge -n "$ns1" vlan add vid 10 dev br0 pvid untagged self
+ip -net "$ns1" addr add 10.0.1.99/24 dev br0
+ip -net "$ns1" addr add dead:1::99/64 dev br0 nodad
+ip -net "$ns1" route replace default via 10.0.1.1
+ip -net "$ns1" route replace default via dead:1::1
+ip -net "$ns2" route add default via dead:2::1
+
+bridge -n "$nsr1" vlan add vid 10 dev veth0 pvid untagged
+test_bridge_xfer "bridge self pvid, tagged from ns1"
+
+# veth0 sends VLAN 10 untagged, but its pvid is VLAN 20: an untagged
+# frame from veth0 is not in VLAN 10, so no flow.
+bridge -n "$nsr1" vlan add vid 10 dev veth0 untagged
+bridge -n "$nsr1" vlan add vid 20 dev veth0 pvid untagged
+test_bridge_xfer "bridge self pvid, other port pvid" slow
+
+# br0 has VLAN 20, the pvid of veth0, untagged as well: an untagged frame
+# from veth0 reaches br0 untagged, so the flow is offloaded.  ns1 sends
+# its frames untagged.  The forward path looks ns1 up in VLAN 10, the pvid
+# of br0, which its untagged frames do not teach the bridge: replace the
+# entry learnt above with a static one.
+bridge -n "$nsr1" vlan add vid 20 dev br0 untagged self
+bridge -n "$ns1" vlan add vid 10 dev eth0 pvid untagged
+ip -net "$nsr1" link set dev br0 type bridge fdb_flush
+mac=$(ip netns exec "$ns1" cat /sys/class/net/br0/address)
+bridge -n "$nsr1" fdb add "$mac" dev veth0 vlan 10 master static
+test_bridge_xfer "bridge self pvid, port pvid untagged on br0"
+
+# restore test topology
+ip -net "$nsr1" link delete br0 type bridge
+ip -net "$ns1" link delete br0 type bridge
+ip -net "$ns2" route del default via dead:2::1
+
+ip -net "$ns1" addr add 10.0.1.99/24 dev eth0
+ip -net "$ns1" route add default via 10.0.1.1
+ip -net "$ns1" addr add dead:1::99/64 dev eth0 nodad
+ip -net "$ns1" route add default via dead:1::1
+ip -net "$nsr1" addr add 10.0.1.1/24 dev veth0
+ip -net "$nsr1" addr add dead:1::1/64 dev veth0 nodad
+ip -net "$nsr1" link set up dev veth0
+}
+
 test_ipip
 
 test_bridge
 
 test_bridge_vlan_pvid
 
+test_bridge_self_pvid
+
 KEY_SHA="0x"$(ps -af | sha1sum | cut -d " " -f 1)
 KEY_AES="0x"$(ps -af | md5sum | cut -d " " -f 1)
 SPI1=$RANDOM
-- 
2.53.0

