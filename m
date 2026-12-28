Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467886;
	b=GTEizFnZWGjiv3KtCjv6Yp5AfDIE5lvhaWRynZ/JqsQeZPMMvcKKtgdoO/F2N29GA2a2
	 cy5OGhIQUGmX5G4KKfzy1AzEEEZISuHC8HCNpk2u0cJ2d6TAmRsznEHAcDSgDtuoTcEy3
	 BvOeosQpxlMxYyueZ5nDI22qhSj0jjE/7wqWxPaH8ZTXSum/uEFOXUHtqmPdjDpEDVHqK
	 foCz23P9OmoCfdyU89qgaomnyN+Rx5a0p6EH4hrQqhDKOCSUo1TKIE65OkPEIqOes7x8z
	 +uEmVYk36YvNDU5W9s6uiseG2YZ+HAh+BSQ5HjhNZ94zZ1yECml0nhNNU3R5+ntJGpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PE82j9WNZ2ohq1onLK3ZTzs4p6ywCsQMf73sVXhjZ6g=;
	b=ouGmlxL5A/zRtK42M8+hZleAM1ANOBXg/IZuTMTZhG4VU9KhMmOCVDQxpD2C0hj7ys0r
	 fmcCKEL0ZO/dRGW2UcCHst8S9bU2R6uGlq8stwStw7p21Hw7ARjxf2kCXnt30n9rGDJRT
	 +Y9VWs93zSnHuM7En4qtl6/XZiLkWTTCNSdIgGIgRjv8S0em3yyR+t+FitUn+t+V8M4fE
	 bz6kEhgBqiGUFT29hl/UFZKlX2kh+RfruJwQcfQA0dAZtaSgKipVeeD4OGhP9Fk6fqp2J
	 QmI1IFWI3dHi4EawjzOmIob2ZGBBWK6D+N2pavxlrtq97mCYlptcpqKS+ieNVMLke2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=kLRe1lgb;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 767F0606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 14:24:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 767F0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=kLRe1lgb
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so7447224a12.2
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 06:24:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798467885; x=1799072685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PE82j9WNZ2ohq1onLK3ZTzs4p6ywCsQMf73sVXhjZ6g=;
        b=kLRe1lgb+pqDRtHfe//qSy89h3xNuYNLtCxs1UVY+HO1mxrE16yrnRh6WtTnnlD3R/
         PBTHMikDBNcEg6I4/IYwSlmsSdbIbmRfqUCC5q6V2icPoruPjS2PG8ld8d9veHDlnMpB
         H6Jpl7BXVIsymZa+EKEWaOeqrg+emeqVsn9um+QgBFJfbVoKp0kFqeFI4jZCWlhuV/t4
         Qr8OV7yR0Vzd8TNvb0ck5o5bJiaacIllBynMx150MG+eU9a3NC3MFozuTdzeWJjcoTx+
         W0bDLPLq/lKAuKDnu+AZnj8O0YbOoNh5+xYzQFj2JB8/rYQDzznHEw+eL6pNpIoqkfYO
         tUbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798467885; x=1799072685;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PE82j9WNZ2ohq1onLK3ZTzs4p6ywCsQMf73sVXhjZ6g=;
        b=tMgcWWxSzinb/7nhjfUFDwotciK+tUFYAjnA7IBRDTUFSqbGu/Q5k53efQLu35pJlU
         VRcjQ+rwA/fGg1j4GwdElxY0M05NY9CilXzAWQShqWfP8FSKVj+aR3t5rwku9tH4Tn4s
         qMa4MbHNgnjNvW/ocWSz++GTKNNlyrKA+X7rgrPr6qJqT3+nEPNZYEgleMq0T9C0z7/7
         s6fqlCU6JtT51LwnOdIHtQ1636dsfJzCEyvsKOt8ydsKUmS/AiQuIf6ge1orUx9MF/MN
         K/QfYeHc2lnwyVkwUyClCG0lVWCDEsHW6F3yJIPhVdovUmLNIqAd00+7V3cxVyeKdJjW
         ZQog==
X-Forwarded-Encrypted: i=1; AL+hErFW5VDRo041h6tk1bmqVkxRkw7CAJ1uUI/V6LrMAQhOMCDD29m77PyDZ+tR+P7V1BLwS5MA7cc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPvOkdaS0+AcGT8KP2Sf7DyN3aqb6t86yonP35BGPQF4klKCTH
	Zv5X1KwNGk23L7vdlF53k4pfvPolDYPzbM7SqUBn5nEUEoyCE6jKV1Be1OXrjMw1vA==
