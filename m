Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634514;
	b=TRlDrYBgn3+SieduF6Guk2I6p8aX4Q50mu6CSCx3dKEYfigBdzyCuM5khkBdv/DljqMu
	 +BZMABk6qTFX3c/0G95iwTDdyyB2JJ8ec/8l2QCstUcQnY5HxbyOjhnfbmC24BwUo055M
	 1Zau2nYf5+ggeSJMahOMOox+AVsKY3dQUolMHTsODafXnraV8B8sXie9wbhg6A9n8eZTB
	 Da24BjW562malyfR8aiNqadNwyCjlihsItiDIxLdPgr27gTzoT9CZpwyocM51pKem1rMM
	 XXFK3Tysb38yIYs34XUTMzQ6ZssQGLzZaWG9zDwBBf0AeW2xZJRO23nbdlru02vUESg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634514;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cNQXPEt4hS8eAXQYriHTsFiS3z2de8MrHs7eQjrI3fY=;
	b=Xo6QiG/jJ/Xz00XlgOUgUBAg8xNqlRBodjVIwCYrvcXe59HBpNJxdABhZ7ee/mK0XMuX
	 tozrxzhIOiPaAi/d/oaH+7hJQecn4rd7yIx9oNWnO71A6HW1Qe2bSiE12Du9pMlpvUZoR
	 CjpVrDti5utHuG/IymnpNauNWRuKL8k6tkFUzJHEcYtQO/ZZjgSalIEuRYWdDSucbUn5y
	 TCFgzSpQBqld/eQvfZ8VhBk3MkklvWGKNz5gXF0LULtUzXEgKf+DXSPh0IN6en+KNEBWX
	 nzCzCU3P7s71l++V0XalnjuYTy/EFumM2wU7YAPtJ4OI/ehYUjYwiBAjtV88HBSfN0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FRjka9xy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h3WDKvAM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AF3F606A33D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 09:08:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AF3F606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FRjka9xy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h3WDKvAM
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jvoN1026184
	for <netdev@vger.kernel.org>; Mon, 7 Dec 2026 09:08:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cNQXPEt4hS8eAXQYriHTsFiS3z2de8MrHs7eQjrI3fY=; b=FRjka9xynL+3+Lou
	N9kMIYeeAvwwlgY701Lp9f5XeWLvkJsLbZvETqb0ZlFm4N2yBe5kfrzaAh6mcCyX
	yM+5874nKO3E6ynPeB9SREio+UvZMijMKCa8gQsfBkWwV3VYDnTJLrAuaqJOr3Tb
	Vw7aq3aC9SfKf+QaUgmujfSJ4GpXi4CwyTfhA4j+Mc3ZSbSl1aMGqYNjSxcFZcYa
	HIW15OSBxCs0dmDvQPIPwgcbiaSrCrCB7zWPO/4xXXxWW219LcBt1AZCnDWns3yX
	iiPuxlYfXccAtI4tif5ZAxewchzk7tu1f92HL394MLbI8VtbRonC/3nDise2lfrp
	OiExfA==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbshpkcr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 09:08:33 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-98a9c848bf0so437262241.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 01:08:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796634513; x=1797239313; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cNQXPEt4hS8eAXQYriHTsFiS3z2de8MrHs7eQjrI3fY=;
        b=h3WDKvAMIJHjC7LUHEMyjUIeqQfa+V88LRopsPY13L64eDHEBJYSi0StbloZktznIQ
         AilyEVFQSmFnxZRbztGakpzPbm0PUPJUi1k617iNOuwNoKzsiD8XG1WOB50aQwgqWtqf
         us/8YbDfaQHlizgOpXtpXF8E6g7oH4MJee6nUmTNTDqWDNSMGnrFCMMj2iTEfXdc3klx
         hpMduTVqnI5g9RPuYbCA6amO1j9QNAP+/7Y5HFJhx9hduJqz4trKQIe76p442VGrlZTK
         s+q/LoUP9MyO7JuZMCmoY4XY2v21R3U80Nvimv05tPPR4/pXFOxbeCpB7Jg4UP+M53Fg
         kMmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634513; x=1797239313;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cNQXPEt4hS8eAXQYriHTsFiS3z2de8MrHs7eQjrI3fY=;
        b=AYVW552lozjWmAm90ZO6Ea14DQKXCtGMtE8snGcWOzETxIbIQqBuUBzNao6d6KD1gW
         I0Mt6E/XhcAlV/KOKr4fLlHUc7RIowyMIXruvWY5xLhPA8n5z/CYAT/qsZiLXNj1jY+v
         NmEUhIjAf2YiM1L5JAQ1LLV06e2lGtKDFxa15kGODesoB31/9Bdg3VgLh91t7SSZfQO9
         NBfkCL7AWo+qMC+hFvEJlseHVVO7Of+FLMWKFCZHUofBUbzCDrlIeUyK0AVF0lJDhMa/
         MIbzFYUHOOjTAX0pQQjrFqDwvtcsSxHN7aNVpZP/I9GImDl/iP5zacvoEWjo7uq3k0H+
         VPDA==
