Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797093001;
	b=BFngziRm5HrN1anBqjQjYylylJLiRCSiX11dUiqX2hT0BVpw4Pb1VTMsV7drv+34Eban
	 OsVtyR9WZp/vKEw+F5Pkddw7j9+sla1dD36b0p6ndZUHVKtomwfgVFZfeLYQJr8eEYSZp
	 qwgTCvmm2r5z3YboNLJmKy6xEnjPkYybwuVnGVC8Dh12W+HNGEwDRIrXBgjmtawSmWwpx
	 JYjfGmdq86lc3RzjCsqvCnI5hgAFYjukot2zS7lIkY0TQeSqQpW+6/x4lVol9CTzqo0pE
	 Tf1R9pvVn7kIXh5QbkdBRoPn75dvP1iBDijsgs2qIbrz+xlUnZyrZVmgdkcIydAn1PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OhGe4E6OR0dhFn/9jfR9q9ShELFw33ApsgB71fGZMpE=;
	b=KJgUra0V6phQhiFwoO/RSF2htxl35aSgXK1CZsacYzYB3MwX9T/wkek3VI7TBfZnzhXW
	 sqEfkMPYunwNDLxasSkdb6QCTN1kEkCB2Q+hjWU4cyqxPGVRh5fAyQG1ohRIV2ZtRXFdF
	 rO1AvKhjugOwZKtvjw05lAnkw08lNEtENpZHzRLi4ylSNEYcWgFnq4Ujvl2GzGA5WwWv0
	 FVCeCPSSbEGodlPIe654a1SRq+qqjeK/sZxG8R8OkI4SFZ4ZFN1Jt+HVl29MS/q1Z1G0f
	 V8818/LjD/hA3O5VYugkOVDZnAwvhdgpgGO0oc8fulUhQeQ8wYR7z83dTHk6qYkyWuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QgNj2gv2;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18CF0606A329
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 16:30:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18CF0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QgNj2gv2
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c55410acdb0so277677266b.1
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 08:30:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797092999; x=1797697799; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OhGe4E6OR0dhFn/9jfR9q9ShELFw33ApsgB71fGZMpE=;
        b=QgNj2gv2TuKDXCju5YKM/t3TlhJPoi04pIFyqWkQ7U8WQ7M2O4JQsSWyfAK4vn5y54
         t88Rq6c7exNTVDe3taeM4uE1eExFlCyvp3D49Pu9lhcHb3DLb0GXZveeYhfwWBek9PS7
         2nZ1ybdDmI4voYQ+HSu2pMbnO9a+dJRgsSm9SEtCYSGro9dlxzDlt2dg+DY1Jk/HUoUs
         wwE+HP6Ny1g/CbvRah0IEMF+zEO+1K3zqu0INjDVS9f7JBuqIwMqFOiwjF8A3kKMuZ4e
         RicojKRIgok3fbtPW1T1ZRK3vrqP4VAjHnKwehDzeMRBpVM1pIyAMFpcYd+T3qghOL5g
         wLyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797092999; x=1797697799;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OhGe4E6OR0dhFn/9jfR9q9ShELFw33ApsgB71fGZMpE=;
        b=cZakbi7xt4mWZAWfDFbFE3pu8BmWDtA8tUa+5zzbN1vSe6MZ/DnZ4YPJvhX8EPUZl4
         ZDac3M+F2nO/MMOrwimZOVwoYR2eeg+79HUXVCXQvf4WB+c3YFlYCHiyzGb8aFQqEKVO
         cv01clrt9WzMG19IHDWgThZPmbVyuU5omEfgqpNt+oKXx29ScERIxXpyb7BHSsBUxPqE
         J8p78CpbiSADtsF7hY/oIL0P67lU0MVd7BihzngO/tNF2Z9c9KUoDrvr+WQZrA9gGrXz
         kZjiHrv0jDQy1jcmL5OK1IprGRhrZJOuoHKL03uXIcus6g2MUhhHHmsPgrdcfDqqvGEB
         H4VQ==
X-Forwarded-Encrypted: i=1; AL+hErFcqDzjwlw5afuHzWZj0KIlOy0ieq1Exoh3BrJcjcsArZZJDkHUkqqP0+fbkKPjLEeIDG6eRJI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/PBqk20IXJT2adIJVRsaUumJ+OIL+gzcSKIGJ08n4pRCyk3Es
	hTfsqBGPeXRLmLvDTe3ljhRMmPocMVD0c8PzQPAF9EcQNxMp9brcS5YY/FxMewLmnA==