X-Gm-Gg: AZFdTZfEP+vZiS5xdyJu5Hhdh2TUs7blNsYHvEsg9rIUE/puJMEe0wYxN1c0itPltjV
	A03UC6uvBao8am/+GyytDXq7d24E8/j5LmadW7EYIkMCjZbFDO6LrpmhZ88BAt+egCXH2mvZvux
	1F2hnOfAr+QvC1NGcyhDYskzcrXmcQhg501a9evDMJQHPfWl+PbQauFD1MVwitouFyH7+eTefu4
	EzY0wFgC6380ZbhvogirxqAm8bGmbctOd7drXPgwxmkMYHOmUP+Mbf+spjo+ChmEWNPhmiTdfR1
	f2cka2E6P+v74tHEv4SQLnd7UOMYJ10ZT2rPcZ8m1VStPLTn7ldUB5l41o1WiEhyMUR2t2OSMA6
	lUVXTkSauXCSVQkf38GNHkqaCBt6tGMRIrnra5PHZQJit3+SaYe2IXX34nyvQ4xYL7xlKd/ujMx
	AWCn3SxNaDW4nsdAMIYQxaL72rhKasbaMIVXBgtZhpHgYIte0EgFfoySs6QCYGy4YXUF/FT5YIw
	QAdZ9MzRNU6Jcb52DhpTuDs2BcfL74f8e6G7OCUHtDqInKcQ9bZgLsEZ7kGvyJgHqAiHUnavEMy
	AUecyJNbFu1nOGc/WK9Q/ashuiFPCYmFAffm42TcPmmNrByxE8viTcpNEdcsrIlB99xzhm6apMQ
	dKHOHO6j4S+Sj55PacJte0aDTypgkffpMDAc5wkK30VeKd/0bLiy8soxaw0rkgJGL5Mnd6uVz9h
	rdIYlqfSVAEScMam1kfbnsTC4MsNMrVHCF8Q+6SG+dJ1nLdXReWqhOqu94gg2RPyr8nHKeTtkW2
	ltaTelTO0h84K/9XjkHEtfQi+SmNaDWX2MlkX0XK7jbOmXkqUIQVUjwTTm/tsmdn7Rr0miAtPf7
	q58Aj2ZrgBZFReUMNf7E57g51+dT1U6+UZ5fI3OJ0lSiuMLGerR93hGIQFtD1JM=
X-Received: by 2002:a05:6402:c9f0:b0:6d0:340d:307a with SMTP id 4fb4d7f45d1cf-6d2ff20bd9bmr10230944a12.17.1798467884730;
        Mon, 28 Dec 2026 06:24:44 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff347.dip0.t-ipconnect.de. [84.175.243.71])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm5725027a12.18.2026.12.28.06.24.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:24:43 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Sanghyun Park <z2ad0nam@gmail.com>,
	Antony Antony <antony@phenome.org>,
	Xin Long <lucien.xin@gmail.com>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ipsec-next v4 0/3] xfrm: fixes for forwarded packets on the output path
Date: Mon, 28 Dec 2026 15:24:38 +0100
Message-ID: <cover.1798466594.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

Two independent fixes for GSO packets that an IPsec gateway forwards.

Patch 1: a BEET SA drops every forwarded TCP GSO packet that takes the
ESP GSO path, with an offload device and also in software once
esp4_offload or esp6_offload is registered.

Patch 2: a GSO packet that came out of a VXLAN tunnel is segmented before
ESP when it is forwarded into a tunnel mode SA, as if it still were
encapsulated. Up to v8 [1] this was part of my net-next series "net: keep
the TCP fixed-ID flags on the header they describe"; it is moved here.

Patch 3 adds IPv4 and IPv6 cases for both to xfrm_state.sh.

The BEET bug was found while chasing GSO drops on forwarded tunnel
traffic, the other one by the hosted Sashiko AI review of the net-next
series.

Tested in QEMU (KVM, no hardware) on ipsec-next 4d12fa4df5c15, 3 runs
each: the four new cases of xfrm_state.sh fail without the series, and
all 14 cases pass with it.

The inner transport header in patch 1 comes from skb_transport_offset(),
as in transport and tunnel mode. For forwarded IPv6 with a Destination
Options or Routing header that offset is the extension header, which plain
IPv6 forwarding hands to qdisc_pkt_len_segs_init() and
skb_gso_validate_network_len() as well; that is for a core fix, outside
this series. The segmentation of a BEET packet walks the inner headers
itself and does not read this offset.

"xfrm: make the head private in xfrm_output_one()" [2] for ipsec changes
the same file; the two merge without a conflict.

I used Claude (Anthropic) to help write these patches.

[1] https://lore.kernel.org/netdev/20261218102241.3268842-1-julius@bairaktaris.de/
[2] https://lore.kernel.org/netdev/20261228142500.xfrm-cow-v1-1-julius@bairaktaris.de/

Changes in v4:
- Patch 2 is new here, from the net-next series.
- Patch 3: add the VXLAN cases; every case checks that the SA counted GSO
  packets.
- Patches 1 and 3: place the additions clear of the BEET check and the
  test case that ipsec has added since.
- New title; v3 was "xfrm: set the inner transport header in BEET mode".
v3: https://lore.kernel.org/all/cover.1797588978.git.julius@bairaktaris.de/

Changes in v3:
- Patch 1: Fixes: f1bd7d659ef0 back; forwarded BEET TCP GSO worked until
  7fb4c1967011 (Sashiko)
- Selftest: load the ESP offload module of each case before its SAs are
  added and skip with a reason when it is not available, since an SA
  takes the offload type only when it is added; print a reason when
  socat is missing; stop the listener when the sender failed; remove
  the temporary file in cleanup() (Sashiko)
v2: https://lore.kernel.org/all/cover.1797092914.git.julius@bairaktaris.de/

Changes in v2:
- target ipsec-next instead of ipsec: the bug was reproduced in QEMU
  only, not on a real setup; the Fixes: tag is gone and the message
  names f1bd7d659ef0 instead
- add the xfrm_state.sh cases (Antony Antony)
- name 7fb4c1967011 in the commit message as the commit since which
  the packets are dropped (Sashiko)
v1: https://lore.kernel.org/all/20261206230503.627379-1-julius@bairaktaris.de/

Julius Bairaktaris (3):
  xfrm: set the inner transport header in BEET mode
  xfrm: do not take a decapsulated packet for an encapsulated one
  selftests: net: xfrm_state: test TCP GSO forwarded into an SA

 net/xfrm/xfrm_output.c                    |  11 ++
 tools/testing/selftests/net/config        |   2 +
 tools/testing/selftests/net/xfrm_state.sh | 127 ++++++++++++++++++++++
 3 files changed, 140 insertions(+)


base-commit: 4d12fa4df5c15cebc587644e84b8f972874e66f1
-- 
2.53.0

