Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634519;
	b=t8rSya0ri4D9ulHPHguLIFlc7M2Yn8uKSrYsW96+MYuTlK1TT6qkFcQ94OaOyG7PK71c
	 xqPzC9sjSCC6wUrUO630CrGJoPuBUuOEogvtSozc8D1LXK9UkC6OjHVFaAN94SDItlpBD
	 HNLG3Y5P+C4DZwStnEIhagm8LjyqwpluFcGRmuHsk4yO07DdrHH+Vv2oOT+FMKUSSL3E8
	 dW7FV99FYWFhMSPWYthMl1j42APQyum0zYNlGe5puIOLe7qWQlxmPH4170mldLAWLT06S
	 R53bVJpcSxlHfACbUQRhWdQZCJSVnBx6A1yiXJeZaP8T9429ckKKE+4gpFsKNuU9kpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634519;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=XvSnENUnxolCTNh2oF+ypk7EM+7dOWGKNZ9cKQkZm9g=;
	b=u85IrCOq+6d0SvFZ9BsQjCTIzJyA7AqtDfsgItL1xochT+RFXZk2NNSyh84Jpo4ovrsa
	 V6rYENg0B6pAlzi8ACe3zq81H7U2vffiCg6lM3EHM9Vj6m8SXbyhX19lwcMAxILs+FG4d
	 l9RTOPFz/uLGd4uhrwZhRUJddWCR4ej3qW4e58Exi9vkVqH0QHFdzpcQEQpyM6Rd9khrU
	 1LAcHT0HPkGpZk8OAmI/b3D50pa+6jX9hAT1TbG1UAp5LENl+/F8h+ZUoV4b8kO5T5r70
	 1RpP3OJ+PLJ26tNWv4419GIwJChffXyKPwz0ij1dZ6seoyZkxiI/COVd0afAC88taTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ud9+gXhu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=btWwX4Fy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D183606A6A9
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 09:08:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D183606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ud9+gXhu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=btWwX4Fy
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k1B22543451
	for <netdev@vger.kernel.org>; Mon, 7 Dec 2026 09:08:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XvSnENUnxolCTNh2oF+ypk7EM+7dOWGKNZ9cKQkZm9g=; b=Ud9+gXhudOBVy20O
	JfEoHKUzqA3TF4yqlqqwqvgaK0mY6eXU3m2czkNFFUTxLlIDoTRm8uzx5Um6lcky
	2aSmhhHU0ggI1DWezuoqqURYctO2KnynEkHOp/4qKAn+XWzyh5XmEsA5yRKxQKr6
	FxKZZMckVX3UKnjLvVGzFVtjKJ57nYFRz7oy+TX4OX3ZZg1UjVT0c9fOjm6n1uyS
	vmHTUQuMetZEYAhIQq6MxUuoocvYNmJenHpl4YEw1ojP/XQEHIEsKoG2bQ3x85DM
	APeJLwIGOVhx58XvG6ck1WiJxbbVqbkE02U9AX4tusWdzWKf7MSVZXtN1YWxHbgq
	29yOSA==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjtps8j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 09:08:38 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2d5cc693fso450168137.3
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 01:08:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796634517; x=1797239317; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XvSnENUnxolCTNh2oF+ypk7EM+7dOWGKNZ9cKQkZm9g=;
        b=btWwX4FyeDS9Nq01wTaZOk3CPHwQv2RIUI5Dy1uEnMVJdfDBefg6C09OWaoREB2V8Q
         VX4ieG0GXozFjZW1a/7/oEv14gfxocuBN/IKGd58hGAunI9nEZdJzfGzdZ2kxhbMSzS/
         XI7ttfftNf7oT//nqLgJxG4eXL+dZLXyWtUK26TN7Xari5njiTvzcjzTkYSX61SOJaUi
         np7Ai3qLFrcnAbp+yf+LCPBc1yrJ63N/T3kxr3oeikRm1oGLxuTVpEjiBaS4/iZDO0jO
         Ni8uSa3Y6NqNRq8beQbhKFwrunnEQizGrWExvfiFcmChuc27rmePqVgkTxjtUfr4AaSJ
         cPfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634517; x=1797239317;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XvSnENUnxolCTNh2oF+ypk7EM+7dOWGKNZ9cKQkZm9g=;
        b=yUIQI0H6vj4Jr/TKTSR8rbCdqbDxDYhBqTCqFheyEeENpooBHzEutnbYMz7Greg9ea
         tv4MDD8xd4+8s6vRkLKbc5DFY7pMmPLFGYnFFtuvNWitGFiVhwaVe8LH5MizfxeTajeo
         FDNWofXkMu+gB3h77awnd4TLJxqeMA9lkg2o0SAlE02aacnnOheaFUF0wwgf77GgX+lf
         un021dk/0wcKW6736BWW/6WcrOE9EUNipQF+cYV4/cNe8MqSAzfv1GQ8i9VUc7jsxhJE
         duTR808MoIgcVAlx5ap0w1y9xgCdFLXEMp5fiP8zDckqGMtLYdOl4lcsLBiRoJU9FsOD
         sX8g==
