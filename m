Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598324;
	b=R/XwGDrrBaGajuKrCHLw1gnCcqjqFS8PQvhPdI66sr0GrNin/I7H3r5HPgW5fUkvi1bK
	 pf5WjQyf+F5+zBjKO/ZcqifIy3Lx/dHFPkHHgbB/C4qvD557Olxvvl4awm2ghckB7o1eO
	 1k7GIE2N2cuSwpsG/1l5XpZCtTVlz1LEbEiyFhyIoYLKMe0HnrRkBK9N5+5dotLB1e0Fj
	 cL36M0V2ZVOrPKgRKvsHgIZzF+h0uJCtqdehy4vfC7QXIo7hYi4pjfVS8XncL3HpeA1G9
	 X3kxNUs4x4dugKWE0JWbzqds9z83Y3IN5azsD9KAEuamHSoW6/b9dwFpQKXe0T49Z8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sO76kQukPGJqUCDbGxiwpCaITI5/xBliDub07W7yfao=;
	b=R/rfuMCiR0iq/Wh42sBWMjTi8+NvJ60ZvpAWBdAxOSOVcYmdzHmBo6fMnb6w/Bw73iK1
	 O46vRQDWt3QaIEk+fWhRHoExUJUV+fTUbCA0JzImcsojJb8vaE3/ySpWof8jFeIyodcdt
	 BcVBVdlyHHcgjbadHrfbF7f9/5dQFV3kAGv6KkTQk14vK/XcHCMkMBVZyM+CjCHLZKbCm
	 udN3iFXXMyhuXFzgiabss7nzR10SzyLtMCnq+H1tJiz9sYP/+bc90CHWAsKIs/nAWhdih
	 qmoNpbVlAujUAlJlhvm3Wa8Vv0AXr0Pn2wWoL29w+Jnq2tEz2whotjKZIPmhdsKE0rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Bz7WONdk;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAB4D606BF44
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 23:05:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAB4D606BF44
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Bz7WONdk
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c554de631e7so100643566b.2
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 15:05:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598322; x=1797203122; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sO76kQukPGJqUCDbGxiwpCaITI5/xBliDub07W7yfao=;
        b=Bz7WONdkCs1TN8zEq+fp7Xr9VC0Sx53E3UtRM121YVgDgialuir+HXmrJjypAFhPMq
         6VWwvIEjUd4ckgs2pYLrFzh0MuOux4OG4+RLjiE2Wd3OoSrzBB/yyc9HEirS2lYvniL8
         /8RmpT0GtKycT9nOn4kXzEa6lA/U5TZGQEyOb0FmcTNct5/NPhKfznZUdIvp2Nh9x47B
         8vQsWMCyOg8ym7pGK9zlacUBSjqGubCeVA5sLZckp9BGQI8n61OVhpFJCp4QhoYt7+Hj
         YEM5p75vK8UISVXH9KN16AOKiuV9viAHYuCRKxaEm/VoiHGcwuiU5wQlEN7K4MvZ2uzH
         Fwdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598322; x=1797203122;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sO76kQukPGJqUCDbGxiwpCaITI5/xBliDub07W7yfao=;
        b=n15TUOZMPLjfwbPT40M8BAc5LPE+WqD8OyNC+QXs9tQd8tW+7Tkh2Qtw5aEPvKgnzn
         QnYkCzVRBn57a9ptiG1/5wIMaKnjNIj3MLbmt6HYfio1x1nRR4UmO+8hnoxO0PiEIesp
         UUYmpPUey3C3OJirRFFEkNd394KVGG5VoS5HqmtIGf8OwRfvILPkjY2HZClOL5elGaUo
         7y49RGU3dYBNJ23sS3st1Mu7cr1+Inss3gdG8uApW6Eoj9tJ2uHgYYYFlIRLHffFiAjQ
         B/DVGNzN8hwd0Y7wLTHVxOvQxqJvllors+j/hisYvg4xhCWFEvEnmRwyEeENjBXEm3Wk
         SxdQ==
X-Forwarded-Encrypted: i=1; AL+hErGa/adgrmYIamvmqMm0cq7Dmfk16LfRH7qtNpLNUZDicb2t6RGtF0H86eXkIk4aNXiSMzgA7AY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9WoAG8VEJdi5KCZyoU55PGU690Iro3ktNTlRRczIqoOT+kBYux
	svGjH+VMiZhi3lZgem4KlToxP2mEawKQdm9h7gO+nmIIEND2sZZI8zRwJVkhWxHhCg==
