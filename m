Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621588;
	b=CY9JNHPm7Z+wato/iZvcV6zrITBlr5Dy3AKAVV6rkYqOFhnoufr4eNf9Lzn7c1fPr8q0
	 VHOgPM+g/IQRsK4Ou2C+9aZbvwcFNmsDJ1tJZxDm6BnejTOD4rBy6hiLMJrJl7739OQNw
	 PsYByzEzvIPCNeQK/205lQ88b9HyNRVlxKld+izHwhaLOyGGeum+iTlrQbYdmpnxRBQNt
	 V5EdYkEsBAVtUdPCvhrvnc2nLIsB/hz0F+QK8cWAw2lJ2ojZG3Nx5P+fap3YWBQRzjRww
	 7LBbYHKDrc8V8vFR89pAm6lsZIZxg0BEXxnNTmioezAcGVRdaEhnaFdXiwZGnGkB4dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=/bjq5ioIhQIpqxfRdAC0zszDZzgoHsykqseXBbhugNM=;
	b=LaY+S9po0naL+ZmBb4DGl6R1CNtJBjDOwX9ir1sGydNgHoJ4W/njGZqQP336PcPxjHVG
	 EbmmLbIQ+4VwZhxryZyBB8DKh8PvwE3v4mhD20Hct9vfA74rPL8sA83J9ktvRJDFahFp7
	 L4qB9Vj9Au4UW5+V6LOnW7H3ZlOLgg81b3p/t8DNrXq+qsRmurikEtDa+mo3i9MwbLwvE
	 fe+wv3oNr4HbMDjIyGxhb05sCg8tcVoJVd8qR5zlu+co3fDjGWSNca0fKWCQbJsjU75qG
	 pgDeY9snS3xSH0FjiStVFK1yLqHLb6x6a21OlJQp81TvTFrRcdvsEy5zh8RyT/e/FMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E5S9xszI;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30FFC606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 05:33:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30FFC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E5S9xszI
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48e09aa5264so1786721f8f.2
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 21:33:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796621587; x=1797226387; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/bjq5ioIhQIpqxfRdAC0zszDZzgoHsykqseXBbhugNM=;
        b=E5S9xszIxwLWcJ8bd2xSZ+gAbHlYzeMbtFvJwPJpOPM900x36g5JozGQhOhWL2K8GR
         Nv5euCL1s6BQh7xILBAd0va7alAxlum7ePrpxyTekuwICQUe7wz6N0w1rKRESoIssR1H
         etVPTBQqLiuPZF/l+Q4QAFOsHGWtj5cZUQRSS868d0jdJBZQG1KpdKLmKvwl34lQqvKX
         9g+1jhOj64viGy+3WUcGFkVcH2TXXOyShjd/xi4oBwNP2ki2eNlHOtDpW4Dw1uh6nqUS
         /R1NyfzKj0djv5J77ewPlqDncTAm5OtnnQxMELlldzfu767kXAEjyTi2a0KCs6Gbw384
         7j+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796621587; x=1797226387;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/bjq5ioIhQIpqxfRdAC0zszDZzgoHsykqseXBbhugNM=;
        b=dm2LxVnMVe+iulcu0mNQCYfayFpvXPeDovOlh/iBRR+d3P4tXREFfrLssIwxFO/VHK
         oskgz2thFPUjG3I75+FPHoz0AnzTjhawmr3TEhJPVWau2/iExM22YZeNwCJJklt0OR3t
         +7/oZ4XQ0pRP9/Nd7Mk/JzXYcoL0OyI4KHB427pRbRSpug1vYhfvG0bDjlRcyoY7FaY3
         j2EJzd0Mo9jioIqsk9xKKlAZz6Ns3D8T9Xt11NFgsTRAHX4DTKd23s9pKqtj4l3iQ+56
         yPeX8RoSlKGmttdDOHBLHkUO2dh9SEVhVU933z5pRQp7nbOgnzEDEVv+KJYXFRbuqTfl
         Mn6g==
X-Gm-Message-State: AB4q+uFR1ryXYHoI/pwG/R2PuJUsLRW90BQZRHUVIHNNyRBKt5VIB7Ar
	n3W1dPGSa5NoYHYXT5XY/S86MKXesS6KplPvQlJ2TijPjYLe7MKy6LzZ9SLsMg==
X-Gm-Gg: AZFdTZeSlyxx8hUv1oLcbZHQSV12fPSwKg3O2r96JYDfE2yfmRLXiqXhukBQqav3oUY
	j/IZguI5qBlDjUjOaTwzOP1OUqajuRfTP0TKpzksFaGz4Y/Ntv6mjYwPeNVBl8149Dk/IN4UqIq
	bSOzqe70cVoRZmYoisQcE/XOUBfFyMxs6l9qTCJ8FChu+REMbXTBAqkGfpccdYfgDCqXoVmtZ1I
	6FRWU7W0B/04NXMIlrqljaWePrDSbXpjEI0wwaCxXOMDnBWr0vCWm0Epy8qdZwftTh/SNYw7XtS
	Foi3XmuPEJeQHqHTWjFo3Tr2VApluiF49bYoiYBfd964XgIaNfx7ML9PEHrfVcBW/xkPL07M05d
	Qg9YDRYt0mOEvJM8q+Ioubn3eVr6rd/2hsznh+JooVdzfBPQq8by3TyoJO35PHVZYBiZcdclTpK
	51fvw70iWsnxXodvjAz1fCzVj0U143vqniAe2Ku/1mvIyj21kzN0aJO7R8sM1ZvzUd5EHr4U2fw
	Ahik+qX0x2B5RR0L4Z2T7bwj1PRuwpJC2COy5fsxQZdfHCBbFNySMweyPjV+BQOhwWJ6dp+SKq/
	JS7OviDSIVwq3rEbqOLlrbCqINKXhVJkW/NEDLiN7PcSb/c=
