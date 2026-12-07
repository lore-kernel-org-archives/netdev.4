Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634512;
	b=lsJmW1KP3BEshv6yd/YJvDo7cOfr4IL6KCEpBPCvGu8NkMUjcv7TrhGpSzZj6FNFDk4w
	 DAQE8X9DYbbtgbpPJ72ln1OXRCs5WsJVpEstLjvPQ09prCRxzomCQ+vCuFTsnIp2f13Cn
	 +cd9vnpB6vq3y96sSMwgsbTQk2gsNK7YSYzud37vam0bmNKMcrMLjP8FD/FdG/OFfqDxl
	 G748ubS+TLU5MgxOYUtMWc2SGEz443Uqu56BamL5/pGqDVMAxxgk6YpAO9E89+5krjymE
	 INaGHZgWOcB3F8muPxKFJjlKOmxn/67PVoAtUDyVfsM5zKR7U7RdSvbca4xBaWXVTmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634512;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FtXBw7AKdyvusxzb5iazJOU9fj568ZzQ1I8/MvtfYK0=;
	b=DBhDlwHN7xtet0E76f23+g/9Mv+dAE+99MQUfbF0cnSqETs4US7YLEEWxQnXo2X6+Dh1
	 uDN+TlHXkDy7JTUjg6Ui9bwfvGh+yTOvC76zVqItvt4nWt9tSrri5IF39MAB/ZWZQFmcc
	 LrbOte6x8DoNQhQCkLfWJnhOAnj5dkGJbssvxIgQAznEhwAUjWCpWeY1ojVpeW2RQmgY1
	 ouKv9mzCInTDSFsAwWD+actJ5PTJ1KV+vB3eh2YqNxfTkET+nhpqE3PbrDBoBv+Y6UYIB
	 D+FNlDLrp37njwTJ9ljcVPZKzHwVype8o37e5JVH8eb69KCNz/OViCUa0erFWX+9mjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bCqpgXh5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="FdPV/3km";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49E82606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 09:08:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49E82606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bCqpgXh5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FdPV/3km
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jv1I1900745
	for <netdev@vger.kernel.org>; Mon, 7 Dec 2026 09:08:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FtXBw7AKdyvusxzb5iazJOU9fj568ZzQ1I8/MvtfYK0=; b=bCqpgXh5S8XeI2vi
	+nMxUCUgTEaOD1C3kE/wsQBvoqZd9RgSOkjaT97v8sqxOWm0ClIQkStxc0fir3bC
	1Kx7SBvnvq2QT0ha840FaOCtY5dO0yZoycbgDxO6wX7QTWtx57VzRUa67xVlZMlU
	3h5UQEyDmecmdFR/Nf+cIHA37AVaN8sOb7iNyGQooFDaLGOb+VC8jXGCrbQmrcOV
	85M1J75z3MwOld0YkkZP/XdDkd6bAEA9kLgq4bzB0dHIQkTVJqyJXopDogTEaoPX
	B8lYclrVnQh6rHuvkqUK4mqUMtBuRwFgbH8X4QF7xZLQKQdHRGD5zl6jrYyJu06l
	2FHllw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdpk0ry4b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 09:08:31 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9496ff065bcso339843085a.3
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 01:08:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796634509; x=1797239309; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FtXBw7AKdyvusxzb5iazJOU9fj568ZzQ1I8/MvtfYK0=;
        b=FdPV/3km//xoazc81D6b+2J0XMHZVVJ5J2BO49rX4c8QbwlABw3aIgXE9dL0IWUJLm
         +9C8R7MwxWRYX3FG8PMbwf0Z3aqrI7IHf6l62Dd6vIxGvY+S5Bnvi74rqVVwtJ66bSWt
         L86RM9vxWVTMTnAHAO0TNmJzs6cp1kLcK1+LEu6is5W/FjIR2RycRIL/Gp0PejaEtaFl
         LewihvCXZUlhNzULcqqP6fuw8qKjKEr+PAlWSRPU31qDx3aKX8IlwSL3I7LegkifCk1c
         xgnBT+Fz98xV8XVHrjjkEQ1cMun+0FLvspS2ZivdbdpEp1kKZY91r7e+5unwv/IzX9Xt
         YVjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634509; x=1797239309;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FtXBw7AKdyvusxzb5iazJOU9fj568ZzQ1I8/MvtfYK0=;
        b=pACaGqjkv4bTJHkxEnxdqigZVQJdEIaOMYo/Q0E1QrKHM2MMNiUgSOnvSI57XN+D2o
         MJUFXGCZlzOvylIJKfxKLxdEv53HSQ/thIIUMKZmLyoAApKGUtDljxnq5XyGhw/YjVKJ
         yfK+40itv9MMV/AtIRQnno5YOa142uyfYzrW4M72oHYql2WSK2LRdiQBcgZDz5elsP2t
         GsroHtt6J0u3rIfwe6Dg+SpdcCnEiwBqh3F/NYFB8/lWDFNssENzEKT/1b7bxRfJ38Zb
         wFOvXmyHcUo4k9/l/qPrVv1GORr0WmF+P3J632yco1ZuL5+UmKSuqdF5cIUhASs4gbOu
         G+Jw==
