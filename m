Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797841713;
	b=Js1mpxYdEdsxn0roQzynfB1OH2s/zQyDcjnGkOQrYk+EPLbcrUeWHhQKb4RIaDA4dRqy
	 inL2ioFSXGJt5d3hGtvgHcQfPHRuewivnI2nkFw3LUCY3VhfXLO0+JCUqAxHATVI0ghro
	 dsbh3zFDySh+Ni4GPKQoBpyUESzg0FKlf5TZ2uuf+HtJn4Rj6QEZR6tA0QvEJrXo7ictR
	 yn9vqPzCEg1FAEu6uZcPD0uDaiZWhwiL5l2Sevp4d7vQAv85sjCzr0PFVQbeM7gr/fYGz
	 sTIGGgIOteHx9oDbxRO6idXM2onKDOMvArEuZ0JlMTEzsDejHubDVvinChQ2op7P+DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q5uKFOn/vAgVxWYzc8ZDKI/NviMnbgp6maTN+GW6PwE=;
	b=2nQLgPHvU8v4yGRo9yMSQbPKtq+FyUbyjGC7L0e9I7XIvl8vhIzuppjlM4ZkxOkuuGvn
	 4dQNeD1kIHeJ48lT1RXZ96TcvZOWE2WDbIT4R/Soux43+dCCyv9QMJGgFjb4Qumin/45+
	 ZQqyYKoCWjqiDFCdqoOWtupkzyZLlm/FfoLasr087y2/xR8fNUDQFnvLx6QugBLi1zZpI
	 8LDYScu1gy7y/9Z0yEU70hewAKjOF2Iylzvyt7DcdOdsGtUCHdoLhiJgahO8Li7KHKhUG
	 qspGemQ2LnCYbCauBDxWRiAwhSa1drNThzxS5MPnm6MHLvRFgDuruZR0zQ9RIZklbcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cCvxY26H;
	arc=none smtp.remote-ip=209.85.215.193
Received: from mail-pg1-f193.google.com (mail-pg1-f193.google.com [209.85.215.193])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1DAA606A337
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 08:28:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1DAA606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cCvxY26H
Received: by mail-pg1-f193.google.com with SMTP id 41be03b00d2f7-ce420ef6a49so703480a12.0
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 00:28:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797841712; x=1798446512; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q5uKFOn/vAgVxWYzc8ZDKI/NviMnbgp6maTN+GW6PwE=;
        b=cCvxY26HVt3r9u+c2+SFgj4A84nulNZhQ5MYxVxKfdshddXO2PS8tVkJpo93YuDNGJ
         MBp6RFNzBSNPLngl1H3/xI8pI9M5StaZpTIUPD2Q2WCzmJMPPXL0jb/NnEOwvyze5ULt
         3y3oQT++2p9NEW+Pzd8m+VDQh/LDMnj2M2QC81BUFlezYUXFM40h9IVKWiNmGPLPlM6X
         x4Ue952zNPJQoW23xQgIEVo4yI/VmCB+wBsdE+3T5LqoevWBwHNc5rAbd2yfFJWHM3xL
         Gubh2WZasBZk8rxXfc7Sr2fmedCtaoG4ktM8qK+0OZwhhLKQ0u0G215lL3kjKJQ1ZG7r
         +/dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797841712; x=1798446512;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q5uKFOn/vAgVxWYzc8ZDKI/NviMnbgp6maTN+GW6PwE=;
        b=VP+xQAgIW199VUBGtmoTb/1MznJcxAz4r2TU/JuWuIy3wmshnO2kUTG3baEoaC9QjH
         W6aBpeSlvRuJkP4VXVyTFUPafEhFJ7V/nPPHycxqWnqHUH492OQ/wnXmXLLM7+aESMqH
         ca/KTMVEzAN3njWF7P0ZqVR8OPp+bXXhIey+AOMkMsDw2CpXvrc5NDu9g3hGbUnDCeyY
         ZWQRmmdybkzTHFPZEZUFWkVohgH6i+3bWFcIKnGkQyCw+P/R7gAeedPOWZMlEXP+vzTT
         a+uGy5i+ezeQP+eqfMFNYMsxUTJnEdaqRploZ6vtZEflkowqmaOdgc0N307mrqzOwJbw
         rjiw==