X-Forwarded-Encrypted: i=1; AL+hErGhEDNiI/61K8TKVeVvpi3BaFImNqhTug3ec5OS+z2QoqYf9KTi2Fb/Duf6sr7H7Ys+mkltdvQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUXwlj4yT7fMVi0EBXEsDbDJPcUHfQp5ytIQLAHBV1Guq87T3k
	60v1Ez5l/Oc9HuNml4F70v4JGoBR8+oY9ff1CGqBTCfFJcYN4nIuoYh9NjiZr9iPN0KWEmzyrUN
	+dHc3k/c89UVqT+BYpEVid8eWig7SfEXylC8H+5O4p6p19kNk7d60HzY0if0=
X-Gm-Gg: AZFdTZc5BQZwWed//zNbFVQEikHqxUL17cufj7rTm46oeUBYpUpkV6HJBjYNVYYsPAm
	LmkGsXJ4/qtJS8kjxveu0dE3hqdWfBB4kyGaQjXfKavXOSTnyq9papTuyySxLAHmaXih+n0tMOt
	tc1Q4YWnR+xHyCr4fE15iiYuS5M/ooMGaJQ/wtPNztIPJONlqZTrRPTLfHNgX1WsbPvqShN6Tt3
	gODLNlaZmIx4CXq+vF9TobFVg2uM8m6rtYYPidrLmHrF2v1SqWjaa72LwjozHvqWrtrB2JHWiip
	JkUEDiwbO0QxIAHSEi2MufFS2K0GocaOjKunRoqdgtkci8OeMoGrTZyvHQXs77OuV6lyu3BpuQN
	gqvdVcC9obEt6vKuUviixDPPBZFIgYko3i6dtz7/0SoLCYFEvSaS/uzF/PUrmMMw=
X-Received: by 2002:a67:e115:0:b0:7cc:776:6c41 with SMTP id ada2fe7eead31-7daec85e887mr6596220137.22.1796634517154;
        Mon, 07 Dec 2026 01:08:37 -0800 (PST)
X-Received: by 2002:a67:e115:0:b0:7cc:776:6c41 with SMTP id ada2fe7eead31-7daec85e887mr6596202137.22.1796634516650;
        Mon, 07 Dec 2026 01:08:36 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8ab8sm22398404f8f.20.2026.12.07.01.08.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:08:35 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 10:08:16 +0100