X-Gm-Gg: AZFdTZfk4Cq6MgQyOVAp9pQgXK8Zh76SksCvWXAknQxFXI0Jb92bIZU99gEL0htST++
	kBzK+TSisu0qVCwroKj7xP+ISfkFnLPYKv9wj+LkFCJWKSPWSQhCdiKRPASYA9RylBhC9sYWbXt
	EraniSyhprlA9xURq4X5qxKQiuPWy2wq+8HFjA6tLFnvF+aypLVF1NCYgvxMccZorvO6Ym+XeYY
	msm/4hdoVn1eApFC6r0q6rWN7GjxB8XQTvghvGbSdQ2Q7uXTeGRWo2pUgI3KWuAyvI76R/8fw5x
	zlApglyvEgHJrdXTqGpkj1iiAxHqEBgup3IxCqfczLsCQd8/mI41uk6hY07FnO8ax/MMu2ucMmu
	cQbqRjhJ+dhquDS+ShkCVp+Oy2SUP3Sk2GPHbzE6eXOsq3oPzx031OW0BvsUJ9POZuObZTVHfjV
	DaNN7bKy9WUg8BApKN9oYEmH+x75lzXEEbtLVvMWpUeiyw/ab8esxnkNx2yqv2rudYcpOK6b6Bn
	mqWZUEoYVwSeIkXzohVHEvGSKxOhU3Unk0wBQg6ujhIXYHkc/KFav8hCrtzu//Bo3Z3yqaUN4lq
	WvKpGuxT2e/pv7g0+e5JPDNymDrOgxfFsUtAyC9boVlLRfeat06C3Y2ui/ItL8fh8fH5sBUP9Mk
	U/udehLf0V7M3Qjus2x+ceMO8rmHfRLp9qN7gHFy/Jw9eKHDPsQ9SpUazduIzmd840WN/qrbR5o
	sGMMhzjAUtokgxsAuuwUl3BwAKtVCBAo4+Nf/r9w1cELxFVEzLcyMChQKr6wF0Uxb4gEtjUKTI+
	wpzVXvpcLs7fgpWg/8tkEMN4ToCmjrnCGS8RBBhjX5+O343CsKlzbXAwP5UkCu8upIJDibEKXGQ
	a4jAABp2osSjDcKcgDnSfkW3BKCbgQhXtIoKZisfeCTA
X-Received: by 2002:a17:907:f506:b0:c52:6c3a:58e4 with SMTP id a640c23a62f3a-c526c3a659bmr444076066b.10.1796598322452;
        Sun, 06 Dec 2026 15:05:22 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b724esm369946266b.42.2026.12.06.15.05.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:05:21 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Felix Fietkau <nbd@nbd.name>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Shuah Khan <shuah@kernel.org>,
	coreteam@netfilter.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH nf v2 4/4] selftests: netfilter: nft_flowtable.sh: cover the bridge pvid kept on a port
Date: Mon,  7 Dec 2026 00:05:16 +0100
Message-ID: <20261206230517.631458-5-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206230517.631458-1-julius@bairaktaris.de>
References: <20261206230517.631458-1-julius@bairaktaris.de>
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
frame reaches br0 untagged and the flow is offloaded again.

All cases run for IPv4 and IPv6.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 .../selftests/net/netfilter/nft_flowtable.sh  | 113 ++++++++++++++++++
 1 file changed, 113 insertions(+)

diff --git a/tools/testing/selftests/net/netfilter/nft_flowtable.sh b/tools/testing/selftests/net/netfilter/nft_flowtable.sh
index 22b5a7b888c62..ae38745f73082 100755
--- a/tools/testing/selftests/net/netfilter/nft_flowtable.sh
+++ b/tools/testing/selftests/net/netfilter/nft_flowtable.sh
@@ -977,12 +977,125 @@ ip -net "$nsr1" addr add dead:1::1/64 dev veth0 nodad
 ip -net "$nsr1" link set up dev veth0
 }
 