X-Forwarded-Encrypted: i=1; AL+hErH6peUrsMRaK/+jr3Lwm4qQKTtlDCKUoYznPAV02G+2eLfYI/UCXzAySXn9kFLD+uiK4G0KXhs=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6W53osbMlz5SbXV/WChYQNiLbLzwB1V4g1/rJuDLSU0Zhvsfu
	aE2Q9xzcwuGgLY6gP4N47vg8n0SWGd+lczr30d1fdRtboQz5QppeMxEy
X-Gm-Gg: AZFdTZf+Thtltm9BqBxsqRWYNF1hdLXyPdciLqjz8jT8buwzPbOL+SUtFYLYmt3giW3
	N8wdTu6CGYLNEKZNvJSQWv/QGFGN4kwaL2okWNgv//4ep9PYXAX+OyLfCM/3/pXReXrxjY789v/
	JOrLZ0yVnXjknKhlfHQK7qM0DYn9K9J+cGrjyaLaek0GGiX5MWxIxd6utlPBzW03O8RUpF6EbYX
	HSkOO5zYl8GTcM5958VbuTx7FuwVFzCqs6b4fXBjVWdrJjMbNRjo0fIhc9Ma703rmaev+yv2WOn
	SoS99oxNkAqP6nAGG5vfiDYTyPKjbaGLbgJE0iXwhUK/gDOLXq40M1awA2urrN5Yd1dd5SFM0+K
	kVd2g4Kt8H9R7ZgjYqTuAyOr2Ud2XpPQ8iCT/1SN5DYY4lLfV+Khiov+io5CedeoTtLRkCHiSUz
	0ZLEUOEbHYv5CjfH1QHQAuCJVB2rCAvya9jMw80Y5ZIDgxmXAdUUJk9Z2tQ7wZPQJZCce32d/gK
	mHvhtR/gAqkPDtpzwKl5H5EGU30ht092nyvPf7kEDW36ACMSyU7VuYoHWwcCm/fXtDpMXyqa9Bo
	d6D9RMSW49f/oHaJ2Jav+hBn7L8OMLQBJKGTHBwvfRbGk+M0CB+I+rX+ruG06tpJCDGdCqe2nJD
	7wPVV/tiV+R30XNRYAFVPLHRGFA9mxmFMug==
X-Received: by 2002:a05:6a20:10cc:b0:42e:c250:c957 with SMTP id adf61e73a8af0-42ec250ce9fmr1721381637.24.1797841711912;
        Mon, 21 Dec 2026 00:28:31 -0800 (PST)
Received: from kyz ([2409:8a00:1853:6640:54ec:ab2e:5394:1b76])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143acbsm5104599a12.11.2026.12.21.00.28.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:28:31 -0800 (PST)
From: Yunzhi Ke <trueringeni@gmail.com>
To: Andrea Mayer <andrea.mayer@uniroma2.it>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Simon Horman <horms@kernel.org>,
	Stefano Salsano <stefano.salsano@uniroma2.it>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yunzhi Ke <1578597627@qq.com>
Subject: [PATCH net v2 0/2] ipv6: sr: enforce RFC 8754 Last Entry and Segments Left checks
Date: Mon, 21 Dec 2026 16:28:15 +0800
Message-ID: <20261221082818.221-1-trueringeni@gmail.com>
X-Mailer: git-send-email 2.50.1.windows.1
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

From: Yunzhi Ke <1578597627@qq.com>

This is v2 of the SRv6 HMAC receiver-validation series. Following the
review of Andrea Mayer, the destination-address check that was 2/2 in v1
has been split out and is not part of this series; it changes behaviour
for configurations that work today (encap.red/l2encap.red with HMAC and
NEXT-C-SID with HMAC) and needs a separate discussion and compatibility
work.

1/2 ipv6: sr: enforce RFC 8754 Last Entry and Segments Left checks

