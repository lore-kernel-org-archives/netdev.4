Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797547477;
	b=DJlCMhATj/6L8MCylPJH6WPZQp9wn0SkI71D60h+vh+XrfDEBhSKPvCxpDps9Xrfyzq1
	 Ine+IRl3hU/Fu0GRXB4EVf4IP3Mv0Yu2MLcPsBUkdQ1q6EcX5gfBqmH4YMtrsYp8NUlQ0
	 yoU9kkRIvq8PWQNe8E1O0/Fm4/sCkrqf5YoS+4l4Jpzcty7+PbNk/Xu9dl3U/IoV/uBiy
	 Anr0Y7uvie61J+cTa6pNjwEXMgDrPfwlOL/hToE2mCHmhnIiAiKBLYScQfu/mCX9Jfwc8
	 jqwGlCGjJ7KqpNrA62DNmSjLSKQa7STaEGRWeixgaMc//E+8UFyNXn3CzWtuNSwK7Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797547477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FFs+q6ooyrbuwTLpDwDB++xQCJh0qh1VE+3pCCdCiTg=;
	b=fqJC5ROMw+qwI8NUBEWJQDEDa68XRfhYkPfm4o+eyTkIMEeKDbVPi8iH2/qzppnHnJT6
	 PcKfMgzs/kgDYbotQkLVC4BaxtGsU6OKoE33kxjJK/a41iXAWZBjrb3zJKFLfOY0F6qI4
	 dAuP6Pdp59NbrUm1VQsOebiqewMhAhnXcA729pcQ4QAd/UUJ172HfU0Gr+SZL7fQwowDf
	 /If8L7CEABUZE0tbCdWLbxDrbSCC+me4BnTap5x+WlYg/KUd0DfontiiC89c9wMwBjQDO
	 NC1Q3p8Vzhu/scrzUbjv9xJSoYsWZsAnNbVy2iX6hSrDpp0NWohN2qahxRKMHI/K8Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=SwEuE59D;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41AA7606A323
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 22:44:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41AA7606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=SwEuE59D
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so1463577a12.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 14:44:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1797547476; x=1798152276; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FFs+q6ooyrbuwTLpDwDB++xQCJh0qh1VE+3pCCdCiTg=;
        b=SwEuE59DEsuBcNn+A8ggEeWdp2g0dA5R4wcQ/LR5sloZsfW4Ck/+ZTqkikpecmLBiS
         z6JXCGnt0RWq+AADbPFztZIvXTDp8C1mbaxJWlZfHkPcgw9cU4Ld4LPrFCHUBv5qG0hZ
         SKd1LkTD56JigLtCCFFp4LGygp5w96g/2+a97wPtQf0GCqFw4EJ3DOkesBBEQkWpqGyU
         9RPfA2SEJRwDCfvP4QSXn/WS6bORU+ZjzGqXxoS49Ku4YKbMqG50cRDac34MiyXxbQbn
         OnyUbocPh/jRsBLjmo751F2jy7IknsMdEyy9X5VEZEy6ZwrcwKb6SV6lax1Oavja+45H
         1diw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797547476; x=1798152276;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FFs+q6ooyrbuwTLpDwDB++xQCJh0qh1VE+3pCCdCiTg=;
        b=Q3jMQXvWcRwRkhcA4jWUCP3DGhyow6zJoj1c992bbJwjr1GdkXt4Siyvbq0+/cmRLn
         qLXh48Nzr2rMhfDPh8EKNJzj3Pr3tLjpUvJEW5sUy464pYrEiIaQZ+RpgwyLCLoPZqa+
         h9xi6uJEqQAbv09jnNKepfZu2S7GvsC8A3P5gFi8DxI5CwvqK7VYaUnb+tIEwHyTJjvy
         6TZqx0GcA1XLR/SpZTF0JhHcC4ND26zn5LawzYLEczLw489y2acepU1TEpZJmCwdkCE1
         7d50rNgB6qJPEkYvDLJPx3Q2daakIB4l4OQUNtTqA4l/NZ3unmKZaftWGTF+ZwKHMEgi
         42MA==
X-Gm-Message-State: AB4q+uEfprJv/24QroYlXFdimRb8rvksweMggq0BQ4SF8tZOzFduT6z3
	MrA4mfJjVZf3Udz5QxMS3+tFAsPGd2nHAWf7ETU+Y4KkROytEhu2H6I50+K4KEO2A3pdj46dxl7
	IOyTSYX8=
X-Gm-Gg: AZFdTZf+NYNDLP0BzfOb4dNCxVDvglHLc03cnJBjvNmKWJybuDRoiLBda85Qqhn1Yib
	CBLi+tPkljJYC0iUWxHwY6Lmgp3zeMtXsNFETfDuC3tvW1cWWl6ycrLSE27WyHzheXOlKia4QT0
	664vx+Y7AlYFwkQATXTTAyLPq5ZilWTZmyAL48+MTxy4gLzIs0mWeTMyvq8ysxurNyJYNVCTqHa
	wLQ/3Ru3zJyGFohzGLglgtCLXakAaRn5ylP0YEDVAXtkroo/LNZDiO6MGH1ggSFex0LBYW/4AUS
	hcQS1FLa9UmyCpib3BAIWgp3krPT3L7j9Z52MWZ920UQxfMRNcbs7Zdef8IUXoDu5L+xX6h8fwc
	iXQLBR+w0+lGAe5eYDdmrjCsdiv4WaWE4SeGDMl7JGdzpQpSZUBhBqH9GECk73vrCYXlXXhAXc7
	sGjwJRz32yHd6ZEgkKvjNblzw6iL5rFBhA8pOgHj6eCGw2aXuFkqs059lZyeXADJH+n4D+/rHQs
	W+80ErvzFbX+xW7MTdttqWBWNhGkzJP0T3szyA19FDUI7fd4JRUPpDWIQEvosQuwuw3x9AgNzU9
	IibgKHejZKjZS6oGuz5cEkKs1ZQesYzImrdOlvF/onZY+rI3QkaLFgpVIco3k52I9mmCQg==
