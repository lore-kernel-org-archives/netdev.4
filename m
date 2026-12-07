Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634508;
	b=iF830sW6SPVjKjC2p2dWa2zNawM77rEii95d1X3eoiULtKFEI6eXBGSAM/GLPH0Wwc9O
	 vvSFnNnNvkfW/4nMP+PwDW33j8DTSRo6pSH5f/Drz9smuOLRyzFsCx1bISEcHo8rTKThD
	 kdWs1FsCltTffx+DxNdni08gbmO4jSVnOmdIHv9K3MrpSc/Gfr4rzjDew4OImkW+rFI1F
	 4YwcTgYYjO0DmLd4eW1oMZTU/gj7okhxk3cAbAOkLC3I4tMC+y4BzAPK/FnYiyV+Ohd7K
	 /tUIar347l5pojDFXJWY4H+exyM5tf5uC9RVJJaKj2a65H926cz1wAFHpMWxdR/+XSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634508;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=W0O6pXpZs470HeRAxuZFz3YeZR6fuHkCsaBynlFCaE8=;
	b=QE/w79OXdTWOP+icVAl8pyEYvuLzP9Jq/hnxGdRmFzRgRkd1ChxtzA5LTZhHxkt9lUpE
	 wp9lhNPOGs48c6ppq19O1l1TeEmunbXn2LZpFRGmkJMAiNUNy5aAoUn0z1hT/TiTMP8uH
	 nWh87jre36ttAACEpmVjDaWzKGsyyPMJHQfhLMZjG2ylW/VOzES8SVEdUFnR6qR8Qh5C1
	 09TX0Pw0oOq9SIgzyUL8AEWb3Q4Yu4538zwx3iGeauhNIjJzoOr1FHWBX9ZTIDsUt0LFC
	 i3eZOQzHFKdLxYv30pWDRGmlryf/EPBA73lJUrNkeNR1ZoSwc289+4H4GPoH+h2ysBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wu1qBky6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bPlMiTRG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F00DB606A31F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 09:08:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F00DB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wu1qBky6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bPlMiTRG
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76kBx23656079
	for <netdev@vger.kernel.org>; Mon, 7 Dec 2026 09:08:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=W0O6pXpZs470HeRAxuZFz3
	YeZR6fuHkCsaBynlFCaE8=; b=Wu1qBky6XhSp+OhUxXOnaGLGowzj+pVEtr5O0C
	Wm/3QL4Tjl4lLAL7DnqH26NicQerLs5y+CnFYoH7XqqAU7/7IENCEWlrCHHbRL/d
	NHNhxhFKuHDonnU06NOjVNXJ9uJlthZInL/0H6mkwmmhmNvgYEgSK/eay5ICrZoO
	f+CFsg4g2fPA/WY+eee8I/7dce6igKt8o0TyxUvzQoITw3R2VllJhuxicw3WEKs2
	+io59/XjNUrsJ6vaPpOOjAL2VPCuL0Th1JnEBedcLtOBgVQkeOfiPIbAVNGQSj9H
	D1ca89r94+HTGa0VZN82npJvzZd2G+HfPKeS+5B7Vu9jezpg==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbmwxtbj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 09:08:26 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2d5cc693fso450150137.3
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 01:08:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796634506; x=1797239306; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=W0O6pXpZs470HeRAxuZFz3YeZR6fuHkCsaBynlFCaE8=;
        b=bPlMiTRGOJ1to1v0TSNIwqzjvY4XCudgRVGgQamLzuEEtqnxezjY6oz72emARXAAhw
         EbAOVcE9htS3mJVLjFIJBtpE1Vkq0oDkR/+DI9Qdi8KZWteXXrCivAAbsiYq1fa3Crch
         ggAU09oKe8hdeJUFZEd0OVRotICXNHOrjY64TmUFwLoZG5cjhp2qDf54HyFIct2uIWoS
         zf+voa2C6kMxql5oehjcKFevibf/t84yxRckrXLrD3+TV5vwDAVk5vyzkQ7kqP7CS3ay
         OSatsWxgzlWSXu8sHvh8JxKEwN0qmFm7RCUVJwVRXE5YcLWoJBkuqaCWrYS2qGKEA7Ob
         yw8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634506; x=1797239306;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=W0O6pXpZs470HeRAxuZFz3YeZR6fuHkCsaBynlFCaE8=;
        b=pcLhZ5irelr+ymjJNmlc9dOkINtF04TS9000mtPRU0f9mwsbeg9Spt5mtwjt9qoXvK
         bhIoyfd2ZLhIhAov5oiZ/RtZHnhWNa9Q1OfL1JJ+uElGz5bL3lI8z7Sr2cgyNsDJ9cYS
         yTNE+ROpuzJajQDnJ/zfCR9aX4LpNdvGotSGikJ3kYV/5ZS1iVe761fFNhyEnWVlD+CN
         XAkwxOiYXkFT5qeAf1TI5ZCTpCvG7DPDMAOy4AFuNDtXgqbTprEcrWhEXK6dmH86bOqc
         ZhjCOK2jRRkyCeY2Ojxbu53Ug3O9T2Z7kuVjMbjDvCOEOIj9AVmEDaZeTDUjoZXZNfb5
         0Xow==
