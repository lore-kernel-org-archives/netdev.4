Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797673005;
	b=qrvlwJjTsAPhInr7sRK4aMjJafepwzYdGcm3hBc2+9J9wksHlU0/8RzHhazQc1NVJZHl
	 shU0C0FUHM+ljUTYeulBwaj0OfMNatiaQ7/IA3v0sTEal7WnkwJTwezljQBPK6H/j/Yma
	 e1Scwyomq7YHEzdNQQ4ZlJxhH2034pSd3tqgquIV34a+sVz9BJbCIwaH/TCLlwm/6Jtjz
	 0/E98L0Qdiul4aKS/kAg8DE7wXYZk4IstzYO8rYV8JDontKc2Aehdhpe4LFDB0Zr9GLHi
	 fw8IEApZQP1PYlC0yXwGjdflcLqC0n+bSXoRDQNbG0z1dmTLcDbHl3W+51J6Xin0cCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797673005;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Nr2eIGJe9fFbz6dFF45DruTaa9hF0FOL54Dg6K6FIs0=;
	b=Oi3S9vLsjPOdMwZ+nmNdp9VGV/Dy+SXxB07hsu4Ue8RsfdLVYSh5hFQp0q47HsthUcj4
	 AKeE9CJQsCZ1PXZRALAEyzeof5333SrSoWlNusqhuDKP+QaDQmKQyG53b3gVcroLScBDk
	 sRGXogwM5vXW5b1h7FE5HiSON+ecHYwsePSMY2cAB2T7mXkVCpkKGxi72ZzskqRT1HpWo
	 CUJ2OFLwADIpwFlNrfX62odGy5p4R+oUHtM5skGLH0nDeXDJ1KqBJOt06Jzz8NB1/w5Ei
	 XhPWjnHGT3BEqBSrG5QYeFQaq2ezHErzRlC+cGH0GcQPehMyszCrm+4OjFQv4viDfig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=rEjqqWJf;
	arc=none smtp.remote-ip=43.163.128.49
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.49])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D7A7606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 09:36:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D7A7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=rEjqqWJf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797672995; bh=Nr2eIGJe9fFbz6dFF45DruTaa9hF0FOL54Dg6K6FIs0=;
	h=From:To:Cc:Subject:Date;
	b=rEjqqWJfT67Bou3xAIr0BiZ4wCq85oQVGSkxGfkyELwk2lmEuMjeBezcOpHPQ/PAf
	 LAeE2Swu3JxFjOoxQ1EBA4slfeCwRYnb6LO+bitczSA9VfjhNZWLxN/QAuDZjUam9/
	 U1ghnNFEEapdl3zjdMRrsIkpv91ULoJWyt4rrtyY=
Received: from gb-prod-gpu4091.shzhisuan.com ([220.203.246.123])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 920B32E8; Sat, 19 Dec 2026 17:36:32 +0800
X-QQ-mid: xmsmtpt1797672992t23xr8ca8
Message-ID: <tencent_933302C09A41095AF8498D9DEC391C139C08@qq.com>
X-QQ-XMAILINFO: Mfa2ogpi8We7gKlE1abc2aQktu52R0QnXXfhkPcyrRaIjExSfP31HCGHv4/6+5
	 dMQKpjcQQFBDnKuMYq6IEARJ8vIN9YJpI0opmhdLp3wYjFAlL0IBxrVa8xHNOmHdUAecRHzV02YR
	 hFR9sYzqqyhv9B9v8T65nRgGT+y21Bl4XXfVpP/P7rp+yH8hMiVTx3Mzoz/dYPFcsvdnF3tB44u9
	 kTCUXudd6fpTK12I4aWfEIOQswBglIIwMKg9XSCo6cGvnBZkphBTRfVF4agYplLfEyPJkhaZcpsU
	 3z6M/7BiCgQXLiBNruYb+RHZGexnqDVomlX2EFkgWsPTcqo1JWLE6FmCqQCIbtAmfgrbJrCkGZVo
	 DIdxRpig57hyC90qCEWYwYJTz8TgHtOZ34jM5m+8Ummd3MYGjaGBQm+x+nDH8o/BNtqnQnJYGzUM
	 pReenP8tuNrd0V+yipE7vDtc5bAAuctMQH76jr+iCzIGxLywYw/50qch/eOYB9e+PxUC51BOPpfJ
	 bjPKjmOvgzEiBcbeEedCEHHAYPxhXi4s71XSbykgwzcTA1OPvQefnnMKhBgqFYU7lwk3bhDvsKI0
	 W7PVy8Aju6f2bCLH481G0t15NCp8Bw6HF0vyNt2QmQQHi6EhkA11ek4vlM+SB5zu3Bmj1AnNWyGr
	 nbQ/y4tYzFZh6LE/OotDcVojSaeGI4hK8lMTIIiZVTP4eqKJkar5+3+2fBZm/YaAbPMSrrbBVigi
	 OtRQiOCLheyxMGP/Zgcqueerl9q89Q/qweILE++nh6GidyPl4HmzgYJPmP78hKmQ4WIPK7gThFtx
	 Qx8Tp81gdZr1I//wSWPJWHKCBmuX6jqw8K+egvV3oso/jWwcbViOE0D6bbIjEeaTggEW2Q8CZjaD
	 Bhps5omSYqxkz5DOezDT6OqQDJ1/LeHB9PgbT4dLMigFzyIewJXt1tMvlI8S7dMSbzQ74FKyuCni
	 TpPTJ7mHO0zaLBG8u1nnMpDCO0M+R58x4oqd5KpmMAVZWCREF+YS+hkcjKmARd2kTAubRGS4A=
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Yunzhi Ke <1578597627@qq.com>
To: netdev@vger.kernel.org
Cc: Andrea Mayer <andrea.mayer@uniroma2.it>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>
Subject: [PATCH net 0/2] seg6: fix decapsulation bypass of Segments Left and HMAC validation
Date: Sat, 19 Dec 2026 09:36:30 +0000
X-OQ-MSGID: <20261219093632.4045943-1-1578597627@qq.com>
X-Mailer: git-send-email 2.43.0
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