X-Forwarded-Encrypted: i=1; AL+hErFPHO/bKlv9stlbeBZGZDJ+qtC/OTCoGctcv6SWQAhEf1Dvtk+amKNL4+AKZU4zl23uQclmP1I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuKeTdIDmqVX3UWzydCxccspSdesBZQ1w6OIOA2fCrweoitmez
	8u8bPjvhhBCJnDKgzCLaLv8Pe3Z6Un0Y9P+G0EYyaCdZQSj/y58wp23jWe4s9D/wv6+Ct9wk45G
	d8nYaUl3hlbOihotUsuXYKxlNdpFh7Kr2t2NGBE30TOcNx+inFviALox8eZE=
X-Gm-Gg: AZFdTZeyb87AiNB0gUjLLq0Q8tYcqGiuiTIHIlc3OIQUftCjuGZqB07Mh/9r7S7dnbF
	Y3eewzIJW30O7hXIwmBhm1vkziKaGN9e8YV/Ljxk0yeh072cXLV/OM+wcpYpPeRMNKXHumxNgGM
	I62KLI0s4+dD4Ok7PPeISt4E6ZBX/jPdaxSKCmSUsIh9AxEjIDOK0xSpcuc/NwRJN4UqYT4BuGl
	bzLz8qjO0sJg1AyohdbvkzMrwfuzxdf9yp7OBGoCs8noCDl+5/umQ361rTlcnn0poPxGxAEQodK
	+lkgzKdi94Fc0RJRT390R4oA4vwNu1fkR5O2XPSmxHYPBr1/sFeZ7KWDftegpOvn3ua4Punsn7X
	F/VmDPfP5drV5gULmvg5hysIzfJVoaXIQ4oiXr0JC8JrwPocpwzBBCLC4HLBVtpw=
X-Received: by 2002:a05:6102:6110:20b0:7db:177e:826a with SMTP id ada2fe7eead31-7db177e9995mr1809779137.15.1796634512632;
        Mon, 07 Dec 2026 01:08:32 -0800 (PST)
X-Received: by 2002:a05:6102:6110:20b0:7db:177e:826a with SMTP id ada2fe7eead31-7db177e9995mr1809762137.15.1796634512013;
        Mon, 07 Dec 2026 01:08:32 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8e0bsm23892745f8f.38.2026.12.07.01.08.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:08:31 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 10:08:13 +0100
Subject: [PATCH nf-next v4 4/8] net: netfilter: nf_flow_table: use tunnel
 encap proto for route lookup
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
Message-Id: <20261207-flowtable-sw-accel-ip6ip-sit-v4-4-7c5cfc0eb94d@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfXy2v1/McB3/nA
 D1SR++/ZLWdmERjIxrSyjTP7GHK2mGSZSUZFQsTv7L5S4vwFCculQ0oQqMy49Xa1GTaT06IPnf1
 KJQoFYYueZ15E39sWHSrXHEkHi/Kc2c=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX+3wcz86ojP6X
 98r2pAbno/LQSUdyCgoNDN18YWxX90xXAiKim1uP4wOLwUsEiI5CNa/izpmCLiXelDMV095sIne
 vg5hoEIQ1KC5eYiEsaWTfhqy/fimq4MDM/ACbc0yCbrtbxv+lXblyl+CPR8efy4XEvipZb+EwvD
 Zz3IlkfMJ4ju7orZgtGu4FDRCRc3KUPA8LiYhD89NOUu9Jk2t3a/jDxoTet57VRCE0wCPL4ZVFR
 ltDeNvv9BIDekCxz4Td10wKaxzU8fiCIE4GZR82nnPTy/iIptcFZhjVRN4FBJG39R3+oQgUxjp1
 I21FOF6nYhOR/t+qlFRaWHcsmZ7vTCtcZOWb5MwNCWVNuuJEhBmD6wsu9jeH/AoL8jwgmxyCJg4
 BcEn41ChHVBuEcRYKGKrpRZ/yu5CYOsAFnlxrUfjV+wEM0RXIrHNaowvshcGsUBXdO4D+70U9TE
 IDcBkxXFtADgFRqDO8w==
