Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634521;
	b=AT8GC+mYkWzUkx5gsUrUez5d4VrKmPTVKlyjTQKmAjXSGHHR39e9PzV901GBPlCYV9WZ
	 +BmH+1O8Ir6PEAUv3sdLTpap6v0ib3/WMSMLjcxvppNIXzk6MwkOHqKdeV8dkAgB9WRQ1
	 h/wsOghKAvPW7Bl071TLkoGQLyJepjZeZ5qpLdoxwE1fgOweu/Fh3Ukqb8kp2/bAc/zVu
	 rKLX5Bz1yjMNwK6unmGCWKzC8dh2LQRiQq9AWbT3FRgQk6qpMN0iHFwnqD57c808UTU9r
	 akrJiUAuFN67EMGXsS9mOuxN8rDy/KYVtw4RnlV8TsxqeOYYO6v65yQXisKQ4n88v9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634521;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sQ7hoIqWQiN3j/HzFFli05xo9BA6WuTOcgzHEq3RhdM=;
	b=S2MmtqtINnRGFJPM/jfab3qeZ9liJggUSecd3nGqf8wIyr1M0nq69SJzzYizd5+IjLic
	 vys8hDXE8GQKgpX0sOpEcRmIl0taTglVYBaoVLr9GAyZkmahjkbpHKX0HXgHJVemkdIEQ
	 LPSt4DWvSeXimnijD8MycfjbZQbvZB6Dl2Y7AWaUl3k0RDqphCz8kgDBQtWKZw1tZ6eOa
	 WC7tTi8CezACqTgFgjTWkcBHWOW9MkQm8LoN7uC5MQcx4qgZCVkwhkxN2uXBK4YhP9RFC
	 /GcySd6MkNS6cvnEDaykDXbYAClT6m1hvT3KzoBydEVGR3aL3XE5IdlSoDG5IjYcX8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ANZBTkpB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X7TJwGWz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B347606A332
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 09:08:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B347606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ANZBTkpB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X7TJwGWz
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k2Cq2543459
	for <netdev@vger.kernel.org>; Mon, 7 Dec 2026 09:08:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sQ7hoIqWQiN3j/HzFFli05xo9BA6WuTOcgzHEq3RhdM=; b=ANZBTkpBy9OKAXoc
	kyv6JrDaxAfTSBlhVdLRX8Cw9lKR2Pl/NodH0KcWbDPk9SK6hwgeJp9fte+e7QWM
	JjqHkc93bvNvANBxEBJ3ihfV5fN4sgnPPh7/Z/hJEU1t1KxzLOryiyhUaRMp/pQC
	oxNA3UHN81Bw3QgjYrqYrlXoINlV7jqgZ7UqAi5beIaSplJNvhLuQM+djFF4T+Ql
	m+F+M53M+XlaChvN/xTfFYszxWdoYZQV89Kq6CM7dUWI+AO5S3RjCOUcN22swHdm
	Bh5VbczRufDTiNAk+AOg4KwP9l+kl4BCqfPYm193o6CWIGThw5ZBGoj7rLcmS7DQ
	Hi2VXw==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjtps8p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 09:08:39 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7db153cacb6so441416137.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 01:08:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796634519; x=1797239319; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sQ7hoIqWQiN3j/HzFFli05xo9BA6WuTOcgzHEq3RhdM=;
        b=X7TJwGWzFif3J0ddGRdgVQrWpqJXv8a7d3aw5GQzJeR/qVBphnVOKkmsEU4clctx9/
         SmO+d/NOP8ZOaMNUf4eq0GbBgHhowTs70GzchEMUiFTlL0g9hsaWmcCUfpWxadBqgk1c
         KR7qNCRJqQe2JXXHXISyADivhdHOAXs9fObIG03f1PD3+4p/MkUE7bTU3meicUBfzJ9y
         VTjJZI+7HtK/9qEG3jQyecr+lGtbff42fY9UnYzRj5PmoQi7jJNKoUjTBD1YV+ZNwbbi
         JlfboypkbOYW7nRDh+caRVvZ2WBiSVj2AE2d0Cie5GHDcKkaG/a5vH03jEj0pz2o9fjW
         KVHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634519; x=1797239319;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sQ7hoIqWQiN3j/HzFFli05xo9BA6WuTOcgzHEq3RhdM=;
        b=VQwaS0bQJm4c/0wqtRrdjm5A2wRLatJ/WIZzDYYxjb56Wkzll7UCl6IaeghcyBWWXZ
         mV8wohj/yzWhnfXAeEpDzkCJbERHW24jE0ya5q6L7GUsGzysfjkDKeFY02ou98TOVNYD
         bLwxS63Dramv4cXLhnXVUOoWC5Rdb4nKPVQBsC59aIcegGHRPcVajMEPGYTig3A9lo1B
         ntJS3Q7nRwgkSwZnvxIRJw7qbnBVeLM/8OJRQJdDG/emw3+sPyOcmkcwtQmL7FfRNaGd
         s8GAAWVp91anpa6crIJaxuTf59+rHnxmtmdlHVGT2XOXDDeqv4UAOHb87DI0brz30v7H
         /7ug==