+# Another test:
+# the address is on the vlan filtering bridge br0 itself, whose pvid is
+# VLAN 10, and veth0 sends VLAN 10 untagged.  ns1 sends frames tagged with
+# VID 10 and gets them back untagged.
+test_bridge_self_pvid() {
+local pvid
+
+if ! ip -net "$nsr1" link add name br0 type bridge vlan_filtering 1 \
+     vlan_default_pvid 0 2>/dev/null; then
+	echo "SKIP: could not add vlan filtering bridge"
+	[ "$ret" -eq 0 ] && ret=$ksft_skip
+	return
+fi
+ip -net "$ns1" link add name br0 type bridge \
+	vlan_filtering 1 vlan_default_pvid 0
+ip -net "$nsr1" addr flush dev veth0
+ip -net "$nsr1" link set veth0 master br0
+ip -net "$nsr1" link set up dev br0
+bridge -n "$nsr1" vlan add vid 10 dev br0 pvid untagged self
+ip -net "$nsr1" addr add 10.0.1.1/24 dev br0
+ip -net "$nsr1" addr add dead:1::1/64 dev br0 nodad
+ip netns exec "$nsr1" sysctl net.ipv4.conf.br0.forwarding=1 > /dev/null
+
+ip -net "$ns1" addr flush dev eth0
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
+for pvid in 10 20; do
+	bridge -n "$nsr1" vlan add vid 10 dev veth0 untagged
+	bridge -n "$nsr1" vlan add vid $pvid dev veth0 pvid untagged
+
+	ip netns exec "$nsr1" nft reset counters table inet filter >/dev/null
+
+	if [ $pvid -eq 20 ]; then
+		# veth0 sends VLAN 10 untagged, but its pvid is VLAN 20: an
+		# untagged frame from veth0 is not in VLAN 10, so no flow.
+		if test_tcp_forwarding "$ns1" "$ns2" 1 4 10.0.2.99 12345; then
+			check_counters_slowpath \
+				"bridge self pvid, other port pvid"
+		else
+			echo "FAIL: bridge self pvid, other port pvid" 1>&2
+			ret=1
+		fi
+		if test_tcp_forwarding "$ns1" "$ns2" 1 6 \
+				       "[dead:2::99]" 12345; then
+			check_counters_slowpath \
+				"IPv6 bridge self pvid, other port pvid"
+		else
+			echo "FAIL: IPv6 bridge self pvid, other port pvid" 1>&2
+			ret=1
+		fi
+		break
+	fi
+
+	if test_tcp_forwarding "$ns1" "$ns2" 1 4 10.0.2.99 12345; then
+		check_counters "bridge self pvid, tagged from ns1"
+	else
+		echo "FAIL: flow offload for ns1/ns2 with bridge self pvid" 1>&2
+		ip netns exec "$nsr1" nft list ruleset
+		ret=1
+	fi
+	if test_tcp_forwarding "$ns1" "$ns2" 1 6 "[dead:2::99]" 12345; then
+		check_counters "IPv6 bridge self pvid, tagged from ns1"
+	else
+		echo "FAIL: IPv6 flow offload for ns1/ns2" \
+		     "with bridge self pvid" 1>&2
+		ip netns exec "$nsr1" nft list ruleset
+		ret=1
+	fi
+done
+
+# br0 has VLAN 20, the pvid of veth0, untagged as well: an untagged frame
+# from veth0 reaches br0 untagged, so the flow is offloaded.  ns1 sends
+# its frames untagged.
+bridge -n "$nsr1" vlan add vid 20 dev br0 untagged self
+bridge -n "$ns1" vlan add vid 10 dev eth0 pvid untagged
+ip netns exec "$nsr1" nft reset counters table inet filter >/dev/null
+if test_tcp_forwarding "$ns1" "$ns2" 1 4 10.0.2.99 12345; then
+	check_counters "bridge self pvid, port pvid untagged on br0"
+else
+	echo "FAIL: bridge self pvid, port pvid untagged on br0" 1>&2
+	ret=1
+fi
+if test_tcp_forwarding "$ns1" "$ns2" 1 6 "[dead:2::99]" 12345; then
+	check_counters "IPv6 bridge self pvid, port pvid untagged on br0"
+else
+	echo "FAIL: IPv6 bridge self pvid, port pvid untagged on br0" 1>&2
+	ret=1
+fi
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