X-Received: by 2002:a05:6402:e05:b0:6b7:bffa:6f24 with SMTP id 4fb4d7f45d1cf-6cb2ed4518bmr1842817a12.0.1797547475730;
        Thu, 17 Dec 2026 14:44:35 -0800 (PST)
Received: from L9JK9NPFH9 ([2a09:bac6:37ad:1e5a::306:a])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8036260e9sm3368558a12.4.2026.12.17.14.44.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 14:44:34 -0800 (PST)
From: Tianyi Gao <tianyi@cloudflare.com>
To: netdev@vger.kernel.org,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>
Cc: Willem de Bruijn <willemb@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Bryon Fryer <bryon@fryer.io>,
	linux-kselftest@vger.kernel.org,
	bpf@vger.kernel.org,
	kernel-team@cloudflare.com,
	tianyi.gao@linux.dev,
	Tianyi Gao <tianyi@cloudflare.com>
Subject: [PATCH net-next 2/2] selftests: net: veth: test that TCP skbs go through the peer's NAPI
Date: Thu, 17 Dec 2026 22:44:15 +0000
Message-ID: <20261217224415.51884-3-tianyi@cloudflare.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261217224415.51884-1-tianyi@cloudflare.com>
References: <20261217224415.51884-1-tianyi@cloudflare.com>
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

Send TCP from a veth with TSO on to a peer with GRO on, and count the
skbs that go through the peer's NAPI and those that go to the backlog.
Every skb goes through the peer's NAPI, with and without threaded NAPI
on the peer.

Signed-off-by: Tianyi Gao <tianyi@cloudflare.com>
---
 tools/testing/selftests/net/veth.sh | 54 +++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/tools/testing/selftests/net/veth.sh b/tools/testing/selftests/net/veth.sh
index a7aa1a677916..2f981463d7a7 100755
--- a/tools/testing/selftests/net/veth.sh
+++ b/tools/testing/selftests/net/veth.sh
@@ -300,6 +300,50 @@ chk_gro() {
 	fi
 }
 
+# skbs that went through the NAPI of veth$DST
+__napi_skbs() {
+	ip netns exec $NS_DST ethtool -S veth$DST | \
+		awk '/rx_queue_[0-9]+_xdp_packets:/ {s += $2} END {print s + 0}'
+}
+
+# skbs that veth$SRC sent, through the NAPI of veth$DST or to the backlog
+__tx_skbs() {
+	ip -n $NS_SRC -s link show veth$SRC | awk '/TX:/ {getline; print $2}'
+}
+
+chk_tcp_napi() (
+	napi=`__napi_skbs`
+	tx=`__tx_skbs`
+
+	printf "%-60s" "$1"
+	ip netns exec $NS_DST ./udpgso_bench_rx -4 -t &
+	spid=$!
+	sleep 0.1
+
+	ip netns exec $NS_SRC ./udpgso_bench_tx -4 -t -s 13000 -M 100 \
+		-D $BM_NET_V4$DST >/dev/null
+	retc=$?
+	[ ${retc} -ne 0 ] && kill $spid
+	wait $spid
+	rets=$?
+	if [ ${rets} -ne 0 ] || [ ${retc} -ne 0 ]; then
+		echo " fail client exit code $retc, server $rets"
+		return 1
+	fi
+
+	# napi is read first at the start and last at the end, so an skb that
+	# the NAPI polls between the two reads can only lower backlog
+	tx=$((`__tx_skbs` - tx))
+	napi=$((`__napi_skbs` - napi))
+	backlog=$((tx - napi))
+	if [ $napi -gt 0 ] && [ $backlog -le 0 ]; then
+		echo " ok "
+	else
+		echo " fail - $napi skbs through napi, $backlog on the backlog "
+		return 1
+	fi
+)
+
 __change_channels()
 {
 	local cur_cpu
@@ -507,6 +551,16 @@ else
 fi
 cleanup
 
+create_ns
+ip netns exec $NS_SRC sysctl -qw net.ipv6.conf.veth$SRC.disable_ipv6=1
+ip netns exec $NS_DST sysctl -qw net.ipv6.conf.veth$DST.disable_ipv6=1
+ip netns exec $NS_DST ethtool -K veth$DST gro on
+ip netns exec $NS_SRC ping -qc 1 $BM_NET_V4$DST >/dev/null
+chk_tcp_napi "tcp with tso on - skbs through napi" || ret=1
+ip netns exec $NS_DST sh -c "echo 1 > /sys/class/net/veth$DST/threaded"
+chk_tcp_napi "        - skbs through threaded napi" || ret=1
+cleanup
+
 if [ -f "$YNL" ] && [ -x "$(command -v jq)" ]; then
 	create_ns
 	RXQ=1
-- 
2.56.0