X-Forwarded-Encrypted: i=1; AL+hErFCsujWmIKMfjhcl4VPclmFCNpOOAiT4AHvl/VgECCPsdbRBChOI6AvvADbMxgYUxiUHE4c6Js=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDtH2PgblIJWL0jJzHloIlh9qPDtTuOcEOuCzje8U6tA99EUHL
	6eftioxU3X3b3twlQNXYEv52gBCaB+IN/rYBFWlQooIzXUTs72LKClCFSKuMIXQJiMPHtqffFBd
	n2jTfSBsTzofTwUxc1yqpTE/u1i52rNbwqXuxyRDO01NqwD61fKkt4hvAGdc=
X-Gm-Gg: AZFdTZeJ3KSEjAUowHim+cPc0hZJlod6momcYbQPjmXAPy6l16UXYn83BwDvuvYbdm4
	kp6e4xLfOVy/lzzJeuf+t8vIPwgA2A+2+94ecQ/1BMHRLTPbRT9iUvKOTd4wjG5NLADM16RLUnL
	UGuIz8z0inVEii11o2S7njSn1EwcBdqEZ/LOifv0pJixoFT8lAWxYEk36cXz3+EPYOxI74xbRsp
	3Zub4rgaTGMcnffKZ8zEZPmcvYnGKewTq0nFniKuH3MLgEJRJrI1Xa5DdO6V5vuD/5211Q66MFh
	9+ZclZs5aEeTJfSUwhqnuouLPjrCMRmDWS9Y2nnTlP/BKrQuv5ojFWZCpmb6q6RSJG4y+SN1cuK
	knUvKYmpG+kRpQUiOSeg+RC2wuyZZS0B+r+vMZLvaH3MfFxr9GtnVorbqzfcqn9I=
X-Received: by 2002:a05:6102:3712:b0:7cc:115:ddf4 with SMTP id ada2fe7eead31-7daec80e329mr9011193137.25.1796634518730;
        Mon, 07 Dec 2026 01:08:38 -0800 (PST)
X-Received: by 2002:a05:6102:3712:b0:7cc:115:ddf4 with SMTP id ada2fe7eead31-7daec80e329mr9011161137.25.1796634518198;
        Mon, 07 Dec 2026 01:08:38 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfa05sm23304533f8f.35.2026.12.07.01.08.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:08:37 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 10:08:17 +0100
Subject: [PATCH nf-next v4 8/8] selftests: netfilter: nft_flowtable.sh: add
 SIT flowtable selftest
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
Message-Id: <20261207-flowtable-sw-accel-ip6ip-sit-v4-8-7c5cfc0eb94d@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX4lX+6FQC+5Xp
 6mo96YMo150U3OTfl5M22o1qfaCvDBhV+Vo847jP4Q9B7ZjONnn8zgE0kLrF+NV6yk406wB+/b3
 yiB7c57G+LuhprQE/RLYGTKLT9sxnMe/iqMVoh7kziYUuWyrnrnmRPfrJ7zUpxHp/9FmWirIbAM
 WBd8N1Pv0BYoy7sdmD1QuOetBXh9NAGGZVbIm5/rmT3rHAUOuJNtqKWGUBqbAlr5VSmU85uv3To
 QlQ7URnkxaxXlhFBE8bz9ip21F0+yTJW68daF0pWnkQAZjQYTeX99v0IrVISZ/dFehwRb78JvY4
 vVHQCN50ZYCq7GjhmxM6mHrDwOj5TeGe2vBXGFlY3qHUR80h3YjF/6/KFLE5Meg7DW/Cc+2MBYa
 avDzAnDpYeywojftCIeQo388SHCl3IwHvH7UuowmfCu1XcAoHXcbZHAD0y/5pt8gnsfepi7WFEJ
 ezv+rT3Lg51D0hwSJaw==
X-Proofpoint-GUID: MnMv9vWRsTL9jrr4qXQwqx9bWG6IHAzk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX6CczYy5iFTBx
 /OlH5K4NMY5rM2V0a7IhePet1B2Sa83QeCvUDhU37p7gh+ABNFNAlnGgNPo77toJR/pI1lQ/pXT
 h3E1hp55VzDb6Fdopk+7ZlmINa2SMfQ=
