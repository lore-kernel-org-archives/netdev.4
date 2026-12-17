Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470324;
	b=Qd4guftFNuOH4GyxCoQuNeVouJ89rPJfp8yWnDpvijCzkoHiaMS8mVDFkpcuVH+ZazJ8
	 sFMygh3BpUuDqdSLTo4TkUip/VNGuHk3ZVI+qNtl669FtsP5FYSc3aWCDYPGf9SGHtJtn
	 gO340ff6+DPA7M/wqv9OhnfNR5gYKONuKTAb+ZhpUSo3TX56Hv/UKfPKQrg34FMwpIbT5
	 oZdTA8NvhIfXgyh765YEVGDdNkXWPFkhM1FVfD5Y1Lenge/muDYlR+DplFZzEwiE4OPOl
	 rb91iptD9AJ3SGyf6ASlqYT9Jxx1xsj6icz1bSzNYaCHVT+/JTLFjbrLRKRL2o/qEgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470324;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=IYu5CpAhIlRoRqTMGZ/C2q2AcCpzgg/5bRdUlH4yG/g=;
	b=5LemfMJW95Uu73xop2Rrqu3kVmE1lQdU8y40fawtEAuEL63sC/1a7vIj2v4BkBkqdije
	 inXY72Jc3Je7Xvd6U9jc0mtnoynIzaZi69ahA+401ri6a+KS82TdYnCKuQHmqq10LlwQj
	 HZvoVNhzMuZPkuuyQ8szTETB47nU2hwNyb2+4KRmHZpMCFWMZoItYUcL5XjCttIRp/vRv
	 BYADtJzyGYmF42tay55lmMdkYFV3Fya5R3hxiRnLoP7qqsM0G3um0rI2iR/rY5KwfjPBV
	 PtLjIMG+arAdtk7sS0Cw5S9ROucjxRztduQi6C+Pn4kdekcwa4O7tz6uqdvTLkiMijQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WFkBzi8g;
	arc=none smtp.remote-ip=74.125.82.226