X-Forwarded-Encrypted: i=1; AL+hErGu/66U0sjxWKrKNPcW6NddOlhuTZFdkOxgmdvXGgd87XmrZWbk95M9zGhHKFyHk8LkbB8NM7o=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ulv4vKQuY0dXsQnLQwZmaQONBi5olU8glM1tcETrQI6p2T3c7
	oVmhmNeZak4miRIcdr9Fp+D6HNiqLfpaWdyF6kbww4FP+FmAeWm8hYXp+AkBqb+ii2kz2dutOGa
	wtODrd7RZUqeqQwT38yBn3McPxWpzM2+aWHQsrH9SV/7b8y3vWop37jKe6iQ=
X-Gm-Gg: AZFdTZeeXMHZkAFRf4wy1lCPe0ucwqMLeFsLmlJOhTeCROyZ9Hi1m4BAPeSyw7trELX
	+JRKtsjFShN/Qn8ixQVnZhNkPyKiEN+bJocC5CNueI5Wc2rzy2piz/b/bTRAT2jxcimcQ/OP+41
	jwugl0Dlgt7o+BE7YYcnyaYckgQ3GqV8JbCSgEYNQZ7CBuqw6sBpmaq/V8CQMXepQPovhSOMNvR
	KiLdLLlz767PggLNAbjZxck8GcbgMBEYcTep+exFwpg78D9UvSmEldFuoegtqZfLWUx5Ir+pVAW
	EWxhGNPGyJVVkZOVhIGrdqTsG8MvWLKpq/ij05h4ULyctWqwZBOzgkJLHehoENBH7hpP59ah1+B
	7E+dWXi2HXFZD2JzuTWR6cBL9LHW0Rzb7OO6ncJKQ6sXtC0t7S/8ukYfN6Eg/8N0=
X-Received: by 2002:a05:620a:3950:b0:949:70ec:7e7b with SMTP id af79cd13be357-94a82cd2aecmr1293845885a.34.1796634509369;
        Mon, 07 Dec 2026 01:08:29 -0800 (PST)
X-Received: by 2002:a05:620a:3950:b0:949:70ec:7e7b with SMTP id af79cd13be357-94a82cd2aecmr1293844485a.34.1796634508919;
        Mon, 07 Dec 2026 01:08:28 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe008d0c8sm401767445e9.6.2026.12.07.01.08.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:08:27 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 10:08:11 +0100
Subject: [PATCH nf-next v4 2/8] net: netfilter: nf_flow_table: refactor MTU
 check for tunnel offload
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
Message-Id: <20261207-flowtable-sw-accel-ip6ip-sit-v4-2-7c5cfc0eb94d@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfXyAQTpzZYobMH
 5FaOd7iaoWuaEnba9bgmjxHvxaQdCeJ4w/uFiqeibQs3SoCv99xporGERXB2TOySDOOJ07X32Kr
 EF9EOga2WORfGlHUYFDLfVxlt2MyRZMRWXWPs3z3W/L92Bd7aZ3FTS5F87TFxLBya03u5gyhnEH
 XNK0V38hWf1KlRykFvCqul3QTrpGuP988ylvSlupMJIy3Vno8Xiox6lk/eHTxusbW0t1trPeCJ8
 nPC31pAemVGKL3a//XYZVAnARJb682jzcxnEO/PjkF1QKtGNCdA7Wh9DuSLR+RMDsXQb/63Mwvi
 XSFDHlANsHahB+DNG+dHkU/Zynpo1/+lh9NiCc/VqiK363/TVrw6yWLCZf75XzQiqT9RgCFtX5Y
 EgDnEDvT8dmdQ7+uk4ANiGVBcbjTiyPBZryGILN/C0t/NOHnPMmW0OHkOPwiH1CPcVT2vwunJRP
 hxCJjsvbMPepEnMoylQ==