X-Authority-Analysis: v=2.4 cv=c4U+0h9l c=1 sm=1 tr=0 ts=6b167797 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=XuXj8uMZMfGkPmKnGZ0A:9 a=a1GBzH_hwgqQkvkP:21
 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-ORIG-GUID: MnMv9vWRsTL9jrr4qXQwqx9bWG6IHAzk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0 impostorscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070026

Similar to IPIP, IP6IP6 and IPv4 over IPv6, introduce specific selftest
for SIT flowtable sw acceleration in nft_flowtable.sh.

Add sit1 and sit1.10 devices, route IPv6 over them, and add
tunnel-specific flow-add rules so check_counters() verifies offload in
the original direction.  Append the unconditional accept rules after
the ct-mark counter rule so packets that cannot be offloaded are still
counted instead of bypassing the counters.  Enable CONFIG_IPV6_SIT in
the selftest config and restore the IPv6 default routes at cleanup to
prevent tunnel routes leaking to subsequent tests (e.g. IPsec).

Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 tools/testing/selftests/net/netfilter/config       |  1 +
 .../selftests/net/netfilter/nft_flowtable.sh       | 53 ++++++++++++++++++++++
 2 files changed, 54 insertions(+)

diff --git a/tools/testing/selftests/net/netfilter/config b/tools/testing/selftests/net/netfilter/config
index 629b2b29ed1a..930374aabec1 100644
--- a/tools/testing/selftests/net/netfilter/config
+++ b/tools/testing/selftests/net/netfilter/config
@@ -35,6 +35,7 @@ CONFIG_IP_SCTP=m
 CONFIG_IPV6=y
 CONFIG_IPV6_MULTIPLE_TABLES=y
 CONFIG_IPV6_TUNNEL=m
+CONFIG_IPV6_SIT=m
 CONFIG_IP_VS=m
 CONFIG_IP_VS_PROTO_TCP=y
 CONFIG_IP_VS_RR=m
diff --git a/tools/testing/selftests/net/netfilter/nft_flowtable.sh b/tools/testing/selftests/net/netfilter/nft_flowtable.sh
index dcbae9a3d92b..efab3854ddb8 100755
--- a/tools/testing/selftests/net/netfilter/nft_flowtable.sh
+++ b/tools/testing/selftests/net/netfilter/nft_flowtable.sh
@@ -597,6 +597,10 @@ ip -net "$nsr1" addr add 192.168.210.1/24 dev tun6
 ip -net "$nsr1" addr add fee1:3::1/64 dev tun6 nodad
 ip netns exec "$nsr1" sysctl net.ipv4.conf.tun6.forwarding=1 > /dev/null
 
+ip -net "$nsr1" link add name sit1 type sit local 192.168.10.1 remote 192.168.10.2 ttl 255
+ip -net "$nsr1" link set sit1 up
+ip -net "$nsr1" addr add fe01:3::1/64 dev sit1 nodad
+
 ip -net "$nsr2" link add name tun0 type ipip local 192.168.10.2 remote 192.168.10.1
 ip -net "$nsr2" link set tun0 up
 ip -net "$nsr2" addr add 192.168.100.2/24 dev tun0
@@ -608,6 +612,10 @@ ip -net "$nsr2" addr add 192.168.210.2/24 dev tun6
 ip -net "$nsr2" addr add fee1:3::2/64 dev tun6 nodad
 ip netns exec "$nsr2" sysctl net.ipv4.conf.tun6.forwarding=1 > /dev/null
 
+ip -net "$nsr2" link add name sit1 type sit local 192.168.10.2 remote 192.168.10.1 ttl 255
+ip -net "$nsr2" link set sit1 up
+ip -net "$nsr2" addr add fe01:3::2/64 dev sit1 nodad
+
 ip -net "$nsr1" route change default via 192.168.100.2
 ip -net "$nsr2" route change default via 192.168.100.1
 
@@ -626,6 +634,9 @@ ip netns exec "$nsr1" nft -a insert rule inet filter forward 'meta oif tun0 acce
 ip netns exec "$nsr1" nft -a insert rule inet filter forward \
 	'meta oif tun6 tcp dport 12345 ct mark set 1 flow add @f1 counter name routed_orig accept'
 ip netns exec "$nsr1" nft -a insert rule inet filter forward 'meta oif tun6 accept'