Received: from mail-dy1-f226.google.com (mail-dy1-f226.google.com [74.125.82.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A03CC606A320
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 01:18:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A03CC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WFkBzi8g
Received: by mail-dy1-f226.google.com with SMTP id 5a478bee46e88-386d1859e1cso143330eec.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 17:18:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470323; x=1798075123;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IYu5CpAhIlRoRqTMGZ/C2q2AcCpzgg/5bRdUlH4yG/g=;
        b=Ca82rP5S9DBmTOleQvJl+sBlwd2KG6R0VEZ9QD1ZFsMAD0dNazY4GCY5ya8Y/WWR+l
         jFd/s0OWvm1ldOVfHzqE9gIypi2Im/OH4yGPjNWjd0OGJVMkLdV+NpxyBLgShEH3LxlE
         B37BVj8wDN7tG7nlS1/+RqZgI1c7cle83FFD2Ovd+NOBtfqzgGRQ6hjy2KxcyHV6VyaM
         j77Aks93vyQLqm0oIPpVmvyufVPxCOHPY3c0fHYNHDexfs90VYQ9gimFW85HldhX7Wd2
         O8RXd8oFbjIr759XGc/32TejzjPfTZtHsgWwQKB1Ep4vAMU7r80b0Lzi8xqZgkrY+YeK
         a/vw==
X-Forwarded-Encrypted: i=1; AL+hErE5MDpcphYW4i0WIVnJyccqd7+lwd62edI+U+XwJG4mCIJvRra2Pr/RRsPuu6tqvvcWm7uu26E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEeU7maQso6I/zTpJgBBLc4t5LLGE+LkqMpZm49rozVUnxDYUz
	wTecZWwUFwMYTR0Re9F8qGD33FVHpRPlD1k3Zds+dxAE6M+2ZWhPvbadZq6Az10lV1kJQguX31X
	zfaw9niOyEjFAYOL8E6L2/OuIzMA3+aiZep6O1UsZliqaRT/Wrm03W8QUL5neMLc17Ndp0bs4hm
	ab3zxL5V9+LZP/w5siajI0ySv2u9qDLntR6upze6ie1KeybGpZXFhDPTVglt/9uImhBIhZxa4sh
	y7YpfW/24J+7doi
X-Gm-Gg: AZFdTZfWWjXLfhlcUJ0/I7FZCV3B7ZkG++3Ue/WhjnBA5SlqTdng418kw661I4885pV
	lteHIwLF6Gl+1kMSKkY6L62OBHJSwA5YSSgfngxUoAX7kNfVjAL+a2YCq7CNTUwenjY9ZDKUREL
	2U83/KIyBv4YCyTIDFh1idd9Pr2LQ5fpuUlU1z/nuocABkcKC9LlK9A5Gmvgaf8cbuf2qnSN7FX
	BnhF/5Q1oPzfOqSJmrIImeDHYf99roOXtocnoFkEOS+jJGEQwzSbiDggKbvChoGZVJwRaHLVjNw
	Oc04d6vaszVCPMimgBkCxyIRYxUh5/zg4y6KgtgzW/9Yv56DMdab553XeJH1UGbfRd4esP5t7IZ
	CqO2AygyQMVi0/JhyBmL0/uoKjiMNewWjyhrqc9lMkAgJApGZYMiVciQpsp2bGPq5G7ITmZkPLr
	uGaL6pqXc49SfF0J9bhhP4nGvMwHFIATP2OFJbiTKdluWJaud6
X-Received: by 2002:a05:7300:7309:b0:381:761b:f335 with SMTP id 5a478bee46e88-38a725d1892mr151221eec.6.1797470322490;
        Wed, 16 Dec 2026 17:18:42 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38a418b6876sm680475eec.9.2026.12.16.17.18.42
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 17:18:42 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94c9f66cb38so95849285a.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 17:18:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797470321; x=1798075121; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IYu5CpAhIlRoRqTMGZ/C2q2AcCpzgg/5bRdUlH4yG/g=;
        b=WFkBzi8gyIpK00fa/9EakrumpFIOmDPpv8iqkMkvMF5rVH7CCptjy38BfImVm957UI
         ft7QsxSB1eUYgImwjEAvDeOWunskzlqMFBhMnhYd2lG6NH0xpVhVk/FHlTTZPmkyRl9T
         wCrCECqByQRaZVL7JRjrGorek7r4zUdJlbzYA=
X-Forwarded-Encrypted: i=1; AL+hErExsuvaIcXrGDnrFo3rKYxn3Z9B4i7whUW1lIRZ0wiSOq0kBw5vU8hog6g40VOMWWqFRhjbzBE=@vger.kernel.org
X-Received: by 2002:a05:620a:179e:b0:93f:22af:ccdc with SMTP id af79cd13be357-94e6a7603f9mr369921185a.4.1797470321376;
        Wed, 16 Dec 2026 17:18:41 -0800 (PST)
X-Received: by 2002:a05:620a:179e:b0:93f:22af:ccdc with SMTP id af79cd13be357-94e6a7603f9mr369918485a.4.1797470320942;
        Wed, 16 Dec 2026 17:18:40 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94dfe81f958sm193215885a.15.2026.12.16.17.18.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:18:40 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: stable@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	linux-kernel@vger.kernel.org (open list),
	netdev@vger.kernel.org (open list:NETWORKING [GENERAL])
Subject: [PATCH stable 6.18 0/2] tcp: fix __reqsk_free link failure with CONFIG_INET=n
Date: Wed, 16 Dec 2026 17:18:33 -0800
Message-ID: <20261217011835.3171692-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

Please apply these two backports to 6.18.y.

Commit a8261bce6559 ("tcp: move __reqsk_free() out of line") moved
__reqsk_free() into the IPv4 stack in 6.18.67. With CONFIG_NET=y
and CONFIG_INET=n, reqsk_fastopen_remove() still calls it through
reqsk_put(), so vmlinux fails to link.

Patch 1 moves reqsk_fastopen_remove() into the TCP stack so both
functions build under CONFIG_INET. Since 3e88b9edddf9 already moved
reqsk_queue_alloc(), patch 2 removes the now empty request_sock.c.

On 6.18.69-rc1, the patched UML kernel linked with CONFIG_INET
both disabled and enabled. With CONFIG_INET=n, KUnit reported
636 passes, 60 skips and no failures.

Eric Dumazet (2):
  tcp: move reqsk_fastopen_remove to net/ipv4/tcp_fastopen.c
  net: get rid of net/core/request_sock.c

 net/core/Makefile       |   2 +-
 net/core/request_sock.c | 103 ----------------------------------------
 net/ipv4/tcp_fastopen.c |  86 +++++++++++++++++++++++++++++++++
 3 files changed, 87 insertions(+), 104 deletions(-)
 delete mode 100644 net/core/request_sock.c


base-commit: bf93d52fcb62fc70dc6f5d1944057b487aed7ee8
-- 
2.56.1

