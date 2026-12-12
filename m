Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089841;
	b=YZk2KZjbFXgugzdmIsVyRD9hi/8iMQdqEtmhTpii4h7ed4t05kS+1VRSg8iEuiYUfkSV
	 yhnozFas1mv4Uu4FeRY5Xn+W61ryQn4K3DBlLOIkJFXN4uBCymKNY/6kEdlIeJQcv/ENn
	 8W7m8iFy5uLqgTEp5lk34guXQQPHHv5DZ4REEyLFkiwfJwnklDad1KocjeNvOi3Awx807
	 dYl2Nl7LsQBIMZeohUTlJQ6aoPtj1kXjH7QojP+pYerXFjiowAuxYycWECmwfzCgJ1Yuf
	 4J+x+bRhyNtMChZSZIKCZCvDuyZWJjlFz0DeaB5NePDmoFgftzYUqGDCKV7/g57WEtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tHfFSRG6edsMYD5ZmRcnGfe1wBPArFEbMxYPdbdL/y4=;
	b=j85u/Hjp6p6Q5v03+SCO7pDXi9+NL9jzJGvi10Pfj2br74FJNTd3QVO+ZNjPFO3OWs/C
	 TSljwE/1uqUMa3EdsqdkYXmATkhh5OaMTZ30hphLw+qu4cO+PfduKfj12dr1kKGqaRDgF
	 WoICUUd5AikJ2L21IW2tpqLvOw+9Jp6MEryiZYsDKqezsr7fh4BR/trpIfRKW0/6aqkUv
	 xxdbvrNKb7FI86I8MlG/HjhEgCQRelAgAflh3kqOYC27D0xBaY3p+NxPy1fZLsv2MVUi8
	 y0EiYoMUu5mwEHDS7QMIlsdyPcAb54+/OhlLj1UfpsDpj5xqiYZW5oikrMfIoqbFWqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NLXJxUq+;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 211AC606A31D
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 15:37:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 211AC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NLXJxUq+
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386bd881d39so3922508eec.1
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 07:37:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797089840; x=1797694640; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tHfFSRG6edsMYD5ZmRcnGfe1wBPArFEbMxYPdbdL/y4=;
        b=NLXJxUq+SBjChtsAaafvFr/yHvNup6sZMxuz4fsz5BFAghnXfQxO6zTlsxsziRmLK3
         FIvQntC5AKfRWbiZMTKqYaBzlYLSY6N0sqKmjedGJYfP0Q+IFy3ATzOV+xSru4MS3tpb
         nSzEuM+HKVv4vo9+nP7LJKw7YMLa2jz+vJuRUpokZ0UaFhIdSDaNJ+U0gm+csGundVX6
         jEawcFaLOn79XYeQK+HELYsPA2R92yaRS2xRKUWrRtvpP5KQjzoz4dndrURfRc0V+0yZ
         tABwurUfXOlr07eqLtOTQK7zK5Qe24qYZFGdsxz+eSFTmm32eCrIf1n9xAxTp2uLO/3u
         dtKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797089840; x=1797694640;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tHfFSRG6edsMYD5ZmRcnGfe1wBPArFEbMxYPdbdL/y4=;
        b=fCaIqHlEFAf3B6mn+zqB5OVgoX9g2EGut82BgavB04yf6f/2zzmuYem1OGCR4Rx8d/
         bhmQE2xLMUx+4YjV7bwPC6Qibp/sNqmX/Z68amVx/UgIAaMSGGmI1SLPVpm4rRg5krrY
         VGSPMgAY+jBBDe3/WdJcmJSBiYwKlP0taXegB5QBGF2q/oF0m5GGz7QTHjegEfKxMT+M
         GpKbhfhtrTjS5NK/P31pQRF3/6fpGrDiIKutyzSd3o7R5KHNlDa4iDNy2m898aNU8FjZ
         CW9RjmWmUNVb74MHJEi68V5nrW7y/OltEUnHqqGXNC5twW2/y13xhSS8yT8CbvGd2IF6
         nUMg==
X-Forwarded-Encrypted: i=1; AL+hErHbO2mKlINCn1ot2l2lwLCRKnQnNPkaLLyYdNa3orYkN7JobUJCyduaVhHRjgEdQl5b/7mXlmE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDk0Z9WsU4Se1Lbk8IGu7tmrdWLeltma6lZmJvzw9RQhYU+ype
	0SbgOXtstaJ7twm3gB5166xJus7Dnj289k0qceBQMipxnlK83RiWOPpo
X-Gm-Gg: AZFdTZeoyjfhebs2xim8bIddYiwYsidgj9r7ZXAd7HVUPBpbCDpcYA+KPP9g+TI6cJh
	drQ+halLCt3Uh/Vr9/s9WW6JcLM9N0NIsq9m09ntckOt7LWktnTN8GhnibSxd7NmNIH7qkxHfBg
	+zHGxTplj117Da8y5pIY+kOoITLgKNYYHoVnV51TZLdZE8lE6DfLW5yOtc8e+90XaXZOwQo1Er1
	VtRYPS/sPEwW982kfD7ay+FAFvK6Irl6F1cb2MNXMWuKi35/DGIdyW/PsFoSFRXf4XdiAA8pKfl
	NsrBSkSU5TTBC0EG4TQHP8uC65T/LZTHcGVsRYKb2YXSFPKvDE91xbds/ouuDc8tgqnIvMBJaap
	yJY/eNYQR9NBIONrVlQqz4jAA+3WgfZGtR59B/GIwBSRnHP0tpa1AkT0ovECfS9fyIRni9Gc8ru
	VooA104fCyzx44s/2kBPQlCmoB4pGiEV65W5WEX/KOOmhmUJ2Q7ucMzXXV+qjaXX5a1yNVG69To
	h6N+Kapdf1ZVPqAp/56YG5O0etM9gRwU99KMdgFdSpUWYJmWMyIRl1Jg24Q+UQyMNNoUei7tfz5
	7CaCrSjyN8+qrCXtRXTAFgILe0gchuxMVKZqCgnnj91fI67GASLHDznOfL1CubuiNhU=