X-Forwarded-Encrypted: i=1; AL+hErH1+dcnPvBhK8OtZIAYnBh9JlYqVhFziDGj9l9AQB2ZqQSMqQCZqeniakPAKaT3GELjMyW3Y6o=@vger.kernel.org
X-Gm-Message-State: AB4q+uF67ECPm/rKu5z15eL27RtgVdeMcET4lHgJ1gM53l4e6Dn/+lWq
	KZicfWPlNXWYNUZ9wre2LduwZu4VBKRdqsuGZK7XXvGwo9oSNfGPzNhZeovKX3AimaAFVH0jNSv
	j4KCLSJ72oZKDhF+qH4Ka3Mjjs9NQzM0TnBPz3QjCZQrVm9bMWrIwdfLmAyI=
X-Gm-Gg: AZFdTZfgT4k4UEzerhDFAcLxQAsaGUNv5+2O2QBEsMQe2sQVX9ZMZwUw1HabU7W9ovB
	dY4/mOjgMUtyekO7prSezGiTKJWhvZDOQtIHgTVbV+f3+58FzqFqN3XEziK+HRZnn1Ee/sk0d76
	eRXFo09Ve4zERylKVnSWdlUnAV2rQKVZTkN/1gxKFANkh2+dH0+UiHRKw1w/K0yvWqyX7GBZ0+b
	tEzFmRgd7TOi6zOAFkCF3fZ7XbDdgROdYVwlmuLfzq1Q9OsQ6plrEde7OCvWEUadebe0aU4GnS0
	SoY4v7qcvIhzjJ6gLic2ZOUGnGWDSsh46iGHht/yrWxJzQe6BWFI2Co3Fualf4Euf2D1Jw8So+2
	O3xS8wJA6M6NWRTRDQ8oZXkp8VAxwYoJeZbFFelDzA2Hvag0FiYZBojacSY8XpcU=
X-Received: by 2002:a05:6102:2c14:b0:7cc:26e4:1943 with SMTP id ada2fe7eead31-7daec8a2fd6mr8291160137.28.1796634506076;
        Mon, 07 Dec 2026 01:08:26 -0800 (PST)
X-Received: by 2002:a05:6102:2c14:b0:7cc:26e4:1943 with SMTP id ada2fe7eead31-7daec8a2fd6mr8291131137.28.1796634505497;
        Mon, 07 Dec 2026 01:08:25 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8b6fsm24129620f8f.10.2026.12.07.01.08.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:08:24 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Subject: [PATCH nf-next v4 0/8] Add IPv4 over IPv6 and SIT flowtable SW
 acceleration
Date: Mon, 07 Dec 2026 10:08:09 +0100
Message-Id: <20261207-flowtable-sw-accel-ip6ip-sit-v4-0-7c5cfc0eb94d@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/43Oy27CMBCF4VexZp1BvhDnsup7VCzswQOWkjiN0
 wBCefeq2cCiFayP9P3nDjlMMWRoxR2msMQc0wCt2BcC6OyGU8B4hFaAltoqqRvkLl1m57uA+YK
 OKHQYRxtHzHFGNqYxVaXrWgYoBIxT4Hjd+E8YGIdwneFQCDjHPKfptmUXtc3vFRaFEq1TFZV7b
 thXHynn3de36yj1/Y5Sv/mLfphKqhemRolkSdeanC/J/2OaZ9O8MM3vT+lLltawOvIf5rquP/G
 2F0uAAQAA
