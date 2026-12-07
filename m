Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634509;
	b=WXuLJEf94IlXV38556bmTBtY6F3K7oPRxKp9qF6kDGMQCvmjagYwrMT4XcjxNZStQe2d
	 77n2dmp7RnMZpOZfapDYp5dEkhtwGV2jgq/6l22Uxty/zEM0SXOTxvCE4fL5Inci5phqD
	 xFElzFp3dcArQ58t5l0+e+8kptY5jrkc/BhowcMMiuGJktZaUGVFliswdyI3iww94Ag7R
	 t8/x872GSfKoLMvRrGCW/iIMsAhKX4ejcus8tGBGaeh24q4JXn+aEXRdh1oWvmu6PHOLJ
	 FPEFAHiY/THfkImnTodH7vf5/4MKcGdMS7/MjJJa7XPoJq92PjZLGN4W8HzAHNPzKHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634509;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lSO6nny0CdRBninp/z+LaklN65a98efCCXYMtXoGRgY=;
	b=C2IXYXm4QZ/fIvWZLVy9zV1AHvHWL5WfRUllWLsjEwmJvsoqeraHJ+RomD/D2s00d2T0
	 WcWQSzHqZfYhtnkTTiXTHoiQIPLbfVeJd6N038T0wj+luY8ekbgaMdKxiv9KDdOiqjSBj
	 u5QrQcT9kXahSbKfC0JZkZt8kp6FdUY9UXskxJS96V8sCxXpI5KvoalB9MTUUHs8pVEFT
	 aixCvcLtR0wsJYQEj+EQ1uWE762LL31L7GBK+BgREhqWRJ5y1kJi8UfzqwzFXX2Qop+uN
	 fzFJ+Zj3LeF5/FPrKb/WYzQxOA3uRQrF1aV6ua6YkD4RdhhWgdXSwGZzlSadc3BIi+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YM5WkU48;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cbaVRXE7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26D10606A330
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 09:08:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26D10606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YM5WkU48;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cbaVRXE7
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k0b0904282
	for <netdev@vger.kernel.org>; Mon, 7 Dec 2026 09:08:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lSO6nny0CdRBninp/z+LaklN65a98efCCXYMtXoGRgY=; b=YM5WkU48sTzYjA4Z
	faylI0JKWRIlPU2weqDNj1yqnkKFV2vd5MMaZXjLWS50LzSQORKzaclo6Vk+p96L
	0sU+1On0a6eHoxjEFA7APj8mzHXw+G0xYHWNwsIO10oT/aknP9Oh3Gxlsf/LC5Ed
	8Of4mTvuiYr24mbwckgFnl80VKPQrILyHqAfT1boM0e9IjYzVAskszlhrmDj4UK0
	4leVM9qgqyPeXWi/UTh8wDaVpZ+qJsAMGgzUdvbvf4ptbP8C983A1Oy6oeK2VSMA
	UyZ9RUycp6W0LwP4KhMcPVBsU2GqXvoW+H8QqMlp5QPvGeBlZI4xACtBNjxUvzKk
	lHLNKg==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvxqnc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 09:08:28 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-990835cec5aso2192783241.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 01:08:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796634507; x=1797239307; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lSO6nny0CdRBninp/z+LaklN65a98efCCXYMtXoGRgY=;
        b=cbaVRXE774CjwFk7RvLuUPu5XvaOk8PePr2RcVE9wyGHq2NqVJdQLMHbZh9q4TAC0/
         1c5n5l5VLMWZNc5DAft8vwmx7QxRLHbLgtt/ZKZ6gh31eyMUnOh1daOtnPP64N42rHBS
         7cEUkMqPYtZIJvkbxHuZBuejwWxa2reZoNe3TCqLslXbi+xwATYT054yLo2jq752zlis
         z4oaPi1DiiXoOTaQmpQ0nBaIhAEgQs9OkY1n1IB++cd5ZbXRLWyXfFZxEpVrBiTFrxej
         yE+ENialJU6DEUaQAvsKkDz+9/ut1n3ZlK/jZa0QT8+tSQLFWBPhYKec0K+UuIUvjXwn
         y8SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634507; x=1797239307;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lSO6nny0CdRBninp/z+LaklN65a98efCCXYMtXoGRgY=;
        b=VXH49EBgLX8ING19XWqxAGpDYlRqzD1rRkszF2BXL3MTH6xf9ujxzLDsaCGnMkZ446
         EEAPnJIdKotGh60qzyG7knzeAqm3KuCj0t5rRumaImnlHb7d+Tu2VKBpx2v9UEGbTD/U
         7iafdqA5aRVTO0H6bsvBZsZUOEhOhA8jCUq882Ct76LL5x88zFZjiVe/+BqZRTLXoKfd
         jgD8WJ8r+HmI6bO0AfOzo0S46F2C6l2vJUcWTiDHO6ZImXRJV+bXy3Q5VJNqdxnTrak1
         w7zMVbf0UVXIq6l9bkFxkhLq4fbl0CsOAgiRc9gNfSFQGixwI8KLbrqPEumZPmi9FAMP
         cUVg==