X-Received: by 2002:a05:6000:29c3:b0:48a:f59f:8b70 with SMTP id ffacd0b85a97d-4d1ec44bcbcmr13095338f8f.46.1796621586540;
        Sun, 06 Dec 2026 21:33:06 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:1::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17426821asm21545091f8f.45.2026.12.06.21.33.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:33:05 -0800 (PST)
From: Mohsin Bashir <mohsin.bashr@gmail.com>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v2 00/11] selftests: drv-net: Test tc-flower police offload
Date: Sun,  6 Dec 2026 21:32:54 -0800
Message-ID: <20261207053305.1619757-1-mohsin.bashr@gmail.com>
X-Mailer: git-send-email 2.53.1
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

From: Mohsin Bashir <hmohsin@meta.com>

At Meta, we intend to use tc-flower ingress rate limiting to limit the
ingress rate of containers. Each container has its own IPv6 address,
and a tc-flower rule on that destination address with a police action
limits the traffic the NIC delivers to it. This series adds
tc_flower_police.py, a drv-net test that covers this use case on any
device that offloads it. The existing police tests either need a switch
topology, only cover the software action, or are tied to a single
driver.

Patch 1 extends Iperf3Runner to send UDP at a given rate and read the
results on the receiver. Patches 2-8 cover the offload itself, and the
last 3 patches check that policing keeps working across channel and ring
changes and a link flap, and next to ntuple steering and RSS contexts.

The series was tested on mlx5 (ConnectX-7) in switchdev mode, with
commit 07d08c5579bc ("net: mlx5: Allow police as the last action of a TC
rule"). mlx5 does not offload peakrate and overhead and has no ntuple
filters in switchdev mode, so those tests skip. police_no_leak skips
because the device accepts all 1025 rules.

# TAP version 13
# 1..22
# ok 1 tc_flower_police.offload_flags
# ok 2 tc_flower_police.police_no_leak # SKIP Device accepted all 1025 rules, cannot fill it
# # Unpoliced UDP rate 200 Mbit/s
# ok 3 tc_flower_police.link_baseline
# ok 4 tc_flower_police.police_rate
# ok 5 tc_flower_police.police_isolation
# ok 6 tc_flower_police.police_dst_prefix
# ok 7 tc_flower_police.police_params.exceed_pipe
# ok 8 tc_flower_police.police_params.peakrate # SKIP Not offloaded: Error: mlx5_core: Offload not supported when peakrate/avrate/overhead is configured.
# ok 9 tc_flower_police.police_params.overhead # SKIP Not offloaded: Error: mlx5_core: Offload not supported when peakrate/avrate/overhead is configured.
# ok 10 tc_flower_police.police_params.pkts_rate
# ok 11 tc_flower_police.police_independent
# ok 12 tc_flower_police.police_shared_action
# ok 13 tc_flower_police.police_priority.slow_first
# ok 14 tc_flower_police.police_priority.fast_first
# ok 15 tc_flower_police.police_delete
# ok 16 tc_flower_police.police_channels
# ok 17 tc_flower_police.police_ring_size
# ok 18 tc_flower_police.police_with_ntuple.ntuple_first # SKIP Device does not support ntuple-filters
# ok 19 tc_flower_police.police_with_ntuple.police_first # SKIP Device does not support ntuple-filters
# ok 20 tc_flower_police.police_rss_ctx # SKIP Device does not support ntuple-filters
# ok 21 tc_flower_police.police_link_flap
# ok 22 tc_flower_police.police_add_while_down
# # Totals: pass:16 fail:0 xfail:0 xpass:0 skip:6 error:0
ok 1 selftests: drivers/net/hw: tc_flower_police.py

Changes in v2:
- Patch 3: Update commit message to highlight that the test only catches
  a leak in the bottleneck resource that limits the number of rules.
- Patch 6: Drop the plain police rule check after a rejected option,
  police_rate already covers it.
- Patch 7: Offer 80% of the police rate per flow in police_shared_action,
  so that one flow alone cannot reach it. Look for a free police index
  from 1 up, since some devices use the index as the policer slot.

v1: https://lore.kernel.org/netdev/20261204000521.3396802-1-mohsin.bashr@gmail.com/

Mohsin Bashir (11):
  selftests: drv-net: Iperf3Runner: Support UDP and server side results
  selftests: drv-net: Add tc-flower police offload test
  selftests: drv-net: tc_flower_police: Test that rules do not leak
  selftests: drv-net: tc_flower_police: Test the policed rate and its
    scope
  selftests: drv-net: tc_flower_police: Test destination prefix rules
  selftests: drv-net: tc_flower_police: Test police parameters
  selftests: drv-net: tc_flower_police: Test multiple policers
  selftests: drv-net: tc_flower_police: Test rule removal
  selftests: drv-net: tc_flower_police: Test policing across
    reconfiguration
  selftests: drv-net: tc_flower_police: Test policing with ntuple
    steering
  selftests: drv-net: tc_flower_police: Test policing with RSS contexts

 .../testing/selftests/drivers/net/hw/Makefile |   1 +
 tools/testing/selftests/drivers/net/hw/config |   2 +
 .../drivers/net/hw/lib/py/__init__.py         |   4 +-
 .../drivers/net/hw/tc_flower_police.py        | 828 ++++++++++++++++++
 .../selftests/drivers/net/lib/py/load.py      |  49 +-
 5 files changed, 869 insertions(+), 15 deletions(-)
 create mode 100755 tools/testing/selftests/drivers/net/hw/tc_flower_police.py

-- 
2.53.1-Meta