X-Received: by 2002:a05:7300:80ca:b0:389:9cff:a14 with SMTP id 5a478bee46e88-389fc4bc9aemr1425199eec.0.1797089840045;
        Sat, 12 Dec 2026 07:37:20 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d2bsm9497461eec.3.2026.12.12.07.37.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:37:19 -0800 (PST)
From: Kyuwon Cho <kyuwoncho18@gmail.com>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Ilya Maximets <i.maximets@ovn.org>,
	Jiri Benc <jbenc@redhat.com>,
	Edward Cree <ecree@solarflare.com>,
	Edward Cree <ecree.xilinx@gmail.com>,
	Julius Bairaktaris <julius@bairaktaris.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	David Lebrun <david.lebrun@uclouvain.be>,
	Alexander Aring <alex.aring@gmail.com>,
	Nick Hudson <nhudson@akamai.com>,
	Mathieu Xhonneux <m.xhonneux@gmail.com>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org
Subject: [PATCH net v2 0/5] net: clear stale encapsulation metadata after decapsulation
Date: Sun, 13 Dec 2026 00:37:07 +0900
Message-ID: <cover.1797024885.git.kyuwoncho18@gmail.com>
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

Hi,

Decapsulation paths currently clear skb->encapsulation individually while
leaving the associated inner protocol and checksum metadata behind.  A
nested IPIP packet can therefore leave an inner header record pointing
before skb->data.  MPLS push and OVS fragmentation can later consume that
stale record and trigger an out-of-bounds access.

Ilya suggested replacing the individual bit clears with a generic helper
that invalidates all encapsulation fields which no longer have meaning
after decapsulation.  Patch 1 adds skb_clear_encap(), which clears the
encapsulation and checksum flags and the inner protocol union and its type
discriminator.  It deliberately preserves inner header offsets: a Geneve
GRO hint can expose a remaining nested tunnel whose offsets are still
valid, while the cleared validity fields keep dormant offsets inactive.
Callers which destroy the referenced bytes continue to clear the offsets
themselves.

Patch 2 restores inner_protocol from Geneve's validated GRO hint before it
reactivates the remaining tunnel metadata.  The rest of the series converts
the IP tunnel, SRv6/RPL and BPF decapsulation sites to the helper.

xfrm_output() has the same pattern.  It is left out here because Julius
Bairaktaris' net-next series already clears inner_protocol there:
https://lore.kernel.org/netdev/20261206165742.2696132-1-julius@bairaktaris.de/

A reproducer is available on request.

Testing:

- Built an x86_64 KASAN kernel from the series.
- The existing nested-IPIP/OVS/MPLS reproducer completed without a KASAN,
  warning, or crash verdict.
- The plain IPIP/GRE sanity test passed.
- The Geneve GRO-hint forwarding selftest was not run because the minimal
  KASAN VM does not contain the networking selftest dependencies.

Changes in v2:

- Replace the IP tunnel-only change with skb_clear_encap(), as suggested by
  Ilya Maximets.
- Clear the protocol union, protocol type, and encapsulation checksum state
  together with skb->encapsulation while preserving reusable offsets.
- Restore Geneve's hinted inner protocol before re-enabling encapsulation.
- Convert the SRv6/RPL and BPF decapsulation sites found during v1
  review.
- Retest the reproducer and plain tunnel sanity check on the complete series.

v1:
https://lore.kernel.org/netdev/179643988093.2222342.18243841781566981638@gmail.com/

Review:
https://lore.kernel.org/netdev/20261211135817.78425c74@jbenc-thinkpadp1gen4i.rmtcz.csb/
https://lore.kernel.org/netdev/dd35cd1e-731a-4305-93df-7f91ed280532@ovn.org/
https://lore.kernel.org/netdev/179680550482.3148.3977482052125443948@kernel.org/

Kyuwon Cho (5):
  skbuff: add skb_clear_encap()
  geneve: restore inner protocol after GRO-hint decapsulation
  ip_tunnel: clear encapsulation metadata on decapsulation
  ipv6: clear encapsulation metadata after SRH decapsulation
  bpf: clear encapsulation metadata after decapsulation

 drivers/net/geneve.c     |  1 +
 include/linux/skbuff.h   |  8 ++++++++
 include/net/ip_tunnels.h |  2 +-
 net/core/filter.c        | 15 +++++++--------
 net/core/skbuff.c        |  3 +--
 net/ipv6/exthdrs.c       |  4 ++--
 6 files changed, 20 insertions(+), 13 deletions(-)

-- 
2.43.0