This series fixes two issues in the SRv6 decapsulation path that I found
while retesting the earlier SRv6 HMAC receiver-validation series on
v7.4-rc7. They are independent of that series: the earlier patches touch
exthdrs.c and seg6_hmac.c, while these two only touch seg6.c,
seg6_local.c and the BPF LWT seg6 helper in net/core/filter.c.

1/2 seg6: reject malformed SRH during decapsulation

seg6_get_srh() returns NULL both when the packet carries no Routing Header
and when a Routing Header is present but invalid (truncated SRH, failed
seg6_validate_srh()). decap_and_validate() treats NULL as "no SRH", so a
malformed SRH with Segments Left > Last Entry+1 is decapsulated instead of
being dropped, bypassing both the Segments Left check and
seg6_hmac_validate_skb() even when seg6_require_hmac=1.

Return ERR_PTR(-EINVAL) when a Routing Header was found but cannot be
validated, keep NULL for -ENOENT, and update the seg6local callers to
reject such packets (while seg6_icmp_srh() and the BPF LWT seg6 helper in
net/core/filter.c treat error pointers as no valid SRH). A Routing Header
that is not type 4 is still ignored by seg6_icmp_srh(), as before, because
seg6_validate_srh() rejects it.

2/2 seg6: enforce seg6_require_hmac on decapsulation without SRH

When seg6_require_hmac is 1, a node must not decapsulate an SRv6 packet
unless it carries a valid HMAC TLV. A packet without any Routing Header is
currently decapsulated without any check, so simply omitting the SRH
bypasses the mandatory HMAC policy. The same applies to the RFC 8986 End
flavors path.

Reject such packets in decap_and_validate() and end_flv8986_core() when
the ingress interface has seg6_require_hmac > 0, using READ_ONCE() and
failing closed when the inet6_dev cannot be found. The checks are inside
CONFIG_IPV6_SEG6_HMAC.

Testing on v7.4-rc7 (KASAN config, isolated netns topology):

  case                                       unpatched   patched
  A  compliant SRH, no HMAC TLV                  0           0
  B4 no SRH, IPv4-in-IPv6 to End.DT4             3           0
  B6 no SRH, IPv6-in-IPv6 to End.DT6             3           0
  C4 malformed SRH (hdrlen=6,SL=2,Last=0)        3           0
  C6 same, inner IPv6                            3           0
  D4 compliant SRH + valid HMAC TLV              3           3
  D6 same, inner IPv6                            3           3

(values are delivered inner UDP packets on the receiver; 3 packets sent per
case, seg6_require_hmac=1 on all paths)

SRv6 selftests (tools/testing/selftests/net/srv6_*.sh): 11 passed and
1 skipped (srv6_encap_lookup_l3vpn_test.sh, "seg6 encap lookup attribute
not supported") on both kernels, 0 failures.

Patches pass checkpatch.pl --strict with 0 errors.


Yunzhi Ke (2):
  seg6: reject malformed SRH during decapsulation
  seg6: enforce seg6_require_hmac on decapsulation without SRH

 net/core/filter.c     |  2 ++
 net/ipv6/seg6.c       | 15 +++++++++------
 net/ipv6/seg6_local.c | 24 +++++++++++++++++++++---
 3 files changed, 32 insertions(+), 9 deletions(-)