Subject: [PATCH nf-next v4 7/8] net: netfilter: add SIT tunnel flowtable
 acceleration
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-flowtable-sw-accel-ip6ip-sit-v4-7-7c5cfc0eb94d@oss.qualcomm.com>
References: <20261207-flowtable-sw-accel-ip6ip-sit-v4-0-7c5cfc0eb94d@oss.qualcomm.com>
In-Reply-To: <20261207-flowtable-sw-accel-ip6ip-sit-v4-0-7c5cfc0eb94d@oss.qualcomm.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>,
        Phil Sutter <phil@nwl.cc>, "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
        David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>,
        Shuah Khan <shuah@kernel.org>
Cc: netfilter-devel@vger.kernel.org, coreteam@netfilter.org,
        netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX1/2PVSTmUYWF
 qIr/y/eJMZEViZqF5rivRp5+0pt5h9Disge9YhhL3KLCr0x7WVXUThGK/3WheP2LANkobx+HFLj
 WMDCzVhdxtaPFw7lIxGfJjC6FZW+FbK4BqDEHgI+oeEHcxM4fBvvorrAqKwITNY5hlDL9BvzYtz
 JRmbZax9vylYzQwi65dOfQ8qXHzYhA/g6otleV569Adll4ROtUVQpiXQnZK7x03fS23JYhaIiC8
 qps09lJnVJS7KHXr5UaaMsc2CGVMRlNRvG9MbO1PxgXTjL5w9pE/ZqfT621HsB5rqY68JrM/gOL
 mCZVCEUcGpYflhRyW1NpCUlRwi/Q/CZ4w1Rxa0SSSbX3eVTFYMaysQE1pObZXEE/q7zu0Vzn8ij
 Zwm+V3rF27bMQLMNhPiXkaLWxAsGI3b4toG34LII9Ed0yDtyPp97HIxEjUtysFy0QDAoHUtgK6h
 8KnbYTxWFVyGXXgQBxg==
X-Proofpoint-GUID: oBEpndRmzRXsx_6M0-eZtwYYoroRq1Ah
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX6MxmRi0YUe59
 27e9MGx+9nBDl3+gL44viD2Uy1gAqPiNtZSAtAS/UzrYc/oRO6V/uVGYdeHhN2WNxOylK4MQ0rS
 gXtIGfkxpNd9qTdVwUSRcQxZMjP/4uI=
X-Authority-Analysis: v=2.4 cv=c4U+0h9l c=1 sm=1 tr=0 ts=6b167796 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=zZ2q_vh7tRSsUQjCfn8A:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-ORIG-GUID: oBEpndRmzRXsx_6M0-eZtwYYoroRq1Ah
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0 impostorscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070026

Introduce sw flowtable acceleration for the TX/RX paths of
SIT tunnels, relying on the netfilter flowtable infrastructure.

Only plain SIT tunnels are offloaded: NBMA tunnels (ISATAP, 6to4, 6rd),
FOU/GUE encapsulation, inherited TOS, and packets whose inner protocol
does not match the configured SIT mode are rejected.  Tunnel parameters
are read from the RCU-protected snapshot and the outer route is resolved
in the tunnel netns using its fwmark, mirroring the slow path.

The feature can be tested with a forwarding scenario between two
NICs (eth0 and eth1), where a SIT tunnel is used to reach a remote
site via eth1 as the underlay device:

    ETH0 -- TUN0 <==> ETH1 -- [IP network] -- TUN1 (192.168.2.2)

[IP configuration]

6: eth0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc noqueue state UP group default qlen 1000
    link/ether 00:00:22:33:11:55 brd ff:ff:ff:ff:ff:ff
    inet6 2001:db8:1::2/64 scope global nodad
       valid_lft forever preferred_lft forever
7: eth1: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc noqueue state UP group default qlen 1000
    link/ether 00:11:22:33:11:55 brd ff:ff:ff:ff:ff:ff
    inet 192.168.2.1/24 scope global eth1
       valid_lft forever preferred_lft forever
