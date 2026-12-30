Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620695;
	b=zN7hD5J8+QkQm3ebqO0VuLl2qwxtCyQmkxW2vY7880Mi+nUFCbx6n0CZ26xpSVYP/mNx
	 CDdUl9gM1Y5whXI6fvjgLiVZDrVkf3/C5qaFU8xOzAPr7Urw86aOuT6O/ha5XYOUw3wfg
	 FVN1ovecxQE7MwjryKmsu0v3pX68GOjO4BbjEjZahm1piAgtKi+xNT01V4hN4YHZJhlVg
	 SaAtwISQD6tX9Br3mP4EWfkAH7XenbkMtDVdnCFCAHVrhEJH4WDeNO601bVHU7bCMd6zL
	 ea1FKUn4+RTVELoXSIRxNyQiCm/AGUc4/hzYiz5NwXgaEAll9f2fyP5tfl3oto/Q9ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620695;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=e1pdYtsA6m/i4Ihbq08q4ox2BdCL33W33yVGzJL6Uzg=;
	b=gLQTir0F18JKSzQhvUJrgK2/n3x6yoyjXLx+AmRwUJrIvIH8N0TaFTNl3dnJRCX2Jy1Y
	 YQmkyLeBK5mJ+Egb3SmMSJ4Chh8Yr88fOz6nhc8gk2I5xZabr4SF9+fEH23i+GRx7g4e4
	 ZXigC+/7AY+b6D34HHjZYkITFfQl6HgVA5d9ANT32uk57miVEjgZWauTlKHKkQljpcioj
	 WU0MhSBO3fNC82WRFG56lqB9JhwWcIE/utqwcTNeryIT7GvxG5lDpPz9K+FtdI8qEUwQf
	 Gk/19Gi2taeIxSpj9iIRiN31U6cb5Y/iWBdQsySNlU/yPEsLy+A+pdRE0goQz52g7FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GUR9sG0q;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93BC8606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 08:51:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93BC8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GUR9sG0q
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bbd771b6edso2805383a91.3
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 00:51:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798620694; x=1799225494; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=e1pdYtsA6m/i4Ihbq08q4ox2BdCL33W33yVGzJL6Uzg=;
        b=GUR9sG0qpIprSSxv7lGTqXHayYVsXymSbGfJgqTPddDpZvuXP/kXTmf9bFs54paO6h
         VkVNalEcYK/3xhaOmXTYtlGkikI/cPrqVBra4ooYz4/55CcTZ5msAdl8fpM/lg+czuiR
         lK5J+QykyCputAIAXaXCtE7zo9PsWIZweyE5vl/3um9l9I9CrJ0Suhw/h3FoKvvxEpRg
         zwfZEuWRzp1rkB4ccBi2Jf52bSV2XqQKjPc2B3Xvbgp1BNnT25H0zCiNv++Yg1hFi6Vd
         0vFSC1/D16alBRqOIxJGT1x0f1Ar4EDfx3a5J0jQY1lp+9GR6lO1rDTdj5F87DFYoTZs
         9lKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798620694; x=1799225494;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e1pdYtsA6m/i4Ihbq08q4ox2BdCL33W33yVGzJL6Uzg=;
        b=R8z+NBO7fJ73oAnWBTtM1MswxICdd1xsdW1RTKVNz09lT/RCkU/acntnkSzKSFsqMN
         Q38BaxpesG3wFxElATJkJQbt9U/lCXHGwq4t21uXL0Tnxm/BIt5+9LMRV10FvZhQ4QFc
         /HcVacqkFW4X40Rz/N1nwocboR/XTUOQ6Pz/CkgRpu6VqCssGlJWNPvYFqs9qL+Xz7rb
         v88+9VRckoHLx+dCEIq1/OZQVrFZtbIzppPsKxCKkhne9czUIBzZ0kI5u8azvz4nEsy+
         zGKVN0NbhpFQ5pjA+FFtt79t715IUHoTOQmreQWHc8bMufaDFpk7/cX6ypH6Myc19o5h
         9gQQ==