X-Gm-Gg: AZFdTZfYWiqAf2Kyfa+eZcVKRYqTC04H1Nll722EpqhAkxuuhiTuuy0CfY4VMqihKcJ
	oS4wxbJG5mrxWbNv0DH5X6MTiARRJkMz3lBMGNafnoyO8KuYr9JJncVtcm+ml0mVm7ASHFPV170
	6TzSOplH0/Z02tjU3zts+AwUNOV/olA4WN17iD0wRCTy1bQqauFtwtO5wFEQDy6krFgT5bibLjO
	T3LmjPSQ2GPimzaT9EKrd3n9lbDjHyDfMqL2FeWPpy4y+AvzoXs54DkpD6lqmpSc+5KRAk508Pl
	jocxg8FTcjcTzeDktInH4REIYp4CL+Ktw6kjna5pztvqaHVbn4vIchAS1alBxy2KaiPLOcqFT9F
	GFUdquA6bNXvjTD4LO4wBtk0DiXnqj5fqrAWHwVifx+cmUFgljD9/KgTyRIxa3chMe+knRmhpak
	/GTCFTmeniG8yXRpreFHUuPEnZBOeRN9hoGLY18WCfX6RkxlL98aiK9kxHT6vfwYYK/Ic9E+arO
	bwQo8CE5kXuLg1bTS6D9JYYbqZ/xGBkPgJKhZXhhxiTD1ssP+IPBbptMyr1TnIItOFO7htafFmu
	xTPqAH8UsF0Ce723+o8y7Jpr6CJYkxa8iQJENTWs7X8R9elXdLYSk7d2xSvQjiOopH2PazBG9CH
	k6EZg2WCoLuDCWSzMm22SVwZTO5bZahfahXU63ae0LtnZ4LuwV0n0Hggnh1Hn67PyNzkY76arMe
	VGM8D/iNiHtQSqFSYeLbYZKUBrXzlevXRD4HBmbjnaWIMdbSgNml07WUE0sgW/JUBeAingdnsDY
	C0UP4CAI7PDG017V4yliMb50xOf/GerL75AmUPKyhuzfTcRnWx2H4TSBPof00dkmsuoVO104C3J
	JtgULHU1oTQ=
X-Received: by 2002:a17:907:1c89:b0:c55:699c:f193 with SMTP id a640c23a62f3a-c55f3c22cc9mr82814766b.48.1797092999391;
        Sat, 12 Dec 2026 08:29:59 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([202.71.146.25])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55f07459a3sm63919166b.5.2026.12.12.08.29.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:29:58 -0800 (PST)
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
	Ilan Tayari <ilant@mellanox.com>,
	Antony Antony <antony@phenome.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ipsec-next v2 0/2] xfrm: set the inner transport header in BEET mode
Date: Sat, 12 Dec 2026 17:29:51 +0100
Message-ID: <cover.1797092914.git.julius@bairaktaris.de>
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

A BEET SA drops every forwarded TCP GSO packet that takes the ESP GSO
path, with an offload device and also in software once esp4_offload or
esp6_offload is registered: the BEET encap functions leave
inner_transport_header unset and qdisc_pkt_len_segs_init() drops the
packet as SKB_DROP_REASON_SKB_BAD_GSO. Patch 1 saves the inner
transport header in BEET mode as transport mode does. Patch 2 adds
IPv4 and IPv6 cases for it to xfrm_state.sh, without an offload device.

Found while chasing GSO drops on forwarded tunnel traffic. In QEMU on
ipsec-next 4d12fa4df5c1, with tools/testing/selftests/net/config, the
two new cases fail without patch 1 in 3 of 3 runs (180 to 413 packets
dropped on s1's egress) and pass with it in 3 of 3; the ten existing
xfrm_state.sh cases pass on both kernels.

I used Claude (Anthropic) to help write these patches.

Changes in v2:
- target ipsec-next instead of ipsec: the bug was reproduced in QEMU
  only, not on a real setup; the Fixes: tag is gone and the message
  names f1bd7d659ef0 instead
- add the xfrm_state.sh cases (Antony Antony)
- name 7fb4c1967011 in the commit message as the commit since which
  the packets are dropped (Sashiko)
v1: https://lore.kernel.org/all/20261206230503.627379-1-julius@bairaktaris.de/

Julius Bairaktaris (2):
  xfrm: set the inner transport header in BEET mode
  selftests: net: xfrm_state: test TCP GSO forwarded into a BEET SA

 net/xfrm/xfrm_output.c                    |  8 +++
 tools/testing/selftests/net/config        |  2 +
 tools/testing/selftests/net/xfrm_state.sh | 70 ++++++++++++++++++++++-
 3 files changed, 79 insertions(+), 1 deletion(-)


base-commit: 4d12fa4df5c15cebc587644e84b8f972874e66f1
-- 
2.53.0