X-Authority-Analysis: v=2.4 cv=ONiyTiaB c=1 sm=1 tr=0 ts=6b167791 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=BwFUO5JFP4DfzLIXruUA:9 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-ORIG-GUID: WjP2c_HjjHkfNCBqSbwRf1NBm1vd9NYE
X-Proofpoint-GUID: WjP2c_HjjHkfNCBqSbwRf1NBm1vd9NYE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 impostorscore=0 adultscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070026

For IP tunnels, resolve the MTU and the dst cookie against the tunnel's
inner IP protocol (tun.encap_proto) instead of the flow's l3proto, so
the correct header size and route cookie are used when the flow is
carried over a tunnel.
This is a preliminary patch to support IPv4 over IPv6 and SIT tunnel
flowtable offload.

Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 net/netfilter/nf_flow_table_core.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/net/netfilter/nf_flow_table_core.c b/net/netfilter/nf_flow_table_core.c
index d5652e45ee04..5a78c0c0a48a 100644
--- a/net/netfilter/nf_flow_table_core.c
+++ b/net/netfilter/nf_flow_table_core.c
@@ -76,9 +76,10 @@ struct flow_offload *flow_offload_alloc(struct nf_conn *ct)
 }
 EXPORT_SYMBOL_GPL(flow_offload_alloc);
 
-static u32 flow_offload_dst_cookie(struct flow_offload_tuple *flow_tuple)
+static u32 flow_offload_dst_cookie(struct flow_offload_tuple *flow_tuple,
+				   u8 l3_proto)
 {
-	if (flow_tuple->l3proto == NFPROTO_IPV6)
+	if (l3_proto == NFPROTO_IPV6)
 		return rt6_get_cookie(dst_rt6_info(flow_tuple->dst_cache));
 
 	return 0;
@@ -100,9 +101,15 @@ static int flow_offload_fill_route(struct flow_offload *flow,
 {
 	struct flow_offload_tuple *flow_tuple = &flow->tuplehash[dir].tuple;
 	struct dst_entry *dst = nft_route_dst_fetch(route, dir);
+	u8 l3_proto = flow_tuple->l3proto;
 	int i, j = 0;
 
-	switch (flow_tuple->l3proto) {
+	if (route->tuple[!dir].in.tun.encap_proto) {
+		/* For IP tunnels we need to consider tunnel IP protocol. */
+		l3_proto = route->tuple[!dir].in.tun.encap_proto;
+	}
+
+	switch (l3_proto) {
 	case NFPROTO_IPV4:
 		flow_tuple->mtu = ip_dst_mtu_maybe_forward(dst, true);
 		break;
@@ -130,7 +137,7 @@ static int flow_offload_fill_route(struct flow_offload *flow,
 		if (route->tuple[!dir].in.num_tuns) {
 			flow_tuple->dst_cache = dst;
 			flow_tuple->dst_cookie =
-				flow_offload_dst_cookie(flow_tuple);
+				flow_offload_dst_cookie(flow_tuple, l3_proto);
 		} else {
 			dst_release(dst);
 		}
@@ -144,7 +151,8 @@ static int flow_offload_fill_route(struct flow_offload *flow,
 	case FLOW_OFFLOAD_XMIT_NEIGH:
 		flow_tuple->ifidx = route->tuple[dir].out.ifindex;
 		flow_tuple->dst_cache = dst;
-		flow_tuple->dst_cookie = flow_offload_dst_cookie(flow_tuple);
+		flow_tuple->dst_cookie = flow_offload_dst_cookie(flow_tuple,
+								 l3_proto);
 		break;
 	default:
 		WARN_ON_ONCE(1);

-- 
2.56.1