8: tun0@NONE: <POINTOPOINT,NOARP,UP,LOWER_UP> mtu 1480 qdisc noqueue state UNKNOWN group default qlen 1000
    link/sit 192.168.2.1 peer 192.168.2.2
    inet6 2001:db8:200::1/64 scope global nodad
       valid_lft forever preferred_lft forever

$ ip route show
192.168.2.0/24 dev eth1 proto kernel scope link src 192.168.2.1

$ ip -6 route show
2001:db8:1::/64 dev eth0 proto kernel metric 256 pref medium
2001:db8:200::/64 dev tun0 proto kernel metric 256 pref medium
default via 2001:db8:200::2 dev tun0 metric 1024 pref medium

$ nft list ruleset
table inet filter {
    flowtable ft {
        hook ingress priority filter
        devices = { eth0, eth1 }
    }

    chain forward {
        type filter hook forward priority filter; policy accept;
        meta l4proto { tcp, udp } flow add @ft
    }
}

When reproducing this scenario using veth interfaces, the following
results were observed:

- TCP stream received from SIT tunnel:
  - net-next (baseline):                ~118 Gbps
  - net-next + SIT flowtable support: ~148 Gbps

- TCP stream transmitted to SIT tunnel:
  - net-next (baseline):                ~131 Gbps
  - net-next + SIT flowtable support: ~147 Gbps

Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 net/ipv6/sit.c                   | 72 ++++++++++++++++++++++++++++++++++++++++
 net/netfilter/nf_flow_table_ip.c | 22 ++++++++++--
 2 files changed, 92 insertions(+), 2 deletions(-)

diff --git a/net/ipv6/sit.c b/net/ipv6/sit.c
index a7ec800216ad..9e6ef3b72cfc 100644
--- a/net/ipv6/sit.c
+++ b/net/ipv6/sit.c
@@ -1483,6 +1483,77 @@ ipip6_tunnel_ctl(struct net_device *dev, struct ip_tunnel_parm_kern *p,
 	}
 }
 
+static int ipip6_tunnel_fill_forward_path(struct net_device_path_ctx *ctx,
+					  struct net_device_path *path)
+{
+	struct ip_tunnel *tunnel = netdev_priv(ctx->dev);
+	const struct ip_tunnel_parm_kern *parms;
+	const struct iphdr *tiph;
+	struct flowi4 fl4;
+	struct rtable *rt;
+
+	/* NBMA tunnels (ISATAP, 6to4, 6rd) resolve the outer destination
+	 * per-packet from the inner IPv6 address; not offloadable.
+	 */
+	if (ctx->dev->priv_flags & IFF_ISATAP)
+		return -EOPNOTSUPP;
+
+	parms = rcu_dereference(tunnel->sit_parms);
+	tiph = &parms->iph;
+	if (!tiph->daddr)
+		return -EOPNOTSUPP;
+
+	if (tiph->tos & 0x1)
+		return -EOPNOTSUPP;
+
+	/* FOU/GUE encapsulation is handled in the slow path by
+	 * ip_tunnel_encap(); the fast path only pushes a plain
+	 * IPv4 header and would skip the UDP encapsulation.
+	 */
+	if (READ_ONCE(tunnel->encap.type) != TUNNEL_ENCAP_NONE)
+		return -EOPNOTSUPP;
+
+	switch (ctx->ether_type) {
+	case cpu_to_be16(ETH_P_IP):
+		path->tun.inner_proto = IPPROTO_IPIP;
+		break;
+	case cpu_to_be16(ETH_P_IPV6):
+		path->tun.inner_proto = IPPROTO_IPV6;
+		break;
+	default:
+		return -EOPNOTSUPP;
+	}
+
+	if (parms->iph.protocol &&
+	    parms->iph.protocol != path->tun.inner_proto)
+		return -EOPNOTSUPP;
+
+	flowi4_init_output(&fl4, parms->link, READ_ONCE(tunnel->fwmark),
+			   tiph->tos & INET_DSCP_MASK, RT_SCOPE_UNIVERSE,
+			   path->tun.inner_proto, 0, tiph->daddr,
+			   tiph->saddr, 0, 0,
+			   sock_net_uid(tunnel->net, NULL));
+	rt = ip_route_output_key(tunnel->net, &fl4);
+	if (IS_ERR(rt))
+		return PTR_ERR(rt);
+
+	if (dst_xfrm(&rt->dst)) {
+		ip_rt_put(rt);
+		return -EOPNOTSUPP;
+	}
+
+	path->type = DEV_PATH_TUN;
+	path->tun.src_v4.s_addr = fl4.saddr;
+	path->tun.dst_v4.s_addr = tiph->daddr;
+	path->tun.encap_proto = AF_INET;
+	path->dev = ctx->dev;
+	path->tun.dst = &rt->dst;
+
+	ctx->dev = rt->dst.dev;
+
+	return 0;
+}
+
 static int
 ipip6_tunnel_siocdevprivate(struct net_device *dev, struct ifreq *ifr,
 			    void __user *data, int cmd)