X-Change-ID: 20261029-flowtable-sw-accel-ip6ip-sit-f3393772880e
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
X-Proofpoint-GUID: Nwc5ezjCUbQUSd4ByOLCupatN81IEUj9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX0JJe07fvKbzE
 ixv5IUF74Lxb84TIH4BA7WFTwXZeVP20KHpuNFnXskXqf388vXvGuhrxs9VAfC9v7edNQeBm4uO
 au7QEkOkSFUdFdLmf2RZbVY2X5xEEtw=
X-Authority-Analysis: v=2.4 cv=ToJzFzXh c=1 sm=1 tr=0 ts=6b16778a cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=0NjSq69fhTiTEQ34yAwA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX9SZnhLW9ziVm
 SzYOcLMMmdYIDq0yU0cXlmSBrP9CdGEh4L802FOLW4lSFgjP9wvrBJMnHY3AVEbdsV/hRmBTjRY
 d4Cun/qy//+/DU3qC0R+bQPLuos33J9WCWRkfjuPlLj2SAUYv1ft628D24KGmHcFdN3W6IwEQlo
 CMjDVoq6x+J1f1Z9wr3/ty2BDoN8Vwx5TUyKK/zrm8zNSGpXplqVUqalZuj3cxjWKlIGKdopQYK
 k3y9gy2ZoNcNMJaaOb8a8bbusEgZ3DSE5QyWnSKI7T+Zy3eDx0v4LBV8Uv7Uks2G7Sijd618H4p
 4TUPkUGWc7KhhrfrkuBJl++TZIenmJQqsVZqes0asvoV5qHLNTfSggQV9Cqse9RDzTtaZXmmcO1
 jTLYtX3lMIAKxik5W5UdyB0kdbp7BveMr5AGYupP0VvBtwbjaEzwXQvRI5itluALmHEBxFJnXcR
 B2207RskUur/xunySPA==
X-Proofpoint-ORIG-GUID: Nwc5ezjCUbQUSd4ByOLCupatN81IEUj9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 spamscore=0 suspectscore=0 impostorscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070026

Similar to IPIP and IP6I6 tunnels, introduce sw acceleration for IPv4 over
IPv6 and SIT tunnels in the netfilter flowtable infrastructure.

---
Changes in v4:
- Rebase on top of nf-next main branch
- Link to v3: https://lore.kernel.org/r/20261103-flowtable-sw-accel-ip6ip-sit-v3-0-60b5f063f1df@oss.qualcomm.com

Changes in v3:
- Fix FLOW_OFFLOAD_XMIT_XFRM for IPv6 in IPv6 and SIT tunnels.
- Link to v2: https://lore.kernel.org/r/20261101-flowtable-sw-accel-ip6ip-sit-v2-0-c6c282cab5cb@oss.qualcomm.com

Changes in v2:
- Fix skb dst configuration in nf_flow_queue_xmit{4,6}().
- Rely on tunnel->sit_parm pointer in ipip6_tunnel_fill_forward_path().
- Link to v1: https://lore.kernel.org/r/20261029-flowtable-sw-accel-ip6ip-sit-v1-0-6a17c54f9fb7@oss.qualcomm.com

---
Lorenzo Bianconi (8):
      net: netfilter: nf_flow_table: recognize IPv4/IPv6 in tunnel proto matching
      net: netfilter: nf_flow_table: refactor MTU check for tunnel offload
      net: ip6_tunnel: add IPv4 over IPv6 flowtable tunnel offload
      net: netfilter: nf_flow_table: use tunnel encap proto for route lookup
      net: netfilter: add IPv4 over IPv6 tunnel flowtable acceleration
      selftests: netfilter: nft_flowtable.sh: add IPv4 over IPv6 flowtable selftest
      net: netfilter: add SIT tunnel flowtable acceleration
      selftests: netfilter: nft_flowtable.sh: add SIT flowtable selftest

 net/ipv6/ip6_tunnel.c                              |  19 ++-
 net/ipv6/sit.c                                     |  72 ++++++++++
 net/netfilter/nf_flow_table_core.c                 |  18 ++-
 net/netfilter/nf_flow_table_ip.c                   | 157 +++++++++++++++++----
 tools/testing/selftests/net/netfilter/config       |   1 +
 .../selftests/net/netfilter/nft_flowtable.sh       |  86 ++++++++++-
 6 files changed, 310 insertions(+), 43 deletions(-)
---
base-commit: 994089a3fa3882f27f4bed9fc5815ee7df502e88
change-id: 20261029-flowtable-sw-accel-ip6ip-sit-f3393772880e

Best regards,
-- 
Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