X-Forwarded-Encrypted: i=1; AL+hErFwna84ukJ52neUO39yj/IZl4IjdkIEB9rsE3lhNzeTxuQ6DP914DVR4KuefR+VsfXDMSHLVwc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfgNAGAZt96NDpkq0cLcWMyJhW/X9e3yixoeyfH8L3cItDWrWY
	LF8y/dgFsjHYPqtC3NwCSSNctbjV5vsN+eW6aWDRJ9MPjP7lRRfRx/U/Mipod3bGOOFM5qtb8Me
	oT+YrGFPbqLKJ1zBbaJSeJyLO1zBnxJ6AvqD3msN+aVJMm6oxLss2ZWIH43s=
X-Gm-Gg: AZFdTZczN6rsyHKEPVzi7spK8HICoyQQLxvE2hxuPadtKrGWpfY0iRius1tjyUBXvio
	THOmiQVZNpHZ3wJ67GDZizSazOnoVZ3mODHsbBjOb0DXkVCKW4gDqiU6w0F2V5YfTirPKq0u8ze
	5PVGpqAICV6JS0dXmGeOtpuS2FjzCo8ph6nZazOGm6Sdg/meFTFtdvhoiD9hcId62v32zyWZRW+
	4kjproaBO3ODtyULOZCwT711Hm4PEK8P1KXI6fBv1xoVk5hPzxMwtYH0bVTp2p8+bYiPJHCnwyb
	R6ZZI6qbapyyYHI0fz052rH8JPG0cek7K0jP53GLuzYReyEB246eaLyUu6LwZqVLowjdcMdKMUj
	jOnqnF2AM69xZvyon58yk2CK/fuD//Ik8qMaQBQ+rJfwhG1K4SoFGQrk8OTe7vQ4=
X-Received: by 2002:a05:6102:8695:10b0:7da:daa1:4725 with SMTP id ada2fe7eead31-7dadaa14d25mr5591047137.6.1796634507483;
        Mon, 07 Dec 2026 01:08:27 -0800 (PST)
X-Received: by 2002:a05:6102:8695:10b0:7da:daa1:4725 with SMTP id ada2fe7eead31-7dadaa14d25mr5591025137.6.1796634506968;
        Mon, 07 Dec 2026 01:08:26 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174fe6fc7sm24927377f8f.57.2026.12.07.01.08.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:08:26 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 10:08:10 +0100