@@ -1533,6 +1604,7 @@ static const struct net_device_ops ipip6_netdev_ops = {
 	.ndo_siocdevprivate = ipip6_tunnel_siocdevprivate,
 	.ndo_get_iflink = ipip6_get_iflink,
 	.ndo_tunnel_ctl = ipip6_tunnel_ctl,
+	.ndo_fill_forward_path = ipip6_tunnel_fill_forward_path,
 };
 
 static void ipip6_dev_free(struct net_device *dev)
diff --git a/net/netfilter/nf_flow_table_ip.c b/net/netfilter/nf_flow_table_ip.c
index 50d8c95063d8..5be7e3726af4 100644
--- a/net/netfilter/nf_flow_table_ip.c
+++ b/net/netfilter/nf_flow_table_ip.c
@@ -158,6 +158,16 @@ struct nf_flowtable_ctx {
 	} tun;
 };
 
+static int nf_flow_tuple_ipv6(struct nf_flowtable_ctx *ctx,
+			      struct sk_buff *skb,
+			      struct flow_offload_tuple *tuple);
+
+static int
+nf_flow_offload_ipv6_forward(struct nf_flowtable_ctx *ctx,
+			     struct nf_flowtable *flow_table,
+			     struct flow_offload_tuple_rhash *tuplehash,
+			     struct sk_buff *skb);
+
 static void nf_flow_tuple_encap(struct nf_flowtable_ctx *ctx,
 				struct sk_buff *skb,
 				struct flow_offload_tuple *tuple)
@@ -466,8 +476,12 @@ nf_flow_offload_lookup(struct nf_flowtable_ctx *ctx,
 {
 	struct flow_offload_tuple tuple = {};
 
-	if (nf_flow_tuple_ip(ctx, skb, &tuple) < 0)
+	if (ctx->tun.inner_proto == IPPROTO_IPV6) {
+		if (nf_flow_tuple_ipv6(ctx, skb, &tuple) < 0)
+			return NULL;
+	} else if (nf_flow_tuple_ip(ctx, skb, &tuple) < 0) {
 		return NULL;
+	}
 
 	return flow_offload_lookup(flow_table, &tuple);
 }
@@ -969,7 +983,11 @@ nf_flow_offload_ip_hook(void *priv, struct sk_buff *skb,
 	if (!tuplehash)
 		return NF_ACCEPT;
 
-	ret = nf_flow_offload_forward(&ctx, flow_table, tuplehash, skb);
+	if (ctx.tun.inner_proto == IPPROTO_IPV6)
+		ret = nf_flow_offload_ipv6_forward(&ctx, flow_table, tuplehash,
+						   skb);
+	else
+		ret = nf_flow_offload_forward(&ctx, flow_table, tuplehash, skb);
 	if (ret < 0)
 		return NF_DROP;
 	else if (ret == 0)

-- 
2.56.1