X-Gm-Message-State: AB4q+uFVo5QFcUcbna8mC9sfTGiUXLMb51vjpMxT7GknBMT8ra6nfIRH
	Lu2O8+EyB1ohS9dbd/G1OYntELhplTpauks/Op0Y9aQnH8nRf0e3X6gzKBp71Cuw/Vg=
X-Gm-Gg: AZFdTZd2yhAaoQsFgEdqpGGTLru5N8z+H+UZqcGpGlERH7KjZxbdcaR7MC4brQveckV
	ULrnDut9//hjtLpRx7qEHBN3UNPOnIBfd3eWzmxjloXvCGmTXJL6u39ch9hBvvUJEHazERhtslw
	iopvociq3bCf+1WanXNuzmJzEZ22iPoWdQqceVlOib+nZlkfXbPHymKpf8XDOiRNlEnX7lseSxX
	C0LlGM6zPkx8sO/rq5kugGGqjkgcCtoQv2vZkC6n14hgsXGQ8m3PrKnCOz23NFTInkWLT8tFb/w
	PA/fxBuEURZ/yNYE5lGMJrz5Po3Vk/hALq/JaKO3IH0wVvccB0ZpfGnNUjR5qvrACKFOdNIVwMp
	bA5joW/dvA33Lzbt9JHONLkoGrq2wJiqxF1oA/so4qxb/HpdozkEAmHcOIkgFwfWTNz4tAy05gh
	M9NkS6yJT+oTIJDQ8bpbC6XdmNzRaG/YdURlmkQc1SXe9MoDbhmYTaCm8dNh/7y9o4PyNl1oIdB
	yrnZ4do/JkTggivJ4GZvfs9DBbMhpJ1OjqtAgGR/QD6l1XYX7/qVcwG8MYm94mHqgK+6RUjlL1v
	lmx96k6fA3AuArrRgW9NC3etqlKtDhm/2MhCvnMEdxPcAKaFsVtGLe/kaH3o03NRsRT0uxTreHD
	Gpw==
X-Received: by 2002:a17:90a:da8e:b0:3bc:5374:8092 with SMTP id 98e67ed59e1d1-3bc53748202mr8986935a91.3.1798620693869;
        Wed, 30 Dec 2026 00:51:33 -0800 (PST)
Received: from localhost.localdomain ([223.160.195.90])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6df083f4sm29265529a91.0.2026.12.30.00.51.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 00:51:33 -0800 (PST)
From: Jack Wang <163wangjack@gmail.com>
To: netdev@vger.kernel.org,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	Jesus Sanchez-Palencia <jesus.sanchez-palencia@intel.com>
Subject: [PATCH net 0/2] net/sched: cbs: fix credit overflow and watchdog busy-loop
Date: Wed, 30 Dec 2026 16:51:21 +0800
Message-ID: <20261230085123.11166-1-163wangjack@gmail.com>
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

This series fixes two overflow and watchdog bugs in software CBS.

Patch 1 guards timediff_to_credits() against non-positive inputs and s64
multiplication overflow. Patch 2 skips the watchdog when idleslope <= 0
or now + delay overflows, avoiding NET_TX_SOFTIRQ busy-loops and KTIME_MAX
timers. It also wakes backlogged queues in cbs_change() when a positive
idleslope is set.

Tested on dummy0 in QEMU (x86_64 SMP):
- idleslope < 0 no longer spins NET_TX_SOFTIRQ; setting a positive slope
  drains the backlog.
- idleslope == 0 no longer arms a KTIME_MAX timer; setting a positive
  slope resumes transmission without new traffic.
- 10 Gbps with an 8s idle sends the next packet without stalling.
- Build-tested per commit with W=1 on x86_64 and i386.

Jack Wang (2):
  net/sched: cbs: avoid 64-bit overflow in timediff_to_credits()
  net/sched: cbs: avoid watchdog busy-loop on non-positive idleslope

 net/sched/sch_cbs.c | 33 ++++++++++++++++++++++++++++-----
 1 file changed, 28 insertions(+), 5 deletions(-)

-- 
2.50.1 (Apple Git-155)

