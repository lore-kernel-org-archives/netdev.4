Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798497742;
	b=e1DfvSWa1+pN6I5io2lqPBBsIwX2vaVO4gRAmXZYgvozL2TWp9T+ccfpBL//LNclgCwf
	 sQ6VCJBaZcCms/k2cs0lBYOwDdXNBQaORN0qnDq8rHAL5Xv6XcA8+LlbNofmXXZDQtWP6
	 qJts0APkDFGdsas5q20tGDLfLmPdpEtKIRRYWZ2TvHoZ94ldm5HqO59C6piDAB7QKZ91M
	 t3egq7DM/Q8s4d+biNzbl7SyLNMoCh2S1Xinu8nTC/PefHMgLpe8oxm+APyPfvrSRlfCz
	 CTbqN+sCKpeD8UL/aODuO2ODlzEtRA2BbvLlum+ke8tfpVaEOHgaAlkWCncV3pew8Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798497742;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Authenticated-Id;
	bh=SrdtbmAdXMi4wgaxppzIVVlGSr3MRdQI7Yh5votVSeo=;
	b=rGXEYIyGZUrApQ1yy8lhaHx/6x2QVpBgBgunCCbRagZvEuB4cP6DnK+35UPIknDR4kHY
	 kBl+C5xdqvFHWfctpnHiAxh8cGKYn97EybHXB3fG8aoKuS9KszF/nxwycEhkQ8i9OTJfT
	 lahb09ebshiHuwr4Y7OXbhnegmoEYsTt3L3MNV0tqXT9efY6804FxKxDlQY2E4hf4urO2
	 bfWTNtm/SUZxSgjrtUTCcommezwYWv3StHHhunvV3XxuA3ZAKFxm/iQHtUDzQlt4u8gvT
	 HVGjj/V4sauMZmws7CuOZPomdAC8VaCXif1MiMFBM7q8dWvb6fAQW3k9QOoS1uHOzvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=devling.xyz;
	spf=pass smtp.mailfrom=devling.xyz;
	dkim=pass header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=b3gxVvL7;
	arc=none smtp.remote-ip=136.175.108.193
Received: from mail-108-mta193.mxroute.com (mail-108-mta193.mxroute.com [136.175.108.193])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02D78606A335
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 22:42:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02D78606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=devling.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=devling.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=b3gxVvL7
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta193.mxroute.com (ZoneMTA) with ESMTPSA id 1a2bed18e6b000b42b.01e
 for <netdev@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 28 Dec 2026 22:42:14 +0000
X-Zone-Loop: d6a135ae41eac117b2942df0423917897ad09babd650
Received: by filter007.mxroute.com (Postfix) id 4jyrts484fzWZpJ;
	Mon, 28 Dec 2026 22:42:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=devling.xyz
	; s=x; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Date:
	Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=SrdtbmAdXMi4wgaxppzIVVlGSr3MRdQI7Yh5votVSeo=; b=b3gxVv
	L738jjGRzNGLVEDfndOphHTpI1fSG1eMvyIovohA79nl+e+MoVK53rc3kMkbtbgT2nHdl+HzeecmN
	sHBMOPYTWnEv72HoFkEWr1nBi8I+7WkajMsdXEllKgADU3OObZlQhQCjmdFkBIAwpoQ0MVbOx0UOZ
	vOHLqg2NeZtDgPJhGZh9xL9XikvLb5j908xEHrjTNX6gD+BVmRcviRJIJFZ4atoaHs8i6kmmhkeQM
	w/kGb5TJifGsOF7zMn/O+BCbcziwK56t5H79YfiE52WXbjJ7pbp+eB7n3VdQCw2k85g+ydHy4Iz+w
	aN7HcIy7eSBewFIdaaU01wauqvOw==;
Received: from submission.mxroute.com
	by sunfire.mxrouting.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <valentin@devling.xyz>)
	id 1xiJPt-00000005vJJ-3ijj;
	Mon, 28 Dec 2026 23:42:09 +0100