+ip netns exec "$nsr1" nft -a insert rule inet filter forward \
+	'meta oif sit1 tcp dport 12345 ct mark set 1 flow add @f1 counter name routed_orig accept'
+ip netns exec "$nsr1" nft -a add rule inet filter forward 'meta oif sit1 accept'
 ip netns exec "$nsr1" nft -a insert rule inet filter forward \
 	'meta oif "veth0" tcp sport 12345 ct mark set 1 flow add @f1 counter name routed_repl accept'
 
@@ -652,6 +663,19 @@ if ! test_tcp_forwarding_nat "$ns1" "$ns2" 1 "IP4IP6 tunnel"; then
 	ret=1
 fi
 
+ip -6 -net "$nsr1" route delete default
+ip -6 -net "$nsr1" route add default via fe01:3::2
+ip -6 -net "$nsr2" route delete default
+ip -6 -net "$nsr2" route add default via fe01:3::1
+
+if test_tcp_forwarding "$ns1" "$ns2" 1 6 "[dead:2::99]" 12345; then
+	check_counters "flow offload for ns1/ns2 SIT tunnel"
+else
+	echo "FAIL: flow offload for ns1/ns2 with SIT tunnel" 1>&2
+	ip netns exec "$nsr1" nft list ruleset
+	ret=1
+fi
+
 # Create vlan tagged devices for IPIP traffic.
 ip -net "$nsr1" link add link veth1 name veth1.10 type vlan id 10
 ip -net "$nsr1" link set veth1.10 up
@@ -682,6 +706,13 @@ ip netns exec "$nsr1" nft -a insert rule inet filter forward \
 	'meta oif tun6.10 tcp dport 12345 ct mark set 1 flow add @f1 counter name routed_orig accept'
 ip netns exec "$nsr1" nft -a insert rule inet filter forward 'meta oif tun6.10 accept'
 
+ip -net "$nsr1" link add name sit1.10 type sit local 192.168.20.1 remote 192.168.20.2 ttl 255
+ip -net "$nsr1" link set sit1.10 up
+ip -net "$nsr1" addr add fe01:5::1/64 dev sit1.10 nodad
+ip netns exec "$nsr1" nft -a insert rule inet filter forward \
+	'meta oif sit1.10 tcp dport 12345 ct mark set 1 flow add @f1 counter name routed_orig accept'
+ip netns exec "$nsr1" nft -a add rule inet filter forward 'meta oif sit1.10 accept'
+
 ip -net "$nsr2" link add link veth0 name veth0.10 type vlan id 10
 ip -net "$nsr2" link set veth0.10 up
 ip -net "$nsr2" addr add 192.168.20.2/24 dev veth0.10
@@ -699,6 +730,11 @@ ip -net "$nsr2" link set tun6.10 up
 ip -net "$nsr2" addr add 192.168.220.2/24 dev tun6.10
 ip -net "$nsr2" addr add fee1:5::2/64 dev tun6.10 nodad
 ip netns exec "$nsr2" sysctl net.ipv4.conf.tun6/10.forwarding=1 > /dev/null
+
+ip -net "$nsr2" link add name sit1.10 type sit local 192.168.20.2 remote 192.168.20.1 ttl 255
+ip -net "$nsr2" link set sit1.10 up
+ip -net "$nsr2" addr add fe01:5::2/64 dev sit1.10 nodad
+
 ip -6 -net "$nsr2" route delete default
 ip -6 -net "$nsr2" route add default via fee1:5::1
 
@@ -725,11 +761,28 @@ if ! test_tcp_forwarding_nat "$ns1" "$ns2" 1 "IP4IP6 tunnel over vlan"; then
 	ret=1
 fi
 
+ip -6 -net "$nsr1" route delete default
+ip -6 -net "$nsr1" route add default via fe01:5::2
+ip -6 -net "$nsr2" route delete default
+ip -6 -net "$nsr2" route add default via fe01:5::1
+
+if test_tcp_forwarding "$ns1" "$ns2" 1 6 "[dead:2::99]" 12345; then
+	check_counters "flow offload for ns1/ns2 SIT tunnel over vlan"
+else
+	echo "FAIL: flow offload for ns1/ns2 with SIT tunnel over vlan" 1>&2
+	ip netns exec "$nsr1" nft list ruleset
+	ret=1
+fi
+
 # Restore the previous configuration
 ip -net "$nsr1" route change default via 192.168.10.2
 ip -net "$nsr2" route change default via 192.168.10.1
 ip -net "$ns2" route del default via 10.0.2.1
 ip -6 -net "$ns2" route del default via dead:2::1
+ip -6 -net "$nsr1" route delete default
+ip -6 -net "$nsr1" route add default via fee1:2::2
+ip -6 -net "$nsr2" route delete default
+ip -6 -net "$nsr2" route add default via fee1:2::1
 }
 
 # Another test:

-- 
2.56.1