X-Proofpoint-ORIG-GUID: Zf8Ff2LReEMYxpuY9vjYqKbM6VtiQYfO
X-Proofpoint-GUID: Zf8Ff2LReEMYxpuY9vjYqKbM6VtiQYfO
X-Authority-Analysis: v=2.4 cv=SvIFe/O0 c=1 sm=1 tr=0 ts=6b16778f cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=9AI-LCzJV_BIknmlFlkA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX0j/KzxjtzJYv
 lMYi2NVMAavMLxyUi6Le3J7efJq3vE2hw/fgxLG2FAMN8QJqLKEv5ytpSHsTfuIhnqd+uV5V29H
 SBguzxWaLIou5LCnBlzJkzxpRQsbUdY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 spamscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070026

Introduce nf_flow_offload_check_mtu() helper and use the encapsulated
protocol (tun.encap_proto) to compute the tunnel overhead instead of
relying on tun_num, so the correct inner header size (IPv4 vs IPv6) is
accounted for. Use it in both the IPv4 and IPv6 forward paths.
This is a preliminary patch to support IPv4 over IPv6 and SIT flowtable
tunnel offload.
Please note IPv4 over IPv6 and SIT tunnel flowtable offloading is not
enabled yet.

Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 net/netfilter/nf_flow_table_ip.c | 41 ++++++++++++++++++++++++++++------------
 1 file changed, 29 insertions(+), 12 deletions(-)

diff --git a/net/netfilter/nf_flow_table_ip.c b/net/netfilter/nf_flow_table_ip.c
index c3415f9da3a4..98c1ec3f8f6d 100644
--- a/net/netfilter/nf_flow_table_ip.c
+++ b/net/netfilter/nf_flow_table_ip.c
@@ -472,6 +472,31 @@ nf_flow_offload_lookup(struct nf_flowtable_ctx *ctx,
 	return flow_offload_lookup(flow_table, &tuple);
 }
 
+static int nf_flow_offload_check_mtu(struct nf_flowtable_ctx *ctx,
+				     struct flow_offload *flow,
+				     enum flow_offload_tuple_dir dir,
+				     struct sk_buff *skb)
+{
+	unsigned int mtu;
+
+	mtu = flow->tuplehash[dir].tuple.mtu + ctx->offset;
+	switch (flow->tuplehash[!dir].tuple.tun.encap_proto) {
+	case AF_INET:
+		mtu -= sizeof(struct iphdr);
+		break;
+	case AF_INET6:
+		mtu -= sizeof(struct ipv6hdr);
+		break;
+	default:
+		break;
+	}
+
+	if (unlikely(nf_flow_exceeds_mtu(skb, mtu)))
+		return -EINVAL;
+
+	return 0;
+}
+
 static int nf_flow_offload_forward(struct nf_flowtable_ctx *ctx,
 				   struct nf_flowtable *flow_table,
 				   struct flow_offload_tuple_rhash *tuplehash,
@@ -479,17 +504,13 @@ static int nf_flow_offload_forward(struct nf_flowtable_ctx *ctx,
 {
 	enum flow_offload_tuple_dir dir;
 	struct flow_offload *flow;
-	unsigned int thoff, mtu;
+	unsigned int thoff;
 	struct iphdr *iph;
 
 	dir = tuplehash->tuple.dir;
 	flow = container_of(tuplehash, struct flow_offload, tuplehash[dir]);
 
-	mtu = flow->tuplehash[dir].tuple.mtu + ctx->offset;
-	if (flow->tuplehash[!dir].tuple.tun_num)
-		mtu -= sizeof(*iph);
-
-	if (unlikely(nf_flow_exceeds_mtu(skb, mtu)))
+	if (nf_flow_offload_check_mtu(ctx, flow, dir, skb))
 		return 0;
 
 	iph = (struct iphdr *)(skb_network_header(skb) + ctx->offset);
@@ -1108,17 +1129,13 @@ static int nf_flow_offload_ipv6_forward(struct nf_flowtable_ctx *ctx,
 {
 	enum flow_offload_tuple_dir dir;
 	struct flow_offload *flow;
-	unsigned int thoff, mtu;
 	struct ipv6hdr *ip6h;
+	unsigned int thoff;
 
 	dir = tuplehash->tuple.dir;
 	flow = container_of(tuplehash, struct flow_offload, tuplehash[dir]);
 
-	mtu = flow->tuplehash[dir].tuple.mtu + ctx->offset;
-	if (flow->tuplehash[!dir].tuple.tun_num)
-		mtu -= sizeof(*ip6h);
-
-	if (unlikely(nf_flow_exceeds_mtu(skb, mtu)))
+	if (nf_flow_offload_check_mtu(ctx, flow, dir, skb))
 		return 0;
 
 	ip6h = (struct ipv6hdr *)(skb_network_header(skb) + ctx->offset);

-- 
2.56.1