From: Valentin D'Emmanuele <valentin@devling.xyz>
To: netdev@vger.kernel.org
Cc: bpf@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Toshiaki Makita <makita.toshiaki@lab.ntt.co.jp>,
	Toshiaki Makita <toshiaki.makita1@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Tianyi Gao <tianyi@cloudflare.com>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Valentin D'Emmanuele <valentin@devling.xyz>
Subject: [PATCH net 4/4] selftests/bpf: connect with TCP through veth's XDP redirect
Date: Mon, 28 Dec 2026 23:41:07 +0100
Message-ID: <20261228224107.3297441-5-valentin@devling.xyz>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228224107.3297441-1-valentin@devling.xyz>
References: <20261228224107.3297441-1-valentin@devling.xyz>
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
X-Authenticated-Id: valentin@devling.xyz

The redirect test only sends a ping, which does not use the checksum
offload. In native mode, TCP does not connect without the veth fix.

This patch was written and tested with the help of an AI coding
assistant; I reviewed it.

Signed-off-by: Valentin D'Emmanuele <valentin@devling.xyz>
---
 .../selftests/bpf/prog_tests/test_xdp_veth.c  | 29 ++++++++++++++++++-
 1 file changed, 28 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/test_xdp_veth.c b/tools/testing/selftests/bpf/prog_tests/test_xdp_veth.c
index 1675b32753..1429bf6746 100644
--- a/tools/testing/selftests/bpf/prog_tests/test_xdp_veth.c
+++ b/tools/testing/selftests/bpf/prog_tests/test_xdp_veth.c
@@ -16,7 +16,7 @@
  *  ---------------------------------------------
  *
  * Test cases:
- *  - [test_xdp_veth_redirect] : ping veth33 from veth11
+ *  - [test_xdp_veth_redirect] : ping veth33 from veth11, then connect with TCP
  *
  *    veth11             veth22              veth33
  *  (XDP_PASS)          (XDP_TX)           (XDP_PASS)
@@ -225,6 +225,29 @@ static void cleanup_network(struct net_configuration *net_config)
 		SYS_NOFAIL("ip netns del %s", net_config->veth_cfg[i].namespace);
 }
 
+static void connect_tcp(const char *src_ns, const char *dst_ns)
+{
+	struct nstoken *nstoken;
+	int srv, cli;
+
+	nstoken = open_netns(dst_ns);
+	if (!ASSERT_OK_PTR(nstoken, "open dst netns"))
+		return;
+	srv = start_server(AF_INET, SOCK_STREAM, IP_DST, 0, 0);
+	close_netns(nstoken);
+	if (!ASSERT_OK_FD(srv, "start_server"))
+		return;
+
+	nstoken = open_netns(src_ns);
+	if (ASSERT_OK_PTR(nstoken, "open src netns")) {
+		cli = connect_to_fd(srv, 0);
+		close_netns(nstoken);
+		if (ASSERT_OK_FD(cli, "connect_to_fd"))
+			close(cli);
+	}
+	close(srv);
+}
+
 #define VETH_REDIRECT_SKEL_NB	3
 static void xdp_veth_redirect(u32 flags)
 {
@@ -307,6 +330,10 @@ static void xdp_veth_redirect(u32 flags)
 	ASSERT_OK(SYS_NOFAIL("ip netns exec %s ping -c 1 -W 1 %s > /dev/null",
 			     net_config.veth_cfg[0].namespace, IP_DST), "ping");
 
+	/* Unlike ping, TCP leaves its checksum to the device */
+	connect_tcp(net_config.veth_cfg[0].namespace,
+		    net_config.veth_cfg[2].namespace);
+
 destroy_xdp_redirect_map:
 	close_netns(nstoken);
 	xdp_redirect_map__destroy(xdp_redirect_map);
-- 
2.53.0