RFC 8754, section 4.3.1.1, S09-S11 requires an SRv6 segment endpoint to
reject an SRH whose Last Entry exceeds (Hdr Ext Len / 2) - 1 or whose
Segments Left is greater than Last Entry + 1. ipv6_srh_rcv() only
verifies Segments Left against Hdr Ext Len / 2, so a validly signed SRH
with Segments Left outside the signed segment list is forwarded to an
address taken from the SRH TLV area.

2/2 selftests: net: add SRv6 HMAC validation test

A new self-contained test (iproute2 + Python 3 standard library only,
no tcpdump, no third-party modules) covers the following five cases in
a tx -- rx -- dst topology:

  1. kernel encap + HMAC is delivered;
  2. kernel encap.red + HMAC is delivered;
  3. an SRH without HMAC is dropped when seg6_require_hmac=1;
  4. a signed SRH with Segments Left > Last Entry + 1 is dropped, with
     Ip6InHdrErrors incremented and an ICMPv6 Parameter Problem
     (Type 4, Code 0, Pointer 43) returned instead of forwarding the
     packet to the address after the segment list;
  5. an SRH with Last Entry > (Hdr Ext Len / 2) - 1 and no HMAC TLV
     (seg6_require_hmac=0) is dropped with the same ICMPv6 Parameter
     Problem.

The malformed SRHs are built with hmac/hashlib/struct and sent through
AF_PACKET sockets; ICMPv6 and forwarded packets are captured with
AF_PACKET sockets in the tx and dst namespaces; Ip6InHdrErrors is read
from /proc/net/snmp6. Namespaces and interfaces use a per-run random
suffix and are removed on exit.

Changes since v1:

- Split out the seg6_hmac_validate_skb() destination-address check; it is
  not part of v2 and will be discussed separately, since it breaks
  encap.red/l2encap.red + HMAC and NEXT-C-SID + HMAC deployments that
  work today.
- Move max_last_entry above accept_seg6 to keep reverse xmas tree order.
- Replace the RFC section-only comment with a comment that says what is
  checked.
- Drop the unnecessary (u8 *) cast; segments_left is __u8.
- Commit message now describes the user-visible behaviour: the packet is
  dropped, Ip6InHdrErrors is incremented and an ICMPv6 Parameter Problem
  (Code 0) pointing at Segments Left is sent to the source.
- Commit message now explains how the issue was found (AI-assisted audit
  plus human review and testing), how it was tested, and that
  reproducing it does not require a modified kernel.
- Remove the Assisted-by: trailer; AI assistance is described in a
  normal paragraph in the commit message instead.
- Add 2/2: a selftest covering the fixed case and the existing HMAC
  behaviour, including encap and encap.red.
- Cc the complete get_maintainer.pl list, keeping Stefano Salsano
  explicitly.

Testing on v7.4-rc7 (KASAN config):

- New selftest on the unpatched kernel: tests 1-3 pass, test 4 fails
  (fwd=3, icmp=0, hdrerrors=0: the malformed signed SRH is forwarded),
  test 5 fails (icmp=0, hdrerrors=0).
- New selftest with 1/2 applied: all 5 tests pass (test 4: fwd=0,
  icmp=3, hdrerrors=3; test 5: icmp=3, hdrerrors=3).
- All existing srv6_*.sh selftests pass with 1/2 applied.
- CONFIG_IPV6_SEG6_HMAC=n: net/ipv6/exthdrs.o builds without warnings.
- checkpatch.pl --strict: 0 errors, 0 warnings.


Yunzhi Ke (2):
  ipv6: sr: enforce RFC 8754 Last Entry and Segments Left checks
  selftests: net: add SRv6 HMAC validation test

 net/ipv6/exthdrs.c                            |  14 +
 tools/testing/selftests/net/Makefile          |   1 +
 tools/testing/selftests/net/srv6_hmac_test.sh | 288 ++++++++++++++++++
 3 files changed, 303 insertions(+)
 create mode 100755 tools/testing/selftests/net/srv6_hmac_test.sh