Subject: [PATCH nf-next v4 1/8] net: netfilter: nf_flow_table: recognize
 IPv4/IPv6 in tunnel proto matching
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
Message-Id: <20261207-flowtable-sw-accel-ip6ip-sit-v4-1-7c5cfc0eb94d@oss.qualcomm.com>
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
X-Proofpoint-GUID: 6iCczWQDpwg5CsrQdJxj1ztbwKcFwMxw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX0xoV+Kx2PYHU
 5jOsqIIn94RIHb5jgN8X5ZLtDidHmXSSgziNoRG5AKJpPegbzGFtXcgkGRjAFfvbsKc84O9lxn0
 F5e6QrZ4VkN5VbAKitVt6oBCHtwWipCJJjbgHf69/ov4jE0n2uqgfes5jHwuGxc1bz7msaLtynD
 nkkYtYIv461rHGcKR5Cfq7CjCZCZZut6vyewNl7M2HXV/V7vcdG+rJ4HwIOprllHfiWawh70FR4
 ghc4pMrIzhJrW7HeOAPorXqCA0YWcH5P3TF93H8tZmz49Eg1SvGJIAdnEau2YDWwE8pzh0rwOPf
 7GdLkxV3KAmGfJvzFsR3n2CVxqE880e6s9gixbehPrab8wBphCcudLFnvH7Oygm6dxEgzHV7J/F
 l+jaQkItSCAA+soph/yL1hxn+DopSRiWytcfRRkTDNLmCXL+e07ta/1xNZT+U7O50LcEnpQJ/ht
 +NVTFhp3zc01cj1zV5Q==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b16778c cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=m99eJ5p7w77CmUfuVTAA:9 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-ORIG-GUID: 6iCczWQDpwg5CsrQdJxj1ztbwKcFwMxw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfXxLYn5tpaR+Ng
 50KP2oyLrU3ZxNqhtP3zV1id0SA0iQ1p9UxKipB+X8eUaHbqGDsmZ3OqjqJgpyKZx719ElBvlLl
 XZlkKjFPKlEZtr+9zOms48/PT2cAazE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070026

Allow the flowtable to parse IPv4-in-IPv6 and IPv6-in-IPv4 tunnels by
accepting both IPPROTO_IPIP and IPPROTO_IPV6 as the inner protocol when
walking the outer header in nf_flow_ip4_tunnel_proto() and
nf_flow_ip6_tunnel_proto(). This is a preliminary patch to support IPv4
over IPv6 and SIT tunnel flowtable offload.
Please note IPv4 over IPv6 and SIT tunnel flowtable offloading is not
enabled yet.

Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 net/netfilter/nf_flow_table_ip.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/netfilter/nf_flow_table_ip.c b/net/netfilter/nf_flow_table_ip.c
index 78bba416dd5b..c3415f9da3a4 100644
--- a/net/netfilter/nf_flow_table_ip.c
+++ b/net/netfilter/nf_flow_table_ip.c
@@ -328,7 +328,7 @@ static bool nf_flow_ip4_tunnel_proto(struct nf_flowtable_ctx *ctx,
 	if (iph->ttl <= 1)
 		return false;
 
-	if (iph->protocol == IPPROTO_IPIP) {
+	if (iph->protocol == IPPROTO_IPIP || iph->protocol == IPPROTO_IPV6) {
 		ctx->tun.inner_proto = iph->protocol;
 		ctx->tun.hdr_size = size;
 		ctx->offset += ctx->tun.hdr_size;
@@ -353,7 +353,7 @@ static bool nf_flow_ip6_tunnel_proto(struct nf_flowtable_ctx *ctx,
 	if (ipv6_ext_hdr(ip6h->nexthdr))
 		return false;
 
-	if (ip6h->nexthdr == IPPROTO_IPV6) {
+	if (ip6h->nexthdr == IPPROTO_IPIP || ip6h->nexthdr == IPPROTO_IPV6) {
 		ctx->tun.inner_proto = ip6h->nexthdr;
 		ctx->tun.hdr_size = sizeof(*ip6h);
 		ctx->offset += ctx->tun.hdr_size;

-- 
2.56.1

